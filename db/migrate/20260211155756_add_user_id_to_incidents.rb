class AddUserIdToIncidents < ActiveRecord::Migration[8.1]
  def change
    add_reference :incidents, :user, foreign_key: true
  end
end
