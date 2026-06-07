class AddUniqueIndexToCollaboratorsName < ActiveRecord::Migration[8.0]
  def change
    add_index :collaborators, [:user_id, :name], unique: true
  end
end
