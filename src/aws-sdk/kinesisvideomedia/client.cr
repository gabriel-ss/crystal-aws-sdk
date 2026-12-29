require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KinesisVideoMedia
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("kinesisvideo", config, sdk_id: "Kinesis Video Media")
    end

    # Use this API to retrieve media content from a Kinesis video stream. In
    # the request, you identify the stream name or stream Amazon Resource
    # Name (ARN), and the starting chunk. Kinesis Video Streams then returns
    # a stream of chunks in order by fragment number.
    #
    # **Note:**
    #
    # You must first call the `GetDataEndpoint` API to get an endpoint. Then
    # send the `GetMedia` requests to this endpoint using the
    # [--endpoint-url
    # parameter](https://docs.aws.amazon.com/cli/latest/reference/).
    #
    # When you put media data (fragments) on a stream, Kinesis Video Streams
    # stores each incoming fragment and related metadata in what is called a
    # "chunk." For more information, see
    # [PutMedia](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/API_dataplane_PutMedia.html).
    # The `GetMedia` API returns a stream of these chunks starting from the
    # chunk that you specify in the request.
    #
    # The following limits apply when using the `GetMedia` API:
    #
    # - A client can call `GetMedia` up to five times per second per stream.
    # - Kinesis Video Streams sends media data at a rate of up to 25
    #   megabytes per second (or 200 megabits per second) during a
    #   `GetMedia` session.
    #
    # **Note:**
    #
    # If an error is thrown after invoking a Kinesis Video Streams media
    # API, in addition to the HTTP status code and the response body, it
    # includes the following pieces of information:
    #
    # - `x-amz-ErrorType` HTTP header – contains a more specific error
    #   type in addition to what the HTTP status code provides.
    # - `x-amz-RequestId` HTTP header – if you want to report an issue to
    #   AWS, the support team can better diagnose the problem if given the
    #   Request Id.
    #
    # Both the HTTP status code and the ErrorType header can be utilized to
    # make programmatic decisions about whether errors are retry-able and
    # under what conditions, as well as provide information on what actions
    # the client programmer might need to take in order to successfully try
    # again.
    #
    # For more information, see the **Errors** section at the bottom of this
    # topic, as well as [Common
    # Errors](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/CommonErrors.html).
    def get_media(input : GetMediaRequest, &__user_block : GetMediaResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/getMedia"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "GetMedia", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::KinesisVideoMedia::Client::EndpointParams.new, static_endpoint_params: ::AWS::KinesisVideoMedia::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetMediaResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ClientLimitExceededException"     then raise ClientLimitExceededException.from_response(__response, __err_body)
          when "ConnectionLimitExceededException" then raise ConnectionLimitExceededException.from_response(__response, __err_body)
          when "InvalidArgumentException"         then raise InvalidArgumentException.from_response(__response, __err_body)
          when "InvalidEndpointException"         then raise InvalidEndpointException.from_response(__response, __err_body)
          when "NotAuthorizedException"           then raise NotAuthorizedException.from_response(__response, __err_body)
          when "ResourceNotFoundException"        then raise ResourceNotFoundException.from_response(__response, __err_body)
          else                                         raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_media, ::AWS::KinesisVideoMedia::GetMediaRequest, ::AWS::KinesisVideoMedia::GetMediaResponse)

    def get_media(input : GetMediaRequest) : GetMediaResponse
      input.validate! if @config.validate_input?
      path = "/getMedia"
      headers = input.make_headers
      body = input.to_json
      __captured : GetMediaResponse? = nil
      stream_exec("POST", path, "GetMedia", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::KinesisVideoMedia::Client::EndpointParams.new, static_endpoint_params: ::AWS::KinesisVideoMedia::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetMediaResponse.from_streaming_response(__response)
          if __body = __resp.payload
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.payload = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ClientLimitExceededException"     then raise ClientLimitExceededException.from_response(__response, __err_body)
          when "ConnectionLimitExceededException" then raise ConnectionLimitExceededException.from_response(__response, __err_body)
          when "InvalidArgumentException"         then raise InvalidArgumentException.from_response(__response, __err_body)
          when "InvalidEndpointException"         then raise InvalidEndpointException.from_response(__response, __err_body)
          when "NotAuthorizedException"           then raise NotAuthorizedException.from_response(__response, __err_body)
          when "ResourceNotFoundException"        then raise ResourceNotFoundException.from_response(__response, __err_body)
          else                                         raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_media, ::AWS::KinesisVideoMedia::GetMediaRequest, ::AWS::KinesisVideoMedia::GetMediaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_media_request_parts(input : GetMediaRequest) : ::AWS::PreparedRequest(::AWS::KinesisVideoMedia::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/getMedia"
      ::AWS::PreparedRequest(::AWS::KinesisVideoMedia::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "GetMedia",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::KinesisVideoMedia::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    OPERATIONS = {
      {name: :get_media, input: GetMediaRequest, output: GetMediaResponse, kind: :streaming},
    }
  end
end
