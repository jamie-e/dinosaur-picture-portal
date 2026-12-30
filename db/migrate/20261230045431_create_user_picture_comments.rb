class CreateUserPictureComments < ActiveRecord::Migration[8.1]
  def change
    create_table :user_picture_comments do |t|
      t.belongs_to :user, foreign_key: true
      t.belongs_to :picture, foreign_key: true

      t.timestamps
    end
  end
end
