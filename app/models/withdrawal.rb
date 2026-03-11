class Withdrawal < ApplicationRecord
  belongs_to :affiliate
  belongs_to :processed_by, class_name: 'User', optional: true
  
  validates :affiliate, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :status, presence: true, inclusion: { in: %w[pending approved rejected processed] }
  
  scope :pending, -> { where(status: 'pending') }
  scope :approved, -> { where(status: 'approved') }
  scope :rejected, -> { where(status: 'rejected') }
  scope :processed, -> { where.not(status: 'pending') }
  scope :recent, -> { order(created_at: :desc) }
  
  def self.ransackable_attributes(auth_object = nil)
    %w[id affiliate_id amount status notes created_at processed_at]
  end
  
  def self.ransackable_associations(auth_object = nil)
    %w[affiliate processed_by]
  end
  
  def pending?
    status == 'pending'
  end
  
  def approved?
    status == 'approved'
  end
  
  def rejected?
    status == 'rejected'
  end
  
  def processed?
    status == 'processed'
  end
  
  def process!(user, new_status, notes = nil)
    update!(
      status: new_status,
      processed_by: user,
      processed_at: Time.current,
      notes: notes
    )
  end
end
