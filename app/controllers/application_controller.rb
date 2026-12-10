class ApplicationController < ActionController::Base
  include InactivityTimeout
  include ResponseTime
  include HitCounter

  before_action :set_i18n_locale_from_params
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :authorize
  before_action :increment_hit_counter
  before_action :auto_session_timeout
  around_action :measure_response_time

  private def ensure_user_is_admin
    unless set_current_user&.is_admin?
      redirect_to store_index_path, notice: "You don't have privilege to access this section"
    end
  end

  protected
  def authorize
    unless @user || User.find(session[:user_id])
      redirect_to login_url, notice: "Please log in"
    end
  end

  def set_current_user
    @user ||= User.find(session[:user_id])
  end

  def set_i18n_locale_from_params
    if params[:locale]
      if I18n.available_locales.map(&:to_s).include?(params[:locale])
        I18n.locale = params[:locale]
      else
        flash.now[:notice] = "#{params[:locale]} translation not available"
        logger.error flash.now[:notice]
      end
    end
  end
end
