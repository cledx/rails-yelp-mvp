class ReviewsController < ApplicationController
  def destroy
    review = Review.find(params[:id])
    review.destroy
    redirect_to restaurants_path, status: :see_other
  end

  def 
end
