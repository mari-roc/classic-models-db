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

connection = ActiveRecord::Base.connection

counts = expected_counts.keys.to_h do |table|
  count = connection.select_value(
    "SELECT COUNT(*) FROM #{connection.quote_table_name(table)}"
  ).to_i

  [ table, count ]
end

if counts == expected_counts
  puts "Classic Models data is already loaded. Skipping seeds."
elsif counts.values.all?(&:zero?)
  sql_file = Rails.root.join("db/seeds/inserts_data.sql")

  ActiveRecord::Base.transaction do
    connection.execute(File.read(sql_file))

    expected_counts.each do |table, expected|
      actual = connection.select_value(
        "SELECT COUNT(*) FROM #{connection.quote_table_name(table)}"
      ).to_i

      raise "Unexpected record count for #{table}" unless actual == expected
    end
  end

  puts "Classic Models data imported successfully."
else
  raise "Database contains incomplete or unexpected Classic Models data. Seeds aborted."
end
