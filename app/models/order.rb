class Order < ApplicationRecord
  #connects the order to the user model
  belongs_to :user, optional: true

  def add_order_id_to_cartitem_table(cart)
    cart.cartitems.each do |item|
      item.cart_id = nil
      item.order_id = self.id
      item.save
    end
  end
end
