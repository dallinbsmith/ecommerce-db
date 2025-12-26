module Api
  class CategoriesController < ApplicationController
    def index
      @categories = Category.includes(:subcategories, :products)
                           .where(parent_id: nil)
                           .order(:name)

      render json: @categories.map { |category|
        {
          id: category.id,
          name: category.name,
          description: category.description,
          product_count: category.product_count,
          subcategories: category.subcategories.map { |sub|
            {
              id: sub.id,
              name: sub.name,
              product_count: sub.product_count,
              subcategories: sub.subcategories.map { |subsub|
                {
                  id: subsub.id,
                  name: subsub.name,
                  product_count: subsub.product_count
                }
              }
            }
          }
        }
      }
    end

    def show
      @category = Category.includes(:products, :subcategories).find(params[:id])

      render json: {
        id: @category.id,
        name: @category.name,
        description: @category.description,
        full_path: @category.full_path,
        product_count: @category.product_count,
        products: @category.products.map { |product|
          {
            id: product.id,
            name: product.name,
            price: product.price,
            stock_quantity: product.stock_quantity,
            average_rating: product.average_rating
          }
        }
      }
    end
  end
end
