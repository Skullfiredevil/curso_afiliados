class PurchasesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course
  before_action :check_enrollment, only: [:new, :create]
  
  def new
    @enrollment = Enrollment.new
    @coupon = nil
    @final_price = @course.price
    
    Rails.logger.info "=== COUPON APPLICATION DEBUG ==="
    Rails.logger.info "Params: #{params.inspect}"
    Rails.logger.info "Coupon code param: #{params[:coupon_code]}"
    
    # Simplified coupon handling to avoid errors
    if params[:coupon_code].present? && params[:coupon_code].strip != ""
      coupon_code = params[:coupon_code].strip.upcase
      Rails.logger.info "Looking for coupon: #{coupon_code}"
      @coupon = Coupon.active.find_by(code: coupon_code)
      Rails.logger.info "Coupon found: #{@coupon&.code}"
      
      if @coupon&.valid_for_amount?(@course.price)
        @final_price = @coupon.final_price(@course.price)
        Rails.logger.info "Coupon valid! Final price: #{@final_price}"
        flash.now[:notice] = "Cupom #{@coupon.code} aplicado com sucesso!"
      else
        Rails.logger.info "Coupon invalid or not found"
        flash.now[:alert] = @coupon ? 'Cupom inválido para este valor mínimo.' : 'Cupom não encontrado ou expirado.'
        @coupon = nil
      end
    end
  rescue => e
    Rails.logger.error "Error in purchases#new: #{e.message}"
    flash.now[:alert] = 'Erro ao carregar página de compra.'
    @coupon = nil
    @final_price = @course.price
  end
  
  def create
    @enrollment = Enrollment.new
    @coupon = Coupon.active.find_by(code: params[:coupon_code]&.strip&.upcase)
    @final_price = @course.price # Set default price early
    
    # Debug information
    Rails.logger.info "=== PURCHASE DEBUG ==="
    Rails.logger.info "Current user: #{current_user.email}"
    Rails.logger.info "Course: #{@course.title} (ID: #{@course.id}, Slug: #{@course.slug})"
    Rails.logger.info "Course price: #{@course.price}"
    Rails.logger.info "User balance: #{current_user.balance}"
    Rails.logger.info "Coupon code: #{params[:coupon_code]&.strip&.upcase}"
    Rails.logger.info "Coupon found: #{@coupon&.code}"
    Rails.logger.info "Params: #{params.inspect}"
    
    # Validate coupon value and optionally just apply it without purchasing
    if params[:coupon_code].present? && params[:coupon_code].strip != ""
      unless @coupon&.valid_for_amount?(@course.price)
        flash.now[:alert] = @coupon ? 'Cupom inválido para este valor mínimo.' : 'Cupom não encontrado ou expirado.'
        render :new and return
      end
      if params[:apply_coupon].present?
        @final_price = @coupon.final_price(@course.price)
        render :new and return
      end
    end
    
    @final_price = @coupon ? @coupon.final_price(@course.price) : @course.price
    Rails.logger.info "Final price: #{@final_price}"
    
    # Check balance
    unless current_user.can_afford?(@final_price)
      flash.now[:alert] = 'Saldo insuficiente para realizar esta compra.'
      render :new and return
    end
    
    ActiveRecord::Base.transaction do
      # Check if already enrolled first
      if current_user.enrolled_in?(@course)
        flash.now[:alert] = 'Você já está matriculado neste curso.'
        render :new and return
      end
      
      # Create enrollment first
      @enrollment = Enrollment.new(
        user: current_user,
        course: @course,
        coupon: @coupon
      )
      
      # Validate enrollment before saving
      unless @enrollment.valid?
        flash.now[:alert] = "Erro na matrícula: #{@enrollment.errors.full_messages.join(', ')}"
        render :new and return
      end
      
      @enrollment.save!
      Rails.logger.info "Enrollment created: #{@enrollment.id}"
      
      # Deduct from user balance
      current_user.deduct_balance(@final_price)
      Rails.logger.info "Balance deducted: #{@final_price}"
      
      # Create purchase transaction associated to the enrollment
      purchase_transaction = Transaction.new(
        user: current_user,
        course: @course,
        amount: @final_price,
        transaction_type: 'purchase',
        status: 'completed',
        enrollment: @enrollment
      )
      
      unless purchase_transaction.valid?
        flash.now[:alert] = "Erro na transação: #{purchase_transaction.errors.full_messages.join(', ')}"
        render :new and return
      end
      
      purchase_transaction.save!
      Rails.logger.info "Purchase transaction created: #{purchase_transaction.id}"
      
      # Credit instructor
      instructor_transaction = Transaction.new(
        user: @course.instrutor,
        course: @course,
        amount: @final_price,
        transaction_type: 'instructor_credit',
        status: 'completed',
        enrollment: @enrollment
      )
      
      unless instructor_transaction.valid?
        flash.now[:alert] = "Erro na transação do instrutor: #{instructor_transaction.errors.full_messages.join(', ')}"
        render :new and return
      end
      
      instructor_transaction.save!
      Rails.logger.info "Instructor transaction created: #{instructor_transaction.id}"
      
      # Update coupon usage
      @coupon&.increment!(:used_count)
      
      redirect_to aluno_course_path(@course), notice: 'Compra realizada com sucesso! Bons estudos!'
    end
  rescue ActiveRecord::RecordInvalid => e
    Rails.logger.error "Validation error: #{e.message}"
    flash.now[:alert] = "Erro de validação: #{e.message}"
    render :new
  rescue => e
    Rails.logger.error "Purchase error: #{e.message}"
    Rails.logger.error e.backtrace.join("\n")
    flash.now[:alert] = 'Ocorreu um erro ao processar sua compra. Tente novamente.'
    flash.now[:alert] = "Erro: #{e.message}" if Rails.env.development?
    render :new
  end
  
  def refund
    @enrollment = current_user.enrollments.find_by(course: @course)
    
    unless @enrollment
      redirect_to courses_path, notice: 'Reembolso já foi processado. Você não está mais matriculado neste curso.', status: :see_other
      return
    end
    
    # Find the purchase transaction
    purchase_transaction = @enrollment.transactions.completed.find_by(transaction_type: 'purchase')
    
    unless purchase_transaction
      redirect_to courses_path, alert: 'Nenhuma compra encontrada para este curso.', status: :see_other
      return
    end
    
    unless purchase_transaction.refundable?
      if purchase_transaction.refund_window_expired?
        redirect_to aluno_course_path(@course), alert: 'Prazo de reembolso de 30 minutos expirado.', status: :see_other
      else
        redirect_to aluno_course_path(@course), alert: 'Este pedido não pode ser reembolsado.', status: :see_other
      end
      return
    end
    
    refund_amount = purchase_transaction.amount
    
    ActiveRecord::Base.transaction do
      # Create refund transaction (not linked to enrollment since it'll be deleted)
      Transaction.create!(
        user: current_user,
        course: @course,
        amount: refund_amount,
        transaction_type: 'refund',
        status: 'completed'
      )
      
      # Add balance back to user
      current_user.add_balance(refund_amount)
      
      # Debit from instructor
      Transaction.create!(
        user: @course.instrutor,
        course: @course,
        amount: refund_amount,
        transaction_type: 'refund',
        status: 'completed'
      )
      # Deduct from instructor balance (use update directly to allow going below original)
      @course.instrutor.update_column(:balance, @course.instrutor.balance - refund_amount)
      
      # Mark purchase transaction as failed
      purchase_transaction.update!(status: 'failed')
      
      # Nullify enrollment_id on related transactions before destroying enrollment
      @enrollment.transactions.update_all(enrollment_id: nil)
      
      # Delete enrollment - removes access to the course
      @enrollment.destroy!
      
      Rails.logger.info "Refund completed for user #{current_user.email}: #{refund_amount} refunded for #{@course.title}"
    end
    
    redirect_to courses_path, notice: "Reembolso de #{helpers.number_to_currency(refund_amount, unit: 'R$ ', separator: ',', delimiter: '.')} realizado com sucesso!", status: :see_other
  rescue ActiveRecord::RecordNotFound
    redirect_to courses_path, notice: 'Reembolso já foi processado. Você não está mais matriculado neste curso.', status: :see_other
  rescue => e
    Rails.logger.error "Refund error: #{e.message}\n#{e.backtrace.first(5).join("\n")}"
    redirect_to courses_path, alert: "Erro ao processar reembolso: #{e.message}", status: :see_other
  end
  
  private
  
  def set_course
    @course = Course.active.friendly.find(params[:course_id])
  rescue ActiveRecord::RecordNotFound => e
    Rails.logger.error "Course not found: #{params[:course_id]}"
    redirect_to courses_path, alert: 'Curso não encontrado.'
  rescue => e
    Rails.logger.error "Error in set_course: #{e.message}"
    redirect_to courses_path, alert: 'Erro ao carregar curso.'
  end
  
  def check_enrollment
    return unless user_signed_in?
    if current_user.enrolled_in?(@course)
      redirect_to @course, alert: 'Você já está matriculado neste curso.'
    end
  rescue => e
    Rails.logger.error "Error in check_enrollment: #{e.message}"
    # Continue even if there's an error checking enrollment
  end
end
