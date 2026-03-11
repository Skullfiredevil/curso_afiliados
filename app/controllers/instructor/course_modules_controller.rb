class Instructor::CourseModulesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_instructor_role!
  before_action :set_course
  before_action :set_course_module, only: [:show, :edit, :update, :destroy]
  
  def index
    @course_modules = @course.course_modules.ordered
  end
  
  def show
    @lessons = @course_module.lessons.ordered
  end
  
  def new
    @course_module = @course.course_modules.build
  end
  
  def create
    @course_module = @course.course_modules.build(course_module_params)
    
    if @course_module.save
      redirect_to instructor_course_course_module_path(@course, @course_module), notice: 'Módulo criado com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @course_module.update(course_module_params)
      redirect_to instructor_course_course_module_path(@course, @course_module), notice: 'Módulo atualizado com sucesso!'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @course_module.destroy
    redirect_to instructor_course_course_modules_path(@course), notice: 'Módulo removido com sucesso!'
  end
  
  private
  
  def set_course
    @course = current_user.courses_as_instructor.find_by!(slug: params[:course_id])
  end
  
  def set_course_module
    @course_module = @course.course_modules.find(params[:id])
  end
  
  def course_module_params
    params.require(:course_module).permit(:title, :position)
  end
  
  def require_instructor_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:instrutor)
  end
end
