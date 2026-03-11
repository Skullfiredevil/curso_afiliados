class AddCouponToEnrollments < ActiveRecord::Migration[7.2]
  def change
    add_reference :enrollments, :coupon, null: true, foreign_key: true
  end
end
