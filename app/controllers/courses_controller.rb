class CoursesController < ApplicationController
  before_action :set_categories
  
  def index
    @courses = Course.active.includes(:cover_image_attachment, :category, :instrutor, :course_modules)
    
    # Apply filters
    @courses = @courses.search(params[:q]) if params[:q].present?
    @courses = @courses.by_category(params[:category_id]) if params[:category_id].present?
    @courses = @courses.by_price_range(params[:min_price], params[:max_price]) if params[:min_price].present? || params[:max_price].present?
    
    # Sorting
    case params[:sort]
    when 'newest'
      @courses = @courses.order(created_at: :desc)
    when 'price_low'
      @courses = @courses.order(price: :asc)
    when 'price_high'
      @courses = @courses.order(price: :desc)
    when 'rating'
      @courses = @courses.left_joins(:reviews).group('courses.id').order('AVG(reviews.rating) DESC')
    when 'popular'
      @courses = @courses.left_joins(:enrollments).group('courses.id').order('COUNT(enrollments.id) DESC')
    else
      @courses = @courses.order(created_at: :desc)
    end
    
    @categories = Category.all
    
    respond_to do |format|
      format.html
      format.turbo_stream if request.headers["Turbo-Frame"].present?
    end
  end
  
  def show
    @course = Course.active.includes(:cover_image_attachment, :category, :instrutor, :course_modules => :lessons).friendly.find(params[:id])
    @modules = @course.course_modules.includes(:lessons).ordered
    
    # If user is enrolled, redirect to student area (with full page visit to avoid Turbo frame issues)
    if user_signed_in? && current_user.enrolled_in?(@course)
      redirect_to aluno_course_path(@course), notice: "Você já está matriculado neste curso. Redirecionando para a área do aluno.", status: :see_other
    end
  end
  
  private
  
  def set_categories
    @categories = Category.all
  end
end
