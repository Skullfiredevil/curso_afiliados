class LessonCommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_lesson
  
  def create
    @comment = current_user.lesson_comments.build(comment_params)
    @comment.lesson = @lesson
    
    if @comment.save
      redirect_to @lesson, notice: 'Comentário adicionado com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_lesson
    @lesson = Lesson.find(params[:lesson_id])
  end
  
  def comment_params
    params.require(:lesson_comment).permit(:comment, :lesson_id, :review_id)
  end
end
