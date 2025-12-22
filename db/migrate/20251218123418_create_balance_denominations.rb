class CreateBalanceDenominations < ActiveRecord::Migration[8.1]
  def change
    create_table :balance_denominations do |t|
      t.references :bill, null: false, foreign_key: true
      t.integer :value
      t.integer :count

      t.timestamps
    end
  end
end
