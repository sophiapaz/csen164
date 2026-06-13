# README
Class: CSEN 164 for Assignment 2
Project Title: Pingu's Blue Store
Project description: Pingu's Blue Store is an online store web application utilizing Ruby on Rails to demonstrate my understand of the MVC, routing, design, associations, forms, authentication, and more. 

* **Main Features**
- Login and Sign in: The User can log in with secure registration and utilizes sessions to have user's data saved on client size
- Wishlist: Users are able to save certain products to their wishlist with the option to remove them a well.
- Order History: logged in users can view their order history of what they purchased from the store. However admin can view everyone's orders. 
- Admin: Admins are allowed to create different products as well as have access to certain functionalities as users are limited to some functionalities.
- Add to Cart: Users are able to add to their cart, delete any products, and check out. 

* **Models and Associations**
### User
* `has_many :favorites`
* `has_many :favorite_products, through: :favorites, source: :product`
* Contains a `boolean` attribute for `admin` access control permissions.

### Product
* `has_many :favorites`
* `has_many :cart_items`
* Represents the individual catalog store inventory items (name, description, price, image).

### Favorite (Join Model)
* `belongs_to :user`
* `belongs_to :product`
* Acts as a secure join table tracking user-to-product wishlist pairings.

### Cart
* `has_many :cart_items, dependent: :destroy`
* Tracks the temporary collection of items a user intends to purchase during their active session.

### CartItem (Join Model)
* `belongs_to :product`
* `belongs_to :cart, optional: true`
* `belongs_to :order, optional: true`
* Ties a specific product and its quantity to either an active shopping cart or a finalized order record

### Order
* `belongs_to :user`
* `has_many :cart_items`

* **How to run the application if deployment unable to work**
- Make sure to have Ruby and Bundler installed (command: bundle install)
- extract the zip file 
1. run these commands for seed data and schema
    rails db:migrate
    rails db:seed 
2. open a terminal with either visual code or any platform
    rails server
3. copy and paste the Listening on http://127.0.0.1:3000

* **How to log in as a sample user or admin**
- I have created some sample and admin users for testing
- Admin Account: username: admin | password: 123
- Regular Account: username: user1 | password: 456

* **Known Limitations**
- image uploading for a new product is still do a static filemane
- payment is just typing your form of payment
    ex: money, card, apple pay
- remove function is a bit buggy (worked on after finishing demo video)

* **Instead of screenshots I will be demoing a video on how my project works**

