class AddCoordinatesToEvents < ActiveRecord::Migration[8.0]
  def change
    add_column :events, :latitude, :float
    add_column :events, :longitude, :float
    add_column :events, :city, :string
    add_column :events, :state, :string
    add_column :events, :country, :string
  end
end
