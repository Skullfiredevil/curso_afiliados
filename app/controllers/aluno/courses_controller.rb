class Aluno::CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :check_enrollment
  
  def index
    @courses = current_user.enrolled_courses.includes(:cover_image_attachment, :category, :instrutor, :course_modules => :lessons)
  end
  
  def show
    @course = current_user.enrolled_courses.includes(:cover_image_attachment, :category, :instrutor, :course_modules => :lessons).find_by(slug: params[:id])
    
    unless @course
      redirect_to courses_path, alert: 'Você não está matriculado neste curso.'
      return
    end
    
    @modules = @course.course_modules.includes(:lessons).ordered
    @progress = current_user.course_progress_percentage(@course)
    
    # Get enrollment and purchase transaction for refund info
    @enrollment = current_user.enrollments.find_by(course: @course)
    
    if @enrollment
      @purchase_transaction = @enrollment.transactions.completed.find_by(transaction_type: 'purchase')
    end
    
    if @purchase_transaction
      @can_refund = @purchase_transaction.refundable?
      @refund_info = {
        time_remaining: @purchase_transaction.refund_window_remaining,
        window_expired: @purchase_transaction.refund_window_expired?
      }
    else
      @can_refund = false
      @refund_info = { time_remaining: 0, window_expired: true }
    end
  end
  
  private
  
  def check_enrollment
    unless current_user.has_role?(:aluno) || current_user.enrolled_courses.any?
      redirect_to courses_path, alert: 'Acesso não autorizado. Você precisa estar matriculado em um curso.'
    end
  end
end
