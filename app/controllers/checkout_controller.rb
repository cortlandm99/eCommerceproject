class CheckoutController < ApplicationController
  # POST, so product_id will be in the POST payload!
  def create
    unless session[:cart].present?
      redirect_to root_path
      return
    end

    product_ids = params[:product_ids] || []
    products = Product.where(id: product_ids.map(&:to_i))

    if products.nil?
      redirect_to root_path
      return
    end

    line_items = products.map do |product|
      {
        price_data: {
          currency: "cad",
          product_data: {
            name: product.name,
            description: product.description
          },
          unit_amount: product.price
        },
        quantity: session[:cart][product.id.to_s] || 1
      }
    end

    stripe_session = Stripe::Checkout::Session.create(
      payment_method_types: [ "card" ],
      success_url: "#{checkout_success_url}?session_id={CHECKOUT_SESSION_ID}",
      cancel_url: checkout_cancel_url,
      mode: "payment",
      line_items: line_items
    )

    redirect_to stripe_session.url, allow_other_host: true
  end

  def success
    # We go here if the payment succeeded!
  end

  def cancel
    # Something went wrong!
  end
end
