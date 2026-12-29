require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Interconnect
  class AcceptConnectionProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AttachPoint to which the connection should be associated.
    member attach_point : AWS::Interconnect::AttachPoint::Type, "attachPoint", converter: AWS::Interconnect::AttachPoint, required: true

    # **Required.**
    # An Activation Key that was generated on a supported partner's portal.
    # This key captures the desired parameters from the initial creation
    # request.
    #
    # The details of this request can be described using with
    # DescribeConnectionProposal.
    member activation_key : ::String, "activationKey", required: true

    # A description to distinguish this Connection.
    member description : ::String, "description"

    # The tags to associate with the resulting Connection.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token used for the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attach_point="
      @attach_point.inspect(io)
      io << ", activation_key="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class AcceptConnectionProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The created Connection object.
    member connection : AWS::Interconnect::Connection, "connection"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The calling principal is not allowed to access the specified resource,
  # or the resource does not exist.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # A physical street address.
  class Address
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The street name.
    member street : ::String, "street", required: true

    # **Required.**
    # The city or locality.
    member locality : ::String, "locality", required: true

    # **Required.**
    # The state, province or region.
    member region : ::String, "region", required: true

    # **Required.**
    # The postal code.
    member postal_code : ::String, "postalCode", required: true

    # **Required.**
    # The ISO 3166 two-letter or three-letter country code.
    member country : ::String, "country", required: true

    # The building or street number.
    member address_number : ::String, "addressNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " street="
      io << "[REDACTED]"
      io << ", locality="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", address_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A generalization of an Amazon Web Services network location to which a
  # Connection can be attached.
  #
  # Currently, the only supported type of AttachPoint is a DirectConnect
  # Gateway.
  module AttachPoint
    module Readers
      define_variant_readers(
        {as_direct_connect_gateway, Variants::DirectConnectGateway, ::String},
        {as_arn, Variants::Arn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Identifies an DirectConnect Gateway attach point by
      # DirectConnectGatewayID.
      class DirectConnectGateway
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_direct_connect_gateway, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("directConnectGateway")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Identifies an attach point by full ARN.
      class Arn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("arn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::DirectConnectGateway | Variants::Arn | Unknown

    define_variant_factories(
      {direct_connect_gateway, DirectConnectGateway, ::String},
      {arn, Arn, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "directConnectGateway" then Variants::DirectConnectGateway.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "arn"                  then Variants::Arn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                             (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AttachPoint", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AttachPoint", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Describes a possible Attach Point for a Connection.
  class AttachPointDescriptor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of identifier for the AttachPoint, which will dictate the
    # syntax of the identifier.
    #
    # Current types include:
    #
    # - ARN
    # - DirectConnect Gateway
    member type_ : (AWS::Interconnect::AttachPointType | ::String), "type", converter: AWS::Interconnect::Converters::AttachPointType, required: true

    # **Required.**
    # The identifier for the specific type of the AttachPoint.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The descriptive name of the identifier attach point.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Interconnect::AttachPointType, AttachPointType,
    {DirectConnectGateway, "DirectConnectGateway", ""},
  )

  # Contains the details about the available and supported bandwidths.
  class Bandwidths
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of currently available bandwidths.
    member available : ::Array(::String), "available"

    # The list of all bandwidths that this environment plans to support
    member supported : ::Array(::String), "supported"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to a conflict.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # The object describing the provided connectivity from the Amazon Web
  # Services region to the partner location.
  class Connection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The short identifier of the connection object.
    member id : ::String, "id", required: true

    # **Required.**
    # An ARN of a Connection object.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A descriptive name for the Connection.
    member description : ::String, "description", required: true

    # **Required.**
    # The specific selected bandwidth of this Connection.
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The Attach Point to which the Connection should be associated.
    member attach_point : AWS::Interconnect::AttachPoint::Type, "attachPoint", converter: AWS::Interconnect::AttachPoint, required: true

    # **Required.**
    # The specific Environment this Connection is placed upon.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The provider on the remote side of this Connection.
    member provider : AWS::Interconnect::Provider::Type, "provider", converter: AWS::Interconnect::Provider, required: true

    # **Required.**
    # The provider specific location on the remote side of this Connection
    member location : ::String, "location", required: true

    # **Required.**
    # The specific product type of this Connection.
    member type_ : ::String, "type", required: true

    # **Required.**
    # - `requested`: The initial state of a connection. The state will
    #   remain here until the Connection is accepted on the Partner portal.
    # - `pending`: The connection has been accepted and is being provisioned
    #   between Amazon Web Services and the Partner.
    # - `available`: The connection has been fully provisioned between
    #   Amazon Web Services and the Partner.
    # - `deleting`: The connection is being deleted.
    # - `deleted`: The connection has been deleted.
    # - `failed`: The connection has failed to be created.
    # - `updating`: The connection is being updated.
    member state : (AWS::Interconnect::ConnectionState | ::String), "state", converter: AWS::Interconnect::Converters::ConnectionState, required: true

    # **Required.**
    # An identifier used by both Amazon Web Services and the remote partner
    # to identify the specific Connection.
    member shared_id : ::String, "sharedId", required: true

    # **Required.**
    # The account that owns this Connection
    member owner_account : ::String, "ownerAccount", required: true

    # **Required.**
    # The Activation Key associated to this Connection.
    member activation_key : ::String, "activationKey", required: true

    # The billing tier this Connection is currently assigned.
    member billing_tier : ::Int32, "billingTier"

    # The tags on the Connection
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", bandwidth="
      @bandwidth.inspect(io)
      io << ", attach_point="
      @attach_point.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", provider="
      @provider.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", shared_id="
      @shared_id.inspect(io)
      io << ", owner_account="
      @owner_account.inspect(io)
      io << ", activation_key="
      io << "[REDACTED]"
      io << ", billing_tier="
      @billing_tier.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Interconnect::ConnectionState, ConnectionState,
    {Available, "available", ""},
    {Requested, "requested", ""},
    {Pending, "pending", ""},
    {Down, "down", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Failed, "failed", ""},
    {Updating, "updating", ""},
  )

  # Summarized view of a Connection object.
  class ConnectionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the requested Connection
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the Connection
    member arn : ::String, "arn", required: true

    # **Required.**
    # A descriptive name of the Connection
    member description : ::String, "description", required: true

    # **Required.**
    # The bandwidth of the Connection
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The Attach Point to which the Connection should be associated.
    member attach_point : AWS::Interconnect::AttachPoint::Type, "attachPoint", converter: AWS::Interconnect::AttachPoint, required: true

    # **Required.**
    # The Environment that this Connection is created on.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The provider on the remote end of this Connection
    member provider : AWS::Interconnect::Provider::Type, "provider", converter: AWS::Interconnect::Provider, required: true

    # **Required.**
    # The provider specific location at the remote end of this Connection
    member location : ::String, "location", required: true

    # **Required.**
    # The product variant supplied by this resource.
    member type_ : ::String, "type", required: true

    # **Required.**
    # - `requested`: The initial state of a connection. The state will
    #   remain here until the Connection is accepted on the Partner portal.
    # - `pending`: The connection has been accepted and is being provisioned
    #   between Amazon Web Services and the Partner.
    # - `available`: The connection has been fully provisioned between
    #   Amazon Web Services and the Partner.
    # - `deleting`: The connection is being deleted.
    # - `deleted`: The connection has been deleted.
    # - `failed`: The connection has failed to be created.
    # - `updating`: The connection is being updated.
    member state : (AWS::Interconnect::ConnectionState | ::String), "state", converter: AWS::Interconnect::Converters::ConnectionState, required: true

    # **Required.**
    # An identifier used by both Amazon Web Services and the remote partner
    # to identify the specific Connection.
    member shared_id : ::String, "sharedId", required: true

    # The billing tier this Connection is currently assigned.
    member billing_tier : ::Int32, "billingTier"

    define_shape_methods
  end

  class CreateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description to distinguish this Connection.
    member description : ::String, "description"

    # **Required.**
    # The desired bandwidth of the requested Connection
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The AttachPoint to which the connection should be associated.
    member attach_point : AWS::Interconnect::AttachPoint::Type, "attachPoint", converter: AWS::Interconnect::AttachPoint, required: true

    # **Required.**
    # The identifier of the Environment across which this Connection should
    # be created.
    #
    # The available Environment objects can be determined using
    # ListEnvironments.
    member environment_id : ::String, "environmentId", required: true

    # Account and/or principal identifying information that can be verified
    # by the partner of this specific Environment.
    member remote_account : AWS::Interconnect::RemoteAccountIdentifier::Type, "remoteAccount", converter: AWS::Interconnect::RemoteAccountIdentifier

    # The tag to associate with the resulting Connection.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token used for the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resulting Connection.
    member connection : AWS::Interconnect::Connection, "connection"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the Connection to be deleted.
    member identifier : ::String, "identifier", required: true

    # Idempotency token used for the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Connection object that has been marked for deletion.
    member connection : AWS::Interconnect::Connection, "connection", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeConnectionProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An Activation Key that was generated on a supported partner's portal.
    # This key captures the desired parameters from the initial creation
    # request.
    member activation_key : ::String, "activationKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " activation_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeConnectionProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The bandwidth of the proposed Connection.
    member bandwidth : ::String, "bandwidth", required: true

    # **Required.**
    # The identifier of the Environment upon which the Connection would be
    # placed if this proposal were accepted.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The partner provider of the specific Environment of the proposal.
    member provider : AWS::Interconnect::Provider::Type, "provider", converter: AWS::Interconnect::Provider, required: true

    # **Required.**
    # The partner specific location distinguisher of the specific
    # Environment of the proposal.
    member location : ::String, "location", required: true

    define_shape_methods
  end

  # Defines the logical topology that an Amazon Web Services Interconnect
  # Connection is created upon.
  #
  # Specifically, an Environment defines the partner The remote Cloud
  # Service Provider of this resource. or The remote Last Mile Provider of
  # this resource. and the region or location specification to which an
  # Amazon Web Services Interconnect Connection can be made.
  class Environment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The provider on the remote side of this Connection.
    member provider : AWS::Interconnect::Provider::Type, "provider", converter: AWS::Interconnect::Provider, required: true

    # **Required.**
    # The provider specific location on the remote side of this Connection.
    member location : ::String, "location", required: true

    # **Required.**
    # The identifier of this Environment
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The state of the Environment. Possible values:
    #
    # - `available`: The environment is available and new Connection objects
    #   can be requested.
    # - `limited`: The environment is available, but overall capacity is
    #   limited. The set of available bandwidths
    # - `unavailable`: The environment is currently unavailable.
    member state : (AWS::Interconnect::EnvironmentState | ::String), "state", converter: AWS::Interconnect::Converters::EnvironmentState, required: true

    # **Required.**
    # The sets of bandwidths that are available and supported on this
    # environment.
    member bandwidths : AWS::Interconnect::Bandwidths, "bandwidths", required: true

    # **Required.**
    # The specific product type of Connection objects provided by this
    # Environment.
    member type_ : ::String, "type", required: true

    # An HTTPS URL on the remote partner portal where the Activation Key
    # should be brought to complete the creation process.
    member activation_page_url : ::String, "activationPageUrl"

    # The type of identifying information that should be supplied to the
    # `remoteAccount` parameter of a CreateConnection call for this specific
    # Environment.
    member remote_identifier_type : (AWS::Interconnect::RemoteAccountIdentifierType | ::String), "remoteIdentifierType", converter: AWS::Interconnect::Converters::RemoteAccountIdentifierType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Interconnect::EnvironmentState, EnvironmentState,
    {Available, "available", ""},
    {Limited, "limited", ""},
    {Unavailable, "unavailable", ""},
  )

  # Contains the estimated range of time for a partner to install
  # connectivity at the searched address, expressed as a low and high value
  # with a unit.
  class EstimatedInstallationTime
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The low end of the estimated range.
    member min : ::Int32, "min", required: true

    # **Required.**
    # The high end of the estimated range.
    member max : ::Int32, "max", required: true

    # **Required.**
    # The unit of the range. Possible values:
    #
    # - `CALENDAR_DAYS` – Calendar days.
    # - `BUSINESS_DAYS` – Business days.
    # - `WEEKS` – Weeks.
    member unit : (AWS::Interconnect::EstimatedInstallationTimeUnit | ::String), "unit", converter: AWS::Interconnect::Converters::EstimatedInstallationTimeUnit, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Interconnect::EstimatedInstallationTimeUnit, EstimatedInstallationTimeUnit,
    {CalendarDays, "CALENDAR_DAYS", ""},
    {BusinessDays, "BUSINESS_DAYS", ""},
    {Weeks, "WEEKS", ""},
  )

  class GetConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the requested Connection
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The existing Connection resource.
    member connection : AWS::Interconnect::Connection, "connection"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEnvironmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the specific Environment to describe.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The requested Environment structure.
    member environment : AWS::Interconnect::Environment, "environment", required: true

    define_shape_methods
  end

  class GetPartnerAvailabilitySearchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the search, as returned by
    # StartPartnerAvailabilitySearch.
    member search_identifier : ::String, "searchIdentifier", required: true

    define_shape_methods
  end

  class GetPartnerAvailabilitySearchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The PartnerAvailabilitySearchMetadata of the search, including its
    # status.
    member metadata : AWS::Interconnect::PartnerAvailabilitySearchMetadata, "metadata", required: true

    # **Required.**
    # The PartnerAvailabilitySearchResult objects received so far, one for
    # each partner that has responded.
    member results : ::Array(AWS::Interconnect::PartnerAvailabilitySearchResult), "results", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ", results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InterconnectClientExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to incorrect client supplied parameters.
  class InterconnectClientException < ServiceError
    cbor_error InterconnectClientExceptionPayload, message: message
  end

  struct InterconnectServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request resulted in an exception internal to the service.
  class InterconnectServerException < ServiceError
    cbor_error InterconnectServerExceptionPayload, message: message
  end

  struct InterconnectValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified.
  class InterconnectValidationException < ServiceError
    cbor_error InterconnectValidationExceptionPayload, message: message
  end

  class ListAttachPointsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the Environment for which to list valid Attach
    # Points.
    member environment_id : ::String, "environmentId", required: true

    # The max number of list results in a single paginated response.
    member max_results : ::Int32, "maxResults"

    # A pagination token from a previous paginated response indicating you
    # wish to get the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAttachPointsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The valid AttachPoint
    member attach_points : ::Array(AWS::Interconnect::AttachPointDescriptor), "attachPoints", required: true

    # A pagination token indicating that there are more results that can be
    # fetched.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The max number of list results in a single paginated response.
    member max_results : ::Int32, "maxResults"

    # A pagination token from a previous paginated response indicating you
    # wish to get the next page of results.
    member next_token : ::String, "nextToken"

    # Filter the results to only include Connection objects in the given
    # Connection$state.
    member state : (AWS::Interconnect::ConnectionState | ::String), "state", converter: AWS::Interconnect::Converters::ConnectionState

    # Filter the results to only include Connection objects on the given
    # Environment.
    member environment_id : ::String, "environmentId"

    # Filter the results to only include Connection objects to the given
    # Provider.
    member provider : AWS::Interconnect::Provider::Type, "provider", converter: AWS::Interconnect::Provider

    # Filter results to only include Connection objects attached to the
    # given AttachPoint.
    member attach_point : AWS::Interconnect::AttachPoint::Type, "attachPoint", converter: AWS::Interconnect::AttachPoint

    define_shape_methods
  end

  class ListConnectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resulting list of Connection objects.
    member connections : ::Array(AWS::Interconnect::ConnectionSummary), "connections"

    # A pagination token for use in subsequent calls to fetch the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The max number of list results in a single paginated response.
    member max_results : ::Int32, "maxResults"

    # A pagination token from a previous paginated response indicating you
    # wish to get the next page of results.
    member next_token : ::String, "nextToken"

    # Filter results to only include Environment objects that connect to the
    # Provider.
    member provider : AWS::Interconnect::Provider::Type, "provider", converter: AWS::Interconnect::Provider

    # Filter results to only include Environment objects that connect to a
    # given location distiguisher.
    member location : ::String, "location"

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of matching Environment objects.
    member environments : ::Array(AWS::Interconnect::Environment), "environments", required: true

    # A pagination token for use in subsequent calls to fetch the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPartnerAvailabilitySearchesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The max number of list results in a single paginated response. The
    # default is 100.
    member max_results : ::Int32, "maxResults"

    # A pagination token from a previous paginated response indicating you
    # wish to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPartnerAvailabilitySearchesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of PartnerAvailabilitySearchSummary objects.
    member items : ::Array(AWS::Interconnect::PartnerAvailabilitySearchSummary), "items", required: true

    # A pagination token for use in subsequent calls to fetch the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource ARN for which to list tags.
    #
    # Currently this must be an ARN for a Connection resource.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags on the specified ARN.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains metadata about a partner availability search, including its
  # identifier, status, searched address, and timestamps.
  class PartnerAvailabilitySearchMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the search.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the search. Possible values:
    #
    # - `PENDING` – The search is running and is waiting for partners to
    #   respond.
    # - `COMPLETE` – All partners responded.
    # - `PARTIAL` – Some partners responded and some did not.
    # - `FAILED` – No partner responded.
    member status : (AWS::Interconnect::SearchStatus | ::String), "status", converter: AWS::Interconnect::Converters::SearchStatus, required: true

    # **Required.**
    # The time the search started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the search was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The standardized Address that was searched.
    member address : AWS::Interconnect::Address, "address", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connectivity that one partner offers at the searched address.
  class PartnerAvailabilitySearchResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the partner.
    member partner_id : ::String, "partnerId", required: true

    # **Required.**
    # The name of the partner.
    member partner_name : ::String, "partnerName", required: true

    # **Required.**
    # The Address as standardized by the partner.
    member canonical_address : AWS::Interconnect::Address, "canonicalAddress", required: true

    # **Required.**
    # The bandwidths the partner offers at the address.
    member available_bandwidths : ::Array(::String), "availableBandwidths", required: true

    # **Required.**
    # The partner's coverage at the address. Possible values:
    #
    # - `ON_NET` – The address is on the partner's network.
    # - `NEAR_BY_FACILITY` – The partner has a facility near the address.
    # - `AVAILABLE` – The partner can provide connectivity at the address.
    # - `NOT_AVAILABLE` – The partner cannot provide connectivity at the
    #   address.
    member status : ::String, "status", required: true

    # The EstimatedInstallationTime for the partner to install connectivity
    # at the address.
    member estimated_installation_time : AWS::Interconnect::EstimatedInstallationTime, "estimatedInstallationTime"

    # The port types the partner offers at the address.
    member port_types : ::Array(::String), "portTypes"

    # The partner's service level agreement (SLA), as an availability
    # percentage. For example, `99.95`.
    member sla : ::Float64, "sla", converter: AWS::JSON::Float64Converter

    # A link to the partner's portal, where you can order connectivity at
    # the address.
    member partner_portal : ::String, "partnerPortal"

    # A link to more information from the partner about connectivity at the
    # address.
    member more_information_uri : ::String, "moreInformationUri"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " partner_id="
      @partner_id.inspect(io)
      io << ", partner_name="
      @partner_name.inspect(io)
      io << ", canonical_address="
      io << "[REDACTED]"
      io << ", available_bandwidths="
      @available_bandwidths.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", estimated_installation_time="
      @estimated_installation_time.inspect(io)
      io << ", port_types="
      @port_types.inspect(io)
      io << ", sla="
      @sla.inspect(io)
      io << ", partner_portal="
      @partner_portal.inspect(io)
      io << ", more_information_uri="
      @more_information_uri.inspect(io)
      io << ">"
    end
  end

  # Contains summary information about a partner availability search: its
  # identifier, status, and timestamps. For more information about the
  # searched address, see GetPartnerAvailabilitySearch.
  class PartnerAvailabilitySearchSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the search.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the search. Possible values:
    #
    # - `PENDING` – The search is running and is waiting for partners to
    #   respond.
    # - `COMPLETE` – All partners responded.
    # - `PARTIAL` – Some partners responded and some did not.
    # - `FAILED` – No partner responded.
    member status : (AWS::Interconnect::SearchStatus | ::String), "status", converter: AWS::Interconnect::Converters::SearchStatus, required: true

    # **Required.**
    # The time the search started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the search was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Describes the respective Amazon Web Services Interconnect Partner
  # organization.
  module Provider
    module Readers
      define_variant_readers(
        {as_cloud_service_provider, Variants::CloudServiceProvider, ::String},
        {as_last_mile_provider, Variants::LastMileProvider, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The provider's name. Specifically, connections to/from this Cloud
      # Service Provider will be considered Multicloud connections.
      class CloudServiceProvider
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cloud_service_provider, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("cloudServiceProvider")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The provider's name. Specifically, connections to/from this Last Mile
      # Provider will be considered LastMile connections.
      class LastMileProvider
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_last_mile_provider, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("lastMileProvider")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::CloudServiceProvider | Variants::LastMileProvider | Unknown

    define_variant_factories(
      {cloud_service_provider, CloudServiceProvider, ::String},
      {last_mile_provider, LastMileProvider, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "cloudServiceProvider" then Variants::CloudServiceProvider.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "lastMileProvider"     then Variants::LastMileProvider.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                             (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Provider", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Provider", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The types of identifiers that may be needed for remote account
  # specification.
  module RemoteAccountIdentifier
    module Readers
      define_variant_readers(
        {as_identifier, Variants::Identifier, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A generic bit of identifying information. Can be used in place of any
      # of the more specific types.
      class Identifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identifier, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("identifier")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Identifier | Unknown

    define_variant_factories(
      {identifier, Identifier, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "identifier" then Variants::Identifier.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                   (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RemoteAccountIdentifier", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RemoteAccountIdentifier", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Interconnect::RemoteAccountIdentifierType, RemoteAccountIdentifierType,
    {Account, "account", ""},
    {Email, "email", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request specifies a resource that does not exist on the server.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Interconnect::SearchStatus, SearchStatus,
    {Pending, "PENDING", ""},
    {Partial, "PARTIAL", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation would result in the calling principal exceeding
  # their allotted quota.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  class StartPartnerAvailabilitySearchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Address to search for partner connectivity.
    member address : AWS::Interconnect::Address, "address", required: true

    # Limit results to partners that offer this bandwidth, for example
    # `1Gbps`.
    member bandwidth : ::String, "bandwidth"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service returns the result of the original request and
    # does not start a new search.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address="
      io << "[REDACTED]"
      io << ", bandwidth="
      @bandwidth.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class StartPartnerAvailabilitySearchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the search.
    member id : ::String, "id", required: true

    # **Required.**
    # The standardized form of the requested Address that the search uses.
    member canonical_address : AWS::Interconnect::Address, "canonicalAddress", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", canonical_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource that should receive the new tags.
    #
    # Currently this must be an ARN for a Connection resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A map of tags to apply to the specified resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource from which the specified tags should be
    # removed.
    #
    # Currently this must be an ARN for a Connection resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The list of tag keys that should be removed from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the Connection that should be updated.
    member identifier : ::String, "identifier", required: true

    # An updated description to apply to the Connection
    member description : ::String, "description"

    # Request a new bandwidth size on the given Connection.
    #
    # Note that changes to the size may be subject to additional policy, and
    # does require the remote partner provider to acknowledge and permit
    # this new bandwidth size.
    member bandwidth : ::String, "bandwidth"

    # Idempotency token used for the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resulting updated Connection
    member connection : AWS::Interconnect::Connection, "connection"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
