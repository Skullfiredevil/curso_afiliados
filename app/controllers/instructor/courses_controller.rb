class Instructor::CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_instructor_role!
  before_action :set_course, only: [:show, :edit, :update, :destroy]
  
  def index
    @courses = current_user.courses_as_instructor.includes(:cover_image_attachment, :category)
  end
  
  def show
  end
  
  def new
    @course = Course.new
    @categories = Category.all
  end
  
  def create
    @course = Course.new(course_params)
    @course.instrutor = current_user
    
    if @course.save
      redirect_to instructor_course_path(@course), notice: 'Curso criado com sucesso!'
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
    @categories = Category.all
  end
  
  def update
    if @course.update(course_params)
      redirect_to instructor_course_path(@course), notice: 'Curso atualizado com sucesso!'
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @course.archive!
    redirect_to instructor_courses_path, notice: 'Curso arquivado com sucesso!'
  end
  
  private
  
  def set_course
    @course = current_user.courses_as_instructor.find_by!(slug: params[:id])
  end
  
  def course_params
    params.require(:course).permit(:title, :description, :price, :cover_image, :category_id)
  end
  
  def require_instructor_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:instrutor)
  end
end
