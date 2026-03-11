class HomeController < ApplicationController
  def index
    @featured_courses = Course.includes(:category, :instrutor).where(archived: false).limit(6)
    @recent_reviews = Review.includes(:user, :course).order(created_at: :desc).limit(4)
    
    # Stats for the landing page
    @total_courses = Course.where(archived: false).count
    @total_enrollments = Enrollment.count
    @total_reviews = Review.count
    @featured_instructors = User.joins(:courses_as_instructor).where(courses: { archived: false }).distinct.count
  end
end
