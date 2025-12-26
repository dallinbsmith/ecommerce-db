module Api
  class ProductsController < ApplicationController
    def index
      @products = Product.includes(:category, :reviews)
                         .order(created_at: :desc)

      render json: @products.map { |product|
        {
          id: product.id,
          name: product.name,
          description: product.description,
          price: product.price,
          sku: product.sku,
          stock_quantity: product.stock_quantity,
          category: {
            id: product.category.id,
            name: product.category.name,
            full_path: product.category.full_path
          },
          average_rating: product.average_rating,
          review_count: product.review_count,
          in_stock: product.in_stock?
        }
      }
    end

    def show
      @product = Product.includes(:category, :reviews, :order_items).find(params[:id])

      render json: {
        id: @product.id,
        name: @product.name,
        description: @product.description,
        price: @product.price,
        sku: @product.sku,
        stock_quantity: @product.stock_quantity,
        category: {
          id: @product.category.id,
          name: @product.category.name,
          full_path: @product.category.full_path
        },
        average_rating: @product.average_rating,
        review_count: @product.review_count,
        total_sold: @product.total_sold,
        revenue_generated: @product.revenue_generated,
        in_stock: @product.in_stock?,
        reviews: @product.reviews.map { |review|
          {
            id: review.id,
            rating: review.rating,
            comment: review.comment,
            customer_name: review.customer.name,
            created_at: review.created_at
          }
        }
      }
    end
  end
end
