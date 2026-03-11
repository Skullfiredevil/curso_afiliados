class Admin::CouponsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin_role!
  before_action :set_coupon, only: [:show, :edit, :update, :destroy]
  
  def index
    @coupons = Coupon.order(created_at: :desc)

    if params[:q].present?
      query = "%#{params[:q]}%"
      @coupons = @coupons.where("coupons.code ILIKE :q OR coupons.discount_type ILIKE :q", q: query)
    end

    @paginated_coupons = @coupons.respond_to?(:page) ? @coupons.page(params[:page]).per(20) : @coupons
  end
  
  def show
    @coupon_usage = @coupon.enrollments.includes(:user).order(created_at: :desc).limit(10)
  end
  
  def new
    @coupon = Coupon.new
  end
  
  def create
    @coupon = Coupon.new(coupon_params)
    
    if @coupon.save
      redirect_to admin_coupon_path(@coupon), notice: 'Cupom criado com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @coupon.update(coupon_params)
      redirect_to admin_coupon_path(@coupon), notice: 'Cupom atualizado com sucesso!'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @coupon.destroy
    redirect_to admin_coupons_path, notice: 'Cupom removido com sucesso!'
  end
  
  private
  
  def require_admin_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:admin)
  end
  
  def set_coupon
    @coupon = Coupon.find(params[:id])
  end
  
  def coupon_params
    params.require(:coupon).permit(:code, :discount_type, :discount_value, :minimum_amount, :usage_limit, :expires_at)
  end
end
