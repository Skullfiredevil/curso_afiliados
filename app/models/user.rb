class User < ApplicationRecord
  rolify :role_cname => "Role"
  
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :name, presence: true
  validates :balance, numericality: { greater_than_or_equal_to: 0 }

  def after_initialize
    self.balance ||= 50.00 if new_record?
  end

  def display_balance
    "R$ #{balance&.round(2)}"
  end

  def role_list
    roles.map(&:name).join(', ')
  end
  
  has_many :courses_as_instructor, class_name: 'Course', foreign_key: 'instrutor_id', dependent: :destroy
  has_many :enrollments, dependent: :destroy
  has_many :enrolled_courses, through: :enrollments, source: :course
  has_many :transactions, dependent: :destroy
  has_many :lesson_progresses, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :lesson_comments, dependent: :destroy
  has_one :affiliate, dependent: :destroy
  
  def enrolled_in?(course)
    enrollments.where(course: course).exists?
  end
  
  def can_afford?(amount)
    balance >= amount
  end
  
  def deduct_balance(amount)
    update!(balance: balance - amount) if can_afford?(amount)
  end
  
  def add_balance(amount)
    update!(balance: balance + amount)
  end
  
  def total_earned
    transactions.where(transaction_type: 'instructor_credit', status: 'completed').sum(:amount)
  end
  
  def lesson_progress_for(lesson)
    lesson_progresses.find_by(lesson: lesson)
  end
  
  def completed_lessons_count(course)
    lesson_progresses.joins(lesson: :course_module)
                     .where(lessons: { course_modules: { course: course } })
                     .completed.count
  end
  
  def course_progress_percentage(course)
    total_lessons = course.total_lessons
    return 0 if total_lessons.zero?
    
    completed_lessons = completed_lessons_count(course)
    (completed_lessons.to_f / total_lessons * 100).round(1)
  end
end
