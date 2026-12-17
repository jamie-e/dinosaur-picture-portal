class AdminPolicy < ApplicationPolicy
  def pictures?
    user.present?
  end

  def species?
    user&.admin?
  end

  def users?
    user&.admin?
  end
end
