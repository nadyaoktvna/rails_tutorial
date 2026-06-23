module SessionsHelper
  
  # =====================
  # LOGIN CORE
  # =====================
  
  def log_in(user)
    session[:user_id] = user.id
  end

  def current_user
    if (user_id = session[:user_id])
      @current_user ||= User.find_by(id: user_id)

    elsif (user_id = cookies.encrypted[:user_id])
      user = User.find_by(id: user_id)

      if user&.authenticated?(cookies.encrypted[:remember_token])
        log_in user
        @current_user = user
      end
    end
  end

  def logged_in?
    !current_user.nil?
  end

  # =====================
  # REMEMBER ME
  # =====================

  def remember(user)
    user.remember

    cookies.permanent.encrypted[:user_id] = user.id
    cookies.permanent.encrypted[:remember_token] = user.remember_token
  end

  def forget(user)
    user.update_column(:remember_digest, nil)

    cookies.delete(:user_id)
    cookies.delete(:remember_token)
  end

  # =====================
  # LOGOUT TOTAL RESET
  # =====================

  def log_out
    forget(current_user) if current_user
    session.delete(:user_id)
    @current_user = nil
  end

end