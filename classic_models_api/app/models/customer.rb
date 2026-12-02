class Customer < ApplicationRecord
    self.primary_key = :customer_number
    belongs_to :sales_rep, class_name: "Employee", foreign_key: :sales_rep_employee_number, optional: true
    has_many :orders, class_name: "Order", foreign_key: :customer_number
    has_many :payments, class_name: "Payment", foreign_key: :customer_number
end
