
class PostsController < ApplicationController
  before_action :set_post, only: [:edit, :update, :destroy]
  def index
    @posts = Post.all
  end

  def my_posts
    @posts = current_user.posts
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    @post.user_id = current_user.id
    if @post.save!
      redirect_to my_posts_path, notice: 'Post criado com sucesso'
    else
      redirect_to new_post_path, alert: 'Erro ao criar post'
    end
  end

  def edit
  end


  def update
    if @post.update(post_params)
      redirect_to my_posts_path, notice: 'Post atualizado com sucesso'
    else
      redirect_to edit_post_path, alert: 'Erro ao atualizar post'
    end
  end

  def destroy
    if @post.destroy
      redirect_to my_posts_path, notice: 'Post deletado com sucesso'
    else
      redirect_to my_posts_path, alert: 'Erro ao deletar post'
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params 
    params.require(:post).permit(:title, :description)
  end

end
