class LessonPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      elsif user.has_role?(:instrutor)
        scope.joins(:course_module => :course)
             .where(courses: { instrutor: user })
      else
        # For regular users, only show preview lessons or lessons from enrolled courses
        scope.joins(:course_module => :course)
             .where('lessons.is_preview = ? OR courses.id IN (?)', true, user.enrolled_courses.select(:id))
      end
    end
  end

  def index?
    user.present?
  end

  def show?
    return true if user.has_role?(:admin)
    return true if record.preview?
    
    # Check if user is enrolled in the course containing this lesson
    user.enrolled_in?(record.course)
  end

  def create?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.course_module.course.instrutor == user)
  end

  def update?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.course_module.course.instrutor == user)
  end

  def destroy?
    user.has_role?(:admin) || (user.has_role?(:instrutor) && record.course_module.course.instrutor == user)
  end

  def complete?
    user.present? && user.enrolled_in?(record.course)
  end
end
