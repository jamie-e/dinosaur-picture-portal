class AdminPolicy < ApplicationPolicy
  def dashboards?
    user&.present?
  end

  def pictures?
    user&.present?
  end

  def species?
    user&.admin?
  end

  def users?
    user&.admin?
  end
end
