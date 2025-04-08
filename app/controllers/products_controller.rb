class ProductsController < ApplicationController
  def index
    @products = Product.page(params[:page]).per(9)
  end

  def show
    @product = Product.find(params[:id])
  end

  def search_results
    @query = params[:query]
    @products = Product.where("name LIKE ? OR description LIKE ?", "%#{@query}%", "%#{@query}%")

    @products = @products.page(params[:page]).per(9)
  end
end
