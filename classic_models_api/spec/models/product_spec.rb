require "spec_helper"
require "rails_helper"

RSpec.describe Product, type: :model do
  describe "associations" do
    it "belongs to a product line" do
      association = described_class.reflect_on_association(:product_line)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("ProductLine")
      expect(association.options[:foreign_key]).to eq(:product_line)
    end

    it "has many order details" do
      association = described_class.reflect_on_association(:order_details)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("OrderDetail")
      expect(association.options[:foreign_key]).to eq(:product_code)
    end
  end
  describe "primary key" do
    it "uses product_code as its primary key" do
      expect(described_class.primary_key).to eq("product_code")
    end
  end
end
