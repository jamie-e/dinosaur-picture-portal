class Admin::PicturesController < AdminController
  before_action :authenticate_user!

  def index
    search_params = params[:q]&.except(:active_only, :public_only)
    active_only_param = params.dig(:q, :active_only)
    public_only_param = params.dig(:q, :public_only)
    @active_only = active_only_param.nil? || ActiveModel::Type::Boolean.new.cast(active_only_param)
    @public_only = public_only_param.nil? || ActiveModel::Type::Boolean.new.cast(public_only_param)
    @search = Picture.ransack(search_params)
    @pictures = @search.result(distinct: true)
    @pictures = @pictures.where(active: true) if @active_only
    @pictures = @pictures.where(public: true) if @public_only
    @pictures = @pictures.includes(:species).order(created_at: :desc)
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

  def toggle_active
    @picture = Picture.find(params[:id])
    @picture.update(active: !@picture.active)
    redirect_to admin_pictures_path, notice: "Picture was successfully updated."
  end

  def toggle_public
    @picture = Picture.find(params[:id])
    @picture.update(public: !@picture.public)
    redirect_to admin_pictures_path, notice: "Picture was successfully updated."
  end

  private

  def picture_params
    params.require(:picture).permit(
      :title,
      :public,
      :image,
      :species_id,
      :active
    ).merge(user_id: current_user.id)
  end
end