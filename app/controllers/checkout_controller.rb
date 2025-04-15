class CheckoutController < ApplicationController
  # POST, so product_id will be in the POST payload!
  def create
    # Here we are going to create a Stripe session then
    # redirect the user to the checkout page
    # Fetch the product in question!
    product = Product.find(params[:product_id])

    if product.nil?
      redirect_to root_path
      return
    end

    session = Stripe::Checkout::Session.create(
      payment_method_types: [ "card" ],
      success_url: checkout_success_url,
      cancel_url: checkout_cancel_url,
      mode: "payment",
      line_items: [
        price_data: {
          currency: "cad",
          product_data: {
            name: product.name,
            description: product.description
          },
          unit_amount: product.price
        },
        quantity: 1
      ]
    )

    redirect_to session.url, allow_other_host: true
  end

  def success
    # We go here if the payment succeeded!
  end

  def cancel
    # Something went wrong!
  end
end

# to do:
# create a cart
# let users edit quantity of items / add or remove items
# when a payment is successful, redirect to invoice on success page
# store stripe customer id (email in this case) to customer table, and transaction id to both order and customer table
# try to access stripe api to store customer id in customer table and order id in both order and customer table [need to add stripe_payment_id to customers table]
# when payment is successful:
# check if customer has been created already
# if so, run code which pulls the name on card and email from stripe
# if not, run code which pulls name on card and email from stripe, but stores it as a new entry in the db under customers
# store transaction id in order table and customer table
# also then redirect to success page which will show an invoice
