require "../spec_helper"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/dynamodb"

# `<op>_pages` / `<op>_each_item` on the real client, with the op stubbed via
# `aws-sdk/testing`. `ListTables` is paginated by ExclusiveStartTableName →
# LastEvaluatedTableName, items TableNames.
describe "AWS::DynamoDB pagination" do
  before_each { AWS::DynamoDB::Client.reset_stubs }

  it "loops list_tables until LastEvaluatedTableName is nil" do
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    pages = [
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["A", "B"],
        last_evaluated_table_name: "B",
      ),
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["C", "D"],
        last_evaluated_table_name: "D",
      ),
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["E"],
        last_evaluated_table_name: nil,
      ),
    ]
    cursor = 0
    AWS::DynamoDB::Client.stub_list_tables do |_|
      page = pages[cursor]
      cursor += 1
      page
    end

    all_pages = client.list_tables_pages(AWS::DynamoDB::ListTablesRequest.new).to_a

    all_pages.size.should eq(3)
    all_pages.map(&.table_names).should eq([["A", "B"], ["C", "D"], ["E"]])
  end

  it "threads the previous page's outputToken back through inputToken" do
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    cursor = 0
    tokens_received = [] of ::String?
    AWS::DynamoDB::Client.stub_list_tables do |input|
      tokens_received << input.exclusive_start_table_name
      cursor += 1
      case cursor
      when 1 then AWS::DynamoDB::ListTablesResponse.new(table_names: ["A"], last_evaluated_table_name: "A")
      when 2 then AWS::DynamoDB::ListTablesResponse.new(table_names: ["B"], last_evaluated_table_name: "B")
      else        AWS::DynamoDB::ListTablesResponse.new(table_names: ["C"], last_evaluated_table_name: nil)
      end
    end

    client.list_tables_pages(AWS::DynamoDB::ListTablesRequest.new).to_a

    tokens_received.should eq([nil, "A", "B"])
  end

  it "list_tables_each_item flat_maps across pages into a single String iterator" do
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    pages = [
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["alpha", "beta"],
        last_evaluated_table_name: "beta",
      ),
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["gamma"],
        last_evaluated_table_name: nil,
      ),
    ]
    cursor = 0
    AWS::DynamoDB::Client.stub_list_tables do |_|
      page = pages[cursor]
      cursor += 1
      page
    end

    items = client.list_tables_each_item(AWS::DynamoDB::ListTablesRequest.new).to_a
    items.should eq(["alpha", "beta", "gamma"])
  end

  it "treats an empty items list within a page as no-op (not a terminator)" do
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    pages = [
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ([] of ::String),
        last_evaluated_table_name: "cursor",
      ),
      AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["only"],
        last_evaluated_table_name: nil,
      ),
    ]
    cursor = 0
    AWS::DynamoDB::Client.stub_list_tables do |_|
      page = pages[cursor]
      cursor += 1
      page
    end

    client.list_tables_each_item(AWS::DynamoDB::ListTablesRequest.new).to_a.should eq(["only"])
  end

  it "treats a nil items list (the codegened default for absent fields) as empty" do
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    AWS::DynamoDB::Client.stub_list_tables do |_|
      AWS::DynamoDB::ListTablesResponse.new(table_names: nil, last_evaluated_table_name: nil)
    end

    client.list_tables_each_item(AWS::DynamoDB::ListTablesRequest.new).to_a.should be_empty
  end

  it "scan_pages threads a Hash-typed token (ExclusiveStartKey) across pages" do
    # The input token here is a Hash, not a String: compile and runtime coverage.
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    cursor = 0
    tokens_received = [] of ::Hash(::String, AWS::DynamoDB::AttributeValue::Type)?
    AWS::DynamoDB::Client.stub_scan do |input|
      tokens_received << input.exclusive_start_key
      cursor += 1
      case cursor
      when 1
        AWS::DynamoDB::ScanResponse.new(
          items: [{"pk" => AWS::DynamoDB::AttributeValue.s("a")}],
          last_evaluated_key: {"pk" => AWS::DynamoDB::AttributeValue.s("a")},
        )
      else
        AWS::DynamoDB::ScanResponse.new(
          items: [{"pk" => AWS::DynamoDB::AttributeValue.s("b")}],
          last_evaluated_key: nil,
        )
      end
    end

    pages = client.scan_pages(AWS::DynamoDB::ScanRequest.new(table_name: "T")).to_a

    pages.size.should eq(2)
    tokens_received[0].should be_nil
    tokens_received[1].not_nil!["pk"].as_s.should eq("a")
  end

  it "scan_pages treats an empty Hash token as the terminator" do
    # Services send an empty token instead of omitting it; empty ends pagination.
    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    AWS::DynamoDB::Client.stub_scan do |_|
      AWS::DynamoDB::ScanResponse.new(
        items: [{"pk" => AWS::DynamoDB::AttributeValue.s("only")}],
        last_evaluated_key: {} of ::String => AWS::DynamoDB::AttributeValue::Type,
      )
    end

    client.scan_pages(AWS::DynamoDB::ScanRequest.new(table_name: "T")).to_a.size.should eq(1)
  end
end
