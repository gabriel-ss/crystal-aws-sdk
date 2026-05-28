require "../../spec_helper"
require "../../../src/aws-sdk/s3"

# The bare accessor of an optional field returns `T?` and never raises; the
# `!` variant raises `MissingRequiredFieldError` on nil.

describe "optional field accessors" do
  it "return nil from the bare accessor when the field was not populated" do
    # `delete_marker` is absent on an ordinary GetObject response.
    response = AWS::S3::GetObjectResponse.new
    response.delete_marker.should be_nil
    response.accept_ranges.should be_nil
  end
end

# Bang accessors raise only on nil, not on a populated `false` (S3's
# `InventoryConfiguration#is_enabled` is a required Bool).
describe "required field bang accessor" do
  it "returns `false` from the bang accessor on a populated required Bool" do
    cfg = AWS::S3::InventoryConfiguration.new(
      id: "test",
      is_enabled: false,
      destination: AWS::S3::InventoryDestination.new,
      included_object_versions: "All",
      schedule: AWS::S3::InventorySchedule.new,
    )
    cfg.is_enabled.should be_false
    cfg.is_enabled!.should be_false
  end

  it "raises MissingRequiredFieldError on the bang accessor when the required Bool is genuinely nil" do
    cfg = AWS::S3::InventoryConfiguration.new
    expect_raises(AWS::MissingRequiredFieldError, /is_enabled/) do
      cfg.is_enabled!
    end
  end

  # The bang accessor and `@required` input validation share one error
  # class, and callers also use `!` on optional response members, so the
  # message does not claim the field is required.
  it "phrases the error without asserting the field is required" do
    resp = AWS::S3::GetObjectResponse.new
    ex = expect_raises(AWS::MissingRequiredFieldError) { resp.delete_marker! }
    ex.field.should eq("delete_marker")
    ex.message.not_nil!.should contain("delete_marker")
    ex.message.not_nil!.should contain("is missing")
    ex.message.not_nil!.should_not contain("required field")
  end
end
