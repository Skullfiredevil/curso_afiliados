class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin_role!
  
  def index
    # User Statistics
    @total_users = User.count
    @total_students = User.joins(:roles).where(roles: { name: 'aluno' }).count
    @total_instructors = User.joins(:roles).where(roles: { name: 'instrutor' }).count
    @total_affiliates = User.joins(:roles).where(roles: { name: 'afiliado' }).count
    @total_admins = User.joins(:roles).where(roles: { name: 'admin' }).count
    
    # Course Statistics
    @total_courses = Course.count
    @total_enrollments = Enrollment.count
    @total_revenue = Transaction.where(status: 'completed').sum(:amount)
    @average_course_price = Course.average(:price)&.round(2) || 0
    
    # Recent Activity
    @recent_users = User.order(created_at: :desc).limit(10)
    @recent_enrollments = Enrollment.includes(:user, :course).order(created_at: :desc).limit(10)
    @recent_transactions = Transaction.includes(:user, :course).order(created_at: :desc).limit(10)
    @recent_withdrawals = Withdrawal.includes(:affiliate).order(created_at: :desc).limit(10)
    
    # System Health
    @pending_withdrawals = Withdrawal.pending.count
    @active_coupons = Coupon.active.count
    @total_reviews = Review.count
    @average_rating = Review.average(:rating)&.round(2) || 0
  end
  
  private
  
  def require_admin_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:admin)
  end
end
