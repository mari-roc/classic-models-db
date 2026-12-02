class Product < ApplicationRecord
    self.primary_key = :product_code
    belongs_to :product_line, class_name: "ProductLine", foreign_key: :product_line
    has_many :order_details, class_name: "OrderDetail", foreign_key: :product_code
end
