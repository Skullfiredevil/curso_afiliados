class Lesson < ApplicationRecord
  require 'stringio'
  require Rails.root.join('lib/lesson_content_generator')

  belongs_to :course_module
  has_one_attached :attachment
  
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  validates :title, presence: true
  validates :position, presence: true, numericality: { greater_than: 0 }
  validates :course_module, presence: true
  validate :attachment_must_be_txt
  
  scope :ordered, -> { order('lessons.position ASC') }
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

  # Ensure a lesson has an attached text content; helpful for environments seeded without files
  def ensure_attachment!
    return if attachment.attached?

    course_idx = Course.order(:created_at).pluck(:id).index(course.id)
    module_idx = course.course_modules.order(:position).pluck(:id).index(course_module.id)
    lesson_idx = course_module.lessons.order(:position).pluck(:id).index(id)

    generated = begin
      if [course_idx, module_idx, lesson_idx].all?
        LessonContentGenerator.generate_lesson_content(course_idx, module_idx, lesson_idx)
      end
    rescue StandardError
      nil
    end

    content = generated.presence || "Conteúdo ainda não disponível. Em breve adicionaremos o material desta aula."

    attachment.attach(
      io: StringIO.new(content),
      filename: "#{title.parameterize}.txt",
      content_type: 'text/plain'
    )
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
