class CreateHarvests < ActiveRecord::Migration[8.0]
  def change
    create_table :harvests do |t|
      t.references :plot, null: false, foreign_key: true
      t.date :harvested_on
      t.integer :crop_year
      t.decimal :bags
      t.decimal :productivity_per_hectare
      t.text :notes

      t.timestamps
    end
  end
end
