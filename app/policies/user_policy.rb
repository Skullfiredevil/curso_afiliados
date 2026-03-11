class UserPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      else
        scope.where(id: user.id)
      end
    end
  end

  def index?
    user.has_role?(:admin)
  end

  def show?
    user.has_role?(:admin) || record == user
  end

  def create?
    user.has_role?(:admin)
  end

  def new?
    create?
  end

  def update?
    user.has_role?(:admin) || record == user
  end

  def edit?
    update?
  end

  def destroy?
    user.has_role?(:admin)
  end

  def manage_roles?
    user.has_role?(:admin)
  end

  def update_balance?
    user.has_role?(:admin)
  end
end
