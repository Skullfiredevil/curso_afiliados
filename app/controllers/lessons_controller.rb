class LessonsController < ApplicationController
  before_action :set_lesson
  
  def show
    # Allow access to preview lessons without login
    unless @lesson.preview?
      # For non-preview lessons, you might want to add authentication check later
      redirect_to courses_path, alert: 'Aula não disponível para visualização pública'
    end
  end
  
  private
  
  def set_lesson
    @course = Course.active.find_by!(slug: params[:course_id])
    @lesson = @course.lessons.friendly.find(params[:id])
  end
end
