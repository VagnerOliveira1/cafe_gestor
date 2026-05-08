class AddCoffeeFieldsToHarvests < ActiveRecord::Migration[8.0]
  def change
    add_column :harvests,
               :raw_bags,
               :decimal,
               precision: 10,
               scale: 2

    add_column :harvests,
               :processed_bags,
               :decimal,
               precision: 10,
               scale: 2

    add_column :harvests,
               :yield_ratio,
               :decimal,
               precision: 10,
               scale: 2

    add_column :harvests,
               :harvest_price_per_bag,
               :decimal,
               precision: 10,
               scale: 2

    add_column :harvests,
               :harvest_total_cost,
               :decimal,
               precision: 10,
               scale: 2
  end
end
