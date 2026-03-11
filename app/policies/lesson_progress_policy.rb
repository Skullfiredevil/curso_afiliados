class LessonProgressPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      elsif user.has_role?(:instrutor)
        scope.joins(lesson: { course_module: :course })
             .where(courses: { instrutor: user })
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
    user.present? && (user.has_role?(:admin) || (record.user == user))
  end
end
