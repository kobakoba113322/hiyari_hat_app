class ChangeDateTypeInIncidents < ActiveRecord::Migration[8.1]
  def change
    change_column :incidents, :date, :date
  end
end
