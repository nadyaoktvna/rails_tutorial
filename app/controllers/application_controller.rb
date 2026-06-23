class ApplicationController < ActionController::Base
  include SessionsHelper

  def require_login
    unless logged_in?
      store_location
      redirect_to login_path, alert: "Please login first"
    end
  end

  def store_location
    session[:forwarding_url] = request.original_url if request.get?
  end

  def redirect_back_or(default)
    redirect_to(session[:forwarding_url] || default)
    session.delete(:forwarding_url)
  end
end