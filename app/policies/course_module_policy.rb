class CourseModulePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      elsif user.has_role?(:instrutor)
        scope.joins(:course).where(courses: { instrutor: user })
      else
        scope.joins(:course).where(courses: { archived: false })
      end
    end
  end

  def index?
    user.present?
  end

  def show?
    user.present? && (user.has_role?(:admin) || (user.has_role?(:instrutor) && record.course.instrutor == user) || !record.course.archived?)
  end

  def create?
    user.has_role?(:instrutor) || user.has_role?(:admin)
  end

  def new?
    create?
  end

  def update?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.course.instrutor == user)
  end

  def edit?
    update?
  end

  def destroy?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.course.instrutor == user)
  end
end
