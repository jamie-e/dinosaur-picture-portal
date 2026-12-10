class CreatePictures < ActiveRecord::Migration[8.1]
  def change
    create_table :pictures do |t|
      t.belongs_to :species, foreign_key: true
      t.belongs_to :user, foreign_key: true
      t.string :title
      t.boolean :public, default: false

      t.timestamps
    end
  end
end
