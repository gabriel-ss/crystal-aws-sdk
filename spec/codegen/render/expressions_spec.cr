require "spec"
# Requires only the pure helpers, not the Smithy model layer (codegen and
# runtime conflict on JSON::Serializable in one process).
require "../../../src/codegen/render/expressions"

private alias R = AWS::Codegen::Render

describe R do
  describe ".ec2_query_default_name" do
    it "capitalizes the first letter (ec2Query is PascalCase on the wire)" do
      R.ec2_query_default_name("instanceId").should eq("InstanceId")
    end

    it "is identity for already-capitalized input" do
      R.ec2_query_default_name("ImageId").should eq("ImageId")
    end

    it "is identity for empty input" do
      R.ec2_query_default_name("").should eq("")
    end

    it "preserves subsequent characters verbatim" do
      R.ec2_query_default_name("vCPU_count").should eq("VCPU_count")
    end
  end

  describe ".qualify_in_module" do
    it "prepends ::AWS::<module>:: when the name isn't already absolute" do
      R.qualify_in_module("FooStruct", "DynamoDB").should eq("::AWS::DynamoDB::FooStruct")
    end

    it "is identity for an already-absolutely-qualified name" do
      # Avoids producing `::AWS::Module::::Time`.
      R.qualify_in_module("::Time", "DynamoDB").should eq("::Time")
      R.qualify_in_module("::JSON::Any", "Lambda").should eq("::JSON::Any")
    end

    it "prepends a single `::` for Crystal prelude types Nil and Bytes" do
      # Prelude types outside the AWS namespace.
      R.qualify_in_module("Nil", "S3").should eq("::Nil")
      R.qualify_in_module("Bytes", "S3").should eq("::Bytes")
    end
  end

  describe ".canonicalize_name (default path — sdkId-style)" do
    it "drops the Smithy namespace prefix" do
      R.canonicalize_name("com.amazonaws.dynamodb#Table").should eq("Table")
    end

    it "strips internal spaces (sdkId can carry them)" do
      # sdkIds like `"API Gateway"` become the module name `APIGateway`.
      R.canonicalize_name("API Gateway").should eq("APIGateway")
      R.canonicalize_name("Direct Connect").should eq("DirectConnect")
    end

    it "strips leading underscores (Smithy allows them; Crystal constants don't)" do
      R.canonicalize_name("_PrivateType").should eq("PrivateType")
    end

    it "uppercases the first character" do
      R.canonicalize_name("foo").should eq("Foo")
    end

    it "preserves uppercase initials" do
      R.canonicalize_name("ALPHA").should eq("ALPHA")
      R.canonicalize_name("AccessKey").should eq("AccessKey")
    end

    it "handles an empty post-prefix segment without crashing" do
      R.canonicalize_name("foo.bar#").should eq("")
    end
  end

  describe ".crystal_string_literal" do
    # Every model-authored string spliced into generated source goes through
    # this helper. JSON escaping alone doesn't cover Crystal's `#{}`
    # interpolation or an unbalanced `"`.

    it "escapes `#{...}` interpolation sequences" do
      # Spliced raw, this would evaluate `whoami` in the generated code.
      R.crystal_string_literal(%("injected \#{whoami} tail")).should eq(
        %("injected \\\#{whoami} tail")
      )
    end

    it "escapes embedded double quotes" do
      R.crystal_string_literal(%("hi \\"there\\" ok")).should eq(
        %("hi \\"there\\" ok")
      )
    end

    it "escapes backslashes" do
      R.crystal_string_literal(%("a\\\\b")).should eq(%("a\\\\b"))
    end

    it "is a valid Crystal literal for a plain ASCII default" do
      R.crystal_string_literal(%("hello")).should eq(%("hello"))
    end

    it "handles the empty string" do
      R.crystal_string_literal(%("")).should eq(%(""))
    end
  end
end
