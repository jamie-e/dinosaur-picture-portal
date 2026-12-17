class Admin::UsersController < AdminController
  before_action :authenticate_user!

  def index
    @search = User.ransack(params[:q])
    @users = @search.result(distinct: true).order(created_at: :desc)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to admin_users_path, notice: "User was successfully created."
    else
      render :new
    end
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to admin_users_path, notice: "User was successfully updated."
    else
      render :edit
    end
  end

  def toggle_active
    @user = User.find(params[:id])
    if @user.update(active: !@user.active)
      redirect_to admin_users_path, notice: "User was successfully updated."
    else
      redirect_to admin_users_path, alert: "User could not be updated."
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end