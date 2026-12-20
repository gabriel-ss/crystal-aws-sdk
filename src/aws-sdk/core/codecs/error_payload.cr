require "json"
require "xml"
require "./xml_cursor"

# Tolerant decoding of a modeled error's payload from an error
# response body. A server may signal the error type through a header
# alone and send an empty or unparseable body, so every reader falls
# back to the payload's empty value (every payload member is nilable)
# instead of masking the error with a parse failure.
module AWS::Core::ErrorPayload
  # JSON protocols: the body is the payload object.
  def self.json(type : T.class, body : String) : T forall T
    return T.new if body.empty?
    T.new(::JSON::PullParser.new(body))
  rescue ::JSON::ParseException
    T.new
  end

  # awsQuery (`<ErrorResponse><Error>…`) and ec2Query
  # (`<Response><Errors><Error>…`). The first `<Error>` wins, as in
  # the client's envelope parser, so the payload and the envelope's
  # code / message / request id describe the same error.
  # https://smithy.io/2.0/aws/protocols/aws-ec2-query-protocol.html#operation-error-serialization
  def self.query(type : T.class, body : String, *, ec2 : Bool) : T forall T
    payload = T.new
    begin
      reader = ::XML::Reader.new(body)
      parsed = false
      if ec2
        ::AWS::Core::XML.at_root(reader, "Response") do
          ::AWS::Core::XML.each_child_element(reader) do |name|
            if name == "Errors"
              ::AWS::Core::XML.each_child_element(reader) do |error_name|
                if error_name == "Error" && !parsed
                  payload = T.from_xml(reader)
                  parsed = true
                else
                  ::AWS::Core::XML.skip_element(reader)
                end
              end
            else
              ::AWS::Core::XML.skip_element(reader)
            end
          end
        end
      else
        ::AWS::Core::XML.at_root(reader, "ErrorResponse") do
          ::AWS::Core::XML.each_child_element(reader) do |name|
            if name == "Error" && !parsed
              payload = T.from_xml(reader)
              parsed = true
            else
              ::AWS::Core::XML.skip_element(reader)
            end
          end
        end
      end
    rescue ::XML::Error
    end
    payload
  end
end
