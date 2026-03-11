class Review < ApplicationRecord
  belongs_to :user
  belongs_to :course
  has_many :lesson_comments, dependent: :destroy
  
  validates :user, presence: true
  validates :course, presence: true
  validates :rating, presence: true, numericality: { greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :comment, presence: true, length: { minimum: 10, maximum: 500 }
  
  scope :recent, -> { order(created_at: :desc) }
  scope :by_rating, ->(rating) { where(rating: rating) }
  
  def self.ransackable_attributes(auth_object = nil)
    %w[id user_id course_id rating comment created_at updated_at]
  end
  
  def self.ransackable_associations(auth_object = nil)
    %w[user course]
  end
end
