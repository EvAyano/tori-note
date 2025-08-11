class FoodsController < ApplicationController
  def index
    foods = Food.all.order_by(created_at: :desc)
    render json: foods.as_json(only: %i[id name category created_at updated_at])
  end

  def create
    food = Food.new(food_params)
    if food.save
      render json: food.as_json(only: %i[id name category created_at updated_at]), status: :created
    else
      render json: { errors: food.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def random
    count = Food.count
    if count.zero?
      render json: { error: "no_foods_available" }, status: :not_found
      return
    end

    # Efficient random using skip
    offset = rand(count)
    food = Food.skip(offset).limit(1).first
    render json: food.as_json(only: %i[id name category created_at updated_at])
  end

  private

  def food_params
    params.require(:food).permit(:name, :category)
  end
end


