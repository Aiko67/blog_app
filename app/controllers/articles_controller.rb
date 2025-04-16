class ArticlesController < ApplicationController
  before_action :set_article, only: [ :show, :edit, :update, :destroy, :all_comments ]
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActiveRecord::InvalidForeignKey, with: :invalid_foreign_key
  def index
    @articles = Article.all
  end

  def show
    @comments = @article.comments
    @comment ||= @article.comments.build
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)
    if @article.save
      redirect_to @article
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @article.update(article_params)
      redirect_to @article
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    redirect_to root_path, status: :see_other
  end

  def all_comments
    @comments = @article.comments
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :body, :status)
  end

  def record_not_found
    redirect_to articles_path, alert: "Record does not exist."
  end
  def invalid_foreign_key
    redirect_to articles_path, alert: "Unable to delete article. Still referenced from comments"
  end
end
