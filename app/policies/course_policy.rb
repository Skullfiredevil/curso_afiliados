class CoursePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      elsif user.has_role?(:instrutor)
        scope.where(instrutor: user)
      else
        scope.where(archived: false)
      end
    end
  end

  def index?
    user.present?
  end

  def show?
    user.present? && (!record.archived? || user.has_role?(:admin) || (user.has_role?(:instrutor) && record.instrutor == user))
  end

  def create?
    user.has_role?(:instrutor) || user.has_role?(:admin)
  end

  def new?
    create?
  end

  def update?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.instrutor == user)
  end

  def edit?
    update?
  end

  def destroy?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.instrutor == user)
  end

  def archive?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.instrutor == user)
  end

  def unarchive?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.instrutor == user)
  end
end
