class AdminPolicy < ApplicationPolicy
  def index?
    user.present? && user.has_role?(:admin)
  end

  def show?
    user.present? && user.has_role?(:admin)
  end

  def create?
    user.present? && user.has_role?(:admin)
  end

  def update?
    user.present? && user.has_role?(:admin)
  end

  def destroy?
    user.present? && user.has_role?(:admin)
  end

  def manage_users?
    user.present? && user.has_role?(:admin)
  end

  def manage_courses?
    user.present? && user.has_role?(:admin)
  end

  def manage_coupons?
    user.present? && user.has_role?(:admin)
  end

  def manage_withdrawals?
    user.present? && user.has_role?(:admin)
  end

  def view_dashboard?
    user.present? && user.has_role?(:admin)
  end
end
