class CreateReports < ActiveRecord::Migration[8.1]
  def change
    create_table :reports do |t|
      t.string :location
      t.string :incident_type
      t.text :description

      t.timestamps
    end
  end
end
