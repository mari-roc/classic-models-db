class ProductLine < ApplicationRecord
    self.primary_key = :product_line
    has_many :products, class_name: "Product", foreign_key: :product_line
end
