class Instructor::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :require_instructor_role!
  
  def index
    @courses = current_user.courses_as_instructor.includes(:cover_image_attachment, :category, :enrollments)
    @total_students = current_user.courses_as_instructor.joins(:enrollments).count('DISTINCT enrollments.user_id')
    @total_revenue = current_user.total_earned
    @average_rating = calculate_average_rating
    @recent_enrollments = Enrollment.joins(:course)
                                     .where(courses: { instrutor: current_user })
                                     .includes(:user)
                                     .order(created_at: :desc)
                                     .limit(10)
  end
  
  private
  
  def require_instructor_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:instrutor)
  end
  
  def calculate_average_rating
    courses = current_user.courses_as_instructor
    return 0.0 if courses.empty?
    
    total_rating = courses.joins(:reviews).sum('reviews.rating')
    total_reviews = courses.joins(:reviews).count('reviews.id')
    return 0.0 if total_reviews.zero?
    
    (total_rating.to_f / total_reviews).round(2)
  end
end
