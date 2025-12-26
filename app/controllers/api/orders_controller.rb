module Api
  class OrdersController < ApplicationController
    def index
      @orders = Order.includes(:customer, :order_items, :products)
                    .recent
                    .limit(50)

      render json: @orders.map { |order|
        {
          id: order.id,
          order_number: order.order_number,
          order_date: order.order_date,
          status: order.status,
          total_amount: order.total_amount,
          item_count: order.item_count,
          customer: {
            id: order.customer.id,
            name: order.customer.name,
            email: order.customer.email
          }
        }
      }
    end

    def show
      @order = Order.includes(:customer, order_items: :product).find(params[:id])

      render json: {
        id: @order.id,
        order_number: @order.order_number,
        order_date: @order.order_date,
        shipped_date: @order.shipped_date,
        status: @order.status,
        total_amount: @order.total_amount,
        customer: {
          id: @order.customer.id,
          name: @order.customer.name,
          email: @order.customer.email,
          address: @order.customer.address,
          city: @order.customer.city,
          state: @order.customer.state,
          zip_code: @order.customer.zip_code
        },
        items: @order.order_items.map { |item|
          {
            id: item.id,
            product_id: item.product.id,
            product_name: item.product.name,
            quantity: item.quantity,
            unit_price: item.unit_price,
            subtotal: item.subtotal
          }
        }
      }
    end
  end
end
