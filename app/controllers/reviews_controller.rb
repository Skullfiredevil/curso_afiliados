class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course
  
  def create
    @review = current_user.reviews.build(review_params)
    @review.lesson = @lesson
    
    if @review.save
      redirect_to @lesson, notice: 'Avaliação enviada com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_course
    @lesson = Lesson.find(params[:lesson_id])
    @course = @lesson.course
  end
  
  def review_params
    params.require(:review).permit(:rating, :comment, :lesson_id)
  end
end
