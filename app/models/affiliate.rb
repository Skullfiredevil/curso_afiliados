class Affiliate < ApplicationRecord
  belongs_to :user
  has_many :affiliate_clicks, dependent: :destroy
  has_many :affiliate_sales, dependent: :destroy
  has_many :withdrawals, dependent: :destroy
  
  validates :user, presence: true
  validates :commission_rate, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 1 }
  validates :balance, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  scope :active, -> { where(active: true) }
  
  def generate_unique_code
    loop do
      code = SecureRandom.hex(8)
      break code unless self.exists?(code: code)
    end
  end
  
  def total_earnings
    affiliate_sales.sum(:commission)
  end
  
  def total_clicks
    affiliate_clicks.count
  end
  
  def conversion_rate
    return 0 if total_clicks.zero?
    (affiliate_sales.count.to_f / total_clicks * 100).round(2)
  end
  
  def available_balance
    (balance.to_f - pending_withdrawals.sum(:amount)).clamp(0, Float::INFINITY)
  end
  
  def pending_withdrawals
    withdrawals.pending
  end
  
  def can_withdraw?(amount)
    available_balance >= amount
  end
end
