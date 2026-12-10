class CreateSpecies < ActiveRecord::Migration[8.1]
  def change
    create_table :species do |t|
      t.string :name
      t.integer :classification
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
