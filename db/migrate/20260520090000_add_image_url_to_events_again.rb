class AddImageUrlToEventsAgain < ActiveRecord::Migration[8.0]
  def change
    add_column :events, :image_url, :string
  end
end
