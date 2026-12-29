require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WorkMailMessageFlow
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("workmailmessageflow", config, sdk_id: "WorkMailMessageFlow")
    end

    # Retrieves the raw content of an in-transit email message, in MIME
    # format.
    def get_raw_message_content(input : GetRawMessageContentRequest, &__user_block : GetRawMessageContentResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/messages/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.message_id, "GetRawMessageContentRequest", "message_id")))}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetRawMessageContent", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::WorkMailMessageFlow::Client::EndpointParams.new, static_endpoint_params: ::AWS::WorkMailMessageFlow::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetRawMessageContentResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_raw_message_content, ::AWS::WorkMailMessageFlow::GetRawMessageContentRequest, ::AWS::WorkMailMessageFlow::GetRawMessageContentResponse)

    def get_raw_message_content(input : GetRawMessageContentRequest) : GetRawMessageContentResponse
      input.validate! if @config.validate_input?
      path = {"/messages/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.message_id, "GetRawMessageContentRequest", "message_id")))}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetRawMessageContentResponse? = nil
      stream_exec("GET", path, "GetRawMessageContent", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::WorkMailMessageFlow::Client::EndpointParams.new, static_endpoint_params: ::AWS::WorkMailMessageFlow::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetRawMessageContentResponse.from_streaming_response(__response)
          if __body = __resp.message_content
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.message_content = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_raw_message_content, ::AWS::WorkMailMessageFlow::GetRawMessageContentRequest, ::AWS::WorkMailMessageFlow::GetRawMessageContentResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_raw_message_content_request_parts(input : GetRawMessageContentRequest) : ::AWS::PreparedRequest(::AWS::WorkMailMessageFlow::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/messages/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.message_id, "GetRawMessageContentRequest", "message_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::WorkMailMessageFlow::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetRawMessageContent",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::WorkMailMessageFlow::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Updates the raw content of an in-transit email message, in MIME
    # format.
    #
    # This example describes how to update in-transit email message. For
    # more information and examples for using this API, see [Updating
    # message content with AWS
    # Lambda](https://docs.aws.amazon.com/workmail/latest/adminguide/update-with-lambda.html).
    #
    # **Note:**
    #
    # Updates to an in-transit message only appear when you call
    # `PutRawMessageContent` from an AWS Lambda function configured with a
    # synchronous [Run
    # Lambda](https://docs.aws.amazon.com/workmail/latest/adminguide/lambda.html#synchronous-rules)
    # rule. If you call `PutRawMessageContent` on a delivered or sent
    # message, the message remains unchanged, even though
    # [GetRawMessageContent](https://docs.aws.amazon.com/workmail/latest/APIReference/API_messageflow_GetRawMessageContent.html)
    # returns an updated message.
    rest_operation put_raw_message_content, "PutRawMessageContent", ::AWS::WorkMailMessageFlow::PutRawMessageContentRequest, ::AWS::WorkMailMessageFlow::PutRawMessageContentResponse, "POST", "/messages/{messageId}", path_shape: "PutRawMessageContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidContentLocation, MessageFrozen, MessageRejected, ResourceNotFoundException]

    OPERATIONS = {
      {name: :get_raw_message_content, input: GetRawMessageContentRequest, output: GetRawMessageContentResponse, kind: :streaming},
      {name: :put_raw_message_content, input: PutRawMessageContentRequest, output: PutRawMessageContentResponse, kind: :request},
    }
  end
end
