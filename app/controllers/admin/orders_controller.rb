class Admin::OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!
  before_action :set_order, only: [ :show, :update ]

  def index
    @orders = Order.includes(:user, order_items: :product)
                   .order(created_at: :desc)
  end

  def show
    @order_items = @order.order_items.includes(:product)
  end

  def update
    if @order.update(order_status_params)
      redirect_to admin_order_path(@order),
                  notice: "Order status updated successfully."
    else
      redirect_to admin_order_path(@order),
                  alert: "Could not update order status."
    end
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_status_params
    params.require(:order).permit(:status)
  end
end
