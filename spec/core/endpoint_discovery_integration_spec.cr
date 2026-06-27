require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/timestreamwrite"
require "../../src/aws-sdk/dynamodb"

# Endpoint discovery through generated clients: TimestreamWrite (required)
# and DynamoDB (preferred). The data-plane request must go to the host
# `DescribeEndpoints` returned. The discovery cache is per Client, so each
# example starts empty.

private def static_credentials
  AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
end

describe "Endpoint discovery — TimestreamWrite (required mode)" do
  it "fetches DescribeEndpoints on first call and routes the data-plane op to the discovered host" do
    describe_endpoints_calls = 0
    write_records_host = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        target = request.headers["X-Amz-Target"]?
        case target
        when "Timestream_20181101.DescribeEndpoints"
          describe_endpoints_calls += 1
          ::HTTP::Client::Response.new(
            200,
            body: %({"Endpoints":[{"Address":"data.us-east-1.timestream.amazonaws.com","CachePeriodInMinutes":1440}]}),
            headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"},
          )
        when "Timestream_20181101.CreateDatabase"
          write_records_host = request.headers["Host"]?
          ::HTTP::Client::Response.new(
            200,
            body: "{}",
            headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"},
          )
        else
          ::HTTP::Client::Response.new(400, body: %({"__type":"UnknownOperationException","message":"#{target}"}))
        end
      end

      client = AWS::TimestreamWrite::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
      ))
      client.create_database(AWS::TimestreamWrite::CreateDatabaseRequest.new(database_name: "test-db"))
    end

    describe_endpoints_calls.should eq(1)
    write_records_host.should eq("data.us-east-1.timestream.amazonaws.com")
  end

  it "uses the cached endpoint for a second call within TTL — no second DescribeEndpoints fetch" do
    describe_endpoints_calls = 0
    create_database_count = 0

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        target = request.headers["X-Amz-Target"]?
        case target
        when "Timestream_20181101.DescribeEndpoints"
          describe_endpoints_calls += 1
          ::HTTP::Client::Response.new(
            200,
            body: %({"Endpoints":[{"Address":"data.us-east-1.timestream.amazonaws.com","CachePeriodInMinutes":1440}]}),
            headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"},
          )
        when "Timestream_20181101.CreateDatabase"
          create_database_count += 1
          ::HTTP::Client::Response.new(200, body: "{}", headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"})
        else
          ::HTTP::Client::Response.new(400, body: "{}")
        end
      end

      client = AWS::TimestreamWrite::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
      ))
      client.create_database(AWS::TimestreamWrite::CreateDatabaseRequest.new(database_name: "t1"))
      client.create_database(AWS::TimestreamWrite::CreateDatabaseRequest.new(database_name: "t2"))
    end

    describe_endpoints_calls.should eq(1)
    create_database_count.should eq(2)
  end
end

describe "Endpoint discovery — DynamoDB (preferred mode)" do
  it "default config does NOT call DescribeEndpoints (opt-in only)" do
    describe_endpoints_calls = 0
    list_tables_calls = 0

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        target = request.headers["X-Amz-Target"]?
        if target == "DynamoDB_20120810.DescribeEndpoints"
          describe_endpoints_calls += 1
          ::HTTP::Client::Response.new(200, body: %({"Endpoints":[{"Address":"discovered.dynamodb.us-east-1.amazonaws.com","CachePeriodInMinutes":1440}]}))
        elsif target == "DynamoDB_20120810.ListTables"
          list_tables_calls += 1
          ::HTTP::Client::Response.new(200, body: %({"TableNames":[]}))
        else
          ::HTTP::Client::Response.new(400, body: "{}")
        end
      end

      client = AWS::DynamoDB::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
      ))
      client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
    end

    describe_endpoints_calls.should eq(0)
    list_tables_calls.should eq(1)
  end

  it "config.endpoint_discovery_enabled = true triggers discovery" do
    describe_endpoints_calls = 0
    list_tables_host = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        target = request.headers["X-Amz-Target"]?
        case target
        when "DynamoDB_20120810.DescribeEndpoints"
          describe_endpoints_calls += 1
          ::HTTP::Client::Response.new(200, body: %({"Endpoints":[{"Address":"opted-in.dynamodb.us-east-1.amazonaws.com","CachePeriodInMinutes":1440}]}))
        when "DynamoDB_20120810.ListTables"
          list_tables_host = request.headers["Host"]?
          ::HTTP::Client::Response.new(200, body: %({"TableNames":[]}))
        else
          ::HTTP::Client::Response.new(400, body: "{}")
        end
      end

      client = AWS::DynamoDB::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_discovery_enabled: true,
      ))
      client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
    end

    describe_endpoints_calls.should eq(1)
    list_tables_host.should eq("opted-in.dynamodb.us-east-1.amazonaws.com")
  end
end

# Each Client has its own discovery cache: clients with different regions or
# endpoints but the same credentials must not share discovered hosts.
describe "Endpoint discovery — per-Client cache isolation" do
  it "two clients with different configs do NOT share discovered hosts" do
    config_a = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: static_credentials,
      endpoint_discovery_enabled: true,
    )
    config_b = AWS::Config.new(
      region: "eu-west-1",
      credentials_provider: static_credentials,
      endpoint_discovery_enabled: true,
    )
    client_a = AWS::DynamoDB::Client.new(config_a)
    client_b = AWS::DynamoDB::Client.new(config_b)

    client_a.endpoint_discovery_cache.object_id.should_not eq(client_b.endpoint_discovery_cache.object_id)

    # Seed a's cache with a sentinel; b's cache stays empty.
    client_a.endpoint_discovery_cache.put(
      AWS::EndpointDiscovery::Cache.compose_key("AKIDEXAMPLE"),
      "a-only.example.com",
      10.minutes,
    )
    client_a.endpoint_discovery_cache.size.should eq(1)
    client_b.endpoint_discovery_cache.size.should eq(0)
  end
end
