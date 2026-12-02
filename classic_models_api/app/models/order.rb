class Order < ApplicationRecord
    self.primary_key = :order_number
    belongs_to :customer, class_name: "Customer", foreign_key: :customer_number
    has_many :order_details, class_name: "OrderDetail", foreign_key: :order_number
end
