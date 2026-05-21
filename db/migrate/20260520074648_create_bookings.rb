class CreateBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :bookings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true
      t.string :status
      t.integer :tickets_count
      t.decimal :total_price
      t.string :booking_reference

      t.timestamps
    end
  end
end
