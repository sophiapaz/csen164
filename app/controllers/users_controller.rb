class UsersController < ApplicationController
  def new
    @user = User.new
  end

  #process the data and saves user
  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to "/", notice: "Account created successfully!"
    else
      flash.now[:alert] = "Error creating account: please try again"
      render :new, status: :unprocessable_entity
    end
  end

  private
  def user_params
    params.require(:user).permit(:userid, :password, :password_confirmation)
  end
end
