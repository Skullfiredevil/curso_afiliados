class Affiliate::SalesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_affiliate_role!
  before_action :set_affiliate
  
  def create
    @enrollment = Enrollment.find(params[:enrollment_id])
    @course = @enrollment.course
    
    # Verify this enrollment came from affiliate link
    affiliate_code = params[:aff] || session[:affiliate_code]
    return redirect_to affiliate_dashboard_path, alert: 'Código de afiliado inválido' unless affiliate_code
    
    affiliate = Affiliate.find_by(code: affiliate_code)
    return redirect_to affiliate_dashboard_path, alert: 'Afiliado não encontrado' unless affiliate
    
    # Calculate commission (20% of course price)
    commission_amount = @course.price * 0.20
    
    ActiveRecord::Base.transaction do
      # Create affiliate sale record
      AffiliateSale.create!(
        affiliate: affiliate,
        course: @course,
        enrollment: @enrollment,
        commission: commission_amount
      )
      
      # Update affiliate balance
      affiliate.increment!(:balance, commission_amount)
      
      # Store affiliate code in session for tracking
      session[:affiliate_code] = affiliate_code
    end
    
    redirect_to affiliate_dashboard_path, notice: 'Venda registrada com sucesso!'
  end
  
  private
  
  def require_affiliate_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:afiliado)
  end
  
  def set_affiliate
    @affiliate = current_user.affiliate
    redirect_to affiliate_dashboard_path, alert: 'Você precisa se cadastrar como afiliado primeiro' unless @affiliate
  end
end
