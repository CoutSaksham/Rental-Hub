class ChangeRoleColumnInUsers < ActiveRecord::Migration[8.1]
  def up
    change_column_default :users, :role, from: "user", to: nil

    change_column :users, :role, :integer, using: <<~SQL
      CASE role
        WHEN 'user' THEN 0
        WHEN 'admin' THEN 1
        ELSE 0
      END
    SQL

    change_column_default :users, :role, 0
  end

  def down
    change_column_default :users, :role, from: 0, to: nil

    change_column :users, :role, :string, using: <<~SQL
      CASE role
        WHEN 0 THEN 'user'
        WHEN 1 THEN 'admin'
        ELSE 'user'
      END
    SQL

    change_column_default :users, :role, 'user'
  end
end