class Aluno::LessonsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course_and_lesson
  before_action :check_access
  
  def show
    @lesson.ensure_attachment!
    @lesson_progress = current_user.lesson_progress_for(@lesson)
    
    # Get purchase transaction for refund info
    purchase_transaction = @enrollment.transactions.completed.find_by(transaction_type: 'purchase')
    @can_refund = purchase_transaction&.refundable? || false
    @refund_info = purchase_transaction ? {
      window_expired: purchase_transaction.refund_window_expired?,
      time_remaining: purchase_transaction.refund_window_remaining
    } : {}
    
    # Calculate progress data for sidebar
    @completed_lessons_count = current_user.lesson_progresses
      .where(completed: true)
      .joins(lesson: :course_module)
      .where(course_modules: { course_id: @course.id })
      .count
    @course_progress_percentage = (@completed_lessons_count.to_f / @course.lessons.count * 100).round(1)
    
    # Get next lessons (up to 5)
    @next_lessons = @course.lessons.where('lessons.position > ?', @lesson.position).ordered.limit(5)
  end
  
  def complete
    @lesson_progress = current_user.lesson_progress_for(@lesson)
    
    if @lesson_progress
      @lesson_progress.mark_completed!
      redirect_to aluno_course_lesson_path(@course, @lesson), notice: 'Aula marcada como concluída!'
    else
      redirect_to aluno_course_lesson_path(@course, @lesson), alert: 'Não foi possível marcar aula como concluída.'
    end
  end
  
  private
  
  def set_course_and_lesson
    @course = Course.active.includes(:lessons, :course_modules, :instrutor).find_by!(slug: params[:course_id])
    @lesson = @course.lessons.includes(:course_module).friendly.find(params[:id])
    @enrollment = current_user.enrollments.find_by!(course: @course)
  end
  
  def check_access
    # Allow access if lesson is preview OR user is enrolled
    unless @lesson.preview? || current_user.enrolled_in?(@course)
      redirect_to courses_path, alert: 'Acesso não autorizado. Você precisa estar matriculado para acessar esta aula.'
    end
  end
end
