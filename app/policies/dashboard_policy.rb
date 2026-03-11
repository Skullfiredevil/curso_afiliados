class DashboardPolicy < ApplicationPolicy
  def index?
    user.present? && user.has_role?(:instrutor)
  end
end
