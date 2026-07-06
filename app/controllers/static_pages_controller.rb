class StaticPagesController < ApplicationController
  
  def home
    if logged_in?
    @micropost  = current_user.microposts.build
    @feed_items = current_user.feed.includes(:user).paginate(page: params[:page], per_page: 10)
  end
  end

  def about
  end

  def post
    @users = User.all
  end

end
