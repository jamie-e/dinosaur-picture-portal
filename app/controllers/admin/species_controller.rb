class Admin::SpeciesController < AdminController
  before_action :authenticate_user!

  def index
    search_params = params[:q]&.except(:active_only)
    active_only_param = params.dig(:q, :active_only)
    @active_only = active_only_param.nil? || ActiveModel::Type::Boolean.new.cast(active_only_param)
    @search = Species.ransack(search_params)
    @species = @search.result(distinct: true)
    @species = @species.where(active: true) if @active_only
    @species = @species.order(name: :asc)
  end

  def new
    @species = Species.new
  end

  def create
    @species = Species.new(species_params)
    if @species.save
      redirect_to admin_species_index_path, notice: "Species was successfully created."
    else
      render :new
    end
  end

  def edit
    @species = Species.find(params[:id])
  end

  def update
    @species = Species.find(params[:id])
    if @species.update(species_params)
      redirect_to admin_species_index_path, notice: "Species was successfully updated."
    else
      render :edit
    end
  end

  def toggle_active
    @species = Species.find(params[:id])
    if @species.update(active: @species.active? ? false : true)
      redirect_to admin_species_index_path, notice: "Species was successfully deactivated."
    else
      redirect_to admin_species_index_path, alert: "Species could not be deactivated."
    end
  end

  private

  def species_params
    params.require(:species).permit(:name, :classification)
  end
end