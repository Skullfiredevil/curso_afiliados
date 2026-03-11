class Admin::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin_role!
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  
  def index
    @users = User.joins(:roles).includes(:roles).order(created_at: :desc)

    if params[:q].present?
      query = "%#{params[:q]}%"
      @users = @users.where("users.name ILIKE :q OR users.email ILIKE :q OR roles.name ILIKE :q", q: query)
    end

    @users = @users.distinct
    @paginated_users = @users.respond_to?(:page) ? @users.page(params[:page]).per(20) : @users
  end
  
  def show
    @user_roles = @user.roles
    @user_balance = @user.balance
    @user_enrollments = @user.enrollments.includes(:course).order(created_at: :desc).limit(10)
    @user_transactions = @user.transactions.includes(:course).order(created_at: :desc).limit(10)
  end
  
  def edit
    @available_roles = Role.all
  @user_roles = @user.roles
  @user_balance = @user.balance
  end
  
  def update
    @available_roles = Role.all
    
    if @user.update(user_params)
      # Update roles
      if params[:user][:role_ids].present?
        new_roles = Role.where(id: params[:user][:role_ids])
        @user.roles = new_roles
      end
      
      redirect_to admin_user_path(@user), notice: 'Usuário atualizado com sucesso!'
    else
      @user_roles = @user.roles
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @user.destroy
    redirect_to admin_users_path, notice: 'Usuário removido com sucesso!'
  end
  
  private
  
  def require_admin_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:admin)
  end
  
  def set_user
    @user = User.find(params[:id])
  end
  
  def user_params
    params.require(:user).permit(:name, :email, :balance)
  end
end
