module Api
  class CustomersController < ApplicationController
    def index
      @customers = Customer.includes(:orders).order(created_at: :desc).limit(50)

      render json: @customers.map { |customer|
        {
          id: customer.id,
          name: customer.name,
          email: customer.email,
          city: customer.city,
          state: customer.state,
          order_count: customer.order_count,
          total_spent: customer.total_spent,
          average_order_value: customer.average_order_value,
          created_at: customer.created_at
        }
      }
    end

    def show
      @customer = Customer.includes(orders: :order_items).find(params[:id])

      render json: {
        id: @customer.id,
        name: @customer.name,
        email: @customer.email,
        phone: @customer.phone,
        address: @customer.address,
        city: @customer.city,
        state: @customer.state,
        zip_code: @customer.zip_code,
        order_count: @customer.order_count,
        total_spent: @customer.total_spent,
        average_order_value: @customer.average_order_value,
        created_at: @customer.created_at,
        recent_orders: @customer.orders.recent.limit(10).map { |order|
          {
            id: order.id,
            order_number: order.order_number,
            order_date: order.order_date,
            status: order.status,
            total_amount: order.total_amount,
            item_count: order.item_count
          }
        }
      }
    end

    def orders
      @customer = Customer.find(params[:id])
      @orders = @customer.orders.includes(:order_items).recent

      render json: @orders.map { |order|
        {
          id: order.id,
          order_number: order.order_number,
          order_date: order.order_date,
          status: order.status,
          total_amount: order.total_amount,
          item_count: order.item_count
        }
      }
    end
  end
end
