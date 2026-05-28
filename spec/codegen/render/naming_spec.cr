require "../../spec_helper"
require "../../../src/codegen/render/naming"

# `Naming.enum_member_name` follows smithy-go / smithy-rs naming:
#   1. Split the member key on non-alphanumeric runs.
#   2. Word boundaries at digit→upper; lower→upper unless the rest of the
#      segment is uppercase (`MySQL`); upper→upper when the next char is
#      lowercase (`SQL|Database`).
#   3. Title-case each word (`SQL` → `Sql`).
#   4. Concatenate; prefix `_` if the result starts with a digit.
describe AWS::Codegen::Render::Naming do
  describe ".enum_member_name" do
    it "splits camelCase word boundaries — `eyeLeft` → `EyeLeft`" do
      # Rekognition LandmarkType.
      AWS::Codegen::Render::Naming.enum_member_name("eyeLeft").should eq("EyeLeft")
    end

    it "preserves internal word boundaries in `s3_ObjectCreated_CompleteMultipartUpload`" do
      # S3 event names; each `_` segment keeps its PascalCase boundaries.
      AWS::Codegen::Render::Naming.enum_member_name("s3_ObjectCreated_CompleteMultipartUpload").should eq(
        "S3ObjectCreatedCompleteMultipartUpload"
      )
    end

    it "handles digit → upper as an unconditional boundary — `x509Subject` → `X509Subject`" do
      # RolesAnywhere CertificateField.
      AWS::Codegen::Render::Naming.enum_member_name("x509Subject").should eq("X509Subject")
    end

    it "keeps trailing acronyms glued at lower → upper — `MySQL` → `Mysql`" do
      # Trailing uppercase after lowercase is an acronym, not a new word (as smithy-rs).
      AWS::Codegen::Render::Naming.enum_member_name("MySQL").should eq("Mysql")
      AWS::Codegen::Render::Naming.enum_member_name("MYSQL").should eq("Mysql")
    end

    it "splits at upper → upper with lower-next — `SQLDatabase` → `SqlDatabase`" do
      AWS::Codegen::Render::Naming.enum_member_name("SQLDatabase").should eq("SqlDatabase")
      AWS::Codegen::Render::Naming.enum_member_name("VolumeIOPSExceeded").should eq("VolumeIopsExceeded")
      AWS::Codegen::Render::Naming.enum_member_name("CPUUtilization").should eq("CpuUtilization")
    end

    it "handles SCREAMING_SNAKE — `STANDARD_IA` → `StandardIa`" do
      # S3 storage class.
      AWS::Codegen::Render::Naming.enum_member_name("STANDARD_IA").should eq("StandardIa")
      AWS::Codegen::Render::Naming.enum_member_name("TCP_UDP").should eq("TcpUdp")
    end

    it "handles digit-splayed SCREAMING_SNAKE — `ML_G5_12XLARGE` → `MlG512Xlarge`" do
      # SageMaker instance type, matching the Rust SDK.
      AWS::Codegen::Render::Naming.enum_member_name("ML_G5_12XLARGE").should eq("MlG512Xlarge")
      AWS::Codegen::Render::Naming.enum_member_name("ML_G5_2XLARGE").should eq("MlG52Xlarge")
    end

    it "leaves already-PascalCase alnum-only keys untouched" do
      AWS::Codegen::Render::Naming.enum_member_name("VisibilityTimeout").should eq("VisibilityTimeout")
      AWS::Codegen::Render::Naming.enum_member_name("AwsDynamodbTable").should eq("AwsDynamodbTable")
    end

    it "collapses underscore-mixed PascalCase — `Not_Applicable` → `NotApplicable`" do
      # ConfigService status enum; Rust and Go also drop the underscore.
      AWS::Codegen::Render::Naming.enum_member_name("Not_Applicable").should eq("NotApplicable")
      AWS::Codegen::Render::Naming.enum_member_name("Insufficient_Data").should eq("InsufficientData")
    end

    it "handles digit-prefixed alnum keys — `v1Token` → `V1Token`" do
      AWS::Codegen::Render::Naming.enum_member_name("v1Token").should eq("V1Token")
      AWS::Codegen::Render::Naming.enum_member_name("v2Token").should eq("V2Token")
    end

    it "handles trailing pure-digit — `AES256` → `Aes256`, `HEV1` → `Hev1`" do
      # A trailing digit run has no case, so no boundary.
      AWS::Codegen::Render::Naming.enum_member_name("AES256").should eq("Aes256")
      AWS::Codegen::Render::Naming.enum_member_name("HEV1").should eq("Hev1")
    end

    it "prefixes an underscore when the result would start with a digit" do
      # Crystal constants can't start with a digit.
      AWS::Codegen::Render::Naming.enum_member_name("256bit").should eq("_256bit")
    end
  end

  describe ".accessor_name" do
    # The `_v` suffix avoids collisions with `Object` methods (`hash`), Crystal
    # pseudo-methods (`is_a?`), and methods every generated struct defines
    # (`validate!`, `make_headers`, `initialize`).

    it "suffixes _v on an Object-method collision (`hash`)" do
      AWS::Codegen::Render::Naming.accessor_name("hash").should eq("hash_v")
    end

    it "suffixes _v on a codegen-emitted-method collision (`validate`)" do
      # A member named `validate` would clash with the struct's `validate!`.
      AWS::Codegen::Render::Naming.accessor_name("validate").should eq("validate_v")
    end

    it "suffixes _v on other codegen-emitted method names" do
      AWS::Codegen::Render::Naming.accessor_name("make_headers").should eq("make_headers_v")
      AWS::Codegen::Render::Naming.accessor_name("initialize").should eq("initialize_v")
      AWS::Codegen::Render::Naming.accessor_name("to_json").should eq("to_json_v")
    end

    it "leaves non-colliding names untouched" do
      AWS::Codegen::Render::Naming.accessor_name("bucket_name").should eq("bucket_name")
      AWS::Codegen::Render::Naming.accessor_name("region").should eq("region")
    end
  end
end
