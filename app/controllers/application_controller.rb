class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :initialize_session
  helper_method :cart
  before_action :configure_permitted_params, if: :devise_controller?

  protected

  def configure_permitted_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name, :address, :phone_number, :email, :password, :password_confirmation ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :address, :phone_number, :email, :password, :password_confirmation ])
  end

  def after_sign_in_path_for(resource)
    root_path
  end

  def after_sign_out_path_for(resource)
    root_path
  end

  def after_sign_up_path_for(resource)
    new_customer_session_path
  end

  private

  def initialize_session
    session[:cart] ||= {}
  end

  def cart
    session[:cart].map { |product_id, quantity| [ Product.find(product_id.to_i), quantity ] }
  end
end
