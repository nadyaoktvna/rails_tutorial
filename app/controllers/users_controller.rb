class UsersController < ApplicationController

  before_action :require_login, only: [:index, :edit, :update]
  
  before_action :correct_user,   only: [:edit, :update]

  def new
    @user = User.new  
  end

  def create
    @user = User.new(user_params)

    if @user.save
      log_in @user
      flash[:success] = "Account created successfully!"
      redirect_to root_url
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @user = User.find(params[:id])
    
    if @user.update(user_params)
      flash[:success] = "Profil berhasil diperbarui!"
      redirect_to root_url
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def index
    @users = User.all
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def correct_user
    @user = User.find(params[:id])
  
    unless @user == current_user
      flash[:danger] = "Anda tidak memiliki akses ke halaman ini!"
      redirect_to(root_url)
    end
  end
end
