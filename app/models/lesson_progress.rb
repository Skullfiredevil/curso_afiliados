class LessonProgress < ApplicationRecord
  belongs_to :user
  belongs_to :lesson
  
  validates :user, presence: true
  validates :lesson, presence: true
  validates_uniqueness_of :user_id, scope: :lesson_id, message: 'já possui progresso nesta aula'
  
  scope :completed, -> { where(completed: true) }
  
  def mark_completed!
    update!(completed: true, completed_at: Time.current)
  end
  
  def completion_percentage
    completed? ? 100 : 0
  end
end
