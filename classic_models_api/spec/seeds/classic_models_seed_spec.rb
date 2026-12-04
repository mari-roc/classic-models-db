require "spec_helper"
require "rails_helper"

RSpec.describe "Classic Models Seeds" do
  it "imports all Classic Models records" do
    expected_counts = {
      "offices" => 7,
      "employees" => 23,
      "product_lines" => 7,
      "products" => 110,
      "customers" => 122,
      "orders" => 326,
      "payments" => 273,
      "order_details" => 2996
    }

    load Rails.root.join("db/seeds.rb")

    expected_counts.each do |table, expected|
      actual = ActiveRecord::Base.connection.select_value(
        "SELECT COUNT(*) FROM #{table}"
      ).to_i

      expect(actual).to eq(expected)
    end
  end

    it "aborts when database contains incomplete data" do
        expected_counts = {
      "offices" => 10,
      "employees" => 30,
      "product_lines" =>10,
      "products" => 120,
      "customers" => 132,
      "orders" => 426,
      "payments" => 373,
      "order_details" => 3996
    }
  expect {
    load Rails.root.join("db/seeds.rb")
  }.to raise_error(
    RuntimeError,
    /Database contains incomplete or unexpected Classic Models data/
  )
    end

  it "skips import when database is already populated" do
    load Rails.root.join("db/seeds.rb")
  expect {
    load Rails.root.join("db/seeds.rb")
  }.to output(
    "Classic Models data is already loaded. Skipping seeds.\n"
  ).to_stdout
    end

end
