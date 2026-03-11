class CouponPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      else
        scope.where(active: true)
      end
    end
  end

  def index?
    user.present?
  end

  def show?
    user.present? && (user.has_role?(:admin) || record.active?)
  end

  def create?
    user.has_role?(:admin)
  end

  def new?
    create?
  end

  def update?
    user.has_role?(:admin)
  end

  def edit?
    update?
  end

  def destroy?
    user.has_role?(:admin)
  end

  def apply?
    user.present? && record.active? && !record.expired?
  end
end
