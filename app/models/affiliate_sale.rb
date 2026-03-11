class AffiliateSale < ApplicationRecord
  belongs_to :affiliate
  belongs_to :course
  belongs_to :enrollment
  
  validates :affiliate, presence: true
  validates :course, presence: true
  validates :enrollment, presence: true
  validates :commission, presence: true, numericality: { greater_than: 0 }
  
  scope :recent, -> { order(created_at: :desc) }
  scope :today, -> { where(created_at: Date.current.all_day) }
  
  def self.ransackable_attributes(auth_object = nil)
    %w[id affiliate_id course_id enrollment_id commission created_at]
  end
  
  def self.ransackable_associations(auth_object = nil)
    %w[affiliate course enrollment]
  end
end
