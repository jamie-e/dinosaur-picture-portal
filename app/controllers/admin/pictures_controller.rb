class Admin::PicturesController < ApplicationController
  before_action :authenticate_user!

  def index
    @pictures = Picture.all
  end

  def new
    @picture = Picture.new
  end

  def create
    @picture = Picture.new(picture_params)
    if @picture.save
      redirect_to admin_pictures_path, notice: "Picture was successfully created."
    else
      render :new
    end
  end

  def edit
    @picture = Picture.find(params[:id])
  end

  def update
    @picture = Picture.find(params[:id])
    if @picture.update(picture_params)
      redirect_to admin_pictures_path, notice: "Picture was successfully updated."
    else
      render :edit
    end
  end

  private

  def picture_params
    params.require(:picture).permit(:title, :public, :image, :species_id, :user_id)
  end
end