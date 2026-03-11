class Transaction < ApplicationRecord
  belongs_to :user
  belongs_to :course
  belongs_to :enrollment, optional: true
  
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :transaction_type, presence: true, inclusion: { in: %w[purchase refund instructor_credit] }
  validates :status, presence: true, inclusion: { in: %w[pending completed failed] }
  validates :user, presence: true
  validates :course, presence: true
  
  scope :completed, -> { where(status: 'completed') }
  scope :pending, -> { where(status: 'pending') }
  scope :refunds, -> { where(transaction_type: 'refund') }
  
  def completed?
    status == 'completed'
  end
  
  def pending?
    status == 'pending'
  end
  
  def refund?
    transaction_type == 'refund'
  end
  
  def instructor_credit?
    transaction_type == 'instructor_credit'
  end
  
  def purchase?
    transaction_type == 'purchase'
  end
  
  def refundable?
    return false unless purchase? && completed?
    created_at > 30.minutes.ago
  end
  
  def refund_window_expired?
    return false unless purchase? && completed?
    created_at <= 30.minutes.ago
  end
  
  def refund_window_remaining
    return 0 unless purchase? && completed?
    
    time_elapsed = Time.current - created_at
    remaining = 30.minutes - time_elapsed
    remaining > 0 ? remaining : 0
  end
end
