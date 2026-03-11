class Admin::WithdrawalsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin_role!
  
  def index
    @withdrawals = Withdrawal.includes(:affiliate, :processed_by).recent
  @pending_count = Withdrawal.pending.count
  @approved_count = Withdrawal.approved.count
    @rejected_count = Withdrawal.rejected.count
  end
  
  def show
    @withdrawal = Withdrawal.includes(:affiliate, :processed_by).find(params[:id])
  end
  
  def approve
    @withdrawal = Withdrawal.find(params[:id])
    affiliate = @withdrawal.affiliate

    if affiliate.balance < @withdrawal.amount
      redirect_to admin_withdrawals_path, alert: 'Saldo insuficiente do afiliado para aprovar este saque.'
      return
    end

    ActiveRecord::Base.transaction do
      # Update withdrawal status
      @withdrawal.process!(current_user, 'approved', params[:notes])
      
      # Update affiliate balance
      affiliate.update!(balance: affiliate.balance - @withdrawal.amount)
    end
    
    redirect_to admin_withdrawals_path, notice: 'Saque aprovado com sucesso!'
  end
  
  def reject
    @withdrawal = Withdrawal.find(params[:id])
    
    @withdrawal.process!(current_user, 'rejected', params[:notes])
    redirect_to admin_withdrawals_path, alert: 'Saque rejeitado.'
  end
  
  def process_withdrawal
    @withdrawal = Withdrawal.find(params[:id])
    
    ActiveRecord::Base.transaction do
      # Update withdrawal status
      @withdrawal.process!(current_user, 'processed', params[:notes])
      
      # Update affiliate balance
      @withdrawal.affiliate.update!(balance: @withdrawal.affiliate.balance - @withdrawal.amount)
    end
    
    redirect_to admin_withdrawal_path(@withdrawal), notice: 'Saque processado com sucesso!'
  end
  
  private
  
  def require_admin_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:admin)
  end
end
