class Instructor::WithdrawalsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_instructor_role!
  
  def index
    @withdrawals = Withdrawal.joins(affiliate: :user)
                                 .where(users: { id: current_user.id })
                                 .includes(:affiliate, :processed_by)
                                 .recent
    @pending_count = @withdrawals.pending.count
    @approved_count = @withdrawals.approved.count
    @rejected_count = @withdrawals.rejected.count
  end
  
  def show
    @withdrawal = Withdrawal.joins(affiliate: :user)
                              .where(users: { id: current_user.id })
                              .includes(:affiliate, :processed_by)
                              .find(params[:id])
  end
  
  def approve
    @withdrawal = Withdrawal.joins(affiliate: :user)
                              .where(users: { id: current_user.id })
                              .find(params[:id])
    
    # Check if user has :admin role or is the affiliate's instructor
    unless current_user.has_role?(:admin) || @withdrawal.affiliate.user.id == current_user.id
      redirect_to instructor_withdrawal_path(@withdrawal), alert: 'Acesso não autorizado'
      return
    end
    
    ActiveRecord::Base.transaction do
      # Update withdrawal status
      @withdrawal.process!(current_user, 'approved', params[:notes])
      
      # Update affiliate balance
      @withdrawal.affiliate.update!(balance: @withdrawal.affiliate.balance - @withdrawal.amount)
    end
    
    redirect_to instructor_withdrawal_path(@withdrawal), notice: 'Saque aprovado com sucesso!'
  end
  
  def reject
    @withdrawal = Withdrawal.joins(affiliate: :user)
                              .where(users: { id: current_user.id })
                              .find(params[:id])
    
    # Check if user has :admin role or is the affiliate's instructor
    unless current_user.has_role?(:admin) || @withdrawal.affiliate.user.id == current_user.id
      redirect_to instructor_withdrawal_path(@withdrawal), alert: 'Acesso não autorizado'
      return
    end
    
    @withdrawal.process!(current_user, 'rejected', params[:notes])
    redirect_to instructor_withdrawal_path(@withdrawal), alert: 'Saque rejeitado.'
  end
  
  private
  
  def require_instructor_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:instrutor)
  end
end
