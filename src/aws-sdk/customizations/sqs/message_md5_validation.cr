require "digest/md5"
require "../../sqs/client"
require "../../sqs/shapes"

# SQS message-body MD5 check (not modeled in Smithy). `SendMessage`,
# `SendMessageBatch` and `ReceiveMessage` responses carry `MD5OfMessageBody`;
# a mismatch with the body sent or received raises `MessageMD5MismatchError`
# (with `entry_id` for batch entries, matched by `Id`). Like Go's SDK, only
# the body is checked: attribute MD5s need SQS's attribute encoding, and
# `MD5OfMessageAttributes` is left for callers to compare. Error responses
# are not checked.

class AWS::SQS::MessageMD5MismatchError < ::AWS::Error
  getter operation : String
  getter entry_id : String?
  getter message_id : String?
  getter expected : String
  getter computed : String

  def initialize(@operation : String, @expected : String, @computed : String, *, @entry_id : String? = nil, @message_id : String? = nil)
    tag = @entry_id.nil? ? "" : " (batch entry #{@entry_id.inspect})"
    ident = @message_id.nil? ? "" : " message #{@message_id.inspect}"
    super("SQS #{@operation}#{tag} MD5 mismatch#{ident}: expected #{@expected.inspect}, computed #{@computed.inspect}")
  end
end

class AWS::SQS::Client
  def send_message(input : ::AWS::SQS::SendMessageRequest) : ::AWS::SQS::SendMessageResponse
    response = previous_def
    validate_body_md5!("SendMessage", input.message_body, response.md5_of_message_body, message_id: response.message_id)
    response
  end

  def send_message_batch(input : ::AWS::SQS::SendMessageBatchRequest) : ::AWS::SQS::SendMessageBatchResponse
    response = previous_def
    successful = response.successful
    return response if successful.nil? || successful.empty?
    entries = input.entries
    return response if entries.nil?
    by_id = {} of ::String => ::AWS::SQS::SendMessageBatchResultEntry
    successful.each do |result|
      if id = result.id
        by_id[id] = result
      end
    end
    entries.each do |entry|
      entry_id = entry.id
      next if entry_id.nil?
      result = by_id[entry_id]?
      next if result.nil?
      validate_body_md5!(
        "SendMessageBatch",
        entry.message_body,
        result.md5_of_message_body,
        entry_id: entry_id,
        message_id: result.message_id,
      )
    end
    response
  end

  def receive_message(input : ::AWS::SQS::ReceiveMessageRequest) : ::AWS::SQS::ReceiveMessageResponse
    response = previous_def
    messages = response.messages
    return response if messages.nil?
    messages.each do |message|
      validate_body_md5!(
        "ReceiveMessage",
        message.body,
        message.md5_of_body,
        message_id: message.message_id,
      )
    end
    response
  end

  private def validate_body_md5!(operation : ::String, body : ::String?, returned_md5 : ::String?, *, entry_id : ::String? = nil, message_id : ::String? = nil) : Nil
    return if body.nil?
    return if returned_md5.nil?
    computed = ::Digest::MD5.hexdigest(body)
    return if computed == returned_md5
    raise ::AWS::SQS::MessageMD5MismatchError.new(
      operation, returned_md5, computed,
      entry_id: entry_id, message_id: message_id,
    )
  end
end
