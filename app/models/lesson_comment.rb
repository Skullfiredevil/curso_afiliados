class LessonComment < ApplicationRecord
  belongs_to :user
  belongs_to :lesson
  belongs_to :review, optional: true
  
  validates :user, presence: true
  validates :lesson, presence: true
  validates :comment, presence: true, length: { minimum: 10, maximum: 500 }
  validates :review, presence: true, unless: -> { comment.present? }
  
  scope :recent, -> { order(created_at: :desc) }
  
  def self.ransackable_attributes(auth_object = nil)
    %w[id user_id lesson_id review_id comment created_at updated_at]
  end
  
  def self.ransackable_associations(auth_object = nil)
    %w[user lesson review]
  end
end
