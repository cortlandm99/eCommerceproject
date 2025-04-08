class ProductsController < ApplicationController
  def index
    @products = Product.all

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    if params[:filter] == "on_sale"
      @products = @products.on_sale
    elsif params[:filter] == "new"
      @products = @products.new_products
    elsif params[:filter] == "recently_updated"
      @products = @products.recently_updated
    end

    @products = @products.page(params[:page]).per(9)
  end

  def show
    @product = Product.find(params[:id])
  end

  def search_results
    @products = Product.all

    if params[:query].present?
      @products = @products.where("name LIKE ? OR description LIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
    end

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    @products = @products.page(params[:page]).per(9)
  end
end
