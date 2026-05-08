class CreateActivities < ActiveRecord::Migration[8.0]
  def change
    create_table :activities do |t|
      t.references :plot, null: false, foreign_key: true
      t.string :activity_type
      t.datetime :occurred_at
      t.text :description
      t.decimal :cost
      t.decimal :quantity
      t.string :unit

      t.timestamps
    end
  end
end
