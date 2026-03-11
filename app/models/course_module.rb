class CourseModule < ApplicationRecord
  belongs_to :course
  has_many :lessons, dependent: :destroy
  
  validates :title, presence: true
  validates :position, presence: true, numericality: { greater_than: 0 }
  validates :course, presence: true
  
  scope :ordered, -> { order(:position) }
  
  def total_lessons
    lessons.count
  end
  
  def preview_lessons
    lessons.where(is_preview: true)
  end
end
