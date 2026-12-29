require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralChannel
  # Contains details about an accepted channel handshake.
  class AcceptChannelHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the accepted handshake.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the accepted handshake.
    member arn : ::String, "arn"

    # The current status of the accepted handshake.
    member status : (AWS::PartnerCentralChannel::HandshakeStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::HandshakeStatus

    define_shape_methods
  end

  class AcceptChannelHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the handshake request.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the channel handshake to accept.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class AcceptChannelHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the accepted channel handshake.
    member channel_handshake_detail : AWS::PartnerCentralChannel::AcceptChannelHandshakeDetail, "channelHandshakeDetail"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the access denial.
    member message : ::String, "message"

    # The reason for the access denial.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # The request was denied due to insufficient permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::AccountScope, AccountScope,
    {EntireOrganization, "ENTIRE_ORGANIZATION", ""},
    {SpecificMemberAccounts, "SPECIFIC_MEMBER_ACCOUNTS", ""},
  )

  # The postal address of a legal entity.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The city or locality.
    member city : ::String, "city", required: true

    # **Required.**
    # The state, province, or prefecture.
    member state_or_region : ::String, "stateOrRegion", required: true

    # **Required.**
    # The postal code.
    member postal_code : ::String, "postalCode", required: true

    # **Required.**
    # The two-letter ISO 3166-1 country code.
    member country_code : ::String, "countryCode", required: true

    # **Required.**
    # The first line of the street address.
    member address_line : ::String, "addressLine", required: true

    # The second line of the street address.
    member address_line2 : ::String, "addressLine2"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " city="
      io << "[REDACTED]"
      io << ", state_or_region="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", address_line="
      io << "[REDACTED]"
      io << ", address_line2="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::AssociationType, AssociationType,
    {DownstreamSeller, "DOWNSTREAM_SELLER", ""},
    {EndCustomer, "END_CUSTOMER", ""},
    {Internal, "INTERNAL", ""},
    {ManagedServicesEndCustomer, "MANAGED_SERVICES_END_CUSTOMER", ""},
  )

  # Contains details about a canceled channel contract.
  class CancelChannelContractDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the canceled channel contract.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the canceled channel contract.
    member arn : ::String, "arn"

    # The current status of the canceled channel contract.
    member status : (AWS::PartnerCentralChannel::ChannelContractStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::ChannelContractStatus

    # The reason the channel contract was canceled, if one was provided.
    member cancellation_reason : ::String, "cancellationReason"

    define_shape_methods
  end

  class CancelChannelContractRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the channel contract.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the channel contract to cancel.
    member identifier : ::String, "identifier", required: true

    # The reason for canceling the channel contract. Later requests don't
    # change or remove it.
    member reason : ::String, "reason"

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelChannelContractResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the canceled channel contract.
    member channel_contract_detail : AWS::PartnerCentralChannel::CancelChannelContractDetail, "channelContractDetail"

    define_shape_methods
  end

  # Contains details about a canceled channel handshake.
  class CancelChannelHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the canceled handshake.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the canceled handshake.
    member arn : ::String, "arn"

    # The current status of the canceled handshake.
    member status : (AWS::PartnerCentralChannel::HandshakeStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::HandshakeStatus

    define_shape_methods
  end

  class CancelChannelHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the handshake request.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the channel handshake to cancel.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class CancelChannelHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the canceled channel handshake.
    member channel_handshake_detail : AWS::PartnerCentralChannel::CancelChannelHandshakeDetail, "channelHandshakeDetail"

    define_shape_methods
  end

  # Detailed information about a channel contract.
  class ChannelContractDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the channel contract.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel contract.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The catalog identifier associated with the channel contract.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The type of the channel contract.
    member contract_type : (AWS::PartnerCentralChannel::ChannelContractType | ::String), "contractType", converter: AWS::PartnerCentralChannel::Converters::ChannelContractType, required: true

    # **Required.**
    # The current status of the channel contract.
    member status : (AWS::PartnerCentralChannel::ChannelContractStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::ChannelContractStatus, required: true

    # **Required.**
    # The timestamp when the channel contract was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the channel contract was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Type-specific details of the channel contract.
    member details : AWS::PartnerCentralChannel::ChannelContractDetails::Type, "details", converter: AWS::PartnerCentralChannel::ChannelContractDetails, required: true

    # The timestamp when the channel contract was accepted, if applicable.
    member responded_at : ::Time, "respondedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason the channel contract was canceled, if one was provided.
    member cancellation_reason : ::String, "cancellationReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", contract_type="
      @contract_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", responded_at="
      @responded_at.inspect(io)
      io << ", cancellation_reason="
      @cancellation_reason.inspect(io)
      io << ">"
    end
  end

  # Contains detailed information about different types of channel contracts.
  module ChannelContractDetails
    module Readers
      define_variant_readers(
        {as_managed_services_attestation_details, Variants::ManagedServicesAttestationDetails, AWS::PartnerCentralChannel::ManagedServicesAttestationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details specific to managed services attestation channel contracts.
      # Applies only to managed services attestation channel contracts.
      class ManagedServicesAttestationDetails
        getter value : AWS::PartnerCentralChannel::ManagedServicesAttestationDetails

        def initialize(@value : AWS::PartnerCentralChannel::ManagedServicesAttestationDetails)
        end

        include Readers
        override_variant_reader(as_managed_services_attestation_details, AWS::PartnerCentralChannel::ManagedServicesAttestationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ManagedServicesAttestationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedServicesAttestationDetails | Unknown

    define_variant_factories(
      {managed_services_attestation_details, ManagedServicesAttestationDetails, AWS::PartnerCentralChannel::ManagedServicesAttestationDetails},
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
                 when "managedServicesAttestationDetails" then Variants::ManagedServicesAttestationDetails.new(pull)
                 else                                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChannelContractDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChannelContractDetails",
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
              in Variants::ManagedServicesAttestationDetails then "managedServicesAttestationDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ChannelContractDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ChannelContractDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ChannelContractDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ChannelContractDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ChannelContractDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the payload data for different types of channel contracts.
  module ChannelContractPayload
    module Readers
      define_variant_readers(
        {as_managed_services_attestation_payload, Variants::ManagedServicesAttestationPayload, AWS::PartnerCentralChannel::ManagedServicesAttestationPayload},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Payload for creating a managed services attestation channel contract.
      # Applies only to managed services attestation channel contracts.
      class ManagedServicesAttestationPayload
        getter value : AWS::PartnerCentralChannel::ManagedServicesAttestationPayload

        def initialize(@value : AWS::PartnerCentralChannel::ManagedServicesAttestationPayload)
        end

        include Readers
        override_variant_reader(as_managed_services_attestation_payload, AWS::PartnerCentralChannel::ManagedServicesAttestationPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ManagedServicesAttestationPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedServicesAttestationPayload | Unknown

    define_variant_factories(
      {managed_services_attestation_payload, ManagedServicesAttestationPayload, AWS::PartnerCentralChannel::ManagedServicesAttestationPayload},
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
                 when "managedServicesAttestationPayload" then Variants::ManagedServicesAttestationPayload.new(pull)
                 else                                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChannelContractPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChannelContractPayload",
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
              in Variants::ManagedServicesAttestationPayload then "managedServicesAttestationPayload"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ChannelContractPayload::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ChannelContractPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ChannelContractPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ChannelContractPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ChannelContractPayload.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ChannelContractStatus, ChannelContractStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Expired, "EXPIRED", ""},
    {Canceled, "CANCELED", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Summary information about a channel contract.
  class ChannelContractSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the channel contract.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the channel contract.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The catalog identifier associated with the channel contract.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The type of the channel contract.
    member contract_type : (AWS::PartnerCentralChannel::ChannelContractType | ::String), "contractType", converter: AWS::PartnerCentralChannel::Converters::ChannelContractType, required: true

    # **Required.**
    # The current status of the channel contract.
    member status : (AWS::PartnerCentralChannel::ChannelContractStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::ChannelContractStatus, required: true

    # **Required.**
    # The timestamp when the channel contract was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the channel contract was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Type-specific summary details of the channel contract.
    member details : AWS::PartnerCentralChannel::ChannelContractSummaryDetails::Type, "details", converter: AWS::PartnerCentralChannel::ChannelContractSummaryDetails, required: true

    # The timestamp when the channel contract was accepted, if applicable.
    member responded_at : ::Time, "respondedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", contract_type="
      @contract_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", responded_at="
      @responded_at.inspect(io)
      io << ">"
    end
  end

  # Contains summary information about different types of channel contracts.
  module ChannelContractSummaryDetails
    module Readers
      define_variant_readers(
        {as_managed_services_attestation_details, Variants::ManagedServicesAttestationDetails, AWS::PartnerCentralChannel::ManagedServicesAttestationSummaryDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Summary details specific to managed services attestation channel
      # contracts. Applies only to managed services attestation channel
      # contracts.
      class ManagedServicesAttestationDetails
        getter value : AWS::PartnerCentralChannel::ManagedServicesAttestationSummaryDetails

        def initialize(@value : AWS::PartnerCentralChannel::ManagedServicesAttestationSummaryDetails)
        end

        include Readers
        override_variant_reader(as_managed_services_attestation_details, AWS::PartnerCentralChannel::ManagedServicesAttestationSummaryDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ManagedServicesAttestationSummaryDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedServicesAttestationDetails | Unknown

    define_variant_factories(
      {managed_services_attestation_details, ManagedServicesAttestationDetails, AWS::PartnerCentralChannel::ManagedServicesAttestationSummaryDetails},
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
                 when "managedServicesAttestationDetails" then Variants::ManagedServicesAttestationDetails.new(pull)
                 else                                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChannelContractSummaryDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChannelContractSummaryDetails",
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
              in Variants::ManagedServicesAttestationDetails then "managedServicesAttestationDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ChannelContractSummaryDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ChannelContractSummaryDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ChannelContractSummaryDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ChannelContractSummaryDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ChannelContractSummaryDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ChannelContractType, ChannelContractType,
    {ManagedServicesAttestation, "MANAGED_SERVICES_ATTESTATION", ""},
  )

  # Contains the payload data for different types of channel handshakes.
  module ChannelHandshakePayload
    module Readers
      define_variant_readers(
        {as_start_service_period_payload, Variants::StartServicePeriodPayload, AWS::PartnerCentralChannel::StartServicePeriodPayload},
        {as_revoke_service_period_payload, Variants::RevokeServicePeriodPayload, AWS::PartnerCentralChannel::RevokeServicePeriodPayload},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Payload for starting a service period handshake.
      class StartServicePeriodPayload
        getter value : AWS::PartnerCentralChannel::StartServicePeriodPayload

        def initialize(@value : AWS::PartnerCentralChannel::StartServicePeriodPayload)
        end

        include Readers
        override_variant_reader(as_start_service_period_payload, AWS::PartnerCentralChannel::StartServicePeriodPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::StartServicePeriodPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Payload for revoking a service period handshake.
      class RevokeServicePeriodPayload
        getter value : AWS::PartnerCentralChannel::RevokeServicePeriodPayload

        def initialize(@value : AWS::PartnerCentralChannel::RevokeServicePeriodPayload)
        end

        include Readers
        override_variant_reader(as_revoke_service_period_payload, AWS::PartnerCentralChannel::RevokeServicePeriodPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::RevokeServicePeriodPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StartServicePeriodPayload | Variants::RevokeServicePeriodPayload | Unknown

    define_variant_factories(
      {start_service_period_payload, StartServicePeriodPayload, AWS::PartnerCentralChannel::StartServicePeriodPayload},
      {revoke_service_period_payload, RevokeServicePeriodPayload, AWS::PartnerCentralChannel::RevokeServicePeriodPayload},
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
                 when "startServicePeriodPayload"  then Variants::StartServicePeriodPayload.new(pull)
                 when "revokeServicePeriodPayload" then Variants::RevokeServicePeriodPayload.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChannelHandshakePayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChannelHandshakePayload",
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
              in Variants::StartServicePeriodPayload  then "startServicePeriodPayload"
              in Variants::RevokeServicePeriodPayload then "revokeServicePeriodPayload"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ChannelHandshakePayload::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ChannelHandshakePayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ChannelHandshakePayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ChannelHandshakePayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ChannelHandshakePayload.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about a channel handshake.
  class ChannelHandshakeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the handshake.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the handshake.
    member arn : ::String, "arn"

    # The catalog identifier associated with the handshake.
    member catalog : ::String, "catalog"

    # The type of the handshake.
    member handshake_type : (AWS::PartnerCentralChannel::HandshakeType | ::String), "handshakeType", converter: AWS::PartnerCentralChannel::Converters::HandshakeType

    # The AWS account ID of the handshake owner.
    member owner_account_id : ::String, "ownerAccountId"

    # The AWS account ID of the handshake sender.
    member sender_account_id : ::String, "senderAccountId"

    # The display name of the handshake sender.
    member sender_display_name : ::String, "senderDisplayName"

    # The AWS account ID of the handshake receiver.
    member receiver_account_id : ::String, "receiverAccountId"

    # The identifier of the resource associated with the handshake.
    member associated_resource_id : ::String, "associatedResourceId"

    # Detailed information about the handshake.
    member detail : AWS::PartnerCentralChannel::HandshakeDetail::Type, "detail", converter: AWS::PartnerCentralChannel::HandshakeDetail

    # The timestamp when the handshake was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the handshake was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the handshake.
    member status : (AWS::PartnerCentralChannel::HandshakeStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::HandshakeStatus

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the conflict.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::Coverage, Coverage,
    {EntireOrganization, "ENTIRE_ORGANIZATION", ""},
    {ManagementAccountOnly, "MANAGEMENT_ACCOUNT_ONLY", ""},
  )

  # Contains details about a newly created channel contract.
  class CreateChannelContractDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the created channel contract.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the created channel contract.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateChannelContractRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of channel contract to create (for example, managed services
    # attestation).
    member contract_type : (AWS::PartnerCentralChannel::ChannelContractType | ::String), "contractType", converter: AWS::PartnerCentralChannel::Converters::ChannelContractType, required: true

    # **Required.**
    # The catalog identifier for the channel contract.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The payload containing specific details for the contract type.
    member payload : AWS::PartnerCentralChannel::ChannelContractPayload::Type, "payload", converter: AWS::PartnerCentralChannel::ChannelContractPayload, required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # Key-value pairs to associate with the channel contract.
    member tags : ::Array(AWS::PartnerCentralChannel::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contract_type="
      @contract_type.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateChannelContractResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the created channel contract.
    member channel_contract_detail : AWS::PartnerCentralChannel::CreateChannelContractDetail, "channelContractDetail"

    define_shape_methods
  end

  # Contains details about a newly created channel handshake.
  class CreateChannelHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the created handshake.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the created handshake.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateChannelHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of handshake to create (e.g., start service period, revoke
    # service period).
    member handshake_type : (AWS::PartnerCentralChannel::HandshakeType | ::String), "handshakeType", converter: AWS::PartnerCentralChannel::Converters::HandshakeType, required: true

    # **Required.**
    # The catalog identifier for the handshake request.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The identifier of the resource associated with this handshake.
    member associated_resource_identifier : ::String, "associatedResourceIdentifier", required: true

    # The payload containing specific details for the handshake type.
    member payload : AWS::PartnerCentralChannel::ChannelHandshakePayload::Type, "payload", converter: AWS::PartnerCentralChannel::ChannelHandshakePayload

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # Key-value pairs to associate with the channel handshake.
    member tags : ::Array(AWS::PartnerCentralChannel::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateChannelHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the created channel handshake.
    member channel_handshake_detail : AWS::PartnerCentralChannel::CreateChannelHandshakeDetail, "channelHandshakeDetail"

    define_shape_methods
  end

  # Contains details about a newly created program management account.
  class CreateProgramManagementAccountDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the created program management account.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the created program management
    # account.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateProgramManagementAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the program management account.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The program type for the management account.
    member program : (AWS::PartnerCentralChannel::Program | ::String), "program", converter: AWS::PartnerCentralChannel::Converters::Program, required: true

    # **Required.**
    # A human-readable name for the program management account.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The AWS account ID to associate with the program management account.
    member account_id : ::String, "accountId", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # Key-value pairs to associate with the program management account.
    member tags : ::Array(AWS::PartnerCentralChannel::Tag), "tags"

    # The type of the program management account (for example, resale
    # billing transfer, managed services), required for the managed services
    # provider program.
    member type_ : (AWS::PartnerCentralChannel::ProgramManagementAccountType | ::String), "type", converter: AWS::PartnerCentralChannel::Converters::ProgramManagementAccountType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProgramManagementAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the created program management account.
    member program_management_account_detail : AWS::PartnerCentralChannel::CreateProgramManagementAccountDetail, "programManagementAccountDetail"

    define_shape_methods
  end

  # Contains details about a newly created relationship.
  class CreateRelationshipDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created relationship.
    member arn : ::String, "arn"

    # The unique identifier of the created relationship.
    member id : ::String, "id"

    define_shape_methods
  end

  class CreateRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the relationship.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The type of association for the relationship (e.g., reseller,
    # distributor).
    member association_type : (AWS::PartnerCentralChannel::AssociationType | ::String), "associationType", converter: AWS::PartnerCentralChannel::Converters::AssociationType, required: true

    # **Required.**
    # The identifier of the program management account for this
    # relationship.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # The AWS account ID to associate in this relationship.
    member associated_account_id : ::String, "associatedAccountId"

    # **Required.**
    # A human-readable name for the relationship.
    member display_name : ::String, "displayName", required: true

    # The resale account model for the relationship. Applies only to billing
    # transfer relationships.
    member resale_account_model : (AWS::PartnerCentralChannel::ResaleAccountModel | ::String), "resaleAccountModel", converter: AWS::PartnerCentralChannel::Converters::ResaleAccountModel

    # **Required.**
    # The business sector for the relationship.
    member sector : (AWS::PartnerCentralChannel::Sector | ::String), "sector", converter: AWS::PartnerCentralChannel::Converters::Sector, required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # Key-value pairs to associate with the relationship.
    member tags : ::Array(AWS::PartnerCentralChannel::Tag), "tags"

    # The support plan requested for this relationship. Applies only to
    # billing transfer relationships.
    member requested_support_plan : AWS::PartnerCentralChannel::SupportPlan::Type, "requestedSupportPlan", converter: AWS::PartnerCentralChannel::SupportPlan

    # The account scope for a managed services relationship (for example,
    # entire organization, specific member accounts). Applies only to
    # managed services relationships.
    member account_scope : (AWS::PartnerCentralChannel::AccountScope | ::String), "accountScope", converter: AWS::PartnerCentralChannel::Converters::AccountScope

    # The start date of the managed services relationship. Applies only to
    # managed services relationships.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the created relationship.
    member relationship_detail : AWS::PartnerCentralChannel::CreateRelationshipDetail, "relationshipDetail"

    define_shape_methods
  end

  class DeleteProgramManagementAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the program management account.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the program management account to delete.
    member identifier : ::String, "identifier", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteProgramManagementAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the relationship.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the relationship to delete.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The identifier of the program management account associated with the
    # relationship.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetChannelContractRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the channel contract.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the channel contract to retrieve.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetChannelContractResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the requested channel contract.
    member channel_contract_detail : AWS::PartnerCentralChannel::ChannelContractDetail, "channelContractDetail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_contract_detail="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the relationship.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The identifier of the program management account associated with the
    # relationship.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # **Required.**
    # The unique identifier of the relationship to retrieve.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the requested relationship.
    member relationship_detail : AWS::PartnerCentralChannel::RelationshipDetail, "relationshipDetail"

    define_shape_methods
  end

  # Contains detailed information about different types of handshakes.
  module HandshakeDetail
    module Readers
      define_variant_readers(
        {as_start_service_period_handshake_detail, Variants::StartServicePeriodHandshakeDetail, AWS::PartnerCentralChannel::StartServicePeriodHandshakeDetail},
        {as_revoke_service_period_handshake_detail, Variants::RevokeServicePeriodHandshakeDetail, AWS::PartnerCentralChannel::RevokeServicePeriodHandshakeDetail},
        {as_program_management_account_handshake_detail, Variants::ProgramManagementAccountHandshakeDetail, AWS::PartnerCentralChannel::ProgramManagementAccountHandshakeDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details for a start service period handshake.
      class StartServicePeriodHandshakeDetail
        getter value : AWS::PartnerCentralChannel::StartServicePeriodHandshakeDetail

        def initialize(@value : AWS::PartnerCentralChannel::StartServicePeriodHandshakeDetail)
        end

        include Readers
        override_variant_reader(as_start_service_period_handshake_detail, AWS::PartnerCentralChannel::StartServicePeriodHandshakeDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::StartServicePeriodHandshakeDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details for a revoke service period handshake.
      class RevokeServicePeriodHandshakeDetail
        getter value : AWS::PartnerCentralChannel::RevokeServicePeriodHandshakeDetail

        def initialize(@value : AWS::PartnerCentralChannel::RevokeServicePeriodHandshakeDetail)
        end

        include Readers
        override_variant_reader(as_revoke_service_period_handshake_detail, AWS::PartnerCentralChannel::RevokeServicePeriodHandshakeDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::RevokeServicePeriodHandshakeDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details for a program management account handshake.
      class ProgramManagementAccountHandshakeDetail
        getter value : AWS::PartnerCentralChannel::ProgramManagementAccountHandshakeDetail

        def initialize(@value : AWS::PartnerCentralChannel::ProgramManagementAccountHandshakeDetail)
        end

        include Readers
        override_variant_reader(as_program_management_account_handshake_detail, AWS::PartnerCentralChannel::ProgramManagementAccountHandshakeDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ProgramManagementAccountHandshakeDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StartServicePeriodHandshakeDetail | Variants::RevokeServicePeriodHandshakeDetail | Variants::ProgramManagementAccountHandshakeDetail | Unknown

    define_variant_factories(
      {start_service_period_handshake_detail, StartServicePeriodHandshakeDetail, AWS::PartnerCentralChannel::StartServicePeriodHandshakeDetail},
      {revoke_service_period_handshake_detail, RevokeServicePeriodHandshakeDetail, AWS::PartnerCentralChannel::RevokeServicePeriodHandshakeDetail},
      {program_management_account_handshake_detail, ProgramManagementAccountHandshakeDetail, AWS::PartnerCentralChannel::ProgramManagementAccountHandshakeDetail},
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
                 when "startServicePeriodHandshakeDetail"       then Variants::StartServicePeriodHandshakeDetail.new(pull)
                 when "revokeServicePeriodHandshakeDetail"      then Variants::RevokeServicePeriodHandshakeDetail.new(pull)
                 when "programManagementAccountHandshakeDetail" then Variants::ProgramManagementAccountHandshakeDetail.new(pull)
                 else                                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HandshakeDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HandshakeDetail",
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
              in Variants::StartServicePeriodHandshakeDetail       then "startServicePeriodHandshakeDetail"
              in Variants::RevokeServicePeriodHandshakeDetail      then "revokeServicePeriodHandshakeDetail"
              in Variants::ProgramManagementAccountHandshakeDetail then "programManagementAccountHandshakeDetail"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::HandshakeDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::HandshakeDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::HandshakeDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::HandshakeDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::HandshakeDetail.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::HandshakeStatus, HandshakeStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Canceled, "CANCELED", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::HandshakeType, HandshakeType,
    {StartServicePeriod, "START_SERVICE_PERIOD", ""},
    {RevokeServicePeriod, "REVOKE_SERVICE_PERIOD", ""},
    {ProgramManagementAccount, "PROGRAM_MANAGEMENT_ACCOUNT", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the internal server error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListChannelContractsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to filter channel contracts.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # Filter results by contract type.
    member contract_type : (AWS::PartnerCentralChannel::ChannelContractType | ::String), "contractType", converter: AWS::PartnerCentralChannel::Converters::ChannelContractType, required: true

    # Filter results by channel contract status.
    member statuses : ::Array((AWS::PartnerCentralChannel::ChannelContractStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ChannelContractStatus)

    # Type-specific filters for channel contracts.
    member contract_type_filters : AWS::PartnerCentralChannel::ListChannelContractsTypeFilters::Type, "contractTypeFilters", converter: AWS::PartnerCentralChannel::ListChannelContractsTypeFilters

    # Type-specific sorting options for channel contracts.
    member contract_type_sort : AWS::PartnerCentralChannel::ListChannelContractsTypeSort::Type, "contractTypeSort", converter: AWS::PartnerCentralChannel::ListChannelContractsTypeSort

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # Token for retrieving the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", contract_type="
      @contract_type.inspect(io)
      io << ", statuses="
      @statuses.inspect(io)
      io << ", contract_type_filters="
      io << "[REDACTED]"
      io << ", contract_type_sort="
      @contract_type_sort.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListChannelContractsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of channel contracts matching the criteria.
    member items : ::Array(AWS::PartnerCentralChannel::ChannelContractSummary), "items", required: true

    # Token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Type-specific filters for listing channel contracts.
  module ListChannelContractsTypeFilters
    module Readers
      define_variant_readers(
        {as_managed_services_attestation_type_filters, Variants::ManagedServicesAttestationTypeFilters, AWS::PartnerCentralChannel::ManagedServicesAttestationTypeFilters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filters specific to managed services attestation channel contracts.
      # Applies only to managed services attestation channel contracts.
      class ManagedServicesAttestationTypeFilters
        getter value : AWS::PartnerCentralChannel::ManagedServicesAttestationTypeFilters

        def initialize(@value : AWS::PartnerCentralChannel::ManagedServicesAttestationTypeFilters)
        end

        include Readers
        override_variant_reader(as_managed_services_attestation_type_filters, AWS::PartnerCentralChannel::ManagedServicesAttestationTypeFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ManagedServicesAttestationTypeFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedServicesAttestationTypeFilters | Unknown

    define_variant_factories(
      {managed_services_attestation_type_filters, ManagedServicesAttestationTypeFilters, AWS::PartnerCentralChannel::ManagedServicesAttestationTypeFilters},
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
                 when "managedServicesAttestationTypeFilters" then Variants::ManagedServicesAttestationTypeFilters.new(pull)
                 else                                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListChannelContractsTypeFilters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListChannelContractsTypeFilters",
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
              in Variants::ManagedServicesAttestationTypeFilters then "managedServicesAttestationTypeFilters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ListChannelContractsTypeFilters::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ListChannelContractsTypeFilters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ListChannelContractsTypeFilters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ListChannelContractsTypeFilters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ListChannelContractsTypeFilters.to_json(__v, json) } }
        end
      end
    end
  end

  # Type-specific sorting options for listing channel contracts.
  module ListChannelContractsTypeSort
    module Readers
      define_variant_readers(
        {as_managed_services_attestation_type_sort, Variants::ManagedServicesAttestationTypeSort, AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSort},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Sorting options specific to managed services attestation channel
      # contracts. Applies only to managed services attestation channel
      # contracts.
      class ManagedServicesAttestationTypeSort
        getter value : AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSort

        def initialize(@value : AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSort)
        end

        include Readers
        override_variant_reader(as_managed_services_attestation_type_sort, AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagedServicesAttestationTypeSort | Unknown

    define_variant_factories(
      {managed_services_attestation_type_sort, ManagedServicesAttestationTypeSort, AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSort},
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
                 when "managedServicesAttestationTypeSort" then Variants::ManagedServicesAttestationTypeSort.new(pull)
                 else                                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListChannelContractsTypeSort",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListChannelContractsTypeSort",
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
              in Variants::ManagedServicesAttestationTypeSort then "managedServicesAttestationTypeSort"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ListChannelContractsTypeSort::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ListChannelContractsTypeSort.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ListChannelContractsTypeSort.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ListChannelContractsTypeSort.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ListChannelContractsTypeSort.to_json(__v, json) } }
        end
      end
    end
  end

  class ListChannelHandshakesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Filter results by handshake type.
    member handshake_type : (AWS::PartnerCentralChannel::HandshakeType | ::String), "handshakeType", converter: AWS::PartnerCentralChannel::Converters::HandshakeType, required: true

    # **Required.**
    # The catalog identifier to filter handshakes.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # Filter by participant type (sender or receiver).
    member participant_type : (AWS::PartnerCentralChannel::ParticipantType | ::String), "participantType", converter: AWS::PartnerCentralChannel::Converters::ParticipantType, required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # Filter results by handshake status.
    member statuses : ::Array((AWS::PartnerCentralChannel::HandshakeStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::HandshakeStatus)

    # Filter by associated resource identifiers.
    member associated_resource_identifiers : ::Array(::String), "associatedResourceIdentifiers"

    # Type-specific filters for handshakes.
    member handshake_type_filters : AWS::PartnerCentralChannel::ListChannelHandshakesTypeFilters::Type, "handshakeTypeFilters", converter: AWS::PartnerCentralChannel::ListChannelHandshakesTypeFilters

    # Type-specific sorting options for handshakes.
    member handshake_type_sort : AWS::PartnerCentralChannel::ListChannelHandshakesTypeSort::Type, "handshakeTypeSort", converter: AWS::PartnerCentralChannel::ListChannelHandshakesTypeSort

    # Token for retrieving the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChannelHandshakesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of channel handshakes matching the criteria.
    member items : ::Array(AWS::PartnerCentralChannel::ChannelHandshakeSummary), "items"

    # Token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Type-specific filters for listing channel handshakes.
  module ListChannelHandshakesTypeFilters
    module Readers
      define_variant_readers(
        {as_start_service_period_type_filters, Variants::StartServicePeriodTypeFilters, AWS::PartnerCentralChannel::StartServicePeriodTypeFilters},
        {as_revoke_service_period_type_filters, Variants::RevokeServicePeriodTypeFilters, AWS::PartnerCentralChannel::RevokeServicePeriodTypeFilters},
        {as_program_management_account_type_filters, Variants::ProgramManagementAccountTypeFilters, AWS::PartnerCentralChannel::ProgramManagementAccountTypeFilters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filters specific to start service period handshakes.
      class StartServicePeriodTypeFilters
        getter value : AWS::PartnerCentralChannel::StartServicePeriodTypeFilters

        def initialize(@value : AWS::PartnerCentralChannel::StartServicePeriodTypeFilters)
        end

        include Readers
        override_variant_reader(as_start_service_period_type_filters, AWS::PartnerCentralChannel::StartServicePeriodTypeFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::StartServicePeriodTypeFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters specific to revoke service period handshakes.
      class RevokeServicePeriodTypeFilters
        getter value : AWS::PartnerCentralChannel::RevokeServicePeriodTypeFilters

        def initialize(@value : AWS::PartnerCentralChannel::RevokeServicePeriodTypeFilters)
        end

        include Readers
        override_variant_reader(as_revoke_service_period_type_filters, AWS::PartnerCentralChannel::RevokeServicePeriodTypeFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::RevokeServicePeriodTypeFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters specific to program management account handshakes.
      class ProgramManagementAccountTypeFilters
        getter value : AWS::PartnerCentralChannel::ProgramManagementAccountTypeFilters

        def initialize(@value : AWS::PartnerCentralChannel::ProgramManagementAccountTypeFilters)
        end

        include Readers
        override_variant_reader(as_program_management_account_type_filters, AWS::PartnerCentralChannel::ProgramManagementAccountTypeFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ProgramManagementAccountTypeFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StartServicePeriodTypeFilters | Variants::RevokeServicePeriodTypeFilters | Variants::ProgramManagementAccountTypeFilters | Unknown

    define_variant_factories(
      {start_service_period_type_filters, StartServicePeriodTypeFilters, AWS::PartnerCentralChannel::StartServicePeriodTypeFilters},
      {revoke_service_period_type_filters, RevokeServicePeriodTypeFilters, AWS::PartnerCentralChannel::RevokeServicePeriodTypeFilters},
      {program_management_account_type_filters, ProgramManagementAccountTypeFilters, AWS::PartnerCentralChannel::ProgramManagementAccountTypeFilters},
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
                 when "startServicePeriodTypeFilters"       then Variants::StartServicePeriodTypeFilters.new(pull)
                 when "revokeServicePeriodTypeFilters"      then Variants::RevokeServicePeriodTypeFilters.new(pull)
                 when "programManagementAccountTypeFilters" then Variants::ProgramManagementAccountTypeFilters.new(pull)
                 else                                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListChannelHandshakesTypeFilters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListChannelHandshakesTypeFilters",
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
              in Variants::StartServicePeriodTypeFilters       then "startServicePeriodTypeFilters"
              in Variants::RevokeServicePeriodTypeFilters      then "revokeServicePeriodTypeFilters"
              in Variants::ProgramManagementAccountTypeFilters then "programManagementAccountTypeFilters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ListChannelHandshakesTypeFilters::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeFilters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeFilters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeFilters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeFilters.to_json(__v, json) } }
        end
      end
    end
  end

  # Type-specific sorting options for listing channel handshakes.
  module ListChannelHandshakesTypeSort
    module Readers
      define_variant_readers(
        {as_start_service_period_type_sort, Variants::StartServicePeriodTypeSort, AWS::PartnerCentralChannel::StartServicePeriodTypeSort},
        {as_revoke_service_period_type_sort, Variants::RevokeServicePeriodTypeSort, AWS::PartnerCentralChannel::RevokeServicePeriodTypeSort},
        {as_program_management_account_type_sort, Variants::ProgramManagementAccountTypeSort, AWS::PartnerCentralChannel::ProgramManagementAccountTypeSort},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Sorting options specific to start service period handshakes.
      class StartServicePeriodTypeSort
        getter value : AWS::PartnerCentralChannel::StartServicePeriodTypeSort

        def initialize(@value : AWS::PartnerCentralChannel::StartServicePeriodTypeSort)
        end

        include Readers
        override_variant_reader(as_start_service_period_type_sort, AWS::PartnerCentralChannel::StartServicePeriodTypeSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::StartServicePeriodTypeSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Sorting options specific to revoke service period handshakes.
      class RevokeServicePeriodTypeSort
        getter value : AWS::PartnerCentralChannel::RevokeServicePeriodTypeSort

        def initialize(@value : AWS::PartnerCentralChannel::RevokeServicePeriodTypeSort)
        end

        include Readers
        override_variant_reader(as_revoke_service_period_type_sort, AWS::PartnerCentralChannel::RevokeServicePeriodTypeSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::RevokeServicePeriodTypeSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Sorting options specific to program management account handshakes.
      class ProgramManagementAccountTypeSort
        getter value : AWS::PartnerCentralChannel::ProgramManagementAccountTypeSort

        def initialize(@value : AWS::PartnerCentralChannel::ProgramManagementAccountTypeSort)
        end

        include Readers
        override_variant_reader(as_program_management_account_type_sort, AWS::PartnerCentralChannel::ProgramManagementAccountTypeSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ProgramManagementAccountTypeSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StartServicePeriodTypeSort | Variants::RevokeServicePeriodTypeSort | Variants::ProgramManagementAccountTypeSort | Unknown

    define_variant_factories(
      {start_service_period_type_sort, StartServicePeriodTypeSort, AWS::PartnerCentralChannel::StartServicePeriodTypeSort},
      {revoke_service_period_type_sort, RevokeServicePeriodTypeSort, AWS::PartnerCentralChannel::RevokeServicePeriodTypeSort},
      {program_management_account_type_sort, ProgramManagementAccountTypeSort, AWS::PartnerCentralChannel::ProgramManagementAccountTypeSort},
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
                 when "startServicePeriodTypeSort"       then Variants::StartServicePeriodTypeSort.new(pull)
                 when "revokeServicePeriodTypeSort"      then Variants::RevokeServicePeriodTypeSort.new(pull)
                 when "programManagementAccountTypeSort" then Variants::ProgramManagementAccountTypeSort.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListChannelHandshakesTypeSort",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListChannelHandshakesTypeSort",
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
              in Variants::StartServicePeriodTypeSort       then "startServicePeriodTypeSort"
              in Variants::RevokeServicePeriodTypeSort      then "revokeServicePeriodTypeSort"
              in Variants::ProgramManagementAccountTypeSort then "programManagementAccountTypeSort"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::ListChannelHandshakesTypeSort::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeSort.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeSort.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeSort.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::ListChannelHandshakesTypeSort.to_json(__v, json) } }
        end
      end
    end
  end

  class ListProgramManagementAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to filter accounts.
    member catalog : ::String, "catalog", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # Filter by display names.
    member display_names : ::Array(::String), "displayNames"

    # Filter by program types.
    member programs : ::Array((AWS::PartnerCentralChannel::Program | ::String)), "programs", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::Program)

    # Filter by AWS account IDs.
    member account_ids : ::Array(::String), "accountIds"

    # Filter by program management account statuses.
    member statuses : ::Array((AWS::PartnerCentralChannel::ProgramManagementAccountStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ProgramManagementAccountStatus)

    # Sorting options for the results.
    member sort : AWS::PartnerCentralChannel::ListProgramManagementAccountsSortBase, "sort"

    # Token for retrieving the next page of results.
    member next_token : ::String, "nextToken"

    # Filter by program management account type.
    member type_ : (AWS::PartnerCentralChannel::ProgramManagementAccountType | ::String), "type", converter: AWS::PartnerCentralChannel::Converters::ProgramManagementAccountType

    define_shape_methods
  end

  class ListProgramManagementAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of program management accounts matching the criteria.
    member items : ::Array(AWS::PartnerCentralChannel::ProgramManagementAccountSummary), "items"

    # Token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Base sorting configuration for program management accounts.
  class ListProgramManagementAccountsSortBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sort order (ascending or descending).
    member sort_order : (AWS::PartnerCentralChannel::SortOrder | ::String), "sortOrder", converter: AWS::PartnerCentralChannel::Converters::SortOrder, required: true

    # **Required.**
    # The field to sort by.
    member sort_by : (AWS::PartnerCentralChannel::ListProgramManagementAccountsSortName | ::String), "sortBy", converter: AWS::PartnerCentralChannel::Converters::ListProgramManagementAccountsSortName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ListProgramManagementAccountsSortName, ListProgramManagementAccountsSortName,
    {UpdatedAt, "UpdatedAt", ""},
  )

  class ListRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier to filter relationships.
    member catalog : ::String, "catalog", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # Filter by associated AWS account IDs.
    member associated_account_ids : ::Array(::String), "associatedAccountIds"

    # Filter by association types.
    member association_types : ::Array((AWS::PartnerCentralChannel::AssociationType | ::String)), "associationTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::AssociationType)

    # Filter by display names.
    member display_names : ::Array(::String), "displayNames"

    # Filter by program management account identifiers.
    member program_management_account_identifiers : ::Array(::String), "programManagementAccountIdentifiers"

    # Sorting options for the results.
    member sort : AWS::PartnerCentralChannel::ListRelationshipsSortBase, "sort"

    # Token for retrieving the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of relationships matching the criteria.
    member items : ::Array(AWS::PartnerCentralChannel::RelationshipSummary), "items"

    # Token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Base sorting configuration for relationships.
  class ListRelationshipsSortBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sort order (ascending or descending).
    member sort_order : (AWS::PartnerCentralChannel::SortOrder | ::String), "sortOrder", converter: AWS::PartnerCentralChannel::Converters::SortOrder, required: true

    # **Required.**
    # The field to sort by.
    member sort_by : (AWS::PartnerCentralChannel::ListRelationshipsSortName | ::String), "sortBy", converter: AWS::PartnerCentralChannel::Converters::ListRelationshipsSortName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ListRelationshipsSortName, ListRelationshipsSortName,
    {UpdatedAt, "UpdatedAt", ""},
  )

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Key-value pairs associated with the resource.
    member tags : ::Array(AWS::PartnerCentralChannel::Tag), "tags"

    define_shape_methods
  end

  # Details specific to managed services attestation channel contracts.
  # Applies only to managed services attestation channel contracts.
  class ManagedServicesAttestationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The legal name of the end customer's legal entity.
    member legal_entity_name : ::String, "legalEntityName", required: true

    # **Required.**
    # The identifier of the relationship covered by the attestation.
    member relationship_identifier : ::String, "relationshipIdentifier", required: true

    # **Required.**
    # The identifier of the program management account.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # **Required.**
    # The end date of the managed services attestation.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The managed services that the partner provides to the end customer.
    member supported_services : ::Array((AWS::PartnerCentralChannel::ManagedServicesSupportedService | ::String)), "supportedServices", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ManagedServicesSupportedService), required: true

    # **Required.**
    # The name of the person who signs the attestation for the end customer.
    member signatory_name : ::String, "signatoryName", required: true

    # **Required.**
    # The email address of the signatory.
    member signatory_email : ::String, "signatoryEmail", required: true

    # The AWS account IDs of the end customer's member accounts covered by
    # the managed services.
    member member_account_ids : ::Array(::String), "memberAccountIds"

    # The address of the end customer's legal entity, if available.
    member legal_entity_address : AWS::PartnerCentralChannel::Address, "legalEntityAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legal_entity_name="
      io << "[REDACTED]"
      io << ", relationship_identifier="
      @relationship_identifier.inspect(io)
      io << ", program_management_account_identifier="
      @program_management_account_identifier.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", supported_services="
      @supported_services.inspect(io)
      io << ", signatory_name="
      io << "[REDACTED]"
      io << ", signatory_email="
      io << "[REDACTED]"
      io << ", member_account_ids="
      @member_account_ids.inspect(io)
      io << ", legal_entity_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Payload for managed services attestation channel contract requests.
  # Applies only to managed services attestation channel contracts.
  class ManagedServicesAttestationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The legal name of the end customer's legal entity.
    member legal_entity_name : ::String, "legalEntityName", required: true

    # **Required.**
    # The identifier of the managed services relationship to cover with the
    # attestation.
    member relationship_identifier : ::String, "relationshipIdentifier", required: true

    # **Required.**
    # The identifier of the program management account for the relationship.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # **Required.**
    # The end date of the attestation, which must be after the start date of
    # the relationship.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The managed services that the partner provides to the end customer.
    member supported_services : ::Array((AWS::PartnerCentralChannel::ManagedServicesSupportedService | ::String)), "supportedServices", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ManagedServicesSupportedService), required: true

    # **Required.**
    # The address of the end customer's legal entity.
    member legal_entity_address : AWS::PartnerCentralChannel::Address, "legalEntityAddress", required: true

    # **Required.**
    # The name of the person who signs the attestation for the end customer.
    member signatory_name : ::String, "signatoryName", required: true

    # **Required.**
    # The email address to which the attestation is sent for signature.
    member signatory_email : ::String, "signatoryEmail", required: true

    # The AWS account IDs of the end customer's member accounts to cover,
    # not allowed when the account scope is the entire organization.
    member member_account_ids : ::Array(::String), "memberAccountIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legal_entity_name="
      io << "[REDACTED]"
      io << ", relationship_identifier="
      @relationship_identifier.inspect(io)
      io << ", program_management_account_identifier="
      @program_management_account_identifier.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", supported_services="
      @supported_services.inspect(io)
      io << ", legal_entity_address="
      io << "[REDACTED]"
      io << ", signatory_name="
      io << "[REDACTED]"
      io << ", signatory_email="
      io << "[REDACTED]"
      io << ", member_account_ids="
      @member_account_ids.inspect(io)
      io << ">"
    end
  end

  # Summary information about a managed services attestation channel
  # contract. Applies only to managed services attestation channel
  # contracts.
  class ManagedServicesAttestationSummaryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The legal name of the end customer's legal entity.
    member legal_entity_name : ::String, "legalEntityName", required: true

    # **Required.**
    # The identifier of the relationship covered by the attestation.
    member relationship_identifier : ::String, "relationshipIdentifier", required: true

    # **Required.**
    # The identifier of the program management account.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # **Required.**
    # The end date of the managed services attestation.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The managed services that the partner provides to the end customer.
    member supported_services : ::Array((AWS::PartnerCentralChannel::ManagedServicesSupportedService | ::String)), "supportedServices", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ManagedServicesSupportedService), required: true

    # The AWS account IDs of the end customer's member accounts covered by
    # the managed services.
    member member_account_ids : ::Array(::String), "memberAccountIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legal_entity_name="
      io << "[REDACTED]"
      io << ", relationship_identifier="
      @relationship_identifier.inspect(io)
      io << ", program_management_account_identifier="
      @program_management_account_identifier.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", supported_services="
      @supported_services.inspect(io)
      io << ", member_account_ids="
      @member_account_ids.inspect(io)
      io << ">"
    end
  end

  # Filters specific to managed services attestation channel contracts.
  # Applies only to managed services attestation channel contracts.
  class ManagedServicesAttestationTypeFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter by relationship identifiers.
    member relationship_identifiers : ::Array(::String), "relationshipIdentifiers"

    # Filter by legal entity names.
    member legal_entity_names : ::Array(::String), "legalEntityNames"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " relationship_identifiers="
      @relationship_identifiers.inspect(io)
      io << ", legal_entity_names="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Sorting options specific to managed services attestation channel
  # contracts. Applies only to managed services attestation channel
  # contracts.
  class ManagedServicesAttestationTypeSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sort order (ascending or descending).
    member sort_order : (AWS::PartnerCentralChannel::SortOrder | ::String), "sortOrder", converter: AWS::PartnerCentralChannel::Converters::SortOrder, required: true

    # **Required.**
    # The field to sort by.
    member sort_by : (AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSortName | ::String), "sortBy", converter: AWS::PartnerCentralChannel::Converters::ManagedServicesAttestationTypeSortName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ManagedServicesAttestationTypeSortName, ManagedServicesAttestationTypeSortName,
    {UpdatedAt, "UpdatedAt", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ManagedServicesSupportedService, ManagedServicesSupportedService,
    {Monitoring, "MONITORING", ""},
    {Patching, "PATCHING", ""},
    {Security, "SECURITY", ""},
    {BackupAndDisasterRecovery, "BACKUP_AND_DISASTER_RECOVERY", ""},
    {FinancialOperations, "FINANCIAL_OPERATIONS", ""},
    {InfrastructureAsCodeAndAutomation, "INFRASTRUCTURE_AS_CODE_AND_AUTOMATION", ""},
    {WellArchitected, "WELL_ARCHITECTED", ""},
    {ArtificialIntelligenceAndMachineLearningOperations, "ARTIFICIAL_INTELLIGENCE_AND_MACHINE_LEARNING_OPERATIONS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ParticipantType, ParticipantType,
    {Sender, "SENDER", ""},
    {Receiver, "RECEIVER", ""},
  )

  # Configuration for partner-led support plans.
  class PartnerLedSupport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The coverage level for partner-led support.
    member coverage : (AWS::PartnerCentralChannel::Coverage | ::String), "coverage", converter: AWS::PartnerCentralChannel::Converters::Coverage, required: true

    # **Required.**
    # The location of the Technical Account Manager (TAM).
    member tam_location : ::String, "tamLocation", required: true

    # The provider of the partner-led support.
    member provider : (AWS::PartnerCentralChannel::Provider | ::String), "provider", converter: AWS::PartnerCentralChannel::Converters::Provider

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::Program, Program,
    {SolutionProvider, "SOLUTION_PROVIDER", ""},
    {Distribution, "DISTRIBUTION", ""},
    {DistributionSeller, "DISTRIBUTION_SELLER", ""},
    {ManagedServicesProvider, "MANAGED_SERVICES_PROVIDER", ""},
  )

  # Details specific to program management account handshakes.
  class ProgramManagementAccountHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The program associated with the handshake.
    member program : (AWS::PartnerCentralChannel::Program | ::String), "program", converter: AWS::PartnerCentralChannel::Converters::Program

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ProgramManagementAccountStatus, ProgramManagementAccountStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Summary information about a program management account.
  class ProgramManagementAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the program management account.
    member id : ::String, "id"

    # The current revision number of the program management account.
    member revision : ::String, "revision"

    # The catalog identifier associated with the account.
    member catalog : ::String, "catalog"

    # The program type for the management account.
    member program : (AWS::PartnerCentralChannel::Program | ::String), "program", converter: AWS::PartnerCentralChannel::Converters::Program

    # The display name of the program management account.
    member display_name : ::String, "displayName"

    # The AWS account ID associated with the program management account.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the program management account.
    member arn : ::String, "arn"

    # The timestamp when the account was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the account was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The start date of the program management account.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the program management account.
    member status : (AWS::PartnerCentralChannel::ProgramManagementAccountStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::ProgramManagementAccountStatus

    # The type of the program management account.
    member type_ : (AWS::PartnerCentralChannel::ProgramManagementAccountType | ::String), "type", converter: AWS::PartnerCentralChannel::Converters::ProgramManagementAccountType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ProgramManagementAccountType, ProgramManagementAccountType,
    {ResaleBillingTransfer, "RESALE_BILLING_TRANSFER", ""},
    {ManagedServices, "MANAGED_SERVICES", ""},
  )

  # Type-specific filters for program management accounts.
  class ProgramManagementAccountTypeFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter by program types.
    member programs : ::Array((AWS::PartnerCentralChannel::Program | ::String)), "programs", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::Program)

    define_shape_methods
  end

  # Type-specific sorting options for program management accounts.
  class ProgramManagementAccountTypeSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sort order (ascending or descending).
    member sort_order : (AWS::PartnerCentralChannel::SortOrder | ::String), "sortOrder", converter: AWS::PartnerCentralChannel::Converters::SortOrder, required: true

    # **Required.**
    # The field to sort by.
    member sort_by : (AWS::PartnerCentralChannel::ProgramManagementAccountTypeSortName | ::String), "sortBy", converter: AWS::PartnerCentralChannel::Converters::ProgramManagementAccountTypeSortName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ProgramManagementAccountTypeSortName, ProgramManagementAccountTypeSortName,
    {UpdatedAt, "UpdatedAt", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::Provider, Provider,
    {Distributor, "DISTRIBUTOR", ""},
    {DistributionSeller, "DISTRIBUTION_SELLER", ""},
  )

  # Contains details about a rejected channel handshake.
  class RejectChannelHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the rejected handshake.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the rejected handshake.
    member arn : ::String, "arn"

    # The current status of the rejected handshake.
    member status : (AWS::PartnerCentralChannel::HandshakeStatus | ::String), "status", converter: AWS::PartnerCentralChannel::Converters::HandshakeStatus

    define_shape_methods
  end

  class RejectChannelHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the handshake request.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the channel handshake to reject.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class RejectChannelHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the rejected channel handshake.
    member channel_handshake_detail : AWS::PartnerCentralChannel::RejectChannelHandshakeDetail, "channelHandshakeDetail"

    define_shape_methods
  end

  # Detailed information about a partner relationship.
  class RelationshipDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the relationship.
    member arn : ::String, "arn"

    # The unique identifier of the relationship.
    member id : ::String, "id"

    # The current revision number of the relationship.
    member revision : ::String, "revision"

    # The catalog identifier associated with the relationship.
    member catalog : ::String, "catalog"

    # The type of association for the relationship.
    member association_type : (AWS::PartnerCentralChannel::AssociationType | ::String), "associationType", converter: AWS::PartnerCentralChannel::Converters::AssociationType

    # The identifier of the program management account.
    member program_management_account_id : ::String, "programManagementAccountId"

    # The AWS account ID associated in this relationship.
    member associated_account_id : ::String, "associatedAccountId"

    # The display name of the relationship.
    member display_name : ::String, "displayName"

    # The resale account model for the relationship. Applies only to billing
    # transfer relationships.
    member resale_account_model : (AWS::PartnerCentralChannel::ResaleAccountModel | ::String), "resaleAccountModel", converter: AWS::PartnerCentralChannel::Converters::ResaleAccountModel

    # The business sector for the relationship.
    member sector : (AWS::PartnerCentralChannel::Sector | ::String), "sector", converter: AWS::PartnerCentralChannel::Converters::Sector

    # The account scope of the managed services relationship. Applies only
    # to managed services relationships.
    member account_scope : (AWS::PartnerCentralChannel::AccountScope | ::String), "accountScope", converter: AWS::PartnerCentralChannel::Converters::AccountScope

    # The identifier of the channel contract currently in effect for the
    # relationship. Applies only to managed services relationships.
    member channel_contract_id : ::String, "channelContractId"

    # The timestamp when the relationship was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the relationship was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The start date of the relationship.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    # The end date of the relationship.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Summary information about a partner relationship.
  class RelationshipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the relationship.
    member arn : ::String, "arn"

    # The unique identifier of the relationship.
    member id : ::String, "id"

    # The current revision number of the relationship.
    member revision : ::String, "revision"

    # The catalog identifier associated with the relationship.
    member catalog : ::String, "catalog"

    # The type of association for the relationship.
    member association_type : (AWS::PartnerCentralChannel::AssociationType | ::String), "associationType", converter: AWS::PartnerCentralChannel::Converters::AssociationType

    # The identifier of the program management account.
    member program_management_account_id : ::String, "programManagementAccountId"

    # The AWS account ID associated in this relationship.
    member associated_account_id : ::String, "associatedAccountId"

    # The display name of the relationship.
    member display_name : ::String, "displayName"

    # The business sector for the relationship.
    member sector : (AWS::PartnerCentralChannel::Sector | ::String), "sector", converter: AWS::PartnerCentralChannel::Converters::Sector

    # The timestamp when the relationship was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the relationship was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The start date of the relationship.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ResaleAccountModel, ResaleAccountModel,
    {Distributor, "DISTRIBUTOR", ""},
    {EndCustomer, "END_CUSTOMER", ""},
    {SolutionProvider, "SOLUTION_PROVIDER", ""},
  )

  # Configuration for resold enterprise support plans.
  class ResoldEnterprise
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The coverage level for resold enterprise support.
    member coverage : (AWS::PartnerCentralChannel::Coverage | ::String), "coverage", converter: AWS::PartnerCentralChannel::Converters::Coverage, required: true

    # **Required.**
    # The location of the Technical Account Manager (TAM).
    member tam_location : ::String, "tamLocation", required: true

    # The AWS account ID to charge for the support plan.
    member charge_account_id : ::String, "chargeAccountId"

    define_shape_methods
  end

  # Configuration for resold unified operations support plans.
  class ResoldUnifiedOperations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The coverage level for resold unified operations support.
    member coverage : (AWS::PartnerCentralChannel::Coverage | ::String), "coverage", converter: AWS::PartnerCentralChannel::Converters::Coverage, required: true

    # **Required.**
    # The location of the Technical Account Manager (TAM).
    member tam_location : ::String, "tamLocation", required: true

    # The AWS account ID to charge for the support plan.
    member charge_account_id : ::String, "chargeAccountId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the resource not found error.
    member message : ::String, "message"

    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Details specific to revoke service period handshakes.
  class RevokeServicePeriodHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A note explaining the reason for revoking the service period.
    member note : ::String, "note"

    # The type of service period being revoked.
    member service_period_type : (AWS::PartnerCentralChannel::ServicePeriodType | ::String), "servicePeriodType", converter: AWS::PartnerCentralChannel::Converters::ServicePeriodType

    # The minimum number of days notice required for revocation.
    member minimum_notice_days : ::String, "minimumNoticeDays"

    # The start date of the service period being revoked.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    # The end date of the service period being revoked.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Payload for revoke service period handshake requests.
  class RevokeServicePeriodPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the program management account.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # A note explaining the reason for revoking the service period.
    member note : ::String, "note"

    define_shape_methods
  end

  # Filters specific to revoke service period handshakes.
  class RevokeServicePeriodTypeFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter by service period types.
    member service_period_types : ::Array((AWS::PartnerCentralChannel::ServicePeriodType | ::String)), "servicePeriodTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ServicePeriodType)

    define_shape_methods
  end

  # Sorting options specific to revoke service period handshakes.
  class RevokeServicePeriodTypeSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sort order (ascending or descending).
    member sort_order : (AWS::PartnerCentralChannel::SortOrder | ::String), "sortOrder", converter: AWS::PartnerCentralChannel::Converters::SortOrder, required: true

    # **Required.**
    # The field to sort by.
    member sort_by : (AWS::PartnerCentralChannel::RevokeServicePeriodTypeSortName | ::String), "sortBy", converter: AWS::PartnerCentralChannel::Converters::RevokeServicePeriodTypeSortName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::RevokeServicePeriodTypeSortName, RevokeServicePeriodTypeSortName,
    {UpdatedAt, "UpdatedAt", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::Sector, Sector,
    {Commercial, "COMMERCIAL", ""},
    {Government, "GOVERNMENT", ""},
    {GovernmentException, "GOVERNMENT_EXCEPTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ServicePeriodType, ServicePeriodType,
    {MinimumNoticePeriod, "MINIMUM_NOTICE_PERIOD", ""},
    {FixedCommitmentPeriod, "FIXED_COMMITMENT_PERIOD", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the service quota exceeded error.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that would exceed the quota.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that would exceed the quota.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The code identifying the specific quota that would be exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would exceed a service quota limit.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::SortOrder, SortOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  # Details specific to start service period handshakes.
  class StartServicePeriodHandshakeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A note providing additional information about the service period.
    member note : ::String, "note"

    # The type of service period being started.
    member service_period_type : (AWS::PartnerCentralChannel::ServicePeriodType | ::String), "servicePeriodType", converter: AWS::PartnerCentralChannel::Converters::ServicePeriodType

    # The minimum number of days notice required for changes.
    member minimum_notice_days : ::String, "minimumNoticeDays"

    # The start date of the service period.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    # The end date of the service period.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Payload for start service period handshake requests.
  class StartServicePeriodPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the program management account.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # **Required.**
    # The type of service period being started.
    member service_period_type : (AWS::PartnerCentralChannel::ServicePeriodType | ::String), "servicePeriodType", converter: AWS::PartnerCentralChannel::Converters::ServicePeriodType, required: true

    # A note providing additional information about the service period.
    member note : ::String, "note"

    # The minimum number of days notice required for changes.
    member minimum_notice_days : ::String, "minimumNoticeDays"

    # The end date of the service period.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Filters specific to start service period handshakes.
  class StartServicePeriodTypeFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter by service period types.
    member service_period_types : ::Array((AWS::PartnerCentralChannel::ServicePeriodType | ::String)), "servicePeriodTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralChannel::Converters::ServicePeriodType)

    define_shape_methods
  end

  # Sorting options specific to start service period handshakes.
  class StartServicePeriodTypeSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sort order (ascending or descending).
    member sort_order : (AWS::PartnerCentralChannel::SortOrder | ::String), "sortOrder", converter: AWS::PartnerCentralChannel::Converters::SortOrder, required: true

    # **Required.**
    # The field to sort by.
    member sort_by : (AWS::PartnerCentralChannel::StartServicePeriodTypeSortName | ::String), "sortBy", converter: AWS::PartnerCentralChannel::Converters::StartServicePeriodTypeSortName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::StartServicePeriodTypeSortName, StartServicePeriodTypeSortName,
    {UpdatedAt, "UpdatedAt", ""},
  )

  # Configuration for different types of support plans.
  module SupportPlan
    module Readers
      define_variant_readers(
        {as_resold_enterprise, Variants::ResoldEnterprise, AWS::PartnerCentralChannel::ResoldEnterprise},
        {as_partner_led_support, Variants::PartnerLedSupport, AWS::PartnerCentralChannel::PartnerLedSupport},
        {as_resold_unified_operations, Variants::ResoldUnifiedOperations, AWS::PartnerCentralChannel::ResoldUnifiedOperations},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for resold enterprise support plans.
      class ResoldEnterprise
        getter value : AWS::PartnerCentralChannel::ResoldEnterprise

        def initialize(@value : AWS::PartnerCentralChannel::ResoldEnterprise)
        end

        include Readers
        override_variant_reader(as_resold_enterprise, AWS::PartnerCentralChannel::ResoldEnterprise)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ResoldEnterprise.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for partner-led support plans.
      class PartnerLedSupport
        getter value : AWS::PartnerCentralChannel::PartnerLedSupport

        def initialize(@value : AWS::PartnerCentralChannel::PartnerLedSupport)
        end

        include Readers
        override_variant_reader(as_partner_led_support, AWS::PartnerCentralChannel::PartnerLedSupport)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::PartnerLedSupport.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for resold unified operations support plans.
      class ResoldUnifiedOperations
        getter value : AWS::PartnerCentralChannel::ResoldUnifiedOperations

        def initialize(@value : AWS::PartnerCentralChannel::ResoldUnifiedOperations)
        end

        include Readers
        override_variant_reader(as_resold_unified_operations, AWS::PartnerCentralChannel::ResoldUnifiedOperations)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralChannel::ResoldUnifiedOperations.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ResoldEnterprise | Variants::PartnerLedSupport | Variants::ResoldUnifiedOperations | Unknown

    define_variant_factories(
      {resold_enterprise, ResoldEnterprise, AWS::PartnerCentralChannel::ResoldEnterprise},
      {partner_led_support, PartnerLedSupport, AWS::PartnerCentralChannel::PartnerLedSupport},
      {resold_unified_operations, ResoldUnifiedOperations, AWS::PartnerCentralChannel::ResoldUnifiedOperations},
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
                 when "resoldEnterprise"        then Variants::ResoldEnterprise.new(pull)
                 when "partnerLedSupport"       then Variants::PartnerLedSupport.new(pull)
                 when "resoldUnifiedOperations" then Variants::ResoldUnifiedOperations.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SupportPlan",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SupportPlan",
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
              in Variants::ResoldEnterprise        then "resoldEnterprise"
              in Variants::PartnerLedSupport       then "partnerLedSupport"
              in Variants::ResoldUnifiedOperations then "resoldUnifiedOperations"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralChannel::SupportPlan::Unknown"))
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
        pull.read_array { arr << ::AWS::PartnerCentralChannel::SupportPlan.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralChannel::SupportPlan.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralChannel::SupportPlan.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralChannel::SupportPlan.to_json(__v, json) } }
        end
      end
    end
  end

  # A key-value pair that can be associated with a resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Key-value pairs to associate with the resource.
    member tags : ::Array(AWS::PartnerCentralChannel::Tag), "tags", required: true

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
    # A message describing the throttling error.
    member message : ::String, "message"

    # The service code associated with the throttling error.
    member service_code : ::String, "serviceCode"

    # The quota code associated with the throttling error.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request was throttled due to too many requests being sent in a short
  # period.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains details about an updated program management account.
  class UpdateProgramManagementAccountDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the updated program management account.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the updated program management
    # account.
    member arn : ::String, "arn"

    # The new revision number of the program management account.
    member revision : ::String, "revision"

    # The updated display name of the program management account.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  class UpdateProgramManagementAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the program management account.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the program management account to update.
    member identifier : ::String, "identifier", required: true

    # The current revision number of the program management account.
    member revision : ::String, "revision"

    # The new display name for the program management account.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  class UpdateProgramManagementAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the updated program management account.
    member program_management_account_detail : AWS::PartnerCentralChannel::UpdateProgramManagementAccountDetail, "programManagementAccountDetail"

    define_shape_methods
  end

  # Contains details about an updated relationship.
  class UpdateRelationshipDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated relationship.
    member arn : ::String, "arn"

    # The unique identifier of the updated relationship.
    member id : ::String, "id"

    # The new revision number of the relationship.
    member revision : ::String, "revision"

    # The updated display name of the relationship.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  class UpdateRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog identifier for the relationship.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The unique identifier of the relationship to update.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The identifier of the program management account associated with the
    # relationship.
    member program_management_account_identifier : ::String, "programManagementAccountIdentifier", required: true

    # The current revision number of the relationship.
    member revision : ::String, "revision"

    # The new display name for the relationship.
    member display_name : ::String, "displayName"

    # The updated support plan for the relationship. Applies only to billing
    # transfer relationships.
    member requested_support_plan : AWS::PartnerCentralChannel::SupportPlan::Type, "requestedSupportPlan", converter: AWS::PartnerCentralChannel::SupportPlan

    define_shape_methods
  end

  class UpdateRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the updated relationship.
    member relationship_detail : AWS::PartnerCentralChannel::UpdateRelationshipDetail, "relationshipDetail"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the validation error.
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::PartnerCentralChannel::ValidationExceptionReason | ::String), "reason", converter: AWS::PartnerCentralChannel::Converters::ValidationExceptionReason

    # A list of fields that failed validation.
    member field_list : ::Array(AWS::PartnerCentralChannel::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request failed validation due to invalid input parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The validation error code for the field.
    member code : ::String, "code", required: true

    # **Required.**
    # A descriptive message about the validation error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralChannel::ValidationExceptionReason, ValidationExceptionReason,
    {RequestValidationFailed, "REQUEST_VALIDATION_FAILED", ""},
    {BusinessValidationFailed, "BUSINESS_VALIDATION_FAILED", ""},
  )
end
