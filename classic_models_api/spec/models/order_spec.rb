require "spec_helper"
require "rails_helper"

RSpec.describe Order, type: :model do
  describe "associations" do
    it "belongs to a customer" do
      association = described_class.reflect_on_association(:customer)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("Customer")
      expect(association.options[:foreign_key]).to eq(:customer_number)
    end

    it "has many order details" do
      association = described_class.reflect_on_association(:order_details)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("OrderDetail")
      expect(association.options[:foreign_key]).to eq(:order_number)
    end
  end
  describe "primary key" do
    it "uses order_number as its primary key" do
      expect(described_class.primary_key).to eq("order_number")
    end
  end
end
