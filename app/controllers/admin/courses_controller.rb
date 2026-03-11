class Admin::CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin_role!
  before_action :set_course, only: [:show, :edit, :update, :destroy]
  
  def index
    @courses = Course.includes(:category, :instrutor).order(created_at: :desc)

    if params[:q].present?
      query = "%#{params[:q]}%"
      @courses = @courses.where("courses.title ILIKE :q OR courses.description ILIKE :q", q: query)
    end

    @paginated_courses = @courses.respond_to?(:page) ? @courses.page(params[:page]).per(20) : @courses
  end
  
  def show
    @course_enrollments = @course.enrollments.includes(:user).order(created_at: :desc).limit(10)
    @course_revenue = @course.total_revenue
    @course_reviews = @course.reviews.includes(:user).order(created_at: :desc).limit(10)
  end
  
  def edit
    @categories = Category.all
    @instructors = User.joins(:roles).where(roles: { name: 'instrutor' })
  end
  
  def update
    @categories = Category.all
    @instructors = User.joins(:roles).where(roles: { name: 'instrutor' })
    
    if @course.update(course_params)
      redirect_to admin_course_path(@course), notice: 'Curso atualizado com sucesso!'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @course.destroy
    redirect_to admin_courses_path, notice: 'Curso removido com sucesso!'
  end
  
  private
  
  def require_admin_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:admin)
  end
  
  def set_course
    @course = Course.friendly.find(params[:id])
  end
  
  def course_params
    params.require(:course).permit(:title, :description, :price, :category_id, :instrutor_id, :archived)
  end
end
