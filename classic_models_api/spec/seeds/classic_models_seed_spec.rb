require "rails_helper"
RSpec.describe "Classic Models Seeds" do
  before do
    ActiveRecord::Base.connection.execute("DELETE FROM order_details")
    ActiveRecord::Base.connection.execute("DELETE FROM payments")
    ActiveRecord::Base.connection.execute("DELETE FROM orders")
    ActiveRecord::Base.connection.execute("DELETE FROM customers")
    ActiveRecord::Base.connection.execute("DELETE FROM products")
    ActiveRecord::Base.connection.execute("DELETE FROM product_lines")
    ActiveRecord::Base.connection.execute("DELETE FROM employees")
    ActiveRecord::Base.connection.execute("DELETE FROM offices")
  end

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
    connection = ActiveRecord::Base.connection
    expected_counts.each do |table, expected|
      actual = connection.select_value(
        "SELECT COUNT(*) FROM #{connection.quote_table_name(table)}"
      ).to_i
      expect(actual).to eq(expected)
    end
  end

  it "skips import when database is already populated" do
    load Rails.root.join("db/seeds.rb")
  expect {
    load Rails.root.join("db/seeds.rb")
  }.to output(
    "Classic Models data is already loaded. Skipping seeds.\n"
  ).to_stdout
  end

  it "aborts when database contains incomplete data" do
    expect {
      connection = ActiveRecord::Base.connection
      connection.execute(<<~SQL)
        insert  into offices (office_code,city,phone,address_line_1,state,country,postal_code,territory)#{' '}
        values ('Test','Test City','+1 111 111 111','Test street','Test','test','11111','NA')
      SQL
      load Rails.root.join("db/seeds.rb")
    }.to raise_error(
      RuntimeError,
      /Database contains incomplete or unexpected Classic Models data/
    )
  end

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
    connection = ActiveRecord::Base.connection
    expected_counts.each do |table, expected|
      actual = connection.select_value(
        "SELECT COUNT(*) FROM #{connection.quote_table_name(table)}"
      ).to_i
      expect(actual).to eq(expected)
    end
  end
end
