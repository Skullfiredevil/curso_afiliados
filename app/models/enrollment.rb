class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course
  belongs_to :coupon, optional: true
  has_many :transactions, dependent: :destroy
  
  validates :user, presence: true
  validates :course, presence: true
  validates_uniqueness_of :user_id, scope: :course_id, message: 'já está matriculado neste curso'
  
  scope :active, -> { joins(:course).where(courses: { archived: false }) }
  
  def self.ransackable_attributes(auth_object = nil)
    %w[id user_id course_id created_at updated_at coupon_id]
  end
  
  def self.ransackable_associations(auth_object = nil)
    %w[user course coupon]
  end
  
  def paid_amount
    return 0 unless transactions.completed.any?
    transactions.completed.sum(:amount)
  end
  
  def final_price
    return course.price unless coupon
    coupon.final_price(course.price)
  end
  
  def discount_amount
    return 0 unless coupon
    course.price - final_price
  end
end
