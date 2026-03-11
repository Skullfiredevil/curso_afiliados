class EnrollmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course
  
  def create
    if current_user.enrolled_in?(@course)
      redirect_to @course, alert: 'Você já está matriculado neste curso.'
      return
    end
    
    enrollment = current_user.enrollments.build(course: @course)
    
    if enrollment.save
      redirect_to @course, notice: 'Matrícula realizada com sucesso! Bons estudos!'
    else
      redirect_to @course, alert: 'Não foi possível realizar a matrícula. Tente novamente.'
    end
  end
  
  private
  
  def set_course
    @course = Course.active.find_by!(slug: params[:course_id])
  end
end
