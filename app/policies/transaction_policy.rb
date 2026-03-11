class TransactionPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      elsif user.has_role?(:instrutor)
        scope.joins(course: :instrutor).where(courses: { instrutor: user })
      else
        scope.where(user: user)
      end
    end
  end

  def index?
    user.present?
  end

  def show?
    user.present? && (user.has_role?(:admin) || record.user == user || (user.has_role?(:instrutor) && record.course&.instrutor == user))
  end

  def create?
    user.present? && (user.has_role?(:admin) || record.user == user)
  end

  def update?
    user.has_role?(:admin)
  end

  def destroy?
    user.has_role?(:admin)
  end

  def refund?
    user.has_role?(:admin) || (user.has_role?(:aluno) && record.user == user && record.created_at > 30.minutes.ago)
  end
end
