class CreateIncidents < ActiveRecord::Migration[8.1]
  def change
    create_table :incidents do |t|
      t.string :title
      t.string :place
      t.integer :date
      t.text :content

      t.timestamps
    end
  end
end
