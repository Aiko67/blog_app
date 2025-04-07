class CommentsController < ApplicationController
  before_action :set_article, only: [:create, :edit, :update, :destroy]
  before_action :set_comment, only: [:edit, :update, :destroy]

  def create
    @comment = @article.comments.build(comment_params)

    if @comment.save
      flash[:notice] = "Comment successfully created!"
      redirect_to article_path(@article)
    else
      flash.now[:alert] = "Failed to save comment. Please check the errors below."
      @comments = @article.comments
      render 'articles/show', status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @comment.update(comment_params)
      flash[:notice] = "Comment updated."
      redirect_to article_path(@article)
    else
      flash.now[:alert] = "Failed to save comment. Please check the errors below."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    redirect_to article_path(@article), notice: "Comment deleted."
  end

  private

  def set_article
    @article = Article.find(params[:article_id])
  end

  def set_comment
    @comment = @article.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:commenter, :body, :status)
  end
end
