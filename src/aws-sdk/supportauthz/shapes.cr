require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SupportAuthZ
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The set of actions authorized by a permit. Specify either all actions or a
  # list of specific actions.
  module ActionSet
    module Readers
      define_variant_readers(
        {as_actions, Variants::Actions, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Authorizes all available support actions.
      class AllActions
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # A list of specific support actions to authorize. Maximum of 10
      # actions.
      class Actions
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_actions, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AllActions | Variants::Actions | Unknown

    define_variant_factories(
      {all_actions, AllActions, ::Nil},
      {actions, Actions, ::Array(::String)},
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
                 when "allActions" then Variants::AllActions.new(pull)
                 when "actions"    then Variants::Actions.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ActionSet",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ActionSet",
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
              in Variants::AllActions then "allActions"
              in Variants::Actions    then "actions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SupportAuthZ::ActionSet::Unknown"))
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
        pull.read_array { arr << ::AWS::SupportAuthZ::ActionSet.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SupportAuthZ::ActionSet.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SupportAuthZ::ActionSet.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SupportAuthZ::ActionSet.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of a support action.
  class ActionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the support action.
    member action : ::String, "action", required: true

    # **Required.**
    # The AWS service associated with the support action.
    member service : ::String, "service", required: true

    # **Required.**
    # A description of what the support action does.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  # A time-window condition that constrains when a support permit is valid.
  module Condition
    module Readers
      define_variant_readers(
        {as_allow_after, Variants::AllowAfter, ::Time},
        {as_allow_before, Variants::AllowBefore, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The earliest time at which the permit becomes valid.
      class AllowAfter
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_allow_after, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # The latest time at which the permit remains valid.
      class AllowBefore
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_allow_before, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::AllowAfter | Variants::AllowBefore | Unknown

    define_variant_factories(
      {allow_after, AllowAfter, ::Time},
      {allow_before, AllowBefore, ::Time},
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
                 when "allowAfter"  then Variants::AllowAfter.new(pull)
                 when "allowBefore" then Variants::AllowBefore.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Condition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Condition",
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
              in Variants::AllowAfter  then "allowAfter"
              in Variants::AllowBefore then "allowBefore"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SupportAuthZ::Condition::Unknown"))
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
        pull.read_array { arr << ::AWS::SupportAuthZ::Condition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SupportAuthZ::Condition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SupportAuthZ::Condition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SupportAuthZ::Condition.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateSupportPermitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The permit definition specifying the actions, resources, and
    # time-window conditions that the support operator is authorized to use.
    member permit : AWS::SupportAuthZ::Permit, "permit", required: true

    # **Required.**
    # A customer-chosen name for the support permit. Must be between 1 and
    # 256 alphanumeric characters.
    member name : ::String, "name", required: true

    # A human-readable description of why this permit is being created.
    # Maximum length of 1024 characters.
    member description : ::String, "description"

    # **Required.**
    # The signing key information used to sign the permit. Must reference an
    # AWS KMS key with key usage SIGN_VERIFY and key spec ECC_NIST_P384.
    member signing_key_info : AWS::SupportAuthZ::SigningKeyInfo::Type, "signingKeyInfo", converter: AWS::SupportAuthZ::SigningKeyInfo, required: true

    # The display identifier of the AWS Support case associated with this
    # permit.
    member support_case_display_id : ::String, "supportCaseDisplayId"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service returns the existing permit without creating a
    # duplicate.
    member client_token : ::String, "clientToken"

    # The tags to associate with the support permit on creation.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSupportPermitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the support permit.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the support permit.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The permit definition.
    member permit : AWS::SupportAuthZ::Permit, "permit", required: true

    # **Required.**
    # The current status of the support permit.
    member status : (AWS::SupportAuthZ::SupportPermitStatus | ::String), "status", converter: AWS::SupportAuthZ::Converters::SupportPermitStatus, required: true

    # **Required.**
    # The signing key information for the permit.
    member signing_key_info : AWS::SupportAuthZ::SigningKeyInfo::Type, "signingKeyInfo", converter: AWS::SupportAuthZ::SigningKeyInfo, required: true

    # **Required.**
    # The timestamp when the permit was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the support permit.
    member description : ::String, "description"

    # The display identifier of the support case associated with the permit.
    member support_case_display_id : ::String, "supportCaseDisplayId"

    # The tags associated with the support permit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DeleteSupportPermitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the support permit to
    # delete.
    member support_permit_identifier : ::String, "supportPermitIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "supportPermitIdentifier"}

    define_shape_methods
  end

  class DeleteSupportPermitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the deleted support permit.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the deleted support permit.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The permit definition of the deleted permit.
    member permit : AWS::SupportAuthZ::Permit, "permit", required: true

    # **Required.**
    # The status of the support permit. Returns DELETING.
    member status : (AWS::SupportAuthZ::SupportPermitStatus | ::String), "status", converter: AWS::SupportAuthZ::Converters::SupportPermitStatus, required: true

    # **Required.**
    # The signing key information for the deleted permit.
    member signing_key_info : AWS::SupportAuthZ::SigningKeyInfo::Type, "signingKeyInfo", converter: AWS::SupportAuthZ::SigningKeyInfo, required: true

    # **Required.**
    # The timestamp when the permit was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the deleted support permit.
    member description : ::String, "description"

    # The display identifier of the support case associated with the deleted
    # permit.
    member support_case_display_id : ::String, "supportCaseDisplayId"

    define_shape_methods
  end

  class GetActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the support action to retrieve.
    member action : ::String, "action", ignore_serialize: true, required: true, http: {location: :label, wire: "action"}

    define_shape_methods
  end

  class GetActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the support action.
    member action : ::String, "action", required: true

    # **Required.**
    # The AWS service associated with the support action.
    member service : ::String, "service", required: true

    # **Required.**
    # A description of what the support action does.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  class GetSupportPermitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN or name of the support permit to retrieve.
    member support_permit_identifier : ::String, "supportPermitIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "supportPermitIdentifier"}

    define_shape_methods
  end

  class GetSupportPermitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the support permit.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the support permit.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The permit definition.
    member permit : AWS::SupportAuthZ::Permit, "permit", required: true

    # **Required.**
    # The current status of the support permit.
    member status : (AWS::SupportAuthZ::SupportPermitStatus | ::String), "status", converter: AWS::SupportAuthZ::Converters::SupportPermitStatus, required: true

    # **Required.**
    # The signing key information for the permit.
    member signing_key_info : AWS::SupportAuthZ::SigningKeyInfo::Type, "signingKeyInfo", converter: AWS::SupportAuthZ::SigningKeyInfo, required: true

    # **Required.**
    # The timestamp when the permit was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the support permit.
    member description : ::String, "description"

    # The display identifier of the support case associated with the permit.
    member support_case_display_id : ::String, "supportCaseDisplayId"

    # The tags associated with the support permit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal service error occurred. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call. Valid range
    # is 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The name of the AWS service for which to list available support
    # actions.
    member service : ::String, "service", ignore_serialize: true, required: true, http: {location: :query, wire: "service"}

    define_shape_methods
  end

  class ListActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of support actions.
    member action_summaries : ::Array(AWS::SupportAuthZ::ActionSummary), "actionSummaries", required: true

    # The token for the next page of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSupportPermitRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call. Valid range
    # is 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filters the results by support case display identifier.
    member support_case_display_id : ::String, "supportCaseDisplayId", ignore_serialize: true, http: {location: :query, wire: "supportCaseDisplayId"}

    define_shape_methods
  end

  class ListSupportPermitRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of permit requests.
    member support_permit_requests : ::Array(AWS::SupportAuthZ::SupportPermitRequest), "supportPermitRequests", required: true

    # The token for the next page of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSupportPermitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call. Valid range
    # is 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filters the results by support permit status. Valid values: ACTIVE,
    # INACTIVE, DELETING.
    member support_permit_statuses : ::Array((AWS::SupportAuthZ::SupportPermitStatus | ::String)), "supportPermitStatuses", converter: ::JSON::ArrayConverter(AWS::SupportAuthZ::Converters::SupportPermitStatus), ignore_serialize: true, http: {location: :query, wire: "supportPermitStatuses", list: true}

    define_shape_methods
  end

  class ListSupportPermitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of support permits.
    member support_permits : ::Array(AWS::SupportAuthZ::SupportPermitSummary), "supportPermits", required: true

    # The token for the next page of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The permit definition specifying the authorized actions, resources, and
  # time-window conditions for a support operator.
  class Permit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The set of actions that the support operator is authorized to perform.
    member actions : AWS::SupportAuthZ::ActionSet::Type, "actions", converter: AWS::SupportAuthZ::ActionSet, required: true

    # **Required.**
    # The set of resources that the support operator is authorized to act
    # upon.
    member resources : AWS::SupportAuthZ::ResourceSet::Type, "resources", converter: AWS::SupportAuthZ::ResourceSet, required: true

    # The time-window conditions that constrain when the permit is valid.
    # Maximum of 2 conditions.
    member conditions : ::Array(AWS::SupportAuthZ::Condition::Type), "conditions", converter: AWS::SupportAuthZ::Condition::JSONArrayConverter

    define_shape_methods
  end

  class RejectSupportPermitRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the permit request to reject.
    member request_arn : ::String, "requestArn", ignore_serialize: true, required: true, http: {location: :label, wire: "requestArn"}

    define_shape_methods
  end

  class RejectSupportPermitRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the rejected permit request.
    member request_arn : ::String, "requestArn", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The set of resources authorized by a permit. Specify either all resources
  # in the Region or a list of specific resources.
  module ResourceSet
    module Readers
      define_variant_readers(
        {as_resources, Variants::Resources, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Authorizes the support operator to act on all resources in the Region.
      class AllResourcesInRegion
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # A list of specific resource identifiers that the support operator is
      # authorized to act upon. Maximum of 5 resources.
      class Resources
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_resources, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AllResourcesInRegion | Variants::Resources | Unknown

    define_variant_factories(
      {all_resources_in_region, AllResourcesInRegion, ::Nil},
      {resources, Resources, ::Array(::String)},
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
                 when "allResourcesInRegion" then Variants::AllResourcesInRegion.new(pull)
                 when "resources"            then Variants::Resources.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceSet",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceSet",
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
              in Variants::AllResourcesInRegion then "allResourcesInRegion"
              in Variants::Resources            then "resources"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SupportAuthZ::ResourceSet::Unknown"))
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
        pull.read_array { arr << ::AWS::SupportAuthZ::ResourceSet.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SupportAuthZ::ResourceSet.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SupportAuthZ::ResourceSet.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SupportAuthZ::ResourceSet.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that exceeded the quota.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that exceeded the quota.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The service code of the originating service.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The quota code of the exceeded quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request exceeds a service quota for your account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The signing key used to cryptographically sign a support permit.
  module SigningKeyInfo
    module Readers
      define_variant_readers(
        {as_kms_key, Variants::KmsKey, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the AWS KMS key used to sign the permit. The key must have
      # key spec ECC_NIST_P384 and key usage SIGN_VERIFY.
      class KmsKey
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_kms_key, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KmsKey | Unknown

    define_variant_factories(
      {kms_key, KmsKey, ::String},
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
                 when "kmsKey" then Variants::KmsKey.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SigningKeyInfo",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SigningKeyInfo",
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
              in Variants::KmsKey then "kmsKey"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SupportAuthZ::SigningKeyInfo::Unknown"))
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
        pull.read_array { arr << ::AWS::SupportAuthZ::SigningKeyInfo.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SupportAuthZ::SigningKeyInfo.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SupportAuthZ::SigningKeyInfo.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SupportAuthZ::SigningKeyInfo.to_json(__v, json) } }
        end
      end
    end
  end

  # A permit request from an AWS support operator.
  class SupportPermitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the permit request.
    member request_arn : ::String, "requestArn", required: true

    # **Required.**
    # The permit definition requested by the operator.
    member permit : AWS::SupportAuthZ::Permit, "permit", required: true

    # **Required.**
    # The display identifier of the support case associated with the
    # request.
    member support_case_display_id : ::String, "supportCaseDisplayId", required: true

    # **Required.**
    # The current status of the permit request.
    member status : (AWS::SupportAuthZ::SupportPermitRequestStatus | ::String), "status", converter: AWS::SupportAuthZ::Converters::SupportPermitRequestStatus, required: true

    # **Required.**
    # The timestamp when the request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the request was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The status of a support permit request.
  ::AWS::Core.define_aws_enum(::AWS::SupportAuthZ::SupportPermitRequestStatus, SupportPermitRequestStatus,
    {Pending, "PENDING", "The request is pending customer review."},
    {Accepted, "ACCEPTED", "The request has been accepted."},
    {Rejected, "REJECTED", "The request has been rejected."},
    {Cancelled, "CANCELLED", "The request has been cancelled."},
  )

  # The status of a support permit.
  ::AWS::Core.define_aws_enum(::AWS::SupportAuthZ::SupportPermitStatus, SupportPermitStatus,
    {Active, "ACTIVE", "The permit is active and can be used by the support operator."},
    {Inactive, "INACTIVE", "The permit is inactive and cannot be used."},
    {Deleting, "DELETING", "The permit is being deleted."},
  )

  # A summary of a support permit.
  class SupportPermitSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the support permit.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the support permit.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The permit definition.
    member permit : AWS::SupportAuthZ::Permit, "permit", required: true

    # **Required.**
    # The current status of the support permit.
    member status : (AWS::SupportAuthZ::SupportPermitStatus | ::String), "status", converter: AWS::SupportAuthZ::Converters::SupportPermitStatus, required: true

    # **Required.**
    # The signing key information for the permit.
    member signing_key_info : AWS::SupportAuthZ::SigningKeyInfo::Type, "signingKeyInfo", converter: AWS::SupportAuthZ::SigningKeyInfo, required: true

    # **Required.**
    # The timestamp when the permit was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The display identifier of the support case associated with the permit.
    member support_case_display_id : ::String, "supportCaseDisplayId"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource. Maximum of 50 tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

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
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request rate exceeded the allowed limit. Try again later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to remove from the resource.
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

    # A list of fields that fail validation. Each entry identifies the field
    # and the reason for the constraint violation.
    member field_list : ::Array(AWS::SupportAuthZ::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSONPointer expression to the structure member whose value failed to
    # satisfy the modeled constraints.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed description of the validation failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end
end
