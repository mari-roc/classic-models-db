class Office < ApplicationRecord
    self.primary_key = :office_code
    has_many :employees, class_name: "Employee", foreign_key: :office_code
end
