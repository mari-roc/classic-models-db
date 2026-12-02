require "spec_helper"
require "rails_helper"

RSpec.describe Customer, type: :model do
  describe "associations" do
    it "belongs to a sales representative optionally" do
      association = described_class.reflect_on_association(:sales_rep)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:optional]).to be(true)
      expect(association.options[:class_name]).to eq("Employee")
      expect(association.options[:foreign_key]).to eq(:sales_rep_employee_number)
    end

    it "has many orders" do
      association = described_class.reflect_on_association(:orders)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("Order")
      expect(association.options[:foreign_key]).to eq(:customer_number)
    end

    it "has many payments" do
      association = described_class.reflect_on_association(:payments)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("Payment")
      expect(association.options[:foreign_key]).to eq(:customer_number)
    end
  end

  describe "primary key" do
    it "uses customer_number as its primary key" do
      expect(described_class.primary_key).to eq("customer_number")
    end
  end
end
