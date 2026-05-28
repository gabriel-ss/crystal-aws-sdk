require "spec"
require "../../../src/codegen/render/io_rename"

# Suffix rewriting only; `compute_operation_io_renames` is exercised by
# regenerating the services (`scripts/compile_check_fleet.sh`).

private alias R = AWS::Codegen::Render

describe R do
  describe ".rewrite_io_suffix" do
    it "maps Input → Request" do
      R.rewrite_io_suffix("GetItemInput", "Request").should eq("GetItemRequest")
    end

    it "is identity for Request → Request (already canonical)" do
      R.rewrite_io_suffix("GetItemRequest", "Request").should eq("GetItemRequest")
    end

    it "maps Output → Response" do
      R.rewrite_io_suffix("GetItemOutput", "Response").should eq("GetItemResponse")
    end

    it "maps Result → Response (the SQS pattern)" do
      R.rewrite_io_suffix("SendMessageResult", "Response").should eq("SendMessageResponse")
    end

    it "is identity for Response → Response (already canonical)" do
      R.rewrite_io_suffix("PublishResponse", "Response").should eq("PublishResponse")
    end

    it "returns nil when no recognized suffix is present" do
      # Not an I/O shape; nested types keep their names.
      R.rewrite_io_suffix("User", "Request").should be_nil
      R.rewrite_io_suffix("Endpoint", "Response").should be_nil
    end

    it "only matches the trailing suffix, not substrings" do
      R.rewrite_io_suffix("RequestId", "Request").should be_nil
    end

    it "rewrites the trailing `Output` of a shared `*InputOutput` shape" do
      # Protocol-test `*InputOutput` shapes end in `Output`; skipping them is
      # `compute_operation_io_renames`' job.
      R.rewrite_io_suffix("JsonEnumsInputOutput", "Response").should eq("JsonEnumsInputResponse")
    end
  end
end
