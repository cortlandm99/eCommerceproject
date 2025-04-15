class CartController < ApplicationController
  before_action :get_product, only: [ :create, :destroy, :update ]

  def create
    product_id = @product.id.to_s

    if session[:cart].key?(product_id)
      session[:cart][product_id] += 1
      flash[:notice] = "Updated quantity for #{@product.name}!"
    else
      session[:cart][product_id] = 1
      flash[:notice] = "#{@product.name} added to cart!"
    end

    redirect_to root_path
  end

  def update
    product_id = params[:id].to_s
    new_quantity = params[:quantity].to_i

    if session[:cart].key?(product_id) && new_quantity > 0
      session[:cart][product_id] = new_quantity
      flash[:notice] = "Quantity updated!"
    end

    redirect_to root_path
  end

  def destroy
    product_id = @product.id.to_s

    if session[:cart].key?(product_id)
      session[:cart].delete(product_id)
      flash[:notice] = "#{@product.name} was removed from the cart!"
    end

    redirect_to root_path
  end

  def get_product
    product_id = params[:id].to_i
    @product = Product.find(product_id)
  end
end
