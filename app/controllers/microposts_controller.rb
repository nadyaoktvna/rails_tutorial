class MicropostsController < ApplicationController
  
  before_action :logged_in_user, only: [:create, :destroy, :edit, :update]
  before_action :correct_user,   only: :destroy

  def edit
    @micropost = Micropost.find(params[:id])
  end
  
  def update
    @micropost = Micropost.find(params[:id])
    if @micropost.update(micropost_params)
      flash[:success] = "Micropost updated!"
      redirect_to root_url
    else
      render 'edit', status: :unprocessable_entity
    end
  end

  def create
    @micropost = current_user.microposts.build(micropost_params)
    @micropost.image.attach(params[:micropost][:image])
    if @micropost.save
      flash[:success] = "Micropost created!"
      redirect_to root_url
    else
      # Jika gagal, kita butuh feed untuk merender ulang home
      @feed_items = current_user.feed.paginate(page: params[:page], per_page: 10)
      render 'static_pages/home', status: :unprocessable_entity
    end
  end

  def destroy
    @micropost = current_user.microposts.find_by(id: params[:id])
    if @micropost
      @micropost.destroy
      flash[:success] = "Micropost deleted"
    else
      flash[:danger] = "Micropost could not be deleted"
    end
    
    redirect_to request.referrer || root_url, status: :see_other
  end

  private

    def micropost_params
      params.require(:micropost).permit(:content, :image)
    end

    def correct_user
      @micropost = current_user.microposts.find_by(id: params[:id])
      redirect_to root_url if @micropost.nil?
    end
end
