require "spec_helper"
require "rails_helper"

RSpec.describe Employee, type: :model do
  describe "associations" do
    it "belongs to an office" do
      association = described_class.reflect_on_association(:office)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("Office")
      expect(association.options[:foreign_key]).to eq(:office_code)
    end

    it "belongs to a manager" do
      association = described_class.reflect_on_association(:manager)

      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq("Employee")
      expect(association.options[:optional]).to be(true)
      expect(association.options[:foreign_key]).to eq(:reports_to)
    end

    it "has many subordinates" do
      association = described_class.reflect_on_association(:subordinates)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("Employee")
      expect(association.options[:foreign_key]).to eq(:reports_to)
    end

    it "has many customers" do
      association = described_class.reflect_on_association(:customers)

      expect(association.macro).to eq(:has_many)
      expect(association.options[:class_name]).to eq("Customer")
      expect(association.options[:foreign_key]).to eq(:sales_rep_employee_number)
    end
  end

  describe "primary key" do
    it "uses employee_number as its primary key" do
      expect(described_class.primary_key).to eq("employee_number")
    end
  end
end
