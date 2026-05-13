class ArticlesController < ApplicationController

 def index
  @articles = Article.all
 end

 def new
  @article = Article.new
   
 end

 def create
  @article = Article.new(title:params[:article][:title], body:params[:article][:body])

  if @article.save 
  redirect_to "/articles"
  else
  render :new, status: :unprocessable_entity
  end
 end

 def edit
  @article = Article.find(params[:id])
   
 end

 def show
  @article = Article.find(params[:id])
 end

 def update
  @article = Article.find(params[:id])
  if @article.update(title:params[:article][:title], body:params[:article][:body])
  redirect_to "/articles"
  else
  render :edit, status: :unprocessable_entity
  end

 end

 def destroy
  article = Article.find(params[:id])
  article.delete
  redirect_to "/articles"
 end

end
