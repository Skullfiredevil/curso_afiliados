class Affiliate::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :require_affiliate_role!
  
  def index
    @affiliate = current_user.affiliate || create_affiliate_for_user
    @affiliate_clicks = @affiliate.affiliate_clicks.includes(:course).recent.limit(50)
    @affiliate_sales = @affiliate.affiliate_sales.includes(:course, :enrollment).recent.limit(50)
    @courses = Course.active.includes(:instrutor)
    @total_earnings = @affiliate.total_earnings
    @total_clicks = @affiliate.total_clicks
    @conversion_rate = @affiliate.conversion_rate
    @commission_balance = @affiliate.balance
  end
  
  def create
    @affiliate = current_user.affiliate || create_affiliate_for_user
    
    if @affiliate.save
      redirect_to affiliate_dashboard_path, notice: 'Conta de afiliado criada com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def require_affiliate_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:afiliado)
  end
  
  def create_affiliate_for_user
    Affiliate.create!(
      user: current_user,
      commission_rate: 0.20, # 20% commission
      balance: 0.0
    )
  end
end
