require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Outposts
  ::AWS::Core.define_aws_enum(::AWS::Outposts::AWSServiceName, AWSServiceName,
    {Aws, "AWS", ""},
    {Ec2, "EC2", ""},
    {Eks, "EKS", ""},
    {Elasticache, "ELASTICACHE", ""},
    {Elb, "ELB", ""},
    {Rds, "RDS", ""},
    {Route53, "ROUTE53", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have permission to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Information about an address.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact.
    member contact_name : ::String, "ContactName", required: true

    # **Required.**
    # The phone number of the contact, including the country code (for
    # example, `+12065550100`).
    member contact_phone_number : ::String, "ContactPhoneNumber", required: true

    # **Required.**
    # The first line of the address.
    member address_line1 : ::String, "AddressLine1", required: true

    # **Required.**
    # The city for the address.
    member city : ::String, "City", required: true

    # **Required.**
    # The state for the address.
    member state_or_region : ::String, "StateOrRegion", required: true

    # **Required.**
    # The postal code for the address.
    member postal_code : ::String, "PostalCode", required: true

    # **Required.**
    # The ISO-3166 two-letter country code for the address.
    member country_code : ::String, "CountryCode", required: true

    # The second line of the address.
    member address_line2 : ::String, "AddressLine2"

    # The third line of the address.
    member address_line3 : ::String, "AddressLine3"

    # The district or county for the address.
    member district_or_county : ::String, "DistrictOrCounty"

    # The municipality for the address.
    member municipality : ::String, "Municipality"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_name="
      io << "[REDACTED]"
      io << ", contact_phone_number="
      io << "[REDACTED]"
      io << ", address_line1="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state_or_region="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", address_line2="
      io << "[REDACTED]"
      io << ", address_line3="
      io << "[REDACTED]"
      io << ", district_or_county="
      io << "[REDACTED]"
      io << ", municipality="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::AddressType, AddressType,
    {ShippingAddress, "SHIPPING_ADDRESS", ""},
    {OperatingAddress, "OPERATING_ADDRESS", ""},
  )

  # Information about hardware assets.
  class AssetInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the asset. An Outpost asset can be a single server within an
    # Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    # The rack ID of the asset.
    member rack_id : ::String, "RackId"

    # The type of the asset.
    member asset_type : (AWS::Outposts::AssetType | ::String), "AssetType", converter: AWS::Outposts::Converters::AssetType

    # Information about compute hardware assets.
    member compute_attributes : AWS::Outposts::ComputeAttributes, "ComputeAttributes"

    # The position of an asset in a rack.
    member asset_location : AWS::Outposts::AssetLocation, "AssetLocation"

    define_shape_methods
  end

  # An Amazon EC2 instance.
  class AssetInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the instance.
    member instance_id : ::String, "InstanceId"

    # The type of instance.
    member instance_type : ::String, "InstanceType"

    # The ID of the asset. An Outpost asset can be a single server within an
    # Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    member account_id : ::String, "AccountId"

    # The Amazon Web Services service name of the instance.
    member aws_service_name : (AWS::Outposts::AWSServiceName | ::String), "AwsServiceName", converter: AWS::Outposts::Converters::AWSServiceName

    define_shape_methods
  end

  # The capacity for each instance type.
  class AssetInstanceTypeCapacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of instance.
    member instance_type : ::String, "InstanceType", required: true

    # **Required.**
    # The number of each instance type.
    member count : ::Int32, "Count", default: 0, required: true

    define_shape_methods
  end

  # Information about the position of the asset in a rack.
  class AssetLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position of an asset in a rack measured in rack units.
    member rack_elevation : ::Float32, "RackElevation", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::AssetState, AssetState,
    {Active, "ACTIVE", ""},
    {Retiring, "RETIRING", ""},
    {Isolated, "ISOLATED", ""},
    {Installing, "INSTALLING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::AssetType, AssetType,
    {Compute, "COMPUTE", ""},
    {Storage, "STORAGE", ""},
    {Powershelf, "POWERSHELF", ""},
    {Switch, "SWITCH", ""},
    {Networking, "NETWORKING", ""},
  )

  # A running Amazon EC2 instance that can be stopped to free up capacity
  # needed to run the capacity task.
  class BlockingInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the blocking instance.
    member instance_id : ::String, "InstanceId"

    member account_id : ::String, "AccountId"

    # The Amazon Web Services service name that owns the specified blocking
    # instance.
    member aws_service_name : (AWS::Outposts::AWSServiceName | ::String), "AwsServiceName", converter: AWS::Outposts::Converters::AWSServiceName

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::BlockingResourceType, BlockingResourceType,
    {Ec2Instance, "EC2_INSTANCE", ""},
    {OutpostRamShare, "OUTPOST_RAM_SHARE", ""},
    {LgwRoutingDomain, "LGW_ROUTING_DOMAIN", ""},
    {LgwRouteTable, "LGW_ROUTE_TABLE", ""},
    {LgwVirtualInterfaceGroup, "LGW_VIRTUAL_INTERFACE_GROUP", ""},
    {OutpostOrderCancellable, "OUTPOST_ORDER_CANCELLABLE", ""},
    {OutpostOrderInterventionRequired, "OUTPOST_ORDER_INTERVENTION_REQUIRED", ""},
  )

  class CancelCapacityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the capacity task that you want to cancel.
    member capacity_task_id : ::String, "CapacityTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityTaskId"}

    # **Required.**
    # ID or ARN of the Outpost associated with the capacity task that you
    # want to cancel.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    define_shape_methods
  end

  class CancelCapacityTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the order.
    member order_id : ::String, "OrderId", ignore_serialize: true, required: true, http: {location: :label, wire: "OrderId"}

    define_shape_methods
  end

  class CancelOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A summary of the capacity changes for a quote option.
  class CapacitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The existing capacities on the Outpost before the quote is fulfilled.
    member existing_capacities : ::Array(AWS::Outposts::QuoteCapacity), "ExistingCapacities"

    # The final capacities on the Outpost after the quote is fulfilled.
    member final_capacities : ::Array(AWS::Outposts::QuoteCapacity), "FinalCapacities"

    # The change in capacity between the existing and final state.
    member capacity_change : ::Array(AWS::Outposts::QuoteCapacity), "CapacityChange"

    define_shape_methods
  end

  # The capacity tasks that failed.
  class CapacityTaskFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason that the specified capacity task failed.
    member reason : ::String, "Reason", required: true

    # The type of failure.
    member type_ : (AWS::Outposts::CapacityTaskFailureType | ::String), "Type", converter: AWS::Outposts::Converters::CapacityTaskFailureType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::CapacityTaskFailureType, CapacityTaskFailureType,
    {UnsupportedCapacityConfiguration, "UNSUPPORTED_CAPACITY_CONFIGURATION", ""},
    {UnexpectedAssetState, "UNEXPECTED_ASSET_STATE", ""},
    {BlockingInstancesNotEvacuated, "BLOCKING_INSTANCES_NOT_EVACUATED", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::CapacityTaskStatus, CapacityTaskStatus,
    {Requested, "REQUESTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {WaitingForEvacuation, "WAITING_FOR_EVACUATION", ""},
    {CancellationInProgress, "CANCELLATION_IN_PROGRESS", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The summary of the capacity task.
  class CapacityTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the specified capacity task.
    member capacity_task_id : ::String, "CapacityTaskId"

    # The ID of the Outpost associated with the specified capacity task.
    member outpost_id : ::String, "OutpostId"

    # The ID of the Amazon Web Services Outposts order of the host
    # associated with the capacity task.
    member order_id : ::String, "OrderId"

    # The ID of the asset. An Outpost asset can be a single server within an
    # Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    # The status of the capacity task.
    member capacity_task_status : (AWS::Outposts::CapacityTaskStatus | ::String), "CapacityTaskStatus", converter: AWS::Outposts::Converters::CapacityTaskStatus

    # The date that the specified capacity task was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the specified capacity task successfully ran.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the specified capacity was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about a catalog item.
  class CatalogItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the catalog item.
    member catalog_item_id : ::String, "CatalogItemId"

    # The status of a catalog item.
    member item_status : (AWS::Outposts::CatalogItemStatus | ::String), "ItemStatus", converter: AWS::Outposts::Converters::CatalogItemStatus

    # Information about the EC2 capacity of an item.
    member ec2_capacities : ::Array(AWS::Outposts::EC2Capacity), "EC2Capacities"

    # Information about the power draw of an item.
    member power_kva : ::Float32, "PowerKva", converter: AWS::JSON::Float32Converter

    # The weight of the item in pounds.
    member weight_lbs : ::Int32, "WeightLbs"

    # The uplink speed this catalog item requires for the connection to the
    # Region.
    member supported_uplink_gbps : ::Array(::Int32), "SupportedUplinkGbps"

    # The supported storage options for the catalog item.
    member supported_storage : ::Array((AWS::Outposts::SupportedStorageEnum | ::String)), "SupportedStorage", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::SupportedStorageEnum)

    # The rack scaling type supported by the catalog item. Valid values are
    # `SINGLE_RACK` and `MULTI_RACK`.
    member rack_scaling_type : (AWS::Outposts::RackScalingType | ::String), "RackScalingType", converter: AWS::Outposts::Converters::RackScalingType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::CatalogItemClass, CatalogItemClass,
    {Rack, "RACK", ""},
    {Server, "SERVER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::CatalogItemStatus, CatalogItemStatus,
    {Available, "AVAILABLE", ""},
    {Discontinued, "DISCONTINUED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::ComputeAssetState, ComputeAssetState,
    {Active, "ACTIVE", ""},
    {Isolated, "ISOLATED", ""},
    {Retiring, "RETIRING", ""},
    {Installing, "INSTALLING", ""},
  )

  # Information about compute hardware assets.
  class ComputeAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The host ID of the Dedicated Host on the asset.
    member host_id : ::String, "HostId"

    # The state.
    #
    # - ACTIVE - The asset is available and can provide capacity for new
    #   compute resources.
    # - ISOLATED - The asset is undergoing maintenance and can't provide
    #   capacity for new compute resources. Existing compute resources on
    #   the asset are not affected.
    # - RETIRING - The underlying hardware for the asset is degraded.
    #   Capacity for new compute resources is reduced. Amazon Web Services
    #   sends notifications for resources that must be stopped before the
    #   asset can be replaced.
    # - INSTALLING - The asset is being installed and can't yet provide
    #   capacity for new compute resources.
    member state : (AWS::Outposts::ComputeAssetState | ::String), "State", converter: AWS::Outposts::Converters::ComputeAssetState

    # A list of the names of instance families that are currently associated
    # with a given asset.
    member instance_families : ::Array(::String), "InstanceFamilies"

    # The instance type capacities configured for this asset. This can be
    # changed through a capacity task.
    member instance_type_capacities : ::Array(AWS::Outposts::AssetInstanceTypeCapacity), "InstanceTypeCapacities"

    # The maximum number of vCPUs possible for the specified asset.
    member max_vcpus : ::Int32, "MaxVcpus"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The ID of the resource causing the conflict.
    member resource_id : ::String, "ResourceId"

    # The type of the resource causing the conflict.
    member resource_type : (AWS::Outposts::ResourceType | ::String), "ResourceType", converter: AWS::Outposts::Converters::ResourceType

    define_shape_methods
  end

  # Updating or deleting this resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a connection.
  class ConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The public key of the client.
    member client_public_key : ::String, "ClientPublicKey"

    # The public key of the server.
    member server_public_key : ::String, "ServerPublicKey"

    # The endpoint for the server.
    member server_endpoint : ::String, "ServerEndpoint"

    # The client tunnel address.
    member client_tunnel_address : ::String, "ClientTunnelAddress"

    # The server tunnel address.
    member server_tunnel_address : ::String, "ServerTunnelAddress"

    # The allowed IP addresses.
    member allowed_ips : ::Array(::String), "AllowedIps"

    define_shape_methods
  end

  class CreateOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", required: true

    # The ID of the quote to use for the order.
    member quote_identifier : ::String, "QuoteIdentifier"

    # The ID of the quote option to use for the order.
    member quote_option_identifier : ::String, "QuoteOptionIdentifier"

    # The line items that make up the order.
    member line_items : ::Array(AWS::Outposts::LineItemRequest), "LineItems"

    # **Required.**
    # The payment option.
    member payment_option : (AWS::Outposts::PaymentOption | ::String), "PaymentOption", converter: AWS::Outposts::Converters::PaymentOption, required: true

    # The payment terms.
    member payment_term : (AWS::Outposts::PaymentTerm | ::String), "PaymentTerm", converter: AWS::Outposts::Converters::PaymentTerm

    define_shape_methods
  end

  class CreateOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about this order.
    member order : AWS::Outposts::Order, "Order"

    define_shape_methods
  end

  class CreateOutpostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "Name", required: true

    member description : ::String, "Description"

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", required: true

    member availability_zone : ::String, "AvailabilityZone"

    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The tags to apply to the Outpost.
    member tags : ::Hash(::String, ::String), "Tags"

    # The type of hardware for this Outpost.
    member supported_hardware_type : (AWS::Outposts::SupportedHardwareType | ::String), "SupportedHardwareType", converter: AWS::Outposts::Converters::SupportedHardwareType

    define_shape_methods
  end

  class CreateOutpostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member outpost : AWS::Outposts::Outpost, "Outpost"

    define_shape_methods
  end

  class CreatePrivateConnectivityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostId"}

    # **Required.**
    # Information about the VPC used for private connectivity, including the
    # VPC, its subnets, and an associated VPC endpoint. You can specify at
    # most one entry.
    member vpc_information_list : ::Array(AWS::Outposts::VpcInformation), "VpcInformationList", required: true

    define_shape_methods
  end

  class CreatePrivateConnectivityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The private connectivity configuration for the Outpost.
    member private_connectivity_config : AWS::Outposts::PrivateConnectivityConfig, "PrivateConnectivityConfig"

    # The ID of the Outpost.
    member outpost_id : ::String, "OutpostId"

    define_shape_methods
  end

  class CreateQuoteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID or ARN of the Outpost to associate with the quote. If not
    # specified, the quote is created without an Outpost association.
    member outpost_identifier : ::String, "OutpostIdentifier"

    # **Required.**
    # The country code for the Outpost site location.
    member country_code : ::String, "CountryCode", required: true

    # **Required.**
    # The capacity requirements for the quote. Each entry specifies a
    # capacity type (such as Amazon EC2), the unit, and the quantity. For
    # Amazon EC2, the quantity is the number of additional instances to add
    # to the Outpost. For Amazon EBS and Amazon S3, the quantity is the
    # total desired end-state capacity of the Outpost.
    member requested_capacities : ::Array(AWS::Outposts::QuoteCapacity), "RequestedCapacities", required: true

    # The physical constraints for the quote, such as maximum number of
    # racks, maximum power draw per rack, or maximum weight per rack.
    member requested_constraints : ::Array(AWS::Outposts::QuoteConstraint), "RequestedConstraints"

    # The payment options to include in the quote pricing. If not specified,
    # all available payment options are returned.
    member requested_payment_options : ::Array((AWS::Outposts::PaymentOption | ::String)), "RequestedPaymentOptions", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentOption)

    # The payment terms to include in the quote pricing. If not specified,
    # all available payment terms are returned.
    member requested_payment_terms : ::Array((AWS::Outposts::PaymentTerm | ::String)), "RequestedPaymentTerms", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentTerm)

    # A description for the quote.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outpost_identifier="
      @outpost_identifier.inspect(io)
      io << ", country_code="
      @country_code.inspect(io)
      io << ", requested_capacities="
      @requested_capacities.inspect(io)
      io << ", requested_constraints="
      @requested_constraints.inspect(io)
      io << ", requested_payment_options="
      @requested_payment_options.inspect(io)
      io << ", requested_payment_terms="
      @requested_payment_terms.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateQuoteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quote.
    member quote : AWS::Outposts::Quote, "Quote"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quote="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRenewalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The payment option.
    member payment_option : (AWS::Outposts::PaymentOption | ::String), "PaymentOption", converter: AWS::Outposts::Converters::PaymentOption, required: true

    # **Required.**
    # The payment term.
    member payment_term : (AWS::Outposts::PaymentTerm | ::String), "PaymentTerm", converter: AWS::Outposts::Converters::PaymentTerm, required: true

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRenewalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The payment option.
    member payment_option : (AWS::Outposts::PaymentOption | ::String), "PaymentOption", converter: AWS::Outposts::Converters::PaymentOption

    # The payment term.
    member payment_term : (AWS::Outposts::PaymentTerm | ::String), "PaymentTerm", converter: AWS::Outposts::Converters::PaymentTerm

    # The ID of the Outpost.
    member outpost_id : ::String, "OutpostId"

    # The upfront price of the renewal.
    member upfront_price : ::Float32, "UpfrontPrice", converter: AWS::JSON::Float32Converter

    # The monthly recurring price of the renewal.
    member monthly_recurring_price : ::Float32, "MonthlyRecurringPrice", converter: AWS::JSON::Float32Converter

    # The currency of the renewal price.
    member currency : (AWS::Outposts::CurrencyCode | ::String), "Currency", converter: AWS::Outposts::Converters::CurrencyCode

    define_shape_methods
  end

  class CreateSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "Name", required: true

    member description : ::String, "Description"

    # Additional information that you provide about site access
    # requirements, electrician scheduling, personal protective equipment,
    # or regulation of equipment materials that could affect your
    # installation process.
    member notes : ::String, "Notes"

    # The tags to apply to a site.
    member tags : ::Hash(::String, ::String), "Tags"

    # The location to install and power on the hardware. This address might
    # be different from the shipping address.
    member operating_address : AWS::Outposts::Address, "OperatingAddress"

    # The location to ship the hardware. This address might be different
    # from the operating address.
    member shipping_address : AWS::Outposts::Address, "ShippingAddress"

    # Information about the physical and logistical details for the rack at
    # this site. For more information about hardware requirements for racks,
    # see [Network readiness
    # checklist](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-requirements.html#checklist)
    # in the Amazon Web Services Outposts User Guide.
    member rack_physical_properties : AWS::Outposts::RackPhysicalProperties, "RackPhysicalProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", notes="
      @notes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", operating_address="
      io << "[REDACTED]"
      io << ", shipping_address="
      io << "[REDACTED]"
      io << ", rack_physical_properties="
      @rack_physical_properties.inspect(io)
      io << ">"
    end
  end

  class CreateSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member site : AWS::Outposts::Site, "Site"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::CurrencyCode, CurrencyCode,
    {Usd, "USD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::DecommissionRequestStatus, DecommissionRequestStatus,
    {Skipped, "SKIPPED", ""},
    {Blocked, "BLOCKED", ""},
    {Requested, "REQUESTED", ""},
  )

  class DeleteOutpostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostId"}

    define_shape_methods
  end

  class DeleteOutpostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQuoteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the quote.
    member quote_identifier : ::String, "QuoteIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "QuoteIdentifier"}

    define_shape_methods
  end

  class DeleteQuoteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    define_shape_methods
  end

  class DeleteSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about an instance type that can be ordered for an Outpost,
  # including hardware specifications and supported form factors.
  class DetailedInstanceTypeItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance type.
    member instance_type : ::String, "InstanceType"

    # The number of default VCPUs in the instance type.
    member vcp_us : ::Int32, "VCPUs"

    # The memory size of the instance type, in MiB.
    member memory_in_mib : ::Int32, "MemoryInMib", default: 0

    # The network performance of the instance type.
    member network_performance : ::String, "NetworkPerformance"

    # The supported form factor and Outpost generation configurations for
    # the instance type.
    member form_factor_configs : ::Array(AWS::Outposts::FormFactorConfig), "FormFactorConfigs"

    define_shape_methods
  end

  # Information about EC2 capacity.
  class EC2Capacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The family of the EC2 capacity.
    member family : ::String, "Family"

    # The maximum size of the EC2 capacity.
    member max_size : ::String, "MaxSize"

    # The quantity of the EC2 capacity.
    member quantity : ::String, "Quantity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::FiberOpticCableType, FiberOpticCableType,
    {SingleMode, "SINGLE_MODE", ""},
    {MultiMode, "MULTI_MODE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::FormFactor, FormFactor,
    {Rack, "RACK", ""},
    {Server, "SERVER", ""},
  )

  # A supported form factor and Outpost generation configuration for an
  # instance type.
  class FormFactorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The form factor. Valid values are `RACK` for rack-based Outposts and
    # `SERVER` for server-based Outposts.
    member form_factor : (AWS::Outposts::FormFactor | ::String), "FormFactor", converter: AWS::Outposts::Converters::FormFactor

    # The Outpost generation. Valid values are `GENERATION_1` for
    # first-generation rack deployments and `GENERATION_2` for
    # second-generation rack deployments. This value is not set for server
    # form factors.
    member outpost_generation : (AWS::Outposts::OutpostGeneration | ::String), "OutpostGeneration", converter: AWS::Outposts::Converters::OutpostGeneration

    define_shape_methods
  end

  class GetCapacityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the capacity task.
    member capacity_task_id : ::String, "CapacityTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityTaskId"}

    # **Required.**
    # ID or ARN of the Outpost associated with the specified capacity task.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    define_shape_methods
  end

  class GetCapacityTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the capacity task.
    member capacity_task_id : ::String, "CapacityTaskId"

    # ID of the Outpost associated with the specified capacity task.
    member outpost_id : ::String, "OutpostId"

    # ID of the Amazon Web Services Outposts order associated with the
    # specified capacity task.
    member order_id : ::String, "OrderId"

    # The ID of the Outpost asset. An Outpost asset can be a single server
    # within an Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    # List of instance pools requested in the capacity task.
    member requested_instance_pools : ::Array(AWS::Outposts::InstanceTypeCapacity), "RequestedInstancePools"

    # Instances that the user specified they cannot stop in order to free up
    # the capacity needed to run the capacity task.
    member instances_to_exclude : AWS::Outposts::InstancesToExclude, "InstancesToExclude"

    # Performs a dry run to determine if you are above or below instance
    # capacity.
    member dry_run : ::Bool, "DryRun", default: false

    # Status of the capacity task.
    #
    # A capacity task can have one of the following statuses:
    #
    # - `REQUESTED` - The capacity task was created and is awaiting the next
    #   step by Amazon Web Services Outposts.
    # - `IN_PROGRESS` - The capacity task is running and cannot be
    #   cancelled.
    # - `FAILED` - The capacity task could not be completed.
    # - `COMPLETED` - The capacity task has completed successfully.
    # - `WAITING_FOR_EVACUATION` - The capacity task requires capacity to
    #   run. You must stop the recommended EC2 running instances to free up
    #   capacity for the task to run.
    # - `CANCELLATION_IN_PROGRESS` - The capacity task has been cancelled
    #   and is in the process of cleaning up resources.
    # - `CANCELLED` - The capacity task is cancelled.
    member capacity_task_status : (AWS::Outposts::CapacityTaskStatus | ::String), "CapacityTaskStatus", converter: AWS::Outposts::Converters::CapacityTaskStatus

    # Reason why the capacity task failed.
    member failed : AWS::Outposts::CapacityTaskFailure, "Failed"

    # The date the capacity task was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the capacity task ran successfully.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the capacity task was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # User-specified option in case an instance is blocking the capacity
    # task from running. Shows one of the following options:
    #
    # - `WAIT_FOR_EVACUATION` - Checks every 10 minutes over 48 hours to
    #   determine if instances have stopped and capacity is available to
    #   complete the task.
    # - `FAIL_TASK` - The capacity task fails.
    member task_action_on_blocking_instances : (AWS::Outposts::TaskActionOnBlockingInstances | ::String), "TaskActionOnBlockingInstances", converter: AWS::Outposts::Converters::TaskActionOnBlockingInstances

    define_shape_methods
  end

  class GetCatalogItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the catalog item.
    member catalog_item_id : ::String, "CatalogItemId", ignore_serialize: true, required: true, http: {location: :label, wire: "CatalogItemId"}

    define_shape_methods
  end

  class GetCatalogItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about this catalog item.
    member catalog_item : AWS::Outposts::CatalogItem, "CatalogItem"

    define_shape_methods
  end

  class GetConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connection.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  class GetConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the connection.
    member connection_id : ::String, "ConnectionId"

    # Information about the connection.
    member connection_details : AWS::Outposts::ConnectionDetails, "ConnectionDetails"

    define_shape_methods
  end

  class GetOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the order.
    member order_id : ::String, "OrderId", ignore_serialize: true, required: true, http: {location: :label, wire: "OrderId"}

    define_shape_methods
  end

  class GetOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member order : AWS::Outposts::Order, "Order"

    define_shape_methods
  end

  class GetOutpostBillingInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    define_shape_methods
  end

  class GetOutpostBillingInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The subscription details for the specified Outpost.
    member subscriptions : ::Array(AWS::Outposts::Subscription), "Subscriptions"

    # The date the current contract term ends for the specified Outpost. You
    # must start the renewal or decommission process at least 5 business
    # days before the current term for your Amazon Web Services Outposts
    # ends. Failing to complete these steps at least 5 business days before
    # the current term ends might result in unanticipated charges.
    member contract_end_date : ::String, "ContractEndDate"

    # The payment term.
    member payment_term : (AWS::Outposts::PaymentTerm | ::String), "PaymentTerm", converter: AWS::Outposts::Converters::PaymentTerm

    # The payment option.
    member payment_option : (AWS::Outposts::PaymentOption | ::String), "PaymentOption", converter: AWS::Outposts::Converters::PaymentOption

    define_shape_methods
  end

  class GetOutpostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostId"}

    define_shape_methods
  end

  class GetOutpostInstanceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostId"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class GetOutpostInstanceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member instance_types : ::Array(AWS::Outposts::InstanceTypeItem), "InstanceTypes"

    member next_token : ::String, "NextToken"

    # The ID of the Outpost.
    member outpost_id : ::String, "OutpostId"

    member outpost_arn : ::String, "OutpostArn"

    define_shape_methods
  end

  class GetOutpostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member outpost : AWS::Outposts::Outpost, "Outpost"

    define_shape_methods
  end

  class GetOutpostSupportedInstanceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    # The ID for the Amazon Web Services Outposts order.
    member order_id : ::String, "OrderId", ignore_serialize: true, http: {location: :query, wire: "OrderId"}

    # The ID of the Outpost asset. An Outpost asset can be a single server
    # within an Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId", ignore_serialize: true, http: {location: :query, wire: "AssetId"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetOutpostSupportedInstanceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member instance_types : ::Array(AWS::Outposts::InstanceTypeItem), "InstanceTypes"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetPrivateConnectivityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostId"}

    define_shape_methods
  end

  class GetPrivateConnectivityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The private connectivity configuration for the Outpost.
    member private_connectivity_config : AWS::Outposts::PrivateConnectivityConfig, "PrivateConnectivityConfig"

    define_shape_methods
  end

  class GetQuoteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the quote.
    member quote_identifier : ::String, "QuoteIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "QuoteIdentifier"}

    define_shape_methods
  end

  class GetQuoteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quote.
    member quote : AWS::Outposts::Quote, "Quote"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quote="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRenewalPricingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    define_shape_methods
  end

  class GetRenewalPricingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result of the pricing request.
    member pricing_result : (AWS::Outposts::PricingResult | ::String), "PricingResult", converter: AWS::Outposts::Converters::PricingResult

    # The pricing options for the specified Outpost.
    member pricing_options : ::Array(AWS::Outposts::PricingOption), "PricingOptions"

    define_shape_methods
  end

  class GetSiteAddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    # **Required.**
    # The type of the address you request.
    member address_type : (AWS::Outposts::AddressType | ::String), "AddressType", converter: AWS::Outposts::Converters::AddressType, ignore_serialize: true, required: true, http: {location: :query, wire: "AddressType"}

    define_shape_methods
  end

  class GetSiteAddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member site_id : ::String, "SiteId"

    # The type of the address you receive.
    member address_type : (AWS::Outposts::AddressType | ::String), "AddressType", converter: AWS::Outposts::Converters::AddressType

    # Information about the address.
    member address : AWS::Outposts::Address, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site_id="
      @site_id.inspect(io)
      io << ", address_type="
      @address_type.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    define_shape_methods
  end

  class GetSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member site : AWS::Outposts::Site, "Site"

    define_shape_methods
  end

  # The instance type that you specify determines the combination of CPU,
  # memory, storage, and networking capacity.
  class InstanceTypeCapacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The instance type of the hosts.
    member instance_type : ::String, "InstanceType", required: true

    # **Required.**
    # The number of instances for the specified instance type.
    member count : ::Int32, "Count", default: 0, required: true

    define_shape_methods
  end

  # Information about an instance type.
  class InstanceTypeItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member instance_type : ::String, "InstanceType"

    # The number of default VCPUs in an instance type.
    member vcp_us : ::Int32, "VCPUs"

    define_shape_methods
  end

  # User-specified instances that must not be stopped. These instances will
  # not appear in the list of instances that Amazon Web Services recommends
  # to stop in order to free up capacity.
  class InstancesToExclude
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of user-specified instances that must not be stopped.
    member instances : ::Array(::String), "Instances"

    # IDs of the accounts that own each instance that must not be stopped.
    member account_ids : ::Array(::String), "AccountIds"

    # Names of the services that own each instance that must not be stopped
    # in order to free up the capacity needed to run the capacity task.
    member services : ::Array((AWS::Outposts::AWSServiceName | ::String)), "Services", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::AWSServiceName)

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal error has occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a line item.
  class LineItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the catalog item.
    member catalog_item_id : ::String, "CatalogItemId"

    # The ID of the line item.
    member line_item_id : ::String, "LineItemId"

    # The quantity of the line item.
    member quantity : ::Int32, "Quantity"

    # The status of the line item.
    member status : (AWS::Outposts::LineItemStatus | ::String), "Status", converter: AWS::Outposts::Converters::LineItemStatus

    # Information about a line item shipment.
    member shipment_information : AWS::Outposts::ShipmentInformation, "ShipmentInformation"

    # Information about assets.
    member asset_information_list : ::Array(AWS::Outposts::LineItemAssetInformation), "AssetInformationList"

    # The ID of the previous line item.
    member previous_line_item_id : ::String, "PreviousLineItemId"

    # The ID of the previous order.
    member previous_order_id : ::String, "PreviousOrderId"

    define_shape_methods
  end

  # Information about a line item asset.
  class LineItemAssetInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the asset. An Outpost asset can be a single server within an
    # Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    # The MAC addresses of the asset.
    member mac_address_list : ::Array(::String), "MacAddressList"

    define_shape_methods
  end

  # Information about a line item request.
  class LineItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the catalog item.
    member catalog_item_id : ::String, "CatalogItemId"

    # The quantity of a line item request.
    member quantity : ::Int32, "Quantity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::LineItemStatus, LineItemStatus,
    {Preparing, "PREPARING", ""},
    {Building, "BUILDING", ""},
    {Shipped, "SHIPPED", ""},
    {Delivered, "DELIVERED", ""},
    {Installing, "INSTALLING", ""},
    {Installed, "INSTALLED", ""},
    {Error, "ERROR", ""},
    {Cancelled, "CANCELLED", ""},
    {Replaced, "REPLACED", ""},
  )

  class ListAssetInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    # Filters the results by asset ID.
    member asset_id_filter : ::Array(::String), "AssetIdFilter", ignore_serialize: true, http: {location: :query, wire: "AssetIdFilter", list: true}

    # Filters the results by instance ID.
    member instance_type_filter : ::Array(::String), "InstanceTypeFilter", ignore_serialize: true, http: {location: :query, wire: "InstanceTypeFilter", list: true}

    # Filters the results by account ID.
    member account_id_filter : ::Array(::String), "AccountIdFilter", ignore_serialize: true, http: {location: :query, wire: "AccountIdFilter", list: true}

    # Filters the results by Amazon Web Services service.
    member aws_service_filter : ::Array((AWS::Outposts::AWSServiceName | ::String)), "AwsServiceFilter", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::AWSServiceName), ignore_serialize: true, http: {location: :query, wire: "AwsServiceFilter", list: true}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListAssetInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of instances owned by all accounts on the Outpost. Does not
    # include Amazon EBS or Amazon S3 instances.
    member asset_instances : ::Array(AWS::Outposts::AssetInstance), "AssetInstances"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the Outpost.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    # Filters the results by the host ID of a Dedicated Host.
    member host_id_filter : ::Array(::String), "HostIdFilter", ignore_serialize: true, http: {location: :query, wire: "HostIdFilter", list: true}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Filters the results by state.
    member status_filter : ::Array((AWS::Outposts::AssetState | ::String)), "StatusFilter", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::AssetState), ignore_serialize: true, http: {location: :query, wire: "StatusFilter", list: true}

    # Filters the results by asset type.
    #
    # - COMPUTE - Server asset used for customer compute
    # - STORAGE - Server asset used by storage services
    # - POWERSHELF - Powershelf assets
    # - SWITCH - Switch assets
    # - NETWORKING - Asset managed by Amazon Web Services for networking
    #   purposes
    member asset_type_filter : ::Array((AWS::Outposts::AssetType | ::String)), "AssetTypeFilter", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::AssetType), ignore_serialize: true, http: {location: :query, wire: "AssetTypeFilter", list: true}

    define_shape_methods
  end

  class ListAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the hardware assets.
    member assets : ::Array(AWS::Outposts::AssetInfo), "Assets"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBlockingInstancesForCapacityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost associated with the specified capacity
    # task.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    # **Required.**
    # The ID of the capacity task.
    member capacity_task_id : ::String, "CapacityTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityTaskId"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListBlockingInstancesForCapacityTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all running Amazon EC2 instances on the Outpost. Stopping
    # one or more of these instances can free up the capacity needed to run
    # the capacity task.
    member blocking_instances : ::Array(AWS::Outposts::BlockingInstance), "BlockingInstances"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCapacityTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the results by an Outpost ID or an Outpost ARN.
    member outpost_identifier_filter : ::String, "OutpostIdentifierFilter", ignore_serialize: true, http: {location: :query, wire: "OutpostIdentifierFilter"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # A list of statuses. For example, `REQUESTED` or
    # `WAITING_FOR_EVACUATION`.
    member capacity_task_status_filter : ::Array((AWS::Outposts::CapacityTaskStatus | ::String)), "CapacityTaskStatusFilter", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::CapacityTaskStatus), ignore_serialize: true, http: {location: :query, wire: "CapacityTaskStatusFilter", list: true}

    define_shape_methods
  end

  class ListCapacityTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists all the capacity tasks.
    member capacity_tasks : ::Array(AWS::Outposts::CapacityTaskSummary), "CapacityTasks"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCatalogItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Filters the results by item class.
    member item_class_filter : ::Array((AWS::Outposts::CatalogItemClass | ::String)), "ItemClassFilter", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::CatalogItemClass), ignore_serialize: true, http: {location: :query, wire: "ItemClassFilter", list: true}

    # Filters the results by storage option.
    member supported_storage_filter : ::Array((AWS::Outposts::SupportedStorageEnum | ::String)), "SupportedStorageFilter", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::SupportedStorageEnum), ignore_serialize: true, http: {location: :query, wire: "SupportedStorageFilter", list: true}

    # Filters the results by EC2 family (for example, M5).
    member ec2_family_filter : ::Array(::String), "EC2FamilyFilter", ignore_serialize: true, http: {location: :query, wire: "EC2FamilyFilter", list: true}

    define_shape_methods
  end

  class ListCatalogItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the catalog items.
    member catalog_items : ::Array(AWS::Outposts::CatalogItem), "CatalogItems"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOrderableInstanceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the results by Outpost generation. Specify `GENERATION_1` for
    # first-generation rack deployments or `GENERATION_2` for
    # second-generation rack deployments.
    member outpost_generation_filter : (AWS::Outposts::OutpostGeneration | ::String), "OutpostGenerationFilter", converter: AWS::Outposts::Converters::OutpostGeneration, ignore_serialize: true, http: {location: :query, wire: "OutpostGenerationFilter"}

    # The maximum page size.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The pagination token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListOrderableInstanceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the instance types that can be ordered for the
    # Outpost.
    member instance_types : ::Array(AWS::Outposts::DetailedInstanceTypeItem), "InstanceTypes"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOrdersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID or the Amazon Resource Name (ARN) of the Outpost.
    member outpost_identifier_filter : ::String, "OutpostIdentifierFilter", ignore_serialize: true, http: {location: :query, wire: "OutpostIdentifierFilter"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListOrdersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the orders.
    member orders : ::Array(AWS::Outposts::OrderSummary), "Orders"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOutpostsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Filters the results by the lifecycle status.
    member life_cycle_status_filter : ::Array(::String), "LifeCycleStatusFilter", ignore_serialize: true, http: {location: :query, wire: "LifeCycleStatusFilter", list: true}

    # Filters the results by Availability Zone (for example, `us-east-1a`).
    member availability_zone_filter : ::Array(::String), "AvailabilityZoneFilter", ignore_serialize: true, http: {location: :query, wire: "AvailabilityZoneFilter", list: true}

    # Filters the results by AZ ID (for example, `use1-az1`).
    member availability_zone_id_filter : ::Array(::String), "AvailabilityZoneIdFilter", ignore_serialize: true, http: {location: :query, wire: "AvailabilityZoneIdFilter", list: true}

    define_shape_methods
  end

  class ListOutpostsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member outposts : ::Array(AWS::Outposts::Outpost), "Outposts"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQuotesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum page size.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListQuotesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quotes.
    member quotes : ::Array(AWS::Outposts::QuoteSummary), "Quotes"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quotes="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSitesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Filters the results by country code.
    member operating_address_country_code_filter : ::Array(::String), "OperatingAddressCountryCodeFilter", ignore_serialize: true, http: {location: :query, wire: "OperatingAddressCountryCodeFilter", list: true}

    # Filters the results by state or region.
    member operating_address_state_or_region_filter : ::Array(::String), "OperatingAddressStateOrRegionFilter", ignore_serialize: true, http: {location: :query, wire: "OperatingAddressStateOrRegionFilter", list: true}

    # Filters the results by city.
    member operating_address_city_filter : ::Array(::String), "OperatingAddressCityFilter", ignore_serialize: true, http: {location: :query, wire: "OperatingAddressCityFilter", list: true}

    define_shape_methods
  end

  class ListSitesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member sites : ::Array(AWS::Outposts::Site), "Sites"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::MaximumSupportedWeightLbs, MaximumSupportedWeightLbs,
    {NoLimit, "NO_LIMIT", ""},
    {Max1400Lbs, "MAX_1400_LBS", ""},
    {Max1600Lbs, "MAX_1600_LBS", ""},
    {Max1800Lbs, "MAX_1800_LBS", ""},
    {Max2000Lbs, "MAX_2000_LBS", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified request is not valid.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::OpticalStandard, OpticalStandard,
    {Optic10GbaseSr, "OPTIC_10GBASE_SR", ""},
    {Optic10GbaseIr, "OPTIC_10GBASE_IR", ""},
    {Optic10GbaseLr, "OPTIC_10GBASE_LR", ""},
    {Optic40GbaseSr, "OPTIC_40GBASE_SR", ""},
    {Optic40GbaseEsr, "OPTIC_40GBASE_ESR", ""},
    {Optic40GbaseIr4Lr4L, "OPTIC_40GBASE_IR4_LR4L", ""},
    {Optic40GbaseLr4, "OPTIC_40GBASE_LR4", ""},
    {Optic100GbaseSr4, "OPTIC_100GBASE_SR4", ""},
    {Optic100GbaseCwdm4, "OPTIC_100GBASE_CWDM4", ""},
    {Optic100GbaseLr4, "OPTIC_100GBASE_LR4", ""},
    {Optic100GPsm4Msa, "OPTIC_100G_PSM4_MSA", ""},
    {Optic1000BaseLx, "OPTIC_1000BASE_LX", ""},
    {Optic1000BaseSx, "OPTIC_1000BASE_SX", ""},
  )

  # Information about an order.
  class Order
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Outpost in the order.
    member outpost_id : ::String, "OutpostId"

    # The ID of the quote associated with the order.
    member quote_identifier : ::String, "QuoteIdentifier"

    # The ID of the quote option associated with the order.
    member quote_option_identifier : ::String, "QuoteOptionIdentifier"

    # The ID of the order.
    member order_id : ::String, "OrderId"

    # The status of the order.
    #
    # - `PREPARING` - Order is received and being prepared.
    # - `IN_PROGRESS` - Order is either being built or shipped. To get more
    #   details, see the line item status.
    # - `DELIVERED` - Order was delivered to the Outpost site.
    # - `COMPLETED` - Order is complete.
    # - `CANCELLED` - Order is cancelled.
    # - `ERROR` - Customer should contact support.
    #
    # **Note:**
    #
    # The following status are deprecated: `RECEIVED`, `PENDING`,
    # `PROCESSING`, `INSTALLING`, and `FULFILLED`.
    member status : (AWS::Outposts::OrderStatus | ::String), "Status", converter: AWS::Outposts::Converters::OrderStatus

    # The line items for the order
    member line_items : ::Array(AWS::Outposts::LineItem), "LineItems"

    # The payment option for the order.
    member payment_option : (AWS::Outposts::PaymentOption | ::String), "PaymentOption", converter: AWS::Outposts::Converters::PaymentOption

    # The submission date for the order.
    member order_submission_date : ::Time, "OrderSubmissionDate", converter: AWS::JSON::EpochSecondsConverter

    # The fulfillment date of the order.
    member order_fulfilled_date : ::Time, "OrderFulfilledDate", converter: AWS::JSON::EpochSecondsConverter

    # The payment term.
    member payment_term : (AWS::Outposts::PaymentTerm | ::String), "PaymentTerm", converter: AWS::Outposts::Converters::PaymentTerm

    # The type of order.
    member order_type : (AWS::Outposts::OrderType | ::String), "OrderType", converter: AWS::Outposts::Converters::OrderType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::OrderStatus, OrderStatus,
    {Received, "RECEIVED", ""},
    {Pending, "PENDING", ""},
    {Processing, "PROCESSING", ""},
    {Installing, "INSTALLING", ""},
    {Fulfilled, "FULFILLED", ""},
    {Cancelled, "CANCELLED", ""},
    {Preparing, "PREPARING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Delivered, "DELIVERED", ""},
    {Completed, "COMPLETED", ""},
    {Error, "ERROR", ""},
  )

  # A summary of line items in your order.
  class OrderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Outpost.
    member outpost_id : ::String, "OutpostId"

    # The ID of the order.
    member order_id : ::String, "OrderId"

    # The type of order.
    member order_type : (AWS::Outposts::OrderType | ::String), "OrderType", converter: AWS::Outposts::Converters::OrderType

    # The status of the order.
    #
    # - `PREPARING` - Order is received and is being prepared.
    # - `IN_PROGRESS` - Order is either being built, shipped, or installed.
    #   For more information, see the `LineItem` status.
    # - `COMPLETED` - Order is complete.
    # - `CANCELLED` - Order is cancelled.
    # - `ERROR` - Customer should contact support.
    #
    # **Note:**
    #
    # The following statuses are deprecated: `RECEIVED`, `PENDING`,
    # `PROCESSING`, `INSTALLING`, and `FULFILLED`.
    member status : (AWS::Outposts::OrderStatus | ::String), "Status", converter: AWS::Outposts::Converters::OrderStatus

    # The status of all line items in the order.
    member line_item_counts_by_status : ::Hash((AWS::Outposts::LineItemStatus | ::String), ::Int32), "LineItemCountsByStatus", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Outposts::LineItemStatus, AWS::JSON::IdentityConverter(::Int32))

    # The submission date for the order.
    member order_submission_date : ::Time, "OrderSubmissionDate", converter: AWS::JSON::EpochSecondsConverter

    # The fulfilment date for the order.
    member order_fulfilled_date : ::Time, "OrderFulfilledDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::OrderType, OrderType,
    {Outpost, "OUTPOST", ""},
    {Replacement, "REPLACEMENT", ""},
  )

  # A requirement that must be met before an order can be submitted for a
  # quote.
  class OrderingRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message about the ordering requirement.
    member status_message : ::String, "StatusMessage"

    # The type of ordering requirement. Indicates which check failed or
    # passed.
    #
    # - `OUTPOST_ACTIVE_CHECK_ERROR` - The Outpost must be in an active
    #   state.
    # - `MAXIMUM_ALLOWED_ORDERS_CHECK_ERROR` - The maximum number of allowed
    #   orders has been reached.
    # - `VALID_ZIP_CODE_CHECK_ERROR` - The site address must have a valid
    #   zip code.
    # - `RACK_PHYSICAL_PROPERTIES_CHECK_ERROR` - The rack physical
    #   properties do not meet requirements.
    # - `OPERATING_ADDRESS_EXISTENCE_CHECK_ERROR` - The site must have an
    #   operating address.
    # - `SHIPPING_ADDRESS_EXISTENCE_CHECK_ERROR` - The site must have a
    #   shipping address.
    # - `COUNTRY_CODE_MISMATCH_CHECK_ERROR` - The country code on the quote
    #   does not match the Outpost site country.
    # - `OUTPOST_GENERATION_MISMATCH_ERROR` - The Outpost generation does
    #   not match the requested configuration.
    # - `OUTPOST_ID_MISSING_ON_QUOTE_ERROR` - The quote must be associated
    #   with an Outpost before submitting an order.
    # - `ENTERPRISE_SUPPORT_ERROR` - Enterprise Support is required.
    # - `SHIPPING_ADDRESS_MISSING_CONTACT_NAME_ERROR` - The shipping address
    #   must have a contact name.
    # - `SHIPPING_ADDRESS_MISSING_CONTACT_NUMBER_ERROR` - The shipping
    #   address must have a contact phone number.
    # - `SHIPPING_ADDRESS_MISSING_CONTACT_INFO_ERROR` - The shipping address
    #   must have contact information.
    # - `OUTPOST_STATE_CHANGED_ERROR` - The Outpost state has changed since
    #   the quote was created.
    # - `OUTPOST_NOT_FOUND_ERROR` - The Outpost associated with the quote
    #   was not found.
    # - `OUTPOST_RENEWAL_REQUIRED_ERROR` - The Outpost requires a renewal
    #   before a new order can be submitted.
    # - `UNSUPPORTED` - The requirement type is not recognized.
    member ordering_requirement_type : (AWS::Outposts::OrderingRequirementType | ::String), "OrderingRequirementType", converter: AWS::Outposts::Converters::OrderingRequirementType

    # The status of the ordering requirement. Valid values are `PASS`,
    # `FAIL`, and `EXEMPT`.
    member status : (AWS::Outposts::OrderingRequirementStatus | ::String), "Status", converter: AWS::Outposts::Converters::OrderingRequirementStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::OrderingRequirementStatus, OrderingRequirementStatus,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
    {Exempt, "EXEMPT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::OrderingRequirementType, OrderingRequirementType,
    {OutpostActiveCheckError, "OUTPOST_ACTIVE_CHECK_ERROR", ""},
    {MaximumAllowedOrdersCheckError, "MAXIMUM_ALLOWED_ORDERS_CHECK_ERROR", ""},
    {ValidZipCodeCheckError, "VALID_ZIP_CODE_CHECK_ERROR", ""},
    {RackPhysicalPropertiesCheckError, "RACK_PHYSICAL_PROPERTIES_CHECK_ERROR", ""},
    {OperatingAddressExistenceCheckError, "OPERATING_ADDRESS_EXISTENCE_CHECK_ERROR", ""},
    {ShippingAddressExistenceCheckError, "SHIPPING_ADDRESS_EXISTENCE_CHECK_ERROR", ""},
    {CountryCodeMismatchCheckError, "COUNTRY_CODE_MISMATCH_CHECK_ERROR", ""},
    {OutpostGenerationMismatchError, "OUTPOST_GENERATION_MISMATCH_ERROR", ""},
    {Unsupported, "UNSUPPORTED", ""},
    {OutpostIdMissingOnQuoteError, "OUTPOST_ID_MISSING_ON_QUOTE_ERROR", ""},
    {EnterpriseSupportError, "ENTERPRISE_SUPPORT_ERROR", ""},
    {ShippingAddressMissingContactNameError, "SHIPPING_ADDRESS_MISSING_CONTACT_NAME_ERROR", ""},
    {ShippingAddressMissingContactNumberError, "SHIPPING_ADDRESS_MISSING_CONTACT_NUMBER_ERROR", ""},
    {ShippingAddressMissingContactInfoError, "SHIPPING_ADDRESS_MISSING_CONTACT_INFO_ERROR", ""},
    {OutpostStateChangedError, "OUTPOST_STATE_CHANGED_ERROR", ""},
    {OutpostNotFoundError, "OUTPOST_NOT_FOUND_ERROR", ""},
    {OutpostRenewalRequiredError, "OUTPOST_RENEWAL_REQUIRED_ERROR", ""},
  )

  # Information about an Outpost.
  class Outpost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Outpost.
    member outpost_id : ::String, "OutpostId"

    member owner_id : ::String, "OwnerId"

    member outpost_arn : ::String, "OutpostArn"

    member site_id : ::String, "SiteId"

    member name : ::String, "Name"

    member description : ::String, "Description"

    member life_cycle_status : ::String, "LifeCycleStatus"

    member availability_zone : ::String, "AvailabilityZone"

    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The Outpost tags.
    member tags : ::Hash(::String, ::String), "Tags"

    member site_arn : ::String, "SiteArn"

    # The hardware type.
    member supported_hardware_type : (AWS::Outposts::SupportedHardwareType | ::String), "SupportedHardwareType", converter: AWS::Outposts::Converters::SupportedHardwareType

    # The Outpost generation. Valid values are `GENERATION_1` for
    # first-generation rack deployments and `GENERATION_2` for
    # second-generation rack deployments.
    member generation : (AWS::Outposts::OutpostGeneration | ::String), "Generation", converter: AWS::Outposts::Converters::OutpostGeneration

    # The rack scaling type. Valid values are `SINGLE_RACK` for single-rack
    # Outposts and `MULTI_RACK` for multi-rack Outposts that can expand
    # across multiple racks.
    member rack_scaling_type : (AWS::Outposts::RackScalingType | ::String), "RackScalingType", converter: AWS::Outposts::Converters::RackScalingType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::OutpostGeneration, OutpostGeneration,
    {Generation2, "GENERATION_2", ""},
    {Generation1, "GENERATION_1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PaymentOption, PaymentOption,
    {AllUpfront, "ALL_UPFRONT", ""},
    {NoUpfront, "NO_UPFRONT", ""},
    {PartialUpfront, "PARTIAL_UPFRONT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PaymentTerm, PaymentTerm,
    {ThreeYears, "THREE_YEARS", ""},
    {OneYear, "ONE_YEAR", ""},
    {FiveYears, "FIVE_YEARS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PowerConnector, PowerConnector,
    {L630P, "L6_30P", ""},
    {Iec309, "IEC309", ""},
    {Ah530P7W, "AH530P7W", ""},
    {Ah532P6W, "AH532P6W", ""},
    {Cs8365C, "CS8365C", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PowerDrawKva, PowerDrawKva,
    {Power5Kva, "POWER_5_KVA", ""},
    {Power10Kva, "POWER_10_KVA", ""},
    {Power15Kva, "POWER_15_KVA", ""},
    {Power30Kva, "POWER_30_KVA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PowerFeedDrop, PowerFeedDrop,
    {AboveRack, "ABOVE_RACK", ""},
    {BelowRack, "BELOW_RACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PowerPhase, PowerPhase,
    {SinglePhase, "SINGLE_PHASE", ""},
    {ThreePhase, "THREE_PHASE", ""},
  )

  # A pricing option for the specified Outpost.
  class PricingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of pricing model.
    member pricing_type : (AWS::Outposts::QuotePricingType | ::String), "PricingType", converter: AWS::Outposts::Converters::QuotePricingType

    # The subscription pricing details for this pricing option.
    member subscription_pricing_details : AWS::Outposts::SubscriptionPricingDetails, "SubscriptionPricingDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PricingResult, PricingResult,
    {Priced, "PRICED", ""},
    {UnableToPrice, "UNABLE_TO_PRICE", ""},
  )

  # Information about the private connectivity configuration for an Outpost.
  class PrivateConnectivityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the service-linked role that Amazon
    # Web Services Outposts creates and uses to provision and attach the
    # network interfaces for private connectivity in your VPC. The role's
    # permissions are scoped to the specific Outpost and VPC.
    member role_arn : ::String, "RoleArn"

    # The status of private connectivity for the Outpost. Valid values are
    # `ENABLED` and `DISABLED`.
    member private_connectivity_status : (AWS::Outposts::PrivateConnectivityStatus | ::String), "PrivateConnectivityStatus", converter: AWS::Outposts::Converters::PrivateConnectivityStatus

    # Information about the VPC used for private connectivity.
    member vpc_information_list : ::Array(AWS::Outposts::VpcInformation), "VpcInformationList"

    # The Amazon Resource Name (ARN) of the provisioning role in your
    # account that Amazon Web Services Outposts uses to establish the
    # service link connection during Outpost installation. This field is
    # present only when VPC endpoint-based provisioning is configured.
    member provisioning_role_arn : ::String, "ProvisioningRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::PrivateConnectivityStatus, PrivateConnectivityStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about a quote for an Outpost. A quote provides pricing and
  # configuration options based on the requested capacity.
  class Quote
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the quote.
    member quote_id : ::String, "QuoteId"

    # The ID of the account that owns the quote.
    member account_id : ::String, "AccountId"

    # The status of the quote.
    #
    # - `CREATED` - The quote has been created and is available for review.
    # - `ORDER_SUBMITTED` - An order has been submitted for the quote.
    # - `EXPIRED` - The quote has expired and can no longer be used to
    #   submit an order.
    member quote_status : (AWS::Outposts::QuoteStatus | ::String), "QuoteStatus", converter: AWS::Outposts::Converters::QuoteStatus

    # A message about the status of the quote.
    member status_message : ::String, "StatusMessage"

    # The ARN of the Outpost associated with the quote.
    member outpost_arn : ::String, "OutpostArn"

    # The country code for the Outpost site location.
    member country_code : ::String, "CountryCode"

    # The capacity requirements specified in the quote request.
    member requested_capacities : ::Array(AWS::Outposts::QuoteCapacity), "RequestedCapacities"

    # The physical constraints specified in the quote request.
    member requested_constraints : ::Array(AWS::Outposts::QuoteConstraint), "RequestedConstraints"

    # The payment options specified in the quote request.
    member requested_payment_options : ::Array((AWS::Outposts::PaymentOption | ::String)), "RequestedPaymentOptions", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentOption)

    # The payment terms specified in the quote request.
    member requested_payment_terms : ::Array((AWS::Outposts::PaymentTerm | ::String)), "RequestedPaymentTerms", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentTerm)

    # The configuration and pricing options for the quote. Each option
    # includes capacity details, physical specifications, and pricing
    # information.
    member quote_options : ::Array(AWS::Outposts::QuoteOption), "QuoteOptions"

    # The requirements that must be met before an order can be submitted for
    # the quote.
    member ordering_requirements : ::Array(AWS::Outposts::OrderingRequirement), "OrderingRequirements"

    # The ID of the order submitted for the quote.
    member submitted_order_id : ::String, "SubmittedOrderId"

    # The date the quote was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the quote expires.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the quote.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quote_id="
      @quote_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", quote_status="
      @quote_status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", outpost_arn="
      @outpost_arn.inspect(io)
      io << ", country_code="
      @country_code.inspect(io)
      io << ", requested_capacities="
      @requested_capacities.inspect(io)
      io << ", requested_constraints="
      @requested_constraints.inspect(io)
      io << ", requested_payment_options="
      @requested_payment_options.inspect(io)
      io << ", requested_payment_terms="
      @requested_payment_terms.inspect(io)
      io << ", quote_options="
      @quote_options.inspect(io)
      io << ", ordering_requirements="
      @ordering_requirements.inspect(io)
      io << ", submitted_order_id="
      @submitted_order_id.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A capacity requirement for a quote. Specifies the type of capacity, the
  # unit, and the quantity.
  class QuoteCapacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of capacity. Valid values are `EC2`, `EBS`, and `S3`.
    member quote_capacity_type : (AWS::Outposts::QuoteCapacityType | ::String), "QuoteCapacityType", converter: AWS::Outposts::Converters::QuoteCapacityType

    # The unit of measurement for the capacity. For Amazon EC2, this is the
    # instance type (for example, `c5.24xlarge`). For Amazon EBS and Amazon
    # S3, this is the storage unit (for example, `TiB` for tebibytes).
    member unit : ::String, "Unit"

    # The quantity of the specified capacity unit. For Amazon EC2, this is
    # the number of additional instances to add to the Outpost. For Amazon
    # EBS and Amazon S3, this is the total desired end-state capacity of the
    # Outpost.
    member quantity : ::Float32, "Quantity", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::QuoteCapacityType, QuoteCapacityType,
    {Ec2, "EC2", ""},
    {Ebs, "EBS", ""},
    {S3, "S3", ""},
  )

  # A physical constraint for a quote.
  class QuoteConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of constraint. Valid values are `RACK_MAXIMUM`,
    # `RACK_MAX_POWER_KVA`, `RACK_MAX_WEIGHT_LBS`, and
    # `RACK_SPACE_CONSTRAINED`.
    member quote_constraint_type : (AWS::Outposts::QuoteConstraintType | ::String), "QuoteConstraintType", converter: AWS::Outposts::Converters::QuoteConstraintType

    # The value of the constraint.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::QuoteConstraintType, QuoteConstraintType,
    {RackMaximum, "RACK_MAXIMUM", ""},
    {RackMaxPowerKva, "RACK_MAX_POWER_KVA", ""},
    {RackMaxWeightLbs, "RACK_MAX_WEIGHT_LBS", ""},
    {RackSpaceConstrained, "RACK_SPACE_CONSTRAINED", ""},
  )

  # A configuration and pricing option for a quote. Each option includes the
  # capacity breakdown, physical specifications for the racks or servers,
  # and pricing details.
  class QuoteOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the quote option.
    member quote_option_identifier : ::String, "QuoteOptionIdentifier"

    # The capacities included in this quote option.
    member capacities : ::Array(AWS::Outposts::QuoteCapacity), "Capacities"

    # A summary of the existing, final, and changed capacity for this quote
    # option.
    member capacity_summary : AWS::Outposts::CapacitySummary, "CapacitySummary"

    # The physical specifications for the racks or servers in this quote
    # option.
    member specifications : ::Array(AWS::Outposts::QuoteSpecification), "Specifications"

    # The pricing options for this quote option.
    member pricing_options : ::Array(AWS::Outposts::PricingOption), "PricingOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::QuotePricingType, QuotePricingType,
    {Subscription, "SUBSCRIPTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::QuoteRackUseType, QuoteRackUseType,
    {Networking, "NETWORKING", ""},
    {Compute, "COMPUTE", ""},
  )

  # A physical specification for a quote option. Describes the rack or
  # server configuration that would be deployed.
  class QuoteSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of specification. Valid values are `NEW_RACK`,
    # `UPDATED_RACK`, `EXISTING_RACK`, and `SERVER`.
    member quote_specification_type : (AWS::Outposts::QuoteSpecificationType | ::String), "QuoteSpecificationType", converter: AWS::Outposts::Converters::QuoteSpecificationType

    # The existing rack specification details, if the specification type is
    # `UPDATED_RACK` or `EXISTING_RACK`.
    member existing_rack_specification_details : AWS::Outposts::RackSpecificationDetails, "ExistingRackSpecificationDetails"

    # The final rack specification details after the quote is fulfilled.
    member final_rack_specification_details : AWS::Outposts::RackSpecificationDetails, "FinalRackSpecificationDetails"

    # The server specification details, if the specification type is
    # `SERVER`.
    member server_specification_details : AWS::Outposts::ServerSpecificationDetails, "ServerSpecificationDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::QuoteSpecificationType, QuoteSpecificationType,
    {UpdatedRack, "UPDATED_RACK", ""},
    {NewRack, "NEW_RACK", ""},
    {ExistingRack, "EXISTING_RACK", ""},
    {Server, "SERVER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::QuoteStatus, QuoteStatus,
    {Created, "CREATED", ""},
    {OrderSubmitted, "ORDER_SUBMITTED", ""},
    {Expired, "EXPIRED", ""},
  )

  # Summary information about a quote.
  class QuoteSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the quote.
    member quote_id : ::String, "QuoteId"

    # The ID of the account that owns the quote.
    member account_id : ::String, "AccountId"

    # The status of the quote.
    member quote_status : (AWS::Outposts::QuoteStatus | ::String), "QuoteStatus", converter: AWS::Outposts::Converters::QuoteStatus

    # A message about the status of the quote.
    member status_message : ::String, "StatusMessage"

    # The ARN of the Outpost associated with the quote.
    member outpost_arn : ::String, "OutpostArn"

    # The country code for the Outpost site location.
    member country_code : ::String, "CountryCode"

    # The capacity requirements specified in the quote request.
    member requested_capacities : ::Array(AWS::Outposts::QuoteCapacity), "RequestedCapacities"

    # The physical constraints specified in the quote request.
    member requested_constraints : ::Array(AWS::Outposts::QuoteConstraint), "RequestedConstraints"

    # The payment options specified in the quote request.
    member requested_payment_options : ::Array((AWS::Outposts::PaymentOption | ::String)), "RequestedPaymentOptions", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentOption)

    # The payment terms specified in the quote request.
    member requested_payment_terms : ::Array((AWS::Outposts::PaymentTerm | ::String)), "RequestedPaymentTerms", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentTerm)

    # The configuration and pricing options for the quote.
    member quote_options : ::Array(AWS::Outposts::QuoteOption), "QuoteOptions"

    # The ID of the order submitted for the quote.
    member submitted_order_id : ::String, "SubmittedOrderId"

    # The date the quote was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the quote expires.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the quote.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quote_id="
      @quote_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", quote_status="
      @quote_status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", outpost_arn="
      @outpost_arn.inspect(io)
      io << ", country_code="
      @country_code.inspect(io)
      io << ", requested_capacities="
      @requested_capacities.inspect(io)
      io << ", requested_constraints="
      @requested_constraints.inspect(io)
      io << ", requested_payment_options="
      @requested_payment_options.inspect(io)
      io << ", requested_payment_terms="
      @requested_payment_terms.inspect(io)
      io << ", quote_options="
      @quote_options.inspect(io)
      io << ", submitted_order_id="
      @submitted_order_id.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the physical and logistical details for racks at
  # sites. For more information about hardware requirements for racks, see
  # [Network readiness
  # checklist](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-requirements.html#checklist)
  # in the Amazon Web Services Outposts User Guide.
  class RackPhysicalProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The power draw available at the hardware placement position for the
    # rack.
    member power_draw_kva : (AWS::Outposts::PowerDrawKva | ::String), "PowerDrawKva", converter: AWS::Outposts::Converters::PowerDrawKva

    # The power option that you can provide for hardware.
    member power_phase : (AWS::Outposts::PowerPhase | ::String), "PowerPhase", converter: AWS::Outposts::Converters::PowerPhase

    # The power connector for the hardware.
    member power_connector : (AWS::Outposts::PowerConnector | ::String), "PowerConnector", converter: AWS::Outposts::Converters::PowerConnector

    # The position of the power feed.
    member power_feed_drop : (AWS::Outposts::PowerFeedDrop | ::String), "PowerFeedDrop", converter: AWS::Outposts::Converters::PowerFeedDrop

    # The uplink speed the rack supports for the connection to the Region.
    member uplink_gbps : (AWS::Outposts::UplinkGbps | ::String), "UplinkGbps", converter: AWS::Outposts::Converters::UplinkGbps

    # The number of uplinks each Outpost network device.
    member uplink_count : (AWS::Outposts::UplinkCount | ::String), "UplinkCount", converter: AWS::Outposts::Converters::UplinkCount

    # The type of fiber used to attach the Outpost to the network.
    member fiber_optic_cable_type : (AWS::Outposts::FiberOpticCableType | ::String), "FiberOpticCableType", converter: AWS::Outposts::Converters::FiberOpticCableType

    # The type of optical standard used to attach the Outpost to the
    # network. This field is dependent on uplink speed, fiber type, and
    # distance to the upstream device. For more information about networking
    # requirements for racks, see
    # [Network](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-requirements.html#facility-networking)
    # in the Amazon Web Services Outposts User Guide.
    member optical_standard : (AWS::Outposts::OpticalStandard | ::String), "OpticalStandard", converter: AWS::Outposts::Converters::OpticalStandard

    # The maximum rack weight that this site can support. `NO_LIMIT` is over
    # 2000 lbs (907 kg).
    member maximum_supported_weight_lbs : (AWS::Outposts::MaximumSupportedWeightLbs | ::String), "MaximumSupportedWeightLbs", converter: AWS::Outposts::Converters::MaximumSupportedWeightLbs

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::RackScalingType, RackScalingType,
    {SingleRack, "SINGLE_RACK", ""},
    {MultiRack, "MULTI_RACK", ""},
  )

  # The physical specification details for a rack in a quote option.
  class RackSpecificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the rack.
    member rack_id : ::String, "RackId"

    # The use of the rack. Valid values are `COMPUTE` and `NETWORKING`.
    member rack_use : (AWS::Outposts::QuoteRackUseType | ::String), "RackUse", converter: AWS::Outposts::Converters::QuoteRackUseType

    # The maximum power draw of the rack in kVA.
    member rack_power_draw_kva : ::Float32, "RackPowerDrawKva", converter: AWS::JSON::Float32Converter

    # The weight of the rack in pounds.
    member rack_weight_lbs : ::Float32, "RackWeightLbs", converter: AWS::JSON::Float32Converter

    # The height of the rack in inches.
    member rack_height_inches : ::Float32, "RackHeightInches", converter: AWS::JSON::Float32Converter

    # The width of the rack in inches.
    member rack_width_inches : ::Float32, "RackWidthInches", converter: AWS::JSON::Float32Converter

    # The depth of the rack in inches.
    member rack_depth_inches : ::Float32, "RackDepthInches", converter: AWS::JSON::Float32Converter

    # The rack unit height.
    #
    # - `HEIGHT_42U` - 42 rack units.
    # - `HEIGHT_2U` - 2 rack units.
    # - `HEIGHT_1U` - 1 rack unit.
    member rack_unit_height : (AWS::Outposts::RackUnitHeight | ::String), "RackUnitHeight", converter: AWS::Outposts::Converters::RackUnitHeight

    # The Amazon EC2 capacities for the rack.
    member ec2_capacities : ::Array(AWS::Outposts::EC2Capacity), "EC2Capacities"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::RackUnitHeight, RackUnitHeight,
    {Height42U, "HEIGHT_42U", ""},
    {Height2U, "HEIGHT_2U", ""},
    {Height1U, "HEIGHT_1U", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::ResourceType, ResourceType,
    {Outpost, "OUTPOST", ""},
    {Order, "ORDER", ""},
  )

  # The physical specification details for a server in a quote option.
  class ServerSpecificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum power draw of the server in kVA.
    member server_power_draw_kva : ::Float32, "ServerPowerDrawKva", converter: AWS::JSON::Float32Converter

    # The weight of the server in pounds.
    member server_weight_lbs : ::Float32, "ServerWeightLbs", converter: AWS::JSON::Float32Converter

    # The height of the server in inches.
    member server_height_inches : ::Float32, "ServerHeightInches", converter: AWS::JSON::Float32Converter

    # The width of the server in inches.
    member server_width_inches : ::Float32, "ServerWidthInches", converter: AWS::JSON::Float32Converter

    # The depth of the server in inches.
    member server_depth_inches : ::Float32, "ServerDepthInches", converter: AWS::JSON::Float32Converter

    # The rack unit height of the server.
    #
    # - `HEIGHT_2U` - 2 rack units.
    # - `HEIGHT_1U` - 1 rack unit.
    member rack_unit_height : (AWS::Outposts::RackUnitHeight | ::String), "RackUnitHeight", converter: AWS::Outposts::Converters::RackUnitHeight

    # The Amazon EC2 capacities for the server.
    member ec2_capacities : ::Array(AWS::Outposts::EC2Capacity), "EC2Capacities"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::ShipmentCarrier, ShipmentCarrier,
    {Dhl, "DHL", ""},
    {Dbs, "DBS", ""},
    {Fedex, "FEDEX", ""},
    {Ups, "UPS", ""},
    {Expeditors, "EXPEDITORS", ""},
  )

  # Information about a line item shipment.
  class ShipmentInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tracking number of the shipment.
    member shipment_tracking_number : ::String, "ShipmentTrackingNumber"

    # The carrier of the shipment.
    member shipment_carrier : (AWS::Outposts::ShipmentCarrier | ::String), "ShipmentCarrier", converter: AWS::Outposts::Converters::ShipmentCarrier

    define_shape_methods
  end

  # Information about a site.
  class Site
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member site_id : ::String, "SiteId"

    member account_id : ::String, "AccountId"

    member name : ::String, "Name"

    member description : ::String, "Description"

    # The site tags.
    member tags : ::Hash(::String, ::String), "Tags"

    member site_arn : ::String, "SiteArn"

    # Notes about a site.
    member notes : ::String, "Notes"

    # The ISO-3166 two-letter country code where the hardware is installed
    # and powered on.
    member operating_address_country_code : ::String, "OperatingAddressCountryCode"

    # State or region where the hardware is installed and powered on.
    member operating_address_state_or_region : ::String, "OperatingAddressStateOrRegion"

    # City where the hardware is installed and powered on.
    member operating_address_city : ::String, "OperatingAddressCity"

    # Information about the physical and logistical details for a rack at
    # the site.
    member rack_physical_properties : AWS::Outposts::RackPhysicalProperties, "RackPhysicalProperties"

    define_shape_methods
  end

  class StartCapacityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outposts associated with the specified capacity
    # task.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    # The ID of the Amazon Web Services Outposts order associated with the
    # specified capacity task.
    member order_id : ::String, "OrderId"

    # The ID of the Outpost asset. An Outpost asset can be a single server
    # within an Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    # **Required.**
    # The instance pools specified in the capacity task.
    member instance_pools : ::Array(AWS::Outposts::InstanceTypeCapacity), "InstancePools", required: true

    # List of user-specified running instances that must not be stopped in
    # order to free up the capacity needed to run the capacity task.
    member instances_to_exclude : AWS::Outposts::InstancesToExclude, "InstancesToExclude"

    # You can request a dry run to determine if the instance type and
    # instance size changes is above or below available instance capacity.
    # Requesting a dry run does not make any changes to your plan.
    member dry_run : ::Bool, "DryRun"

    # Specify one of the following options in case an instance is blocking
    # the capacity task from running.
    #
    # - `WAIT_FOR_EVACUATION` - Checks every 10 minutes over 48 hours to
    #   determine if instances have stopped and capacity is available to
    #   complete the task.
    # - `FAIL_TASK` - The capacity task fails.
    member task_action_on_blocking_instances : (AWS::Outposts::TaskActionOnBlockingInstances | ::String), "TaskActionOnBlockingInstances", converter: AWS::Outposts::Converters::TaskActionOnBlockingInstances

    define_shape_methods
  end

  class StartCapacityTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the capacity task that you want to start.
    member capacity_task_id : ::String, "CapacityTaskId"

    # ID of the Outpost associated with the capacity task.
    member outpost_id : ::String, "OutpostId"

    # ID of the Amazon Web Services Outposts order of the host associated
    # with the capacity task.
    member order_id : ::String, "OrderId"

    # The ID of the asset. An Outpost asset can be a single server within an
    # Outposts rack or an Outposts server configuration.
    member asset_id : ::String, "AssetId"

    # List of the instance pools requested in the specified capacity task.
    member requested_instance_pools : ::Array(AWS::Outposts::InstanceTypeCapacity), "RequestedInstancePools"

    # User-specified instances that must not be stopped in order to free up
    # the capacity needed to run the capacity task.
    member instances_to_exclude : AWS::Outposts::InstancesToExclude, "InstancesToExclude"

    # Results of the dry run showing if the specified capacity task is above
    # or below the available instance capacity.
    member dry_run : ::Bool, "DryRun", default: false

    # Status of the specified capacity task.
    member capacity_task_status : (AWS::Outposts::CapacityTaskStatus | ::String), "CapacityTaskStatus", converter: AWS::Outposts::Converters::CapacityTaskStatus

    # Reason that the specified capacity task failed.
    member failed : AWS::Outposts::CapacityTaskFailure, "Failed"

    # Date that the specified capacity task was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Date that the specified capacity task ran successfully.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # Date that the specified capacity task was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # User-specified option in case an instance is blocking the capacity
    # task from running.
    #
    # - `WAIT_FOR_EVACUATION` - Checks every 10 minutes over 48 hours to
    #   determine if instances have stopped and capacity is available to
    #   complete the task.
    # - `FAIL_TASK` - The capacity task fails.
    member task_action_on_blocking_instances : (AWS::Outposts::TaskActionOnBlockingInstances | ::String), "TaskActionOnBlockingInstances", converter: AWS::Outposts::Converters::TaskActionOnBlockingInstances

    define_shape_methods
  end

  class StartConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The serial number of the dongle.
    member device_serial_number : ::String, "DeviceSerialNumber"

    # **Required.**
    # The ID of the Outpost server.
    member asset_id : ::String, "AssetId", required: true

    # **Required.**
    # The public key of the client.
    member client_public_key : ::String, "ClientPublicKey", required: true

    # **Required.**
    # The device index of the network interface on the Outpost server.
    member network_interface_device_index : ::Int32, "NetworkInterfaceDeviceIndex", required: true

    define_shape_methods
  end

  class StartConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the connection.
    member connection_id : ::String, "ConnectionId"

    # The underlay IP address.
    member underlay_ip_address : ::String, "UnderlayIpAddress"

    define_shape_methods
  end

  class StartOutpostDecommissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost that you want to decommission.
    member outpost_identifier : ::String, "OutpostIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostIdentifier"}

    # Validates the request without starting the decommission process.
    member validate_only : ::Bool, "ValidateOnly"

    define_shape_methods
  end

  class StartOutpostDecommissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the decommission request.
    member status : (AWS::Outposts::DecommissionRequestStatus | ::String), "Status", converter: AWS::Outposts::Converters::DecommissionRequestStatus

    # The resources still associated with the Outpost that you are
    # decommissioning.
    member blocking_resource_types : ::Array((AWS::Outposts::BlockingResourceType | ::String)), "BlockingResourceTypes", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::BlockingResourceType)

    define_shape_methods
  end

  # Provides information about your Amazon Web Services Outposts
  # subscriptions.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the subscription that appears on the Amazon Web Services
    # Billing Center console.
    member subscription_id : ::String, "SubscriptionId"

    # The type of subscription which can be one of the following:
    #
    # - **ORIGINAL** - The first order on the Amazon Web Services Outposts.
    # - **RENEWAL** - Renewal requests, both month to month and longer term.
    # - **CAPACITY_INCREASE** - Capacity scaling orders.
    member subscription_type : (AWS::Outposts::SubscriptionType | ::String), "SubscriptionType", converter: AWS::Outposts::Converters::SubscriptionType

    # The status of subscription which can be one of the following:
    #
    # - **INACTIVE** - Subscription requests that are inactive.
    # - **ACTIVE** - Subscription requests that are in progress and have an
    #   end date in the future.
    # - **PENDING** - Subscription has been created but billing has not yet
    #   commenced because the subscription begin date has not been reached.
    # - **CANCELLED** - Subscription requests that are cancelled.
    member subscription_status : (AWS::Outposts::SubscriptionStatus | ::String), "SubscriptionStatus", converter: AWS::Outposts::Converters::SubscriptionStatus

    # The order ID for your subscription.
    member order_ids : ::Array(::String), "OrderIds"

    # The date your subscription starts.
    member begin_date : ::Time, "BeginDate", converter: AWS::JSON::EpochSecondsConverter

    # The date your subscription ends.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter

    # The currency of the subscription price. Currently only `USD` is
    # supported.
    member currency : (AWS::Outposts::CurrencyCode | ::String), "Currency", converter: AWS::Outposts::Converters::CurrencyCode

    # The amount you are billed each month in the subscription period.
    member monthly_recurring_price : ::Float64, "MonthlyRecurringPrice", converter: AWS::JSON::Float64Converter

    # The amount billed when the subscription is created. This is a one-time
    # charge.
    member upfront_price : ::Float64, "UpfrontPrice", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The pricing details for a subscription.
  class SubscriptionPricingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The payment option.
    member payment_option : (AWS::Outposts::PaymentOption | ::String), "PaymentOption", converter: AWS::Outposts::Converters::PaymentOption

    # The payment term.
    member payment_term : (AWS::Outposts::PaymentTerm | ::String), "PaymentTerm", converter: AWS::Outposts::Converters::PaymentTerm

    # The upfront price.
    member upfront_price : ::Float32, "UpfrontPrice", converter: AWS::JSON::Float32Converter

    # The monthly recurring price.
    member monthly_recurring_price : ::Float32, "MonthlyRecurringPrice", converter: AWS::JSON::Float32Converter

    # The currency of the price. Currently only `USD` is supported.
    member currency : (AWS::Outposts::CurrencyCode | ::String), "Currency", converter: AWS::Outposts::Converters::CurrencyCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::SubscriptionStatus, SubscriptionStatus,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {Inactive, "INACTIVE", ""},
    {Cancelled, "CANCELLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::SubscriptionType, SubscriptionType,
    {Original, "ORIGINAL", ""},
    {Renewal, "RENEWAL", ""},
    {CapacityIncrease, "CAPACITY_INCREASE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::SupportedHardwareType, SupportedHardwareType,
    {Rack, "RACK", ""},
    {Server, "SERVER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::SupportedStorageEnum, SupportedStorageEnum,
    {Ebs, "EBS", ""},
    {S3, "S3", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::TaskActionOnBlockingInstances, TaskActionOnBlockingInstances,
    {WaitForEvacuation, "WAIT_FOR_EVACUATION", ""},
    {FailTask, "FAIL_TASK", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateOutpostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :label, wire: "OutpostId"}

    member name : ::String, "Name"

    member description : ::String, "Description"

    # The type of hardware for this Outpost.
    member supported_hardware_type : (AWS::Outposts::SupportedHardwareType | ::String), "SupportedHardwareType", converter: AWS::Outposts::Converters::SupportedHardwareType

    define_shape_methods
  end

  class UpdateOutpostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member outpost : AWS::Outposts::Outpost, "Outpost"

    define_shape_methods
  end

  class UpdateQuoteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the quote.
    member quote_identifier : ::String, "QuoteIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "QuoteIdentifier"}

    # The ID or ARN of the Outpost to associate with the quote. Specify an
    # empty string to remove the Outpost association.
    member outpost_identifier : ::String, "OutpostIdentifier"

    # The country code for the Outpost site location.
    member country_code : ::String, "CountryCode"

    # The updated capacity requirements for the quote.
    member requested_capacities : ::Array(AWS::Outposts::QuoteCapacity), "RequestedCapacities"

    # The updated physical constraints for the quote.
    member requested_constraints : ::Array(AWS::Outposts::QuoteConstraint), "RequestedConstraints"

    # The updated payment options to include in the quote pricing.
    member requested_payment_options : ::Array((AWS::Outposts::PaymentOption | ::String)), "RequestedPaymentOptions", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentOption)

    # The updated payment terms to include in the quote pricing.
    member requested_payment_terms : ::Array((AWS::Outposts::PaymentTerm | ::String)), "RequestedPaymentTerms", converter: ::JSON::ArrayConverter(AWS::Outposts::Converters::PaymentTerm)

    # A description for the quote.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quote_identifier="
      @quote_identifier.inspect(io)
      io << ", outpost_identifier="
      @outpost_identifier.inspect(io)
      io << ", country_code="
      @country_code.inspect(io)
      io << ", requested_capacities="
      @requested_capacities.inspect(io)
      io << ", requested_constraints="
      @requested_constraints.inspect(io)
      io << ", requested_payment_options="
      @requested_payment_options.inspect(io)
      io << ", requested_payment_terms="
      @requested_payment_terms.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateQuoteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the updated quote.
    member quote : AWS::Outposts::Quote, "Quote"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quote="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSiteAddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    # **Required.**
    # The type of the address.
    member address_type : (AWS::Outposts::AddressType | ::String), "AddressType", converter: AWS::Outposts::Converters::AddressType, required: true

    # **Required.**
    # The address for the site.
    member address : AWS::Outposts::Address, "Address", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " site_id="
      @site_id.inspect(io)
      io << ", address_type="
      @address_type.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSiteAddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the address.
    member address_type : (AWS::Outposts::AddressType | ::String), "AddressType", converter: AWS::Outposts::Converters::AddressType

    # Information about an address.
    member address : AWS::Outposts::Address, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_type="
      @address_type.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSiteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    member name : ::String, "Name"

    member description : ::String, "Description"

    # Notes about a site.
    member notes : ::String, "Notes"

    define_shape_methods
  end

  class UpdateSiteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member site : AWS::Outposts::Site, "Site"

    define_shape_methods
  end

  class UpdateSiteRackPhysicalPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or the Amazon Resource Name (ARN) of the site.
    member site_id : ::String, "SiteId", ignore_serialize: true, required: true, http: {location: :label, wire: "SiteId"}

    # The power draw, in kVA, available at the hardware placement position
    # for the rack.
    member power_draw_kva : (AWS::Outposts::PowerDrawKva | ::String), "PowerDrawKva", converter: AWS::Outposts::Converters::PowerDrawKva

    # The power option that you can provide for hardware.
    #
    # - Single-phase AC feed: 200 V to 277 V, 50 Hz or 60 Hz
    # - Three-phase AC feed: 346 V to 480 V, 50 Hz or 60 Hz
    member power_phase : (AWS::Outposts::PowerPhase | ::String), "PowerPhase", converter: AWS::Outposts::Converters::PowerPhase

    # The power connector that Amazon Web Services should plan to provide
    # for connections to the hardware. Note the correlation between
    # `PowerPhase` and `PowerConnector`.
    #
    # - Single-phase AC feed **L6-30P** – (common in US); 30A; single
    #   phase
    # - **IEC309 (blue)** – P+N+E, 6hr; 32 A; single phase
    #
    # Three-phase AC feed
    #
    # - **AH530P7W (red)** – 3P+N+E, 7hr; 30A; three phase
    # - **AH532P6W (red)** – 3P+N+E, 6hr; 32A; three phase
    # - **CS8365C** – (common in US); 3P+E, 50A; three phase
    member power_connector : (AWS::Outposts::PowerConnector | ::String), "PowerConnector", converter: AWS::Outposts::Converters::PowerConnector

    # Indicates whether the power feed comes above or below the rack.
    member power_feed_drop : (AWS::Outposts::PowerFeedDrop | ::String), "PowerFeedDrop", converter: AWS::Outposts::Converters::PowerFeedDrop

    # The uplink speed the rack should support for the connection to the
    # Region.
    member uplink_gbps : (AWS::Outposts::UplinkGbps | ::String), "UplinkGbps", converter: AWS::Outposts::Converters::UplinkGbps

    # Racks come with two Outpost network devices. Depending on the
    # supported uplink speed at the site, the Outpost network devices
    # provide a variable number of uplinks. Specify the number of uplinks
    # for each Outpost network device that you intend to use to connect the
    # rack to your network. Note the correlation between `UplinkGbps` and
    # `UplinkCount`.
    #
    # - 1Gbps - Uplinks available: 1, 2, 4, 6, 8
    # - 10Gbps - Uplinks available: 1, 2, 4, 8, 12, 16
    # - 40 and 100 Gbps- Uplinks available: 1, 2, 4
    member uplink_count : (AWS::Outposts::UplinkCount | ::String), "UplinkCount", converter: AWS::Outposts::Converters::UplinkCount

    # The type of fiber that you will use to attach the Outpost to your
    # network.
    member fiber_optic_cable_type : (AWS::Outposts::FiberOpticCableType | ::String), "FiberOpticCableType", converter: AWS::Outposts::Converters::FiberOpticCableType

    # The type of optical standard that you will use to attach the Outpost
    # to your network. This field is dependent on uplink speed, fiber type,
    # and distance to the upstream device. For more information about
    # networking requirements for racks, see
    # [Network](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-requirements.html#facility-networking)
    # in the Amazon Web Services Outposts User Guide.
    #
    # - `OPTIC_10GBASE_SR`: 10GBASE-SR
    # - `OPTIC_10GBASE_IR`: 10GBASE-IR
    # - `OPTIC_10GBASE_LR`: 10GBASE-LR
    # - `OPTIC_40GBASE_SR`: 40GBASE-SR
    # - `OPTIC_40GBASE_ESR`: 40GBASE-ESR
    # - `OPTIC_40GBASE_IR4_LR4L`: 40GBASE-IR (LR4L)
    # - `OPTIC_40GBASE_LR4`: 40GBASE-LR4
    # - `OPTIC_100GBASE_SR4`: 100GBASE-SR4
    # - `OPTIC_100GBASE_CWDM4`: 100GBASE-CWDM4
    # - `OPTIC_100GBASE_LR4`: 100GBASE-LR4
    # - `OPTIC_100G_PSM4_MSA`: 100G PSM4 MSA
    # - `OPTIC_1000BASE_LX`: 1000Base-LX
    # - `OPTIC_1000BASE_SX` : 1000Base-SX
    member optical_standard : (AWS::Outposts::OpticalStandard | ::String), "OpticalStandard", converter: AWS::Outposts::Converters::OpticalStandard

    # The maximum rack weight that this site can support. `NO_LIMIT` is over
    # 2000lbs.
    member maximum_supported_weight_lbs : (AWS::Outposts::MaximumSupportedWeightLbs | ::String), "MaximumSupportedWeightLbs", converter: AWS::Outposts::Converters::MaximumSupportedWeightLbs

    define_shape_methods
  end

  class UpdateSiteRackPhysicalPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member site : AWS::Outposts::Site, "Site"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Outposts::UplinkCount, UplinkCount,
    {UplinkCount1, "UPLINK_COUNT_1", ""},
    {UplinkCount2, "UPLINK_COUNT_2", ""},
    {UplinkCount3, "UPLINK_COUNT_3", ""},
    {UplinkCount4, "UPLINK_COUNT_4", ""},
    {UplinkCount5, "UPLINK_COUNT_5", ""},
    {UplinkCount6, "UPLINK_COUNT_6", ""},
    {UplinkCount7, "UPLINK_COUNT_7", ""},
    {UplinkCount8, "UPLINK_COUNT_8", ""},
    {UplinkCount12, "UPLINK_COUNT_12", ""},
    {UplinkCount16, "UPLINK_COUNT_16", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Outposts::UplinkGbps, UplinkGbps,
    {Uplink1G, "UPLINK_1G", ""},
    {Uplink10G, "UPLINK_10G", ""},
    {Uplink40G, "UPLINK_40G", ""},
    {Uplink100G, "UPLINK_100G", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A parameter is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a VPC used for private connectivity, including its
  # subnets and an associated VPC endpoint.
  class VpcInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the VPC used for private connectivity.
    member vpc_id : ::String, "VpcId"

    # The IDs of the subnets associated with the VPC endpoint. Currently,
    # only one subnet is supported.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The ID of the interface VPC endpoint for the Amazon Web Services
    # Outposts service. When specified, the endpoint must be in the
    # `available` state and the specified subnets must be associated with
    # it.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end
end
