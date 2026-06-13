class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(userid: params[:userid])
    #built in rails method
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id # Store the user ID in the session
      redirect_to "/", notice: "Logged in successfully!"
    else
      flash.now[:alert] = "Incorrect: please try again"
      render :new, status: :unauthorized
    end
  end

  #logout
  def destroy
    session[:user_id] = nil #clears session variable
    redirect_to "/", notice: "logged out"
  end
end
