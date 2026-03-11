class Affiliate::WithdrawalsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_affiliate_role!
  before_action :set_affiliate
  
  def index
    @withdrawals = @affiliate.withdrawals.includes(:processed_by).recent
    @available_balance = @affiliate.available_balance
    @total_earnings = @affiliate.total_earnings
    @pending_withdrawals_sum = @affiliate.pending_withdrawals.sum(:amount)
  end
  
  def new
    @withdrawal = @affiliate.withdrawals.build
  end
  
  def create
    @withdrawal = @affiliate.withdrawals.build(withdrawal_params)
    
    if @affiliate.can_withdraw?(@withdrawal.amount)
      if @withdrawal.save
        redirect_to affiliate_withdrawals_path, notice: 'Solicitação de saque enviada para análise!'
      else
        render :new, status: :unprocessable_entity
      end
    else
      @withdrawal.errors.add(:amount, 'Saldo insuficiente para este saque')
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def require_affiliate_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:afiliado)
  end
  
  def set_affiliate
    @affiliate = current_user.affiliate
    redirect_to affiliate_dashboard_path, alert: 'Você precisa se cadastrar como afiliado primeiro' unless @affiliate
  end
  
  def withdrawal_params
    params.require(:withdrawal).permit(:amount, :notes)
  end
end
