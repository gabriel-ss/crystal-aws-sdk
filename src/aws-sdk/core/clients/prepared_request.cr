require "http/headers"
require "uri/params"
require "../endpoint_resolver"

# A request built from an operation input but not yet dispatched: the
# parts an operation would pass to `exec`, captured for the presigner.
# Generated `_<op>_request_parts(input)` helpers return one.
struct AWS::PreparedRequest(T)
  getter http_method : String
  getter operation_name : String
  getter path : String
  getter headers : ::HTTP::Headers
  getter params : ::URI::Params
  # T is the service's `Client::EndpointParams`.
  getter endpoint_params : T
  # `staticContextParams` values, kept apart from `endpoint_params` so they
  # take precedence over `contextParam` values (Smithy rules-engine
  # parameter precedence).
  getter static_endpoint_params : T
  # Expanded Smithy `@endpoint(hostPrefix:)`, prepended to the resolved
  # host before signing. nil for operations without the trait.
  getter host_prefix : String?
  # Hashed into the canonical request by the non-S3 presigner (S3 uses
  # `UNSIGNED-PAYLOAD`). Omitted, the empty-payload hash applies.
  getter body : String | Bytes | ::IO?
  # Signed into the presigned URL; a request sent with a different
  # Content-Type fails with SignatureDoesNotMatch.
  getter content_type : String?

  def initialize(
    @http_method : String,
    @operation_name : String,
    @path : String,
    @headers : ::HTTP::Headers,
    @params : ::URI::Params,
    @endpoint_params : T,
    @host_prefix : String? = nil,
    @static_endpoint_params : T = T.new,
    @body : String | Bytes | ::IO? = nil,
    @content_type : String? = nil,
  )
  end
end
