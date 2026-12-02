require "spec_helper"
require "rails_helper"

RSpec.describe Payment, type: :model do
  describe "associations" do
    it "belongs to a customer" do
      association = described_class.reflect_on_association(:customer)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("Customer")
      expect(association.options[:foreign_key]).to eq(:customer_number)
    end
  end
  describe "primary key" do
    it "uses customer_number and check_number as its primary key" do
      expect(described_class.primary_key).to eq([ "customer_number", "check_number" ])
    end
  end
end
