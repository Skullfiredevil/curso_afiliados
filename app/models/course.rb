class Course < ApplicationRecord
  THUMBNAIL_URLS = {
    'Ruby on Rails do Zero ao Avançado' => 'https://images.pexels.com/photos/1181671/pexels-photo-1181671.jpeg?auto=compress&cs=tinysrgb&w=800',
    'Marketing de Conteúdo para Redes Sociais' => 'https://images.pexels.com/photos/1181675/pexels-photo-1181675.jpeg?auto=compress&cs=tinysrgb&w=800',
    'Design UI/UX com Figma' => 'https://images.pexels.com/photos/196645/pexels-photo-196645.jpeg?auto=compress&cs=tinysrgb&w=800',
    'Investimentos para Iniciantes' => 'https://images.pexels.com/photos/4968633/pexels-photo-4968633.jpeg?auto=compress&cs=tinysrgb&w=800'
  }.freeze
  CATEGORY_THUMBNAILS = {
    'Programação' => 'https://images.unsplash.com/photo-1518773553398-650c184e0bb3?q=80&w=1600&auto=format&fit=crop',
    'Marketing Digital' => 'https://images.unsplash.com/photo-1557800636-894a64c1696f?q=80&w=1600&auto=format&fit=crop',
    'Design Gráfico' => 'https://images.unsplash.com/photo-1496317899792-9d7dbcd928a1?q=80&w=1600&auto=format&fit=crop',
    'Finanças Pessoais' => 'https://images.unsplash.com/photo-1454165205744-3b78555e5572?q=80&w=1600&auto=format&fit=crop',
    'Desenvolvimento Pessoal' => 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1600&auto=format&fit=crop'
  }.freeze

  belongs_to :instrutor, class_name: 'User'
  belongs_to :category, optional: true
  
  has_one_attached :cover_image
  has_many :course_modules, -> { order(:position) }, dependent: :destroy
  has_many :lessons, through: :course_modules
  has_many :enrollments, dependent: :destroy
  has_many :reviews, dependent: :destroy
  
  extend FriendlyId
  friendly_id :title, use: :slugged
  
  validates :title, presence: true, length: { minimum: 3 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :instrutor, presence: true
  validates :category, presence: true
  
  scope :active, -> { where(archived: false) }
  scope :by_instructor, ->(instructor) { where(instrutor: instructor) }
  scope :by_category, ->(category) { where(category: category) }
  scope :by_price_range, ->(min, max) { where(price: min..max) }
  scope :search, ->(query) { where("title ILIKE ? OR description ILIKE ?", "%#{query}%", "%#{query}%") }
  
  def thumbnail_url
    THUMBNAIL_URLS[title] || CATEGORY_THUMBNAILS[category&.name] || 'https://images.pexels.com/photos/1181671/pexels-photo-1181671.jpeg?auto=compress&cs=tinysrgb&w=800'
  end
  
  def display_price
    "R$ #{price.round(2)}"
  end
  
  def should_generate_new_friendly_id?
    title_changed?
  end
  
  def archive!
    update!(archived: true)
  end
  
  def average_rating
    # Placeholder for future rating system
    4.5
  end
  
  def total_modules
    course_modules.count
  end
  
  def total_lessons
    lessons.count
  end
  
  def preview_lessons
    lessons.preview
  end
  
  def enrolled_users
    enrollments.includes(:user).map(&:user)
  end
  
  def total_enrollments
    enrollments.count
  end
  
  def reviews
    Review.joins(:user).where(course: self).recent.limit(10)
  end
  
  def average_rating
    reviews.average(:rating)&.round(2) || 0.0
  end
  
  def total_revenue
    enrollments.joins(:transactions).where(transactions: { status: 'completed' }).sum('transactions.amount')
  end
end
