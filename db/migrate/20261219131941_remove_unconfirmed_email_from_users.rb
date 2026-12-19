class RemoveUnconfirmedEmailFromUsers < ActiveRecord::Migration[8.1]
  def change
    remove_column :users, :unconfirmed_email, :string
  end
end
