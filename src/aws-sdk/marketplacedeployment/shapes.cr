require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceDeployment
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier for the resource associated with the error.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request configuration has conflicts. For details, see the
  # accompanying error message.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Contains the deployment configuration settings for the Data as a Service
  # delivery option, including the fulfillment URL that AWS Marketplace
  # redirects buyers to after they subscribe.
  class DataAsAServiceConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTPS URL that AWS Marketplace redirects buyers to after they
    # subscribe to the product. The value must be a valid URI that uses the
    # HTTPS scheme. Maximum length: 2,048 characters.
    member fulfillment_url : ::String, "fulfillmentUrl", required: true

    define_shape_methods
  end

  # The delivery option type of a deployment configuration.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDeployment::DeliveryOptionType, DeliveryOptionType,
    {DataAsAService, "data-as-a-service", "The Data as a Service delivery option."},
  )

  # The deployment configuration. Exactly one member must be set, and it must
  # match the delivery option type.
  module DeploymentConfigurationDetail
    module Readers
      define_variant_readers(
        {as_data_as_a_service, Variants::DataAsAService, AWS::MarketplaceDeployment::DataAsAServiceConfigurationDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The deployment configuration settings for the Data as a Service
      # delivery option, including the fulfillment URL that AWS Marketplace
      # redirects buyers to after they subscribe.
      class DataAsAService
        getter value : AWS::MarketplaceDeployment::DataAsAServiceConfigurationDetail

        def initialize(@value : AWS::MarketplaceDeployment::DataAsAServiceConfigurationDetail)
        end

        include Readers
        override_variant_reader(as_data_as_a_service, AWS::MarketplaceDeployment::DataAsAServiceConfigurationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDeployment::DataAsAServiceConfigurationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DataAsAService | Unknown

    define_variant_factories(
      {data_as_a_service, DataAsAService, AWS::MarketplaceDeployment::DataAsAServiceConfigurationDetail},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "dataAsAService" then Variants::DataAsAService.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DeploymentConfigurationDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DeploymentConfigurationDetail",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DataAsAService then "dataAsAService"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDeployment::DeploymentConfigurationDetail::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceDeployment::DeploymentConfigurationDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDeployment::DeploymentConfigurationDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDeployment::DeploymentConfigurationDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDeployment::DeploymentConfigurationDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # The error code that describes why a deployment configuration job failed.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDeployment::DeploymentConfigurationJobErrorCode, DeploymentConfigurationJobErrorCode,
    {FulfillmentUrlUnreachable, "FULFILLMENT_URL_UNREACHABLE", "AWS Marketplace couldn't reach the fulfillment URL when it validated the\ndeployment configuration. The URL returned no HTTP response, for example\nbecause of a Domain Name System (DNS) failure, a refused connection, an\nuntrusted or mismatched Transport Layer Security (TLS) certificate, or a\ntimeout. Verify that the fulfillment URL is publicly reachable over HTTPS\nand responding, and then start a new job."},
    {InternalError, "INTERNAL_ERROR", "An internal error occurred. Start a new job."},
    {EndpointInvalid, "ENDPOINT_INVALID", "The fulfillment URL isn't a valid absolute HTTPS URL, or it points to a\nnetwork location that AWS Marketplace doesn't allow, such as a private or\nloopback address. Correct the fulfillment URL, and then start a new job. A\nnew job with the same URL fails again."},
  )

  # The status of a deployment configuration job.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDeployment::DeploymentConfigurationJobStatus, DeploymentConfigurationJobStatus,
    {InProgress, "IN_PROGRESS", "The job is running."},
    {Succeeded, "SUCCEEDED", "The job finished, and its configuration is now the active deployment\nconfiguration."},
    {Failed, "FAILED", "The job failed. The active deployment configuration didn't change. For\ndetails, see `errorCode` and `message`."},
  )

  # Contains summary information about a deployment configuration job,
  # including its identifier, status, configuration, and creation time.
  class DeploymentConfigurationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deployment configuration job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The status of the deployment configuration job.
    member status : (AWS::MarketplaceDeployment::DeploymentConfigurationJobStatus | ::String), "status", converter: AWS::MarketplaceDeployment::Converters::DeploymentConfigurationJobStatus, required: true

    # **Required.**
    # The deployment configuration submitted with the job.
    member configuration : AWS::MarketplaceDeployment::DeploymentConfigurationDetail::Type, "configuration", converter: AWS::MarketplaceDeployment::DeploymentConfigurationDetail, required: true

    # **Required.**
    # The date and time when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The shape containing the requested deployment parameter name and
  # secretString.
  #
  # **Note:**
  #
  # To support AWS CloudFormation dynamic references to this resource using
  # Quick Launch, this value must match a parameter defined in the
  # CloudFormation template provided to buyers.
  class DeploymentParameterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The desired name of the deployment parameter. This is the identifier
    # on which deployment parameters are keyed for a given buyer and
    # product. If this name matches an existing deployment parameter, this
    # request will update the existing resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The text to encrypt and store in the secret.
    member secret_string : ::String, "secretString", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", secret_string="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDeploymentConfigurationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "catalog", ignore_serialize: true, required: true, http: {location: :label, wire: "catalog"}

    # **Required.**
    # The ID of the AWS Marketplace product, for example
    # `prod-1234567890abc`.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The delivery option type of the deployment configuration.
    member delivery_option_type : (AWS::MarketplaceDeployment::DeliveryOptionType | ::String), "deliveryOptionType", converter: AWS::MarketplaceDeployment::Converters::DeliveryOptionType, ignore_serialize: true, required: true, http: {location: :label, wire: "deliveryOptionType"}

    # **Required.**
    # The unique identifier of the deployment configuration job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetDeploymentConfigurationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deployment configuration job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The deployment configuration submitted with the job.
    member configuration : AWS::MarketplaceDeployment::DeploymentConfigurationDetail::Type, "configuration", converter: AWS::MarketplaceDeployment::DeploymentConfigurationDetail, required: true

    # **Required.**
    # The status of the deployment configuration job.
    member status : (AWS::MarketplaceDeployment::DeploymentConfigurationJobStatus | ::String), "status", converter: AWS::MarketplaceDeployment::Converters::DeploymentConfigurationJobStatus, required: true

    # **Required.**
    # The date and time when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Resource Name (ARN) of the deployment configuration. This
    # field is present only when the job status is `SUCCEEDED`.
    member configuration_arn : ::String, "configurationArn"

    # The date and time when the job reached the `SUCCEEDED` or `FAILED`
    # status.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The error code that describes why the job failed. This field is
    # present only when the job status is `FAILED`.
    member error_code : (AWS::MarketplaceDeployment::DeploymentConfigurationJobErrorCode | ::String), "errorCode", converter: AWS::MarketplaceDeployment::Converters::DeploymentConfigurationJobErrorCode

    # A message that describes why the job failed. This field is present
    # only when the job status is `FAILED`.
    member message : ::String, "message"

    define_shape_methods
  end

  class GetDeploymentConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "catalog", ignore_serialize: true, required: true, http: {location: :label, wire: "catalog"}

    # **Required.**
    # The ID of the AWS Marketplace product, for example
    # `prod-1234567890abc`.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The delivery option type of the deployment configuration.
    member delivery_option_type : (AWS::MarketplaceDeployment::DeliveryOptionType | ::String), "deliveryOptionType", converter: AWS::MarketplaceDeployment::Converters::DeliveryOptionType, ignore_serialize: true, required: true, http: {location: :label, wire: "deliveryOptionType"}

    define_shape_methods
  end

  class GetDeploymentConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The active deployment configuration.
    member configuration : AWS::MarketplaceDeployment::DeploymentConfigurationDetail::Type, "configuration", converter: AWS::MarketplaceDeployment::DeploymentConfigurationDetail, required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # There was an internal service exception.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListDeploymentConfigurationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "catalog", ignore_serialize: true, required: true, http: {location: :label, wire: "catalog"}

    # **Required.**
    # The ID of the AWS Marketplace product, for example
    # `prod-1234567890abc`.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The delivery option type of the deployment configuration.
    member delivery_option_type : (AWS::MarketplaceDeployment::DeliveryOptionType | ::String), "deliveryOptionType", converter: AWS::MarketplaceDeployment::Converters::DeliveryOptionType, ignore_serialize: true, required: true, http: {location: :label, wire: "deliveryOptionType"}

    # The maximum number of jobs to return in a single page. Valid values
    # are 1 through 100. The default is 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDeploymentConfigurationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of deployment configuration job summaries, ordered from newest
    # to oldest.
    member jobs : ::Array(AWS::MarketplaceDeployment::DeploymentConfigurationJobSummary), "jobs", required: true

    # The token for the next page of results. This value is absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to list tags
    # on.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of key-value pairs, where each pair represents a tag present on
    # the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutDeploymentParameterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "catalog", ignore_serialize: true, required: true, http: {location: :label, wire: "catalog"}

    # **Required.**
    # The product for which AWS Marketplace will save secrets for the
    # buyer’s account.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The deployment parameter targeted to the acceptor of an agreement for
    # which to create the AWS Secrets Manager resource.
    member deployment_parameter : AWS::MarketplaceDeployment::DeploymentParameterInput, "deploymentParameter", required: true

    # A map of key-value pairs, where each pair represents a tag saved to
    # the resource. Tags will only be applied for create operations, and
    # they'll be ignored if the resource already exists.
    member tags : ::Hash(::String, ::String), "tags"

    # The date when deployment parameters expire and are scheduled for
    # deletion.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::DateTimeStringConverter

    # The idempotency token for deployment parameters. A unique identifier
    # for the new version.
    #
    # **Note:**
    #
    # This field is not required if you're calling using an AWS SDK.
    # Otherwise, a `clientToken` must be provided with the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", product_id="
      @product_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", deployment_parameter="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class PutDeploymentParameterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the deployment
    # parameter resource you want to create or update.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The unique identifier of the deployment parameter.
    member deployment_parameter_id : ::String, "deploymentParameterId", required: true

    # A map of key-value pairs, where each pair represents a tag saved to
    # the resource. Tags will only be applied for create operations, and
    # they'll be ignored if the resource already exists.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource wasn't found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of requests per account has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class StartDeploymentConfigurationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "catalog", ignore_serialize: true, required: true, http: {location: :label, wire: "catalog"}

    # **Required.**
    # The ID of the AWS Marketplace product, for example
    # `prod-1234567890abc`.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The delivery option type of the deployment configuration.
    member delivery_option_type : (AWS::MarketplaceDeployment::DeliveryOptionType | ::String), "deliveryOptionType", converter: AWS::MarketplaceDeployment::Converters::DeliveryOptionType, ignore_serialize: true, required: true, http: {location: :label, wire: "deliveryOptionType"}

    # **Required.**
    # The deployment configuration to publish.
    member configuration : AWS::MarketplaceDeployment::DeploymentConfigurationDetail::Type, "configuration", converter: AWS::MarketplaceDeployment::DeploymentConfigurationDetail, required: true

    # A map of key-value pairs, where each pair represents a tag to apply to
    # the deployment configuration. Only the request that creates the
    # deployment configuration can apply tags. If the deployment
    # configuration already exists, a request that includes one or more tags
    # fails with a `ValidationException`. To change tags on an existing
    # deployment configuration, use `TagResource` and `UntagResource`.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same token and the same input, the service returns the
    # original job instead of starting a new one. If you reuse a token with
    # different input, the request fails with a `ConflictException`.
    #
    # **Note:**
    #
    # This field is not required if you're calling using an AWS SDK.
    # Otherwise, a `clientToken` must be provided with the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDeploymentConfigurationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deployment configuration job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The deployment configuration submitted with the job.
    member configuration : AWS::MarketplaceDeployment::DeploymentConfigurationDetail::Type, "configuration", converter: AWS::MarketplaceDeployment::DeploymentConfigurationDetail, required: true

    # **Required.**
    # The status of the deployment configuration job. The value is
    # `IN_PROGRESS`.
    member status : (AWS::MarketplaceDeployment::DeploymentConfigurationJobStatus | ::String), "status", converter: AWS::MarketplaceDeployment::Converters::DeploymentConfigurationJobStatus, required: true

    # **Required.**
    # The date and time when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource you want
    # to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # A map of key-value pairs, where each pair represents a tag present on
    # the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Too many requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource you want
    # to remove the tag from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of key names of tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The field name associated with the error.
    member field_name : ::String, "fieldName"

    define_shape_methods
  end

  # An error occurred during validation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
