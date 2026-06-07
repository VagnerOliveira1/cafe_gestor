class AddDefaultActiveToCollaborators < ActiveRecord::Migration[8.0]
  def change
    change_column_default :collaborators, :active, from: nil, to: true
  end
end
