class OrdersController < ApplicationController
  include CurrentCart
  before_action :authorize_user
  before_action :set_cart #set @cart, 
  before_action :set_order, only: %i[ show edit update destroy ]

  # GET /orders or /orders.json (who can view order history)
  def index
    if session[:user_id]
      current_user = User.find_by(id: session[:user_id])

      if current_user&.admin == true
        @orders = Order.all #see all orders if admin
      else
        @orders = Order.where(user_id: current_user.id) #see only user logged in
      end
    else
      redirect_to "/login", alert: "Please log in to view order history"
    end
  end

  # GET /orders/1 or /orders/1.json
  def show
  end

  # GET /orders/new
  def new
    @order = Order.new
  end

  # GET /orders/1/edit
  def edit
  end

  # POST /orders or /orders.json
  def create
    @order = Order.new(order_params) #insert into table || order is the class
    
    #current logged in user id onto the order
    if session[:user_id]
      @order.user_id = session[:user_id]
    end

    respond_to do |format|
      if @order.save
        @order.add_order_id_to_cartitem_table(@cart)

        #clear cart session after successful checkout
        Cart.destroy(session[:cart_id])
        session[:cart_id] = nil

        format.html { redirect_to @order, notice: "Order was successfully created." }
        format.json { render :show, status: :created, location: @order }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /orders/1 or /orders/1.json
  def update
    respond_to do |format|
      if @order.update(order_params)
        format.html { redirect_to @order, notice: "Order was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @order }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /orders/1 or /orders/1.json
  def destroy
    @order.destroy!

    respond_to do |format|
      format.html { redirect_to orders_path, notice: "Order was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_order
      @order = Order.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def order_params
      params.expect(order: [ :name, :address, :email, :paytype ])
    end
end
