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
        insert into offices (office_code,city,phone,address_line_1,state,country,postal_code,territory)
        values ('Test','Test City','+1 111 111 111','Test street','Test','test','11111','NA')
      SQL
      load Rails.root.join("db/seeds.rb")
    }.to raise_error(
      RuntimeError,
      /Database contains incomplete or unexpected Classic Models data/
    )
  end

  it "generates new IDs after importing seeds" do
  load Rails.root.join("db/seeds.rb")

  last_employee_number = Employee.maximum(:employee_number)
  last_customer_number = Customer.maximum(:customer_number)
  last_order_number = Order.maximum(:order_number)

  employee = Employee.create!(
    last_name: "Test",
    first_name: "Sequence",
    extension: "x1234",
    email: "sequence@test.com",
    office_code: Office.first.office_code,
    reports_to: nil,
    job_title: "Test"
  )

  customer = Customer.create!(
    customer_name: "Sequence Test",
    contact_last_name: "Test",
    contact_first_name: "Sequence",
    phone: "123456789",
    address_line_1: "Test Street",
    city: "São Paulo",
    state: "SP",
    postal_code: "00000-000",
    country: "Brazil",
    sales_rep_employee_number: employee.employee_number,
    credit_limit: 1000
  )

  order = Order.create!(
    order_date: Date.current,
    required_date: Date.current + 7.days,
    status: "In Process",
    customer_number: customer.customer_number
  )

  expect(employee.employee_number).to be > last_employee_number
  expect(customer.customer_number).to be > last_customer_number
  expect(order.order_number).to be > last_order_number
  end
end
