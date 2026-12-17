class AddShowOnPublicSiteToPictures < ActiveRecord::Migration[8.1]
  def change
    add_column :pictures, :active, :boolean, default: true
  end
end
