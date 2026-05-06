class AddUniqueIndexToEventsExternalId < ActiveRecord::Migration[7.2]
  def change
    add_index :events, :external_id, unique: true
  end
end
