class Affiliate::LinksController < ApplicationController
  before_action :authenticate_user!
  before_action :require_affiliate_role!
  before_action :set_affiliate
  
  def index
    @courses = Course.active.includes(:cover_image_attachment, :category)
  end
  
  def create
    @course = Course.active.find_by!(slug: params[:course_id])
    @affiliate_link = generate_affiliate_link(@course)
    
    # Track the click
    track_affiliate_click(@course)
    
    redirect_to @affiliate_link, allow_other_host: true
  end
  
  private
  
  def require_affiliate_role!
    redirect_to root_path, alert: 'Acesso não autorizado' unless current_user.has_role?(:afiliado)
  end
  
  def set_affiliate
    @affiliate = current_user.affiliate
    redirect_to affiliate_dashboard_path, alert: 'Você precisa se cadastrar como afiliado primeiro' unless @affiliate
  end
  
  def generate_affiliate_link(course)
    base_url = request.base_url
    "#{base_url}/cursos/#{course.slug}?aff=#{@affiliate.code}"
  end
  
  def track_affiliate_click(course)
    @affiliate.affiliate_clicks.create!(
      course: course,
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
  end
end
