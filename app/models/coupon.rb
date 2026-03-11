class Coupon < ApplicationRecord
  has_many :enrollments, dependent: :nullify
  validates :code, presence: true, uniqueness: true
  validates :discount_type, presence: true, inclusion: { in: %w[percentage fixed] }
  validates :discount_value, presence: true, numericality: { greater_than: 0 }
  validates :minimum_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :usage_limit, presence: true, numericality: { greater_than: 0 }
  validates :expires_at, presence: true
  
  before_create :set_defaults
  
  scope :active, -> { where(active: true).where('expires_at > ?', Time.current) }
  
  def expired?
    expires_at < Time.current
  end
  
  def usage_reached?
    (used_count || 0) >= usage_limit
  end
  
  def valid_for_amount?(amount)
    return false if expired? || usage_reached?
    amount >= minimum_amount
  end
  
  def apply_discount(amount)
    case discount_type
    when 'percentage'
      amount * (discount_value / 100.0)
    when 'fixed'
      [discount_value, amount].min
    else
      0
    end
  end
  
  def final_price(original_price)
    discount_amount = apply_discount(original_price)
    [original_price - discount_amount, 0].max
  end
  
  private
  
  def set_defaults
    self.active = true if active.nil?
    self.used_count = 0 if used_count.nil?
  end
end
