class WithdrawalPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.has_role?(:admin)
        scope.all
      elsif user.has_role?(:instrutor)
        scope.joins(affiliate: :user).where(users: { id: user.id })
      elsif user.has_role?(:afiliado)
        scope.where(affiliate: user.affiliate)
      else
        scope.none
      end
    end
  end

  def index?
    user.present? && (user.has_role?(:admin) || (user.has_role?(:instrutor)) || (user.has_role?(:afiliado)))
  end

  def show?
    user.present? && can_access_withdrawal?
  end

  def create?
    user.present? && user.has_role?(:afiliado) && record.affiliate.user == user
  end

  def update?
    user.present? && can_access_withdrawal?
  end

  def destroy?
    user.has_role?(:admin) || (record.affiliate.user == user)
  end

  def approve?
    user.present? && (user.has_role?(:admin) || (user.has_role?(:instrutor) && record.affiliate.user.id == user.id))
  end

  def reject?
    user.present? && (user.has_role?(:admin) || (user.has_role?(:instrutor) && record.affiliate.user.id == user.id))
  end

  def process?
    user.present? && (user.has_role?(:admin) || (user.has_role?(:instrutor) && record.affiliate.user.id == user.id))
  end

  private

  def can_access_withdrawal?
    return true if user.has_role?(:admin)
    return true if user.has_role?(:instrutor) && record.affiliate.user.id == user.id
    return true if user.has_role?(:afiliado) && record.affiliate.user == user
    false
  end
end
