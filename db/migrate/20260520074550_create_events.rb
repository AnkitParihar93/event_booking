class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title
      t.text :description
      t.string :location
      t.datetime :starts_at
      t.datetime :ends_at
      t.integer :total_seats
      t.integer :available_seats
      t.decimal :price
      t.string :status

      t.timestamps
    end
  end
end
