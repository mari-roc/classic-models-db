class OrderDetail < ApplicationRecord
    self.primary_key = [ :order_number, :product_code ]
    belongs_to :order, class_name: "Order", foreign_key: :order_number
    belongs_to :product, class_name: "Product", foreign_key: :product_code
end
