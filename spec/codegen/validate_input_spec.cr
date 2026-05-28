require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/accessanalyzer"
require "../../src/aws-sdk/bedrockruntime"
require "../../src/aws-sdk/drs"
require "../../src/aws-sdk/dynamodb"
require "../../src/aws-sdk/restjsonprotocol"
require "../../src/aws-sdk/s3"

# Every generated operation calls `input.validate!` (when
# `config.validate_input?`) before dispatch, raising
# `MissingRequiredFieldError` for a nil `@required` member, as the other
# AWS SDKs do.

private def s3_config(*, validate_input : Bool = true)
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    validate_input: validate_input,
  )
end

describe "AWS::Config#validate_input" do
  it "raises MissingRequiredFieldError before dispatch when a @required field is nil" do
    client = AWS::S3::Client.new(s3_config)

    ex = expect_raises(AWS::MissingRequiredFieldError) do
      client.head_bucket(AWS::S3::HeadBucketRequest.new)
    end

    ex.field.should eq("bucket")
    ex.shape.should eq("HeadBucketRequest")
  end

  # A structure without the `@input` trait still validates its `@required` members.
  it "raises for non-@input shapes whose members are bare @required" do
    req = AWS::AccessAnalyzer::ApplyArchiveRuleRequest.new
    ex = expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
    ex.field.should eq("analyzer_arn")
    ex.shape.should eq("ApplyArchiveRuleRequest")
  end

  it "raises on the SECOND required field once the first is populated" do
    req = AWS::AccessAnalyzer::ApplyArchiveRuleRequest.new(analyzer_arn: "arn:aws:access-analyzer:::analyzer/x")
    ex = expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
    ex.field.should eq("rule_name")
  end

  it "lets a fully-populated non-@input request through validation cleanly" do
    req = AWS::AccessAnalyzer::ApplyArchiveRuleRequest.new(
      analyzer_arn: "arn:aws:access-analyzer:::analyzer/x",
      rule_name: "rule-1",
    )
    req.validate!
  end

  describe "nested struct validation" do
    it "recurses into a nested @required Structure member" do
      # The nested InventoryConfiguration is missing its own required members.
      req = AWS::S3::PutBucketInventoryConfigurationRequest.new(
        bucket: "b",
        id: "i",
        inventory_configuration: AWS::S3::InventoryConfiguration.new,
      )
      ex = expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
      ex.shape.should eq("InventoryConfiguration")
    end

    it "passes when nested @required fields are all populated" do
      req = AWS::S3::PutBucketInventoryConfigurationRequest.new(
        bucket: "b",
        id: "i",
        inventory_configuration: AWS::S3::InventoryConfiguration.new(
          destination: AWS::S3::InventoryDestination.new(
            s3_bucket_destination: AWS::S3::InventoryS3BucketDestination.new(
              bucket: "arn:aws:s3:::reports",
              format: AWS::S3::InventoryFormat::Csv,
            ),
          ),
          is_enabled: true,
          id: "i",
          included_object_versions: AWS::S3::InventoryIncludedObjectVersions::All,
          schedule: AWS::S3::InventorySchedule.new(frequency: AWS::S3::InventoryFrequency::Daily),
        ),
      )
      req.validate!
    end
  end

  it "lets a fully-populated request through validation cleanly" do
    client = AWS::S3::Client.new(s3_config)
    seen = false

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        seen = true
        ::HTTP::Client::Response.new(200, body: "")
      end

      client.head_bucket(AWS::S3::HeadBucketRequest.new(bucket: "my-bucket"))
    end

    seen.should be_true
  end

  # Smithy requires `@httpLabel` members to be `@required`, so the path-label
  # guard applies whether or not the request shape has the `@input` trait.
  # Without it a nil label would render as an empty path segment.
  describe "@httpLabel guard fires on non-@input shapes" do
    it "raises typed MissingRequiredFieldError when nil flows into a path label with validate_input: false" do
      client = AWS::Drs::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        validate_input: false,
      ))

      ex = expect_raises(AWS::MissingRequiredFieldError) do
        # `resourceArn` is @required + @httpLabel; the shape has no `@input`.
        client.list_tags_for_resource(AWS::Drs::ListTagsForResourceRequest.new)
      end
      ex.field.should eq("resource_arn")
      ex.shape.should eq("ListTagsForResourceRequest")
    end

    it "the same guard fires through the kwargs overload" do
      # The kwargs overload expands to the same label chain.
      client = AWS::Drs::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        validate_input: false,
      ))

      ex = expect_raises(AWS::MissingRequiredFieldError) do
        client.list_tags_for_resource(resource_arn: nil)
      end
      ex.field.should eq("resource_arn")
    end
  end

  # Smithy endpoint traits: "clients MUST fail if any hostPrefix label is
  # empty or null".
  describe "hostPrefix labels reject empty strings" do
    it "raises on a @hostLabel member set to \"\"" do
      req = AWS::RestJsonProtocol::HostLabelRequest.new(label: "")
      ex = expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
      ex.field.should eq("label")
    end

    it "still raises on a nil @hostLabel member" do
      req = AWS::RestJsonProtocol::HostLabelRequest.new
      expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
    end

    it "passes for a non-empty @hostLabel" do
      AWS::RestJsonProtocol::HostLabelRequest.new(label: "valid").validate!
    end
  end

  # Host-prefix codegen wraps `@hostLabel` members in
  # `required_non_blank_field!`, so the check does not depend on `validate_input`.
  describe "@hostLabel empty-string rejection bypasses validate_input: false" do
    it "raises typed MissingRequiredFieldError when an empty @hostLabel reaches dispatch with validate_input: false" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        validate_input: false,
      ))

      ex = expect_raises(AWS::MissingRequiredFieldError) do
        client.endpoint_with_host_label_operation(label: "")
      end
      ex.field.should eq("label")
      ex.shape.should eq("HostLabelInput")
    end

    it "still raises on a nil @hostLabel" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        validate_input: false,
      ))

      ex = expect_raises(AWS::MissingRequiredFieldError) do
        client.endpoint_with_host_label_operation(AWS::RestJsonProtocol::HostLabelRequest.new)
      end
      ex.field.should eq("label")
    end
  end

  # Smithy rules-engine parameters: required `@contextParam` strings reject
  # empty and all-whitespace values. DynamoDB `CreateTableRequest.table_name`
  # is bound to the `ResourceArn` contextParam.
  describe "required @contextParam strings reject empty/whitespace" do
    it "raises on empty string for a required contextParam-bound field" do
      req = AWS::DynamoDB::CreateTableRequest.new(table_name: "")
      ex = expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
      ex.field.should eq("table_name")
    end

    it "raises on all-whitespace for a required contextParam-bound field" do
      req = AWS::DynamoDB::CreateTableRequest.new(table_name: "   ")
      ex = expect_raises(AWS::MissingRequiredFieldError) { req.validate! }
      ex.field.should eq("table_name")
    end

    it "passes when the required contextParam-bound field is a real value" do
      AWS::DynamoDB::CreateTableRequest.new(table_name: "my-table").validate!
    end
  end
end

# The validator recurses compositionally through containers of unions and
# unions of containers. BedrockRuntime `Message.content` is a
# `List<ContentBlock>`, a union with struct-payload variants.

describe "validator recurses through List(Union)" do
  it "raises when a nested ToolUseBlock is missing required fields" do
    incomplete = AWS::BedrockRuntime::ToolUseBlock.new # tool_use_id, name, input all nil
    message = AWS::BedrockRuntime::Message.new(
      role: AWS::BedrockRuntime::ConversationRole::User,
      content: [AWS::BedrockRuntime::ContentBlock.tool_use(incomplete)] of AWS::BedrockRuntime::ContentBlock::Type,
    )

    expect_raises(AWS::MissingRequiredFieldError, /tool_use_id|name|input/) do
      message.validate!
    end
  end

  it "passes when the nested ToolUseBlock is complete" do
    complete = AWS::BedrockRuntime::ToolUseBlock.new(
      tool_use_id: "id",
      name: "n",
      input: AWS::Document.new({} of String => AWS::Document),
    )
    message = AWS::BedrockRuntime::Message.new(
      role: AWS::BedrockRuntime::ConversationRole::User,
      content: [AWS::BedrockRuntime::ContentBlock.tool_use(complete)] of AWS::BedrockRuntime::ContentBlock::Type,
    )

    message.validate!
  end
end

# `validate!` recurses into the active union variant's struct payload, as
# Go's generated validators do. S3 `UpdateObjectEncryptionRequest`:
# `ObjectEncryption` has an `SSEKMS` variant whose `kms_key_arn` is
# `@required`.

describe "validate! recurses into union variants" do
  it "raises when the active SSEKMS variant's required kms_key_arn is missing" do
    inner = AWS::S3::SSEKMSEncryption.new # all fields nil
    req = AWS::S3::UpdateObjectEncryptionRequest.new(
      bucket: "b",
      key: "k",
      object_encryption: AWS::S3::ObjectEncryption.ssekms(inner),
    )

    expect_raises(AWS::MissingRequiredFieldError, /kms_key_arn/) do
      req.validate!
    end
  end

  it "passes validation when the SSEKMS variant's required field is set" do
    inner = AWS::S3::SSEKMSEncryption.new(kms_key_arn: "arn:aws:kms:us-east-1:123:key/abc")
    req = AWS::S3::UpdateObjectEncryptionRequest.new(
      bucket: "b",
      key: "k",
      object_encryption: AWS::S3::ObjectEncryption.ssekms(inner),
    )

    req.validate!
  end

  it "skips validation on the Unknown forward-compat variant" do
    # Unknown has no payload; the case dispatch has no arm for it.
    req = AWS::S3::UpdateObjectEncryptionRequest.new(
      bucket: "b",
      key: "k",
      object_encryption: AWS::S3::ObjectEncryption::Unknown.new,
    )
    req.validate!
  end
end

# `@input` makes every member implicitly `@clientOptional`, so the
# `@httpPayload` accessor is the nilable one: an omitted payload sends an
# empty body instead of raising NilAssertionError.

describe "S3 @httpPayload accessor honors @clientOptional folding" do
  it "DeleteObjects emits the empty-body fallback when `delete:` is omitted (no NilAssertionError)" do
    # Skip input validation so the request reaches the serializer.
    client = AWS::S3::Client.new(s3_config(validate_input: false))
    captured_body : ::String? = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_body = StubHTTP.body(request)
        ::HTTP::Client::Response.new(200, body: "<DeleteResult/>", headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      end

      client.delete_objects(AWS::S3::DeleteObjectsRequest.new(bucket: "b"))
    end

    captured_body.should eq("")
  end

  it "DeleteObjects emits the structured XML body when `delete:` IS supplied" do
    client = AWS::S3::Client.new(s3_config)
    captured_body : ::String? = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_body = StubHTTP.body(request)
        ::HTTP::Client::Response.new(200, body: "<DeleteResult/>", headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      end

      client.delete_objects(AWS::S3::DeleteObjectsRequest.new(
        bucket: "b",
        delete: AWS::S3::Delete.new(objects: [
          AWS::S3::ObjectIdentifier.new(key: "k1"),
        ]),
      ))
    end

    captured_body.not_nil!.should contain("<Delete")
    captured_body.not_nil!.should contain("<Key>k1</Key>")
  end
end
