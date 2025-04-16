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
    stripe_session = Stripe::Checkout::Session.retrieve(params[:session_id])

    if stripe_session.payment_status == "paid"
      customer_email = stripe_session.customer_details.email

      customer = Customer.find_or_create_by!(email: customer_email) do |c|
        c.name = stripe_session.customer_details.name || "Guest"
        c.password = SecureRandom.hex(10)
        c.address = "Not Provided"
        c.phone_number = "N/A"
      end

      order = Order.create!(
        customer_id: customer.id,
        total_amount: stripe_session.amount_total / 100,
        order_date: Time.current,
        stripe_payment_id: stripe_session.payment_intent
      )

      session[:cart].each do |product_id, quantity|
        OrderDetail.create!(order_id: order.id, product_id: product_id.to_i, quantity: quantity)
      end

      session[:cart] = {}

      flash[:notice] = "Payment successful! Order ID: #{order.id}"
    end

    redirect_to root_path
  end

  def cancel
    # Something went wrong!
  end
end
