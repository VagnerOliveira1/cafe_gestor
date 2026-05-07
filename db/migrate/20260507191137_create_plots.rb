class CreatePlots < ActiveRecord::Migration[8.0]
  def change
    create_table :plots do |t|
      t.references :farm, null: false, foreign_key: true
      t.string :name
      t.string :coffee_type
      t.string :variety
      t.decimal :area
      t.decimal :spacing_between_rows
      t.decimal :spacing_between_plants
      t.integer :plant_quantity

      t.timestamps
    end
  end
end
