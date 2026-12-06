class UsersNameColumnRejig < ActiveRecord::Migration[8.1]
  def change
    safety_assured do
      reversible do |dir|
        dir.up { execute "UPDATE users SET last_name = CONCAT('Unknown (', email, ')') WHERE last_name IS NULL" }
      end

      change_table :users do |t|
        t.rename :last_name, :name
        t.rename :first_name, :short_name
        t.change_null :name, false
      end

      reversible do |dir|
        dir.up { execute "UPDATE users SET name = CONCAT(short_name, ' ', name) WHERE short_name IS NOT NULL AND short_name != ''" }
      end
    end
  end
end
