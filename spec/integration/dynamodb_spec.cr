require "./spec_helper"

# awsJson1.0: a private table's item lifecycle (put → get → delete),
# a waiter, and a modeled error that carries fields.

if Integration.enabled?
  describe "AWS::DynamoDB integration" do
    client = AWS::DynamoDB::Client.new(Integration.config)

    it "creates a table, puts an item, gets it back, deletes it" do
      table = Integration.unique("crystal-sdk-test")

      client.create_table(AWS::DynamoDB::CreateTableRequest.new(
        table_name: table,
        attribute_definitions: [
          AWS::DynamoDB::AttributeDefinition.new(attribute_name: "id", attribute_type: "S"),
        ],
        key_schema: [
          AWS::DynamoDB::KeySchemaElement.new(attribute_name: "id", key_type: "HASH"),
        ],
        billing_mode: "PAY_PER_REQUEST",
      ))

      begin
        client.wait_until_table_exists(
          AWS::DynamoDB::DescribeTableRequest.new(table_name: table),
          max_attempts: 10,
          max_wait: 1.minute,
        )

        # Union factories return `Type`, so the Hash literal infers `Hash(String, Type)`.
        client.put_item(AWS::DynamoDB::PutItemRequest.new(
          table_name: table,
          item: {
            "id"   => AWS::DynamoDB::AttributeValue.s("user-1"),
            "name" => AWS::DynamoDB::AttributeValue.s("Phreddy"),
            "age"  => AWS::DynamoDB::AttributeValue.n("42"),
          },
        ))

        get_resp = client.get_item(AWS::DynamoDB::GetItemRequest.new(
          table_name: table,
          key: {
            "id" => AWS::DynamoDB::AttributeValue.s("user-1"),
          },
          consistent_read: true,
        ))

        # `as_s` raises `TypeCastError` on another variant; `as_s?` returns nil.
        item = get_resp.item.not_nil!
        item["name"].as_s.should eq("Phreddy")
        item["age"].as_n.should eq("42")

        client.delete_item(AWS::DynamoDB::DeleteItemRequest.new(
          table_name: table,
          key: {"id" => AWS::DynamoDB::AttributeValue.s("user-1")},
        ))

        gone = client.get_item(AWS::DynamoDB::GetItemRequest.new(
          table_name: table,
          key: {"id" => AWS::DynamoDB::AttributeValue.s("user-1")},
          consistent_read: true,
        ))
        gone.item.should be_nil
      ensure
        client.delete_table(AWS::DynamoDB::DeleteTableRequest.new(table_name: table)) rescue nil
      end
    end

    it "raises ConditionalCheckFailedException carrying the existing item" do
      table = Integration.unique("crystal-sdk-test")
      client.create_table(
        table_name: table,
        attribute_definitions: [AWS::DynamoDB::AttributeDefinition.new(attribute_name: "id", attribute_type: "S")],
        key_schema: [AWS::DynamoDB::KeySchemaElement.new(attribute_name: "id", key_type: "HASH")],
        billing_mode: "PAY_PER_REQUEST",
      )
      begin
        client.wait_until_table_exists(AWS::DynamoDB::DescribeTableRequest.new(table_name: table), max_attempts: 10, max_wait: 1.minute)
        item = {"id" => AWS::DynamoDB::AttributeValue.s("user-1"), "name" => AWS::DynamoDB::AttributeValue.s("Phreddy")}
        client.put_item(table_name: table, item: item)

        error = expect_raises(AWS::DynamoDB::ConditionalCheckFailedException) do
          client.put_item(
            table_name: table,
            item: item,
            condition_expression: "attribute_not_exists(id)",
            return_values_on_condition_check_failure: "ALL_OLD",
          )
        end
        error.payload.item.not_nil!["name"].as_s.should eq("Phreddy")
      ensure
        client.delete_table(table_name: table) rescue nil
      end
    end
  end
end
