class UsersController < ApplicationController

  before_action :set_user, only: [:show, :edit, :update, :destroy, :following, :followers]
  before_action :require_login, only: [:index, :edit, :update]
  before_action :correct_user,   only: [:edit, :update]
  before_action :forbid_login_if_logged_in, only: [:new, :create]
  before_action :admin_user, only: [:destroy] 

  def new; @user = User.new; end
  def edit; end

  def create
    @user = User.new(user_params)

    if @user.save
      reset_session
      UserMailer.account_activation(@user).deliver_now
      flash[:info] = "Please check your email to activate your account."
      redirect_to root_url
    else
      render 'new', status: :unprocessable_entity
    end
  end

  def update
    
    if @user.update(user_params)
      flash[:success] = "Profile updated!"
      redirect_to root_url
    else
      render 'edit', status: :unprocessable_entity
    end
  end

  def index
    if params[:search]
      @users = User.where('name LIKE ?', "%#{params[:search]}%").paginate(page: params[:page])
    else
      @users = User.paginate(page: params[:page], per_page: 10)
    end
  end

  def show; @user; @microposts = @user.microposts.includes(:user).paginate(page: params[:page], per_page: 10); end

  def destroy
    if @user.destroy
      flash[:success] = "User deleted successfully!"
    else
      flash[:danger] = "Failed to delete user."
    end

    redirect_to request.referrer || root_url, status: :see_other
  end 

  def following
    @title = "Following"
    get_users(:following)
  end

  def followers
    @title = "Followers"
    get_users(:followers)
  end

  private

  def set_user; @user = User.find(params[:id]); end

  def user_params; params.require(:user).permit(:name, :email, :password, :password_confirmation); end

  def get_users(association)
    @users = @user.send(association).paginate(page: params[:page])
    render 'show_follow'
  end
  
  def require_login
    unless logged_in?
      flash[:danger] = "Please log in."
      redirect_to login_url
    end
  end

  def forbid_login_if_logged_in
    if logged_in?
      flash[:danger] = "You are already logged in!"
      redirect_to root_url
    end
  end

  def correct_user
    unless @user == current_user
      flash[:danger] = "You are not authorized to access this page!"
      redirect_to(root_url)
    end
  end

  def admin_user; redirect_to(root_url, status: :see_other) unless current_user.admin?; end

end
