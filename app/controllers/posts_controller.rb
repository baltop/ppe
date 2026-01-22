class PostsController < ApplicationController
  before_action :set_post, only: [ :show, :edit, :update, :destroy, :delete_image ]
  before_action :require_passcode, only: [ :new, :create, :edit, :update, :destroy, :delete_image ]

  def index
    @posts = Post.with_attached_images.all
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post, notice: "로그가 작성되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if post_params[:images].present?
      @post.images.attach(post_params[:images])
    end

    if @post.update(post_params.except(:images))
      redirect_to @post, notice: "로그가 수정되었습니다."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "로그가 삭제되었습니다."
  end

  def delete_image
    image = @post.images.find(params[:image_id])
    image.purge
    redirect_to edit_post_path(@post), notice: "이미지가 삭제되었습니다."
  end

  def passcode
    @return_to = params[:return_to] || new_post_path
  end

  def verify_passcode
    if params[:passcode] == admin_passcode
      session[:passcode_verified] = true
      redirect_to params[:return_to] || new_post_path, notice: "인증되었습니다."
    else
      flash.now[:alert] = "패스코드가 올바르지 않습니다."
      @return_to = params[:return_to] || new_post_path
      render :passcode, status: :unprocessable_entity
    end
  end

  private

  def admin_passcode
    ENV["ADMIN_PASSCODE"] || "pcdcac"
  end

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content, images: [])
  end

  def require_passcode
    unless session[:passcode_verified]
      redirect_to passcode_posts_path(return_to: request.fullpath)
    end
  end
end