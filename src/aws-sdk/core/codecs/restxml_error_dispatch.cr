require "xml"
require "./xml_cursor"

# Reads fields from restXml error envelopes, either
# `<ErrorResponse><Error><Code>…</Code></Error><RequestId>…</RequestId></ErrorResponse>`
# or S3's bare `<Error><Code>…</Code><RequestId>…</RequestId></Error>`.
module AWS::Core::RestXmlErrorDispatch
  extend self

  # The envelope's `<Code>`, or nil for a body without one (including empty
  # or malformed bodies).
  def code_from(body : String?) : String?
    named_field_from(body, "Code")
  end

  # True when the root element is `<Error>` or `<ErrorResponse>`, whether or
  # not it has a `<Code>`.
  def has_error_envelope?(body : String?) : Bool
    return false if body.nil? || body.empty?
    reader = ::XML::Reader.new(body)
    loop do
      return false unless reader.read
      break if reader.node_type.element?
    end
    local = AWS::Core::XML.local_name(reader)
    local == "ErrorResponse" || local == "Error"
  rescue ::XML::Error
    false
  end

  # The envelope's `<Message>`, for the catch-all `ServiceError`.
  def message_from(body : String?) : String?
    named_field_from(body, "Message")
  end

  # The body's `<RequestId>`, beside or inside `<Error>`; some restXml
  # responses carry it only in the body, not in `x-amz-request-id`.
  def request_id_from(body : String?) : String?
    return if body.nil? || body.empty?
    begin
      reader = ::XML::Reader.new(body)
      loop do
        return unless reader.read
        break if reader.node_type.element?
      end
      case AWS::Core::XML.local_name(reader)
      when "ErrorResponse"
        # Prefer RequestId beside Error (the restXml position) over one
        # nested inside it.
        nested_request_id : String? = nil
        direct_request_id : String? = nil
        AWS::Core::XML.each_child_element(reader) do |name|
          if name == "RequestId" && direct_request_id.nil?
            direct_request_id = AWS::Core::XML.read_text(reader)
          elsif name == "Error" && nested_request_id.nil?
            nested_request_id = extract_named_under_error(reader, "RequestId")
          else
            AWS::Core::XML.skip_element(reader)
          end
        end
        direct_request_id || nested_request_id
      when "Error"
        extract_named_under_error(reader, "RequestId")
      end
    rescue ::XML::Error
      nil
    end
  end

  private def named_field_from(body : String?, target : String) : String?
    return if body.nil? || body.empty?
    begin
      reader = ::XML::Reader.new(body)
      loop do
        return unless reader.read
        break if reader.node_type.element?
      end
      case AWS::Core::XML.local_name(reader)
      when "ErrorResponse" then extract_named_under_error_response(reader, target)
      when "Error"         then extract_named_under_error(reader, target)
      end
    rescue ::XML::Error
      nil
    end
  end

  # Reads `target` from the first `<Error>` under `<ErrorResponse>`.
  private def extract_named_under_error_response(reader : ::XML::Reader, target : String) : String?
    result : String? = nil
    AWS::Core::XML.each_child_element(reader) do |name|
      if name == "Error" && result.nil?
        result = extract_named_under_error(reader, target)
      else
        AWS::Core::XML.skip_element(reader)
      end
    end
    result
  end

  # Walks `<Error>`'s children, returning the first `<target>` text.
  private def extract_named_under_error(reader : ::XML::Reader, target : String) : String?
    result : String? = nil
    AWS::Core::XML.each_child_element(reader) do |name|
      if name == target && result.nil?
        result = AWS::Core::XML.read_text(reader)
      else
        AWS::Core::XML.skip_element(reader)
      end
    end
    result
  end
end
