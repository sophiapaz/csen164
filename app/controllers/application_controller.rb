class ApplicationController < ActionController::Base
  include CurrentCart
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user, :logged_in?, :admin?

  #track the current user 
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  #checks if user is logged in and will return false if not 
  def logged_in?
    current_user.present?
  end

  #make sure user is logged in 
  def authorize_user
    if current_user.nil?
      redirect_to "/login", alert: "You must be logged in"
    end
  end

  #admin permissions
  def admin?
    current_user&.admin?
  end

  def require_admin
    unless admin?
      redirect_to products_path, alert: "You do not have permission to perform this action."
    end
  end
end
