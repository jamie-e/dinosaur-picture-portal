class Admin::SpeciesController < ApplicationController
  before_action :authenticate_user!

  def index
    @species = Species.all
  end

  def new
    @species = Species.new
  end

  def create
    @species = Species.new(species_params)
    if @species.save
      redirect_to admin_species_path, notice: "Species was successfully created."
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
      redirect_to admin_species_path, notice: "Species was successfully updated."
    else
      render :edit
    end
  end

  private

  def species_params
    params.require(:species).permit(:name, :classification)
  end
end