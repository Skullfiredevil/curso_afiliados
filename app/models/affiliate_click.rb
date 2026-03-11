class AffiliateClick < ApplicationRecord
  belongs_to :affiliate
  belongs_to :course
  
  validates :affiliate, presence: true
  validates :course, presence: true
  validates :ip_address, presence: true
  
  scope :recent, -> { order(created_at: :desc) }
  scope :today, -> { where(created_at: Date.current.all_day) }
  
  def self.ransackable_attributes(auth_object = nil)
    %w[id affiliate_id course_id ip_address user_agent created_at]
  end
  
  def self.ransackable_associations(auth_object = nil)
    %w[affiliate course]
  end
end
