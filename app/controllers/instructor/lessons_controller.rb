class Instructor::LessonsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_instructor_role!
  before_action :set_course
  before_action :set_course_module
  before_action :set_lesson, only: [:show, :edit, :update, :destroy]
  
  def index
    @lessons = @course_module.lessons.ordered
  end
  
  def show
  end
  
  def new
    @lesson = @course_module.lessons.build
  end
  
  def create
    @lesson = @course_module.lessons.build(lesson_params)
    
    if @lesson.save
      redirect_to instructor_course_course_module_lesson_path(@course, @course_module, @lesson), notice: 'Aula criada com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @lesson.update(lesson_params)
      redirect_to instructor_course_course_module_lesson_path(@course, @course_module, @lesson), notice: 'Aula atualizada com sucesso!'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @lesson.destroy
    redirect_to instructor_course_course_module_lessons_path(@course, @course_module), notice: 'Aula removida com sucesso!'
  end
  
  private
  
  def set_course
    @course = current_user.courses_as_instructor.find_by!(slug: params[:course_id])
  end
  
  def set_course_module
    @course_module = @course.course_modules.find(params[:course_module_id])
  end
  
  def set_lesson
    @lesson = @course_module.lessons.friendly.find(params[:id])
  end
  
  def lesson_params
    params.require(:lesson).permit(:title, :position, :is_preview, :attachment)
  end
  
  def require_instructor_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:instrutor)
  end
end
