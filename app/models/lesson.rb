class Lesson < ApplicationRecord
  belongs_to :course_module
  has_one_attached :attachment
  
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  validates :title, presence: true
  validates :position, presence: true, numericality: { greater_than: 0 }
  validates :course_module, presence: true
  validate :attachment_must_be_txt
  
  scope :ordered, -> { order(:position) }
  scope :preview, -> { where(is_preview: true) }
  
  def course
    course_module.course
  end
  
  def preview?
    is_preview?
  end
  
  def content_text
    if attachment.attached?
      attachment.download.force_encoding('UTF-8')
    else
      "Contúdo não disponível"
    end
  end
  
  private
  
  def attachment_must_be_txt
    return unless attachment.attached?
    
    unless attachment.content_type == 'text/plain'
      errors.add(:attachment, 'deve ser um arquivo .txt')
    end
  end
  
  def reviews
    Review.joins(:user).where(lesson: self).recent.limit(10)
  end
  
  def lesson_comments
    LessonComment.joins(:user).where(lesson: self).recent.limit(10)
  end
end
