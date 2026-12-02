require "spec_helper"
require "rails_helper"

RSpec.describe Office, type: :model do
  describe "associations" do
    it "has many employees" do
      association = described_class.reflect_on_association(:employees)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("Employee")
      expect(association.options[:foreign_key]).to eq(:office_code)
    end
  end

  describe "primary key" do
    it "uses office_code as its primary key" do
      expect(described_class.primary_key).to eq("office_code")
    end
  end
end
