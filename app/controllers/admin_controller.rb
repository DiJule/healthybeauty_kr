class AdminController < ApplicationController
  before_action :require_admin

  def dashboard
    @users = User.all
    @products = Product.all
    @orders = Order.all
    @categories = Category.all
  end
end
