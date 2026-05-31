require "./pipeline"
require "../codecs/restxml_error_dispatch"

# S3's `CompleteMultipartUpload`, `CopyObject` and `UploadPartCopy` can
# answer `200 OK` and then report an error in the body. This rewrites such
# 2xx responses to 500 so `RestXmlErrorDispatch` raises the typed error and
# the retry middleware classifies it. It looks at the body's root element, for
# any non-streaming operation; streaming responses are skipped.
class AWS::S3Http200ErrorsMiddleware < AWS::Middleware::Base
  UTF8_BOM = "\xEF\xBB\xBF"
  # Empty bodies are an error only for these: other operations (HEAD) can
  # legitimately return an empty 200.
  EMPTY_BODY_ERROR_OPERATIONS = {"CompleteMultipartUpload", "CopyObject", "UploadPartCopy"}
  EMPTY_BODY_ERROR_ENVELOPE   = <<-XML
    <?xml version="1.0" encoding="UTF-8"?>
    <Error><Code>InternalError</Code><Message>S3 returned an empty 2xx body on a CompleteMultipartUpload/CopyObject/UploadPartCopy operation. This is the documented keep-alive-drop failure mode and is safe to retry.</Message></Error>
    XML

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    response = next_call.call(context)
    return response unless response.success?
    return response if context.traits.response_streaming?
    body = response.body
    # An empty body here means the connection closed after the status line.
    # A synthetic `InternalError` makes it retryable, as Go's
    # `HandleResponseErrorWith200Status` does.
    if (body.nil? || body.strip.empty?) && EMPTY_BODY_ERROR_OPERATIONS.includes?(context.operation)
      return ::HTTP::Client::Response.new(
        500,
        body: EMPTY_BODY_ERROR_ENVELOPE,
        headers: response.headers,
      )
    end
    return response unless rewrite_to_5xx?(body)
    ::HTTP::Client::Response.new(
      500,
      body: body,
      headers: response.headers,
    )
  end

  # True for an error root or truncated XML: a document that doesn't parse to
  # its end means the connection dropped, and 500 gets it retried. Non-XML
  # bodies pass through.
  private def rewrite_to_5xx?(body : String) : Bool
    body = strip_utf8_bom(body)
    return false unless body.lstrip.starts_with?('<')
    AWS::Core::RestXmlErrorDispatch.has_error_envelope?(body) || !parses_to_root?(body)
  end

  # Slices bytes: `String#[]` indexes characters, and the BOM is one.
  private def strip_utf8_bom(body : String) : String
    return body unless body.starts_with?(UTF8_BOM)
    String.new(body.to_slice[UTF8_BOM.bytesize..])
  end

  # True when `body` parses to a natural end of document. On truncated
  # input libxml2's `read` returns false with `node_type` still on the last
  # opened element; at a real EOF `node_type` is `NONE`.
  private def parses_to_root?(body : String) : Bool
    reader = ::XML::Reader.new(body)
    saw_element = false
    loop do
      break unless reader.read
      saw_element = true if reader.node_type.element?
    end
    return false unless saw_element
    reader.node_type.none?
  rescue ::XML::Error
    false
  end
end
