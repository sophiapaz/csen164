#any product object is an instance of Product model
class Product < ApplicationRecord
    validates( :name, :description, :image, :price, presence: true)
    validates( :price, numericality: { greater_than_or_equal_to: 0.01 })
    validates(:image, format: {with: %r(\.(gif|jpg|png)\Z)i,  
            message: "must be a URL for GIF, JPG or PNG image."})
    validates(:name, uniqueness: true)

    has_many :cartitems, dependent: :destroy
    has_many :favorites

    before_destroy :make_sure_no_cart_items_under_this_product      

    def make_sure_no_cart_items_under_this_product
        #cartitems under this product is empty
        if self.cartitems.empty?
            return true
        else
            return false
        end
    end

end
