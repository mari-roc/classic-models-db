require "spec_helper"
require "rails_helper"

RSpec.describe ProductLine, type: :model do
  describe "associations" do
    it "has many products" do
      association = described_class.reflect_on_association(:products)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("Product")
      expect(association.options[:foreign_key]).to eq(:product_line)
    end
  end
  describe "primary key" do
    it "uses product_line as its primary key" do
      expect(described_class.primary_key).to eq("product_line")
    end
  end
end
