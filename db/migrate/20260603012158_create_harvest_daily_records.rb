class CreateHarvestDailyRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :harvest_daily_records do |t|
      t.references :harvest, null: false, foreign_key: true
      t.references :collaborator, null: false, foreign_key: true
      t.date :worked_on
      t.integer :baskets
      t.integer :liters

      t.timestamps
    end
  end
end
