module CurrentCart
    extend ActiveSupport::Concern
    
    included do
        before_action :set_cart
    end

    def set_cart    
        # Change @carttem to @cart
        @cart = Cart.find(session[:cart_id]) 
    rescue ActiveRecord::RecordNotFound
        # Change @carttem to @cart
        @cart = Cart.create
        session[:cart_id] = @cart.id
    end
end