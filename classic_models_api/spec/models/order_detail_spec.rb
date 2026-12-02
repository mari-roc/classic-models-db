require "spec_helper"
require "rails_helper"

RSpec.describe OrderDetail, type: :model do
  describe "associations" do
    it "belongs to a order" do
      association = described_class.reflect_on_association(:order)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("Order")
      expect(association.options[:foreign_key]).to eq(:order_number)
    end

    it "belongs to a product" do
      association = described_class.reflect_on_association(:product)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("Product")
      expect(association.options[:foreign_key]).to eq(:product_code)
    end
  end
  describe "primary key" do
    it "uses order_number and product_code as its primary key" do
      expect(described_class.primary_key).to eq([ "order_number", "product_code" ])
    end
  end
end
