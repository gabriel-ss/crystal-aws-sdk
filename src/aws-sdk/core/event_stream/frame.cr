# One decoded message of the AWS event-stream wire protocol
# (`application/vnd.amazon.eventstream`).
#
# Wire layout (big-endian throughout):
#
#   +-----------+-----------+--------------+
#   | Total len | Hdrs len  | Prelude CRC32|   12-byte prelude
#   |   4 B     |   4 B     |     4 B      |
#   +-----------+-----------+--------------+
#   |               Headers (Hdrs len bytes)               |
#   +------------------------------------------------------+
#   |               Payload (Total - 12 - Hdrs - 4)        |
#   +------------------------------------------------------+
#   |               Message CRC32 (4 B)                    |
#   +------------------------------------------------------+
#
# Each header: name length (1 byte), UTF-8 name, value type tag (1 byte),
# value.
#
# Standard headers:
#
#   :message-type    "event" | "exception" | "error"
#   :event-type      the Smithy union variant name
#   :content-type    payload media type
#   :exception-type  modeled error name (message-type=exception)
#   :error-code      error code (message-type=error)
#   :error-message   error message
module AWS::Core::EventStream
  # Every header value type the wire format defines.
  alias HeaderValue = Bool | Int8 | Int16 | Int32 | Int64 | Bytes | String | Time | UUID

  enum HeaderType : UInt8
    BoolTrue  = 0
    BoolFalse = 1
    Byte      = 2
    Int16     = 3
    Int32     = 4
    Int64     = 5
    ByteArray = 6
    String    = 7
    Timestamp = 8
    UUID      = 9
  end

  # One frame: headers and the raw payload (JSON, binary or empty, depending
  # on the event).
  struct Frame
    getter headers : Hash(String, HeaderValue)
    getter payload : Bytes

    def initialize(@headers : Hash(String, HeaderValue), @payload : Bytes)
    end

    # Standard headers; nil when absent or not a string.
    def message_type : String?
      header_string(":message-type")
    end

    def event_type : String?
      header_string(":event-type")
    end

    def content_type : String?
      header_string(":content-type")
    end

    def exception_type : String?
      header_string(":exception-type")
    end

    def error_code : String?
      header_string(":error-code")
    end

    def error_message : String?
      header_string(":error-message")
    end

    private def header_string(name : String) : String?
      value = @headers[name]?
      value.is_a?(String) ? value : nil
    end
  end
end
