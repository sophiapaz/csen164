class FavoritesController < ApplicationController
  include CurrentCart
  
  def index
    if session[:user_id]
      current_user = User.find_by(id: session[:user_id])
      @favorite_products = current_user.favorite_products
    else
      redirect_to "/login", alert: "Please log in to view your wishlist"
    end
  end

  def create
    if session[:user_id]
      current_user = User.find_by(id: session[:user_id])
      product = Product.find_by(id: params[:product_id])

      current_user.favorites.find_or_create_by(product: product)
      redirect_to "/wishlist", notice: "Product added to your wishlist"
    else
      redirect_to "/login", alert: "Please log in to add items to your wishlist"
    end
  end

  def destroy
    # Security check: finds a favorite belonging *only* to the logged-in user to prevent changing others' lists
    favorite = Favorite.find_by(id: params[:id], user_id: session[:user_id])
    
    if favorite
      favorite.destroy
      redirect_to "/wishlist", notice: "Product removed from your wishlist."
    else
      redirect_to "/wishlist", alert: "Action not authorized."
    end
  end
end
