class AddEnrollmentToTransactions < ActiveRecord::Migration[8.1]
  def change
    add_reference :transactions, :enrollment, foreign_key: true
  end
end
