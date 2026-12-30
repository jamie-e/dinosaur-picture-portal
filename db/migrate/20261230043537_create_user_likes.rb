class CreateUserLikes < ActiveRecord::Migration[8.1]
  def change
    create_table :user_likes do |t|
      t.belongs_to :user, foreign_key: true
      t.belongs_to :picture, foreign_key: true

      t.index [:user_id, :picture_id], unique: true
      t.timestamps
    end
  end
end
