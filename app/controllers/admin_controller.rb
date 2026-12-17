class AdminController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin_access
  after_action :verify_authorized

  layout "admin"

  private

  def authorize_admin_access
    authorize :admin, "#{controller_name}?".to_sym
  end
end
