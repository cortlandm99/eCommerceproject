class StaticPagesController < ApplicationController
  def home
    @featured_products = Product.page(params[:page]).per(10)
    @categories = Category.includes(:products)
  end

  def about
    @static_page = StaticPage.find_by(title: "About")
    render :about if @static_page
  end

  def contact
    @static_page = StaticPage.find_by(title: "Contact")
    render :contact if @static_page
  end

  def show
    @static_page = StaticPage.find_by(title: params[:title])
    if @static_page
      render :show
    else
      render plain: "Page not found", status: 404
    end
  end
end
