class Admin::DashboardsController < AdminController
  def show
    @recent_pictures = Picture.with_attached_image.order(created_at: :desc).limit(5)
  end
end