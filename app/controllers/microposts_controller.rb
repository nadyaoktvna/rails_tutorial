class MicropostsController < ApplicationController
  
  before_action :logged_in_user, only: [:create, :destroy, :edit, :update]
  before_action :correct_user,   only: :destroy
  before_action :set_micropost, only: [:edit, :update]

  def edit
    @micropost
  end
  
  def update
    @micropost
    if @micropost.update(micropost_params)
      flash[:success] = "Micropost updated!"
      redirect_to root_url
    else
      render 'edit', status: :unprocessable_entity
    end
  end

  def create
    @micropost = current_user.microposts.build(micropost_params)

    if @micropost.save
      redirect_to root_url
    else
      @feed_items = current_user.feed.paginate(page: params[:page])
      
      respond_to do |format|
        format.html { render 'static_pages/home', status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('micropost_form', partial: 'microposts/form', locals: { micropost: @micropost }) }
      end
    end
  end

  def destroy
    @micropost.destroy
    redirect_to request.referrer || root_url, status: :see_other
  end

  private

    def set_micropost
      @micropost = Micropost.find(params[:id])
    end

    def micropost_params
      params.require(:micropost).permit(:content, :image)
    end

    def correct_user
      @micropost = current_user.microposts.find_by(id: params[:id])
      redirect_to root_url if @micropost.nil?
    end
end
