class AddUserIdAndParentIdToComments < ActiveRecord::Migration[8.0]
  def change
    add_reference :comments, :user, null: false, foreign_key: true
    add_column :comments, :parent_id, :integer
  end
end
