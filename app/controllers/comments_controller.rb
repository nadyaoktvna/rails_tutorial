class CommentsController < ApplicationController
  before_action :logged_in_user
  before_action :set_comment, only: [:show, :edit, :update, :destroy]

  def create
    @micropost = Micropost.find(params[:micropost_id])
    @comment = @micropost.comments.build(comment_params)
    @comment.user = current_user
    
    if @comment.save
      respond_to do |format|
        format.html { redirect_to request.referrer || root_url, notice: "Comment created!" }
        format.turbo_stream
      end
    end
  end

  def destroy
    @comment.destroy

    respond_to do |format|
      format.html { redirect_to request.referrer || root_url }
      format.turbo_stream
    end
  end

  def update
    if @comment.update(comment_params)
      respond_to do |format|
        format.html { redirect_to root_path }
        format.turbo_stream
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def edit; end
  def show; render @comment; end

  private

  def set_comment
    @micropost = Micropost.find(params[:micropost_id])
    @comment = @micropost.comments.find(params[:id])
  end
  
  def comment_params; params.require(:comment).permit(:content); end

end
