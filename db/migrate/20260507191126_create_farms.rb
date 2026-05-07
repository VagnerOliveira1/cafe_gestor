class CreateFarms < ActiveRecord::Migration[8.0]
  def change
    create_table :farms do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :city
      t.string :state
      t.decimal :total_area

      t.timestamps
    end
  end
end
