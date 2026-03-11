class AffiliatePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      else
        scope.where(user: user)
      end
    end
  end

  def index?
    user.present? && (user.has_role?(:admin) || (record.user == user))
  end

  def show?
    user.present? && (user.has_role?(:admin) || (record.user == user))
  end

  def create?
    user.present? && (user.has_role?(:admin) || (record.user == user))
  end

  def update?
    user.present? && (user.has_role?(:admin) || (record.user == user))
  end

  def destroy?
    user.has_role?(:admin) || (record.user == user)
  end
end
