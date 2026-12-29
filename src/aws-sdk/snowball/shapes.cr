require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Snowball
  # The address that you want the Snow device(s) associated with a specific
  # job to be shipped to. Addresses are validated at the time of creation.
  # The address you provide must be located within the serviceable area of
  # your region. Although no individual elements of the `Address` are
  # required, if the address is invalid or unsupported, then an exception is
  # thrown.
  class Address
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID for an address.
    member address_id : ::String, "AddressId"

    # The name of a person to receive a Snow device at an address.
    member name : ::String, "Name"

    # The name of the company to receive a Snow device at an address.
    member company : ::String, "Company"

    # The first line in a street address that a Snow device is to be
    # delivered to.
    member street1 : ::String, "Street1"

    # The second line in a street address that a Snow device is to be
    # delivered to.
    member street2 : ::String, "Street2"

    # The third line in a street address that a Snow device is to be
    # delivered to.
    member street3 : ::String, "Street3"

    # The city in an address that a Snow device is to be delivered to.
    member city : ::String, "City"

    # The state or province in an address that a Snow device is to be
    # delivered to.
    member state_or_province : ::String, "StateOrProvince"

    # This field is no longer used and the value is ignored.
    member prefecture_or_district : ::String, "PrefectureOrDistrict"

    # This field is no longer used and the value is ignored.
    member landmark : ::String, "Landmark"

    # The country in an address that a Snow device is to be delivered to.
    member country : ::String, "Country"

    # The postal code in an address that a Snow device is to be delivered
    # to.
    member postal_code : ::String, "PostalCode"

    # The phone number associated with an address that a Snow device is to
    # be delivered to.
    member phone_number : ::String, "PhoneNumber"

    # If the address you are creating is a primary address, then set this
    # option to true. This field is not supported in most regions.
    member is_restricted : ::Bool, "IsRestricted", default: false

    # Differentiates between delivery address and pickup address in the
    # customer account. Provided at job creation.
    member type_ : (AWS::Snowball::AddressType | ::String), "Type", converter: AWS::Snowball::Converters::AddressType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::AddressType, AddressType,
    {CustPickup, "CUST_PICKUP", ""},
    {AwsShip, "AWS_SHIP", ""},
  )

  class CancelClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The 39-character ID for the cluster that you want to cancel, for
    # example `CID123e4567-e89b-12d3-a456-426655440000`.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class CancelClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CancelJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The 39-character job ID for the job that you want to cancel, for
    # example `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class CancelJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ClusterLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Job creation failed. Currently, clusters support five nodes. If you have
  # fewer than five nodes for your cluster and you have more nodes to create
  # for this cluster, try again and create jobs until your cluster has
  # exactly five nodes.
  class ClusterLimitExceededException < ServiceError
    cbor_error ClusterLimitExceededExceptionPayload, message: message
  end

  # Contains a cluster's state, a cluster's ID, and other important
  # information.
  class ClusterListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The 39-character ID for the cluster that you want to list, for example
    # `CID123e4567-e89b-12d3-a456-426655440000`.
    member cluster_id : ::String, "ClusterId"

    # The current state of this cluster. For information about the state of
    # a specific node, see JobListEntry$JobState.
    member cluster_state : (AWS::Snowball::ClusterState | ::String), "ClusterState", converter: AWS::Snowball::Converters::ClusterState

    # The creation date for this cluster.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Defines an optional description of the cluster, for example
    # `Environmental Data Cluster-01`.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Contains metadata about a specific cluster.
  class ClusterMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The automatically generated ID for a cluster.
    member cluster_id : ::String, "ClusterId"

    # The optional description of the cluster.
    member description : ::String, "Description"

    # The `KmsKeyARN` Amazon Resource Name (ARN) associated with this
    # cluster. This ARN was created using the
    # [CreateKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateKey.html)
    # API action in Key Management Service (KMS.
    member kms_key_arn : ::String, "KmsKeyARN"

    # The role ARN associated with this cluster. This ARN was created using
    # the
    # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)
    # API action in Identity and Access Management (IAM).
    member role_arn : ::String, "RoleARN"

    # The current status of the cluster.
    member cluster_state : (AWS::Snowball::ClusterState | ::String), "ClusterState", converter: AWS::Snowball::Converters::ClusterState

    # The type of job for this cluster. Currently, the only job type
    # supported for clusters is `LOCAL_USE`.
    member job_type : (AWS::Snowball::JobType | ::String), "JobType", converter: AWS::Snowball::Converters::JobType

    # The type of Snowball Edge device to use for this cluster.
    #
    # **Note:**
    #
    # For cluster jobs, Amazon Web Services Snow Family currently supports
    # only the `EDGE` device type.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType

    # The creation date for this cluster.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The arrays of JobResource objects that can include updated S3Resource
    # objects or LambdaResource objects.
    member resources : AWS::Snowball::JobResource, "Resources"

    # The automatically generated ID for a specific address.
    member address_id : ::String, "AddressId"

    # The shipping speed for each node in this cluster. This speed doesn't
    # dictate how soon you'll get each device, rather it represents how
    # quickly each device moves to its destination while in transit.
    # Regional shipping speeds are as follows:
    #
    # - In Australia, you have access to express shipping. Typically,
    #   devices shipped express are delivered in about a day.
    # - In the European Union (EU), you have access to express shipping.
    #   Typically, Snow devices shipped express are delivered in about a
    #   day. In addition, most countries in the EU have access to standard
    #   shipping, which typically takes less than a week, one way.
    # - In India, Snow devices are delivered in one to seven days.
    # - In the US, you have access to one-day shipping and two-day shipping.
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption

    # The Amazon Simple Notification Service (Amazon SNS) notification
    # settings for this cluster.
    member notification : AWS::Snowball::Notification, "Notification"

    # The ID of the address that you want a cluster shipped to, after it
    # will be shipped to its primary address. This field is not supported in
    # most regions.
    member forwarding_address_id : ::String, "ForwardingAddressId"

    # The tax documents required in your Amazon Web Services Region.
    member tax_documents : AWS::Snowball::TaxDocuments, "TaxDocuments"

    # Represents metadata and configuration settings for services on an
    # Amazon Web Services Snow Family device.
    member on_device_service_configuration : AWS::Snowball::OnDeviceServiceConfiguration, "OnDeviceServiceConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::ClusterState, ClusterState,
    {AwaitingQuorum, "AwaitingQuorum", ""},
    {Pending, "Pending", ""},
    {InUse, "InUse", ""},
    {Complete, "Complete", ""},
    {Cancelled, "Cancelled", ""},
  )

  # A JSON-formatted object that describes a compatible Amazon Machine Image
  # (AMI), including the ID and name for a Snow device AMI. This AMI is
  # compatible with the device's physical hardware requirements, and it
  # should be able to be run in an SBE1 instance on the device.
  class CompatibleImage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for an individual Snow device AMI.
    member ami_id : ::String, "AmiId"

    # The optional name of a compatible image.
    member name : ::String, "Name"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # You get this resource when you call `CreateReturnShippingLabel` more
    # than once when other requests are not completed. .
    member conflict_resource : ::String, "ConflictResource"

    member message : ::String, "Message"

    define_shape_methods
  end

  # You get this exception when you call `CreateReturnShippingLabel` more
  # than once when other requests are not completed.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateAddressRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The address that you want the Snow device shipped to.
    member address : AWS::Snowball::Address, "Address", required: true

    define_shape_methods
  end

  class CreateAddressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The automatically generated ID for a specific address. You'll use this
    # ID when you create a job to specify which address you want the Snow
    # device for that job shipped to.
    member address_id : ::String, "AddressId"

    define_shape_methods
  end

  class CreateClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of job for this cluster. Currently, the only job type
    # supported for clusters is `LOCAL_USE`.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member job_type : (AWS::Snowball::JobType | ::String), "JobType", converter: AWS::Snowball::Converters::JobType, required: true

    # The resources associated with the cluster job. These resources include
    # Amazon S3 buckets and optional Lambda functions written in the Python
    # language.
    member resources : AWS::Snowball::JobResource, "Resources"

    # Specifies the service or services on the Snow Family device that your
    # transferred data will be exported from or imported into. Amazon Web
    # Services Snow Family device clusters support Amazon S3 and NFS
    # (Network File System).
    member on_device_service_configuration : AWS::Snowball::OnDeviceServiceConfiguration, "OnDeviceServiceConfiguration"

    # An optional description of this specific cluster, for example
    # `Environmental Data Cluster-01`.
    member description : ::String, "Description"

    # **Required.**
    # The ID for the address that you want the cluster shipped to.
    member address_id : ::String, "AddressId", required: true

    # The `KmsKeyARN` value that you want to associate with this cluster.
    # `KmsKeyARN` values are created by using the
    # [CreateKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateKey.html)
    # API action in Key Management Service (KMS).
    member kms_key_arn : ::String, "KmsKeyARN"

    # The `RoleARN` that you want to associate with this cluster. `RoleArn`
    # values are created by using the
    # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)
    # API action in Identity and Access Management (IAM).
    member role_arn : ::String, "RoleARN"

    # **Required.**
    # The type of Snow Family devices to use for this cluster.
    #
    # **Note:**
    #
    # For cluster jobs, Amazon Web Services Snow Family currently supports
    # only the `EDGE` device type.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType, required: true

    # **Required.**
    # The shipping speed for each node in this cluster. This speed doesn't
    # dictate how soon you'll get each Snowball Edge device, rather it
    # represents how quickly each device moves to its destination while in
    # transit. Regional shipping speeds are as follows:
    #
    # - In Australia, you have access to express shipping. Typically, Snow
    #   devices shipped express are delivered in about a day.
    # - In the European Union (EU), you have access to express shipping.
    #   Typically, Snow devices shipped express are delivered in about a
    #   day. In addition, most countries in the EU have access to standard
    #   shipping, which typically takes less than a week, one way.
    # - In India, Snow devices are delivered in one to seven days.
    # - In the United States of America (US), you have access to one-day
    #   shipping and two-day shipping.
    #
    # - In Australia, you have access to express shipping. Typically,
    #   devices shipped express are delivered in about a day.
    # - In the European Union (EU), you have access to express shipping.
    #   Typically, Snow devices shipped express are delivered in about a
    #   day. In addition, most countries in the EU have access to standard
    #   shipping, which typically takes less than a week, one way.
    # - In India, Snow devices are delivered in one to seven days.
    # - In the US, you have access to one-day shipping and two-day shipping.
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption, required: true

    # The Amazon Simple Notification Service (Amazon SNS) notification
    # settings for this cluster.
    member notification : AWS::Snowball::Notification, "Notification"

    # The forwarding address ID for a cluster. This field is not supported
    # in most regions.
    member forwarding_address_id : ::String, "ForwardingAddressId"

    # The tax documents required in your Amazon Web Services Region.
    member tax_documents : AWS::Snowball::TaxDocuments, "TaxDocuments"

    # Allows you to securely operate and manage Snow devices in a cluster
    # remotely from outside of your internal network. When set to
    # `INSTALLED_AUTOSTART`, remote management will automatically be
    # available when the device arrives at your location. Otherwise, you
    # need to use the Snowball Client to manage the device.
    member remote_management : (AWS::Snowball::RemoteManagement | ::String), "RemoteManagement", converter: AWS::Snowball::Converters::RemoteManagement

    # If provided, each job will be automatically created and associated
    # with the new cluster. If not provided, will be treated as 0.
    member initial_cluster_size : ::Int32, "InitialClusterSize"

    # Force to create cluster when user attempts to overprovision or
    # underprovision a cluster. A cluster is overprovisioned or
    # underprovisioned if the initial size of the cluster is more
    # (overprovisioned) or less (underprovisioned) than what needed to meet
    # capacity requirement specified with `OnDeviceServiceConfiguration`.
    member force_create_jobs : ::Bool, "ForceCreateJobs"

    # Lists long-term pricing id that will be used to associate with jobs
    # automatically created for the new cluster.
    member long_term_pricing_ids : ::Array(::String), "LongTermPricingIds"

    # If your job is being created in one of the US regions, you have the
    # option of specifying what size Snow device you'd like for this job. In
    # all other regions, Snowballs come with 80 TB in storage capacity.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member snowball_capacity_preference : (AWS::Snowball::SnowballCapacity | ::String), "SnowballCapacityPreference", converter: AWS::Snowball::Converters::SnowballCapacity

    define_shape_methods
  end

  class CreateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The automatically generated ID for a cluster.
    member cluster_id : ::String, "ClusterId"

    # List of jobs created for this cluster. For syntax, see
    # [ListJobsResult$JobListEntries](http://amazonaws.com/snowball/latest/api-reference/API_ListJobs.html#API_ListJobs_ResponseSyntax)
    # in this guide.
    member job_list_entries : ::Array(AWS::Snowball::JobListEntry), "JobListEntries"

    define_shape_methods
  end

  class CreateJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the type of job that you're creating.
    member job_type : (AWS::Snowball::JobType | ::String), "JobType", converter: AWS::Snowball::Converters::JobType

    # Defines the Amazon S3 buckets associated with this job.
    #
    # With `IMPORT` jobs, you specify the bucket or buckets that your
    # transferred data will be imported into.
    #
    # With `EXPORT` jobs, you specify the bucket or buckets that your
    # transferred data will be exported from. Optionally, you can also
    # specify a `KeyRange` value. If you choose to export a range, you
    # define the length of the range by providing either an inclusive
    # `BeginMarker` value, an inclusive `EndMarker` value, or both. Ranges
    # are UTF-8 binary sorted.
    member resources : AWS::Snowball::JobResource, "Resources"

    # Specifies the service or services on the Snow Family device that your
    # transferred data will be exported from or imported into. Amazon Web
    # Services Snow Family supports Amazon S3 and NFS (Network File System)
    # and the Amazon Web Services Storage Gateway service Tape Gateway type.
    member on_device_service_configuration : AWS::Snowball::OnDeviceServiceConfiguration, "OnDeviceServiceConfiguration"

    # Defines an optional description of this specific job, for example
    # `Important Photos 2016-08-11`.
    member description : ::String, "Description"

    # The ID for the address that you want the Snow device shipped to.
    member address_id : ::String, "AddressId"

    # The `KmsKeyARN` that you want to associate with this job. `KmsKeyARN`s
    # are created using the
    # [CreateKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateKey.html)
    # Key Management Service (KMS) API action.
    member kms_key_arn : ::String, "KmsKeyARN"

    # The `RoleARN` that you want to associate with this job. `RoleArn`s are
    # created using the
    # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)
    # Identity and Access Management (IAM) API action.
    member role_arn : ::String, "RoleARN"

    # If your job is being created in one of the US regions, you have the
    # option of specifying what size Snow device you'd like for this job. In
    # all other regions, Snowballs come with 80 TB in storage capacity.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member snowball_capacity_preference : (AWS::Snowball::SnowballCapacity | ::String), "SnowballCapacityPreference", converter: AWS::Snowball::Converters::SnowballCapacity

    # The shipping speed for this job. This speed doesn't dictate how soon
    # you'll get the Snow device, rather it represents how quickly the Snow
    # device moves to its destination while in transit. Regional shipping
    # speeds are as follows:
    #
    # - In Australia, you have access to express shipping. Typically, Snow
    #   devices shipped express are delivered in about a day.
    # - In the European Union (EU), you have access to express shipping.
    #   Typically, Snow devices shipped express are delivered in about a
    #   day. In addition, most countries in the EU have access to standard
    #   shipping, which typically takes less than a week, one way.
    # - In India, Snow devices are delivered in one to seven days.
    # - In the US, you have access to one-day shipping and two-day shipping.
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption

    # Defines the Amazon Simple Notification Service (Amazon SNS)
    # notification settings for this job.
    member notification : AWS::Snowball::Notification, "Notification"

    # The ID of a cluster. If you're creating a job for a node in a cluster,
    # you need to provide only this `clusterId` value. The other job
    # attributes are inherited from the cluster.
    member cluster_id : ::String, "ClusterId"

    # The type of Snow Family devices to use for this job.
    #
    # **Note:**
    #
    # For cluster jobs, Amazon Web Services Snow Family currently supports
    # only the `EDGE` device type.
    #
    # The type of Amazon Web Services Snow device to use for this job.
    # Currently, the only supported device type for cluster jobs is `EDGE`.
    #
    # For more information, see [Snowball Edge Device
    # Options](https://docs.aws.amazon.com/snowball/latest/developer-guide/device-differences.html)
    # in the Snowball Edge Developer Guide.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType

    # The forwarding address ID for a job. This field is not supported in
    # most Regions.
    member forwarding_address_id : ::String, "ForwardingAddressId"

    # The tax documents required in your Amazon Web Services Region.
    member tax_documents : AWS::Snowball::TaxDocuments, "TaxDocuments"

    # Defines the device configuration for an Snowball Edge job.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member device_configuration : AWS::Snowball::DeviceConfiguration, "DeviceConfiguration"

    # Allows you to securely operate and manage Snowcone devices remotely
    # from outside of your internal network. When set to
    # `INSTALLED_AUTOSTART`, remote management will automatically be
    # available when the device arrives at your location. Otherwise, you
    # need to use the Snowball Edge client to manage the device. When set to
    # `NOT_INSTALLED`, remote management will not be available on the
    # device.
    member remote_management : (AWS::Snowball::RemoteManagement | ::String), "RemoteManagement", converter: AWS::Snowball::Converters::RemoteManagement

    # The ID of the long-term pricing type for the device.
    member long_term_pricing_id : ::String, "LongTermPricingId"

    # The highest impact level of data that will be stored or processed on
    # the device, provided at job creation.
    member impact_level : (AWS::Snowball::ImpactLevel | ::String), "ImpactLevel", converter: AWS::Snowball::Converters::ImpactLevel

    # Information identifying the person picking up the device.
    member pickup_details : AWS::Snowball::PickupDetails, "PickupDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_type="
      @job_type.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", on_device_service_configuration="
      @on_device_service_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", address_id="
      @address_id.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", snowball_capacity_preference="
      @snowball_capacity_preference.inspect(io)
      io << ", shipping_option="
      @shipping_option.inspect(io)
      io << ", notification="
      @notification.inspect(io)
      io << ", cluster_id="
      @cluster_id.inspect(io)
      io << ", snowball_type="
      @snowball_type.inspect(io)
      io << ", forwarding_address_id="
      @forwarding_address_id.inspect(io)
      io << ", tax_documents="
      @tax_documents.inspect(io)
      io << ", device_configuration="
      @device_configuration.inspect(io)
      io << ", remote_management="
      @remote_management.inspect(io)
      io << ", long_term_pricing_id="
      @long_term_pricing_id.inspect(io)
      io << ", impact_level="
      @impact_level.inspect(io)
      io << ", pickup_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The automatically generated ID for a job, for example
    # `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class CreateLongTermPricingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of long-term pricing option you want for the device, either
    # 1-year or 3-year long-term pricing.
    member long_term_pricing_type : (AWS::Snowball::LongTermPricingType | ::String), "LongTermPricingType", converter: AWS::Snowball::Converters::LongTermPricingType, required: true

    # Specifies whether the current long-term pricing type for the device
    # should be renewed.
    member is_long_term_pricing_auto_renew : ::Bool, "IsLongTermPricingAutoRenew"

    # **Required.**
    # The type of Snow Family devices to use for the long-term pricing job.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType, required: true

    define_shape_methods
  end

  class CreateLongTermPricingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the long-term pricing type for the device.
    member long_term_pricing_id : ::String, "LongTermPricingId"

    define_shape_methods
  end

  class CreateReturnShippingLabelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID for a job that you want to create the return shipping label
    # for; for example, `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    # The shipping speed for a particular job. This speed doesn't dictate
    # how soon the device is returned to Amazon Web Services. This speed
    # represents how quickly it moves to its destination while in transit.
    # Regional shipping speeds are as follows:
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption

    define_shape_methods
  end

  class CreateReturnShippingLabelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status information of the task on a Snow device that is being
    # returned to Amazon Web Services.
    member status : (AWS::Snowball::ShippingLabelStatus | ::String), "Status", converter: AWS::Snowball::Converters::ShippingLabelStatus

    define_shape_methods
  end

  # Defines the real-time status of a Snow device's data transfer while the
  # device is at Amazon Web Services. This data is only available while a
  # job has a `JobState` value of `InProgress`, for both import and export
  # jobs.
  class DataTransfer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of bytes transferred between a Snow device and Amazon S3.
    member bytes_transferred : ::Int64, "BytesTransferred", default: 0_i64

    # The number of objects transferred between a Snow device and Amazon S3.
    member objects_transferred : ::Int64, "ObjectsTransferred", default: 0_i64

    # The total bytes of data for a transfer between a Snow device and
    # Amazon S3. This value is set to 0 (zero) until all the keys that will
    # be transferred have been listed.
    member total_bytes : ::Int64, "TotalBytes", default: 0_i64

    # The total number of objects for a transfer between a Snow device and
    # Amazon S3. This value is set to 0 (zero) until all the keys that will
    # be transferred have been listed.
    member total_objects : ::Int64, "TotalObjects", default: 0_i64

    define_shape_methods
  end

  # The name and version of the service dependant on the requested service.
  class DependentService
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the dependent service.
    member service_name : (AWS::Snowball::ServiceName | ::String), "ServiceName", converter: AWS::Snowball::Converters::ServiceName

    # The version of the dependent service.
    member service_version : AWS::Snowball::ServiceVersion, "ServiceVersion"

    define_shape_methods
  end

  class DescribeAddressRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The automatically generated ID for a specific address.
    member address_id : ::String, "AddressId", required: true

    define_shape_methods
  end

  class DescribeAddressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The address that you want the Snow device(s) associated with a
    # specific job to be shipped to.
    member address : AWS::Snowball::Address, "Address"

    define_shape_methods
  end

  class DescribeAddressesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of `ADDRESS` objects to return.
    member max_results : ::Int32, "MaxResults"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of `ADDRESS` objects, you have the option of specifying a
    # value for `NextToken` as the starting point for your list of returned
    # addresses.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAddressesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Snow device shipping addresses that were created for this account.
    member addresses : ::Array(AWS::Snowball::Address), "Addresses"

    # HTTP requests are stateless. If you use the automatically generated
    # `NextToken` value in your next `DescribeAddresses` call, your list of
    # returned addresses will start from this point in the array.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The automatically generated ID for a cluster.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class DescribeClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a specific cluster, including shipping information,
    # cluster status, and other important metadata.
    member cluster_metadata : AWS::Snowball::ClusterMetadata, "ClusterMetadata"

    define_shape_methods
  end

  class DescribeJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The automatically generated ID for a job, for example
    # `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a specific job, including shipping information, job
    # status, and other important metadata.
    member job_metadata : AWS::Snowball::JobMetadata, "JobMetadata"

    # Information about a specific job part (in the case of an export job),
    # including shipping information, job status, and other important
    # metadata.
    member sub_job_metadata : ::Array(AWS::Snowball::JobMetadata), "SubJobMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_metadata="
      io << "[REDACTED]"
      io << ", sub_job_metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeReturnShippingLabelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The automatically generated ID for a job, for example
    # `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeReturnShippingLabelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status information of the task on a Snow device that is being
    # returned to Amazon Web Services.
    member status : (AWS::Snowball::ShippingLabelStatus | ::String), "Status", converter: AWS::Snowball::Converters::ShippingLabelStatus

    # The expiration date of the current return shipping label.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The pre-signed Amazon S3 URI used to download the return shipping
    # label.
    member return_shipping_label_uri : ::String, "ReturnShippingLabelURI"

    define_shape_methods
  end

  # The container for `SnowconeDeviceConfiguration`.
  class DeviceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns information about the device configuration for an Snowball
    # Edge job.
    member snowcone_device_configuration : AWS::Snowball::SnowconeDeviceConfiguration, "SnowconeDeviceConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::DeviceServiceName, DeviceServiceName,
    {NfsOnDeviceService, "NFS_ON_DEVICE_SERVICE", ""},
    {S3OnDeviceService, "S3_ON_DEVICE_SERVICE", ""},
  )

  # An object representing the metadata and configuration settings of EKS
  # Anywhere on the Snow Family device.
  class EKSOnDeviceServiceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Kubernetes version for EKS Anywhere on the Snow Family device.
    member kubernetes_version : ::String, "KubernetesVersion"

    # The optional version of EKS Anywhere on the Snow Family device.
    member eks_anywhere_version : ::String, "EKSAnywhereVersion"

    define_shape_methods
  end

  # A JSON-formatted object that contains the IDs for an Amazon Machine
  # Image (AMI), including the Amazon EC2-compatible AMI ID and the Snow
  # device AMI ID. Each AMI has these two IDs to simplify identifying the
  # AMI in both the Amazon Web Services Cloud and on the device.
  class Ec2AmiResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the AMI in Amazon EC2.
    member ami_id : ::String, "AmiId", required: true

    # The ID of the AMI on the Snow device.
    member snowball_ami_id : ::String, "SnowballAmiId"

    define_shape_methods
  end

  struct Ec2RequestFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your user lacks the necessary Amazon EC2 permissions to perform the
  # attempted action.
  class Ec2RequestFailedException < ServiceError
    cbor_error Ec2RequestFailedExceptionPayload, message: message
  end

  # The container for the EventTriggerDefinition$EventResourceARN.
  class EventTriggerDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) for any local Amazon S3 resource that
    # is an Lambda function's event trigger associated with this job.
    member event_resource_arn : ::String, "EventResourceARN"

    define_shape_methods
  end

  class GetJobManifestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID for a job that you want to get the manifest file for, for
    # example `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class GetJobManifestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 presigned URL for the manifest file associated with the
    # specified `JobId` value.
    member manifest_uri : ::String, "ManifestURI"

    define_shape_methods
  end

  class GetJobUnlockCodeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID for the job that you want to get the `UnlockCode` value for,
    # for example `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class GetJobUnlockCodeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `UnlockCode` value for the specified job. The `UnlockCode` value
    # can be accessed for up to 360 days after the job has been created.
    member unlock_code : ::String, "UnlockCode"

    define_shape_methods
  end

  class GetSnowballUsageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetSnowballUsageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The service limit for number of Snow devices this account can have at
    # once. The default service limit is 1 (one).
    member snowball_limit : ::Int32, "SnowballLimit"

    # The number of Snow devices that this account is currently using.
    member snowballs_in_use : ::Int32, "SnowballsInUse"

    define_shape_methods
  end

  class GetSoftwareUpdatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID for a job that you want to get the software update file for,
    # for example `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class GetSoftwareUpdatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 presigned URL for the update file associated with the
    # specified `JobId` value. The software update will be available for 2
    # days after this request is made. To access an update after the 2 days
    # have passed, you'll have to make another call to `GetSoftwareUpdates`.
    member updates_uri : ::String, "UpdatesURI"

    define_shape_methods
  end

  # The tax documents required in Amazon Web Services Region in India.
  class INDTaxDocuments
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Goods and Services Tax (GST) documents required in Amazon Web
    # Services Region in India.
    member gstin : ::String, "GSTIN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::ImpactLevel, ImpactLevel,
    {Il2, "IL2", ""},
    {Il4, "IL4", ""},
    {Il5, "IL5", ""},
    {Il6, "IL6", ""},
    {Il99, "IL99", ""},
  )

  struct InvalidAddressExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The address provided was invalid. Check the address with your region's
  # carrier, and try again.
  class InvalidAddressException < ServiceError
    cbor_error InvalidAddressExceptionPayload, message: message
  end

  struct InvalidInputCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Job or cluster creation failed. One or more inputs were invalid. Confirm
  # that the CreateClusterRequest$SnowballType value supports your
  # CreateJobRequest$JobType, and try again.
  class InvalidInputCombinationException < ServiceError
    cbor_error InvalidInputCombinationExceptionPayload, message: message
  end

  struct InvalidJobStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The action can't be performed because the job's current state doesn't
  # allow that action to be performed.
  class InvalidJobStateException < ServiceError
    cbor_error InvalidJobStateExceptionPayload, message: message
  end

  struct InvalidNextTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The `NextToken` string was altered unexpectedly, and the operation has
  # stopped. Run the operation without changing the `NextToken` string, and
  # try again.
  class InvalidNextTokenException < ServiceError
    cbor_error InvalidNextTokenExceptionPayload, message: message
  end

  struct InvalidResourceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The provided resource value is invalid.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource can't be found. Check the information you
  # provided in your last request, and try again.
  class InvalidResourceException < ServiceError
    cbor_error InvalidResourceExceptionPayload, message: message
  end

  # Each `JobListEntry` object contains a job's state, a job's ID, and a
  # value that indicates whether the job is a job part, in the case of an
  # export job.
  class JobListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The automatically generated ID for a job, for example
    # `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId"

    # The current state of this job.
    member job_state : (AWS::Snowball::JobState | ::String), "JobState", converter: AWS::Snowball::Converters::JobState

    # A value that indicates that this job is a main job. A main job
    # represents a successful request to create an export job. Main jobs
    # aren't associated with any Snowballs. Instead, each main job will have
    # at least one job part, and each job part is associated with a
    # Snowball. It might take some time before the job parts associated with
    # a particular main job are listed, because they are created after the
    # main job is created.
    member is_master : ::Bool, "IsMaster", default: false

    # The type of job.
    member job_type : (AWS::Snowball::JobType | ::String), "JobType", converter: AWS::Snowball::Converters::JobType

    # The type of device used with this job.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType

    # The creation date for this job.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The optional description of this specific job, for example `Important
    # Photos 2016-08-11`.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Contains job logs. Whenever a Snow device is used to import data into or
  # export data out of Amazon S3, you'll have the option of downloading a
  # PDF job report. Job logs are returned as a part of the response syntax
  # of the `DescribeJob` action in the `JobMetadata` data type. The job logs
  # can be accessed for up to 60 minutes after this request has been made.
  # To access any of the job logs after 60 minutes have passed, you'll have
  # to make another call to the `DescribeJob` action.
  #
  # For import jobs, the PDF job report becomes available at the end of the
  # import process. For export jobs, your job report typically becomes
  # available while the Snow device for your job part is being delivered to
  # you.
  #
  # The job report provides you insight into the state of your Amazon S3
  # data transfer. The report includes details about your job or job part
  # for your records.
  #
  # For deeper visibility into the status of your transferred objects, you
  # can look at the two associated logs: a success log and a failure log.
  # The logs are saved in comma-separated value (CSV) format, and the name
  # of each log includes the ID of the job or job part that the log
  # describes.
  class JobLogs
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A link to an Amazon S3 presigned URL where the job completion report
    # is located.
    member job_completion_report_uri : ::String, "JobCompletionReportURI"

    # A link to an Amazon S3 presigned URL where the job success log is
    # located.
    member job_success_log_uri : ::String, "JobSuccessLogURI"

    # A link to an Amazon S3 presigned URL where the job failure log is
    # located.
    member job_failure_log_uri : ::String, "JobFailureLogURI"

    define_shape_methods
  end

  # Contains information about a specific job including shipping
  # information, job status, and other important metadata. This information
  # is returned as a part of the response syntax of the `DescribeJob`
  # action.
  class JobMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The automatically generated ID for a job, for example
    # `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId"

    # The current status of the jobs.
    member job_state : (AWS::Snowball::JobState | ::String), "JobState", converter: AWS::Snowball::Converters::JobState

    # The type of job.
    member job_type : (AWS::Snowball::JobType | ::String), "JobType", converter: AWS::Snowball::Converters::JobType

    # The type of device used with this job.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType

    # The creation date for this job.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # An array of `S3Resource` objects. Each `S3Resource` object represents
    # an Amazon S3 bucket that your transferred data will be exported from
    # or imported into.
    member resources : AWS::Snowball::JobResource, "Resources"

    # The description of the job, provided at job creation.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) for the Key Management Service (KMS)
    # key associated with this job. This ARN was created using the
    # [CreateKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateKey.html)
    # API action in KMS.
    member kms_key_arn : ::String, "KmsKeyARN"

    # The role ARN associated with this job. This ARN was created using the
    # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)
    # API action in Identity and Access Management.
    member role_arn : ::String, "RoleARN"

    # The ID for the address that you want the Snow device shipped to.
    member address_id : ::String, "AddressId"

    # A job's shipping information, including inbound and outbound tracking
    # numbers and shipping speed options.
    member shipping_details : AWS::Snowball::ShippingDetails, "ShippingDetails"

    # The Snow device capacity preference for this job, specified at job
    # creation. In US regions, you can choose between 50 TB and 80 TB
    # Snowballs. All other regions use 80 TB capacity Snowballs.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member snowball_capacity_preference : (AWS::Snowball::SnowballCapacity | ::String), "SnowballCapacityPreference", converter: AWS::Snowball::Converters::SnowballCapacity

    # The Amazon Simple Notification Service (Amazon SNS) notification
    # settings associated with a specific job. The `Notification` object is
    # returned as a part of the response syntax of the `DescribeJob` action
    # in the `JobMetadata` data type.
    member notification : AWS::Snowball::Notification, "Notification"

    # A value that defines the real-time status of a Snow device's data
    # transfer while the device is at Amazon Web Services. This data is only
    # available while a job has a `JobState` value of `InProgress`, for both
    # import and export jobs.
    member data_transfer_progress : AWS::Snowball::DataTransfer, "DataTransferProgress"

    # Links to Amazon S3 presigned URLs for the job report and logs. For
    # import jobs, the PDF job report becomes available at the end of the
    # import process. For export jobs, your job report typically becomes
    # available while the Snow device for your job part is being delivered
    # to you.
    member job_log_info : AWS::Snowball::JobLogs, "JobLogInfo"

    # The 39-character ID for the cluster, for example
    # `CID123e4567-e89b-12d3-a456-426655440000`.
    member cluster_id : ::String, "ClusterId"

    # The ID of the address that you want a job shipped to, after it will be
    # shipped to its primary address. This field is not supported in most
    # regions.
    member forwarding_address_id : ::String, "ForwardingAddressId"

    # The metadata associated with the tax documents required in your Amazon
    # Web Services Region.
    member tax_documents : AWS::Snowball::TaxDocuments, "TaxDocuments"

    member device_configuration : AWS::Snowball::DeviceConfiguration, "DeviceConfiguration"

    # Allows you to securely operate and manage Snowcone devices remotely
    # from outside of your internal network. When set to
    # `INSTALLED_AUTOSTART`, remote management will automatically be
    # available when the device arrives at your location. Otherwise, you
    # need to use the Snowball Client to manage the device.
    member remote_management : (AWS::Snowball::RemoteManagement | ::String), "RemoteManagement", converter: AWS::Snowball::Converters::RemoteManagement

    # The ID of the long-term pricing type for the device.
    member long_term_pricing_id : ::String, "LongTermPricingId"

    # Represents metadata and configuration settings for services on an
    # Amazon Web Services Snow Family device.
    member on_device_service_configuration : AWS::Snowball::OnDeviceServiceConfiguration, "OnDeviceServiceConfiguration"

    # The highest impact level of data that will be stored or processed on
    # the device, provided at job creation.
    member impact_level : (AWS::Snowball::ImpactLevel | ::String), "ImpactLevel", converter: AWS::Snowball::Converters::ImpactLevel

    # Information identifying the person picking up the device.
    member pickup_details : AWS::Snowball::PickupDetails, "PickupDetails"

    # Unique ID associated with a device.
    member snowball_id : ::String, "SnowballId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", job_state="
      @job_state.inspect(io)
      io << ", job_type="
      @job_type.inspect(io)
      io << ", snowball_type="
      @snowball_type.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", address_id="
      @address_id.inspect(io)
      io << ", shipping_details="
      @shipping_details.inspect(io)
      io << ", snowball_capacity_preference="
      @snowball_capacity_preference.inspect(io)
      io << ", notification="
      @notification.inspect(io)
      io << ", data_transfer_progress="
      @data_transfer_progress.inspect(io)
      io << ", job_log_info="
      @job_log_info.inspect(io)
      io << ", cluster_id="
      @cluster_id.inspect(io)
      io << ", forwarding_address_id="
      @forwarding_address_id.inspect(io)
      io << ", tax_documents="
      @tax_documents.inspect(io)
      io << ", device_configuration="
      @device_configuration.inspect(io)
      io << ", remote_management="
      @remote_management.inspect(io)
      io << ", long_term_pricing_id="
      @long_term_pricing_id.inspect(io)
      io << ", on_device_service_configuration="
      @on_device_service_configuration.inspect(io)
      io << ", impact_level="
      @impact_level.inspect(io)
      io << ", pickup_details="
      io << "[REDACTED]"
      io << ", snowball_id="
      @snowball_id.inspect(io)
      io << ">"
    end
  end

  # Contains an array of Amazon Web Services resource objects. Each object
  # represents an Amazon S3 bucket, an Lambda function, or an Amazon Machine
  # Image (AMI) based on Amazon EC2 that is associated with a particular
  # job.
  class JobResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `S3Resource` objects.
    member s3_resources : ::Array(AWS::Snowball::S3Resource), "S3Resources"

    # The Python-language Lambda functions for this job.
    member lambda_resources : ::Array(AWS::Snowball::LambdaResource), "LambdaResources"

    # The Amazon Machine Images (AMIs) associated with this job.
    member ec2_ami_resources : ::Array(AWS::Snowball::Ec2AmiResource), "Ec2AmiResources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::JobState, JobState,
    {New, "New", ""},
    {PreparingAppliance, "PreparingAppliance", ""},
    {PreparingShipment, "PreparingShipment", ""},
    {InTransitToCustomer, "InTransitToCustomer", ""},
    {WithCustomer, "WithCustomer", ""},
    {InTransitToAws, "InTransitToAWS", ""},
    {WithAwsSortingFacility, "WithAWSSortingFacility", ""},
    {WithAws, "WithAWS", ""},
    {InProgress, "InProgress", ""},
    {Complete, "Complete", ""},
    {Cancelled, "Cancelled", ""},
    {Listing, "Listing", ""},
    {Pending, "Pending", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Snowball::JobType, JobType,
    {Import, "IMPORT", ""},
    {Export, "EXPORT", ""},
    {LocalUse, "LOCAL_USE", ""},
  )

  struct KMSRequestFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The provided Key Management Service key lacks the permissions to perform
  # the specified CreateJob or UpdateJob action.
  class KMSRequestFailedException < ServiceError
    cbor_error KMSRequestFailedExceptionPayload, message: message
  end

  # Contains a key range. For export jobs, a `S3Resource` object can have an
  # optional `KeyRange` value. The length of the range is defined at job
  # creation, and has either an inclusive `BeginMarker`, an inclusive
  # `EndMarker`, or both. Ranges are UTF-8 binary sorted.
  class KeyRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The key that starts an optional key range for an export job. Ranges
    # are inclusive and UTF-8 binary sorted.
    member begin_marker : ::String, "BeginMarker"

    # The key that ends an optional key range for an export job. Ranges are
    # inclusive and UTF-8 binary sorted.
    member end_marker : ::String, "EndMarker"

    define_shape_methods
  end

  # Identifies
  class LambdaResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An Amazon Resource Name (ARN) that represents an Lambda function to be
    # triggered by PUT object actions on the associated local Amazon S3
    # resource.
    member lambda_arn : ::String, "LambdaArn"

    # The array of ARNs for S3Resource objects to trigger the LambdaResource
    # objects associated with this job.
    member event_triggers : ::Array(AWS::Snowball::EventTriggerDefinition), "EventTriggers"

    define_shape_methods
  end

  class ListClusterJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The 39-character ID for the cluster that you want to list, for example
    # `CID123e4567-e89b-12d3-a456-426655440000`.
    member cluster_id : ::String, "ClusterId", required: true

    # The number of `JobListEntry` objects to return.
    member max_results : ::Int32, "MaxResults"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of `JobListEntry` objects, you have the option of specifying
    # `NextToken` as the starting point for your returned list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListClusterJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Each `JobListEntry` object contains a job's state, a job's ID, and a
    # value that indicates whether the job is a job part, in the case of
    # export jobs.
    member job_list_entries : ::Array(AWS::Snowball::JobListEntry), "JobListEntries"

    # HTTP requests are stateless. If you use the automatically generated
    # `NextToken` value in your next `ListClusterJobsResult` call, your list
    # of returned jobs will start from this point in the array.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListClustersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of `ClusterListEntry` objects to return.
    member max_results : ::Int32, "MaxResults"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of `ClusterListEntry` objects, you have the option of
    # specifying `NextToken` as the starting point for your returned list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListClustersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Each `ClusterListEntry` object contains a cluster's state, a cluster's
    # ID, and other important status information.
    member cluster_list_entries : ::Array(AWS::Snowball::ClusterListEntry), "ClusterListEntries"

    # HTTP requests are stateless. If you use the automatically generated
    # `NextToken` value in your next `ClusterListEntry` call, your list of
    # returned clusters will start from this point in the array.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCompatibleImagesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results for the list of compatible images.
    # Currently, a Snowball Edge device can store 10 AMIs.
    member max_results : ::Int32, "MaxResults"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of compatible images, you can specify a value for `NextToken`
    # as the starting point for your list of returned images.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCompatibleImagesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A JSON-formatted object that describes a compatible AMI, including the
    # ID and name for a Snow device AMI.
    member compatible_images : ::Array(AWS::Snowball::CompatibleImage), "CompatibleImages"

    # Because HTTP requests are stateless, this is the starting point for
    # your next list of returned images.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of `JobListEntry` objects to return.
    member max_results : ::Int32, "MaxResults"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of `JobListEntry` objects, you have the option of specifying
    # `NextToken` as the starting point for your returned list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Each `JobListEntry` object contains a job's state, a job's ID, and a
    # value that indicates whether the job is a job part, in the case of
    # export jobs.
    member job_list_entries : ::Array(AWS::Snowball::JobListEntry), "JobListEntries"

    # HTTP requests are stateless. If you use this automatically generated
    # `NextToken` value in your next `ListJobs` call, your returned
    # `JobListEntry` objects will start from this point in the array.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLongTermPricingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of `ListLongTermPricing` objects to return.
    member max_results : ::Int32, "MaxResults"

    # Because HTTP requests are stateless, this is the starting point for
    # your next list of `ListLongTermPricing` to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLongTermPricingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Each `LongTermPricingEntry` object contains a status, ID, and other
    # information about the `LongTermPricing` type.
    member long_term_pricing_entries : ::Array(AWS::Snowball::LongTermPricingListEntry), "LongTermPricingEntries"

    # Because HTTP requests are stateless, this is the starting point for
    # your next list of returned `ListLongTermPricing` list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPickupLocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of locations to list per page.
    member max_results : ::Int32, "MaxResults"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of `ListPickupLocationsRequest` objects, you have the option
    # of specifying `NextToken` as the starting point for your returned
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPickupLocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the address of pickup locations.
    member addresses : ::Array(AWS::Snowball::Address), "Addresses"

    # HTTP requests are stateless. To identify what object comes "next" in
    # the list of `ListPickupLocationsResult` objects, you have the option
    # of specifying `NextToken` as the starting point for your returned
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceVersionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the service for which you're requesting supported
    # versions.
    member service_name : (AWS::Snowball::ServiceName | ::String), "ServiceName", converter: AWS::Snowball::Converters::ServiceName, required: true

    # A list of names and versions of dependant services of the requested
    # service.
    member dependent_services : ::Array(AWS::Snowball::DependentService), "DependentServices"

    # The maximum number of `ListServiceVersions` objects to return.
    member max_results : ::Int32, "MaxResults"

    # Because HTTP requests are stateless, this is the starting point for
    # the next list of returned `ListServiceVersionsRequest` versions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of supported versions.
    member service_versions : ::Array(AWS::Snowball::ServiceVersion), "ServiceVersions", required: true

    # **Required.**
    # The name of the service for which the system provided supported
    # versions.
    member service_name : (AWS::Snowball::ServiceName | ::String), "ServiceName", converter: AWS::Snowball::Converters::ServiceName, required: true

    # A list of names and versions of dependant services of the service for
    # which the system provided supported versions.
    member dependent_services : ::Array(AWS::Snowball::DependentService), "DependentServices"

    # Because HTTP requests are stateless, this is the starting point of the
    # next list of returned `ListServiceVersionsResult` results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Each `LongTermPricingListEntry` object contains information about a
  # long-term pricing type.
  class LongTermPricingListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the long-term pricing type for the device.
    member long_term_pricing_id : ::String, "LongTermPricingId"

    # The end date the long-term pricing contract.
    member long_term_pricing_end_date : ::Time, "LongTermPricingEndDate", converter: AWS::JSON::EpochSecondsConverter

    # The start date of the long-term pricing contract.
    member long_term_pricing_start_date : ::Time, "LongTermPricingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of long-term pricing that was selected for the device.
    member long_term_pricing_type : (AWS::Snowball::LongTermPricingType | ::String), "LongTermPricingType", converter: AWS::Snowball::Converters::LongTermPricingType

    # The current active jobs on the device the long-term pricing type.
    member current_active_job : ::String, "CurrentActiveJob"

    # A new device that replaces a device that is ordered with long-term
    # pricing.
    member replacement_job : ::String, "ReplacementJob"

    # If set to `true`, specifies that the current long-term pricing type
    # for the device should be automatically renewed before the long-term
    # pricing contract expires.
    member is_long_term_pricing_auto_renew : ::Bool, "IsLongTermPricingAutoRenew"

    # The status of the long-term pricing type.
    member long_term_pricing_status : ::String, "LongTermPricingStatus"

    # The type of Snow Family devices associated with this long-term pricing
    # job.
    member snowball_type : (AWS::Snowball::SnowballType | ::String), "SnowballType", converter: AWS::Snowball::Converters::SnowballType

    # The IDs of the jobs that are associated with a long-term pricing type.
    member job_ids : ::Array(::String), "JobIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::LongTermPricingType, LongTermPricingType,
    {OneYear, "OneYear", ""},
    {ThreeYear, "ThreeYear", ""},
    {OneMonth, "OneMonth", ""},
  )

  # An object that represents the metadata and configuration settings for
  # the NFS (Network File System) service on an Amazon Web Services Snow
  # Family device.
  class NFSOnDeviceServiceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum NFS storage for one Snow Family device.
    member storage_limit : ::Int32, "StorageLimit", default: 0

    # The scale unit of the NFS storage on the device.
    #
    # Valid values: TB.
    member storage_unit : (AWS::Snowball::StorageUnit | ::String), "StorageUnit", converter: AWS::Snowball::Converters::StorageUnit

    define_shape_methods
  end

  # The Amazon Simple Notification Service (Amazon SNS) notification
  # settings associated with a specific job. The `Notification` object is
  # returned as a part of the response syntax of the `DescribeJob` action in
  # the `JobMetadata` data type.
  #
  # When the notification settings are defined during job creation, you can
  # choose to notify based on a specific set of job states using the
  # `JobStatesToNotify` array of strings, or you can specify that you want
  # to have Amazon SNS notifications sent out for all job states with
  # `NotifyAll` set to true.
  class Notification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The new SNS `TopicArn` that you want to associate with this job. You
    # can create Amazon Resource Names (ARNs) for topics by using the
    # [CreateTopic](https://docs.aws.amazon.com/sns/latest/api/API_CreateTopic.html)
    # Amazon SNS API action.
    #
    # You can subscribe email addresses to an Amazon SNS topic through the
    # Amazon Web Services Management Console, or by using the
    # [Subscribe](https://docs.aws.amazon.com/sns/latest/api/API_Subscribe.html)
    # Amazon Simple Notification Service (Amazon SNS) API action.
    member sns_topic_arn : ::String, "SnsTopicARN"

    # The list of job states that will trigger a notification for this job.
    member job_states_to_notify : ::Array((AWS::Snowball::JobState | ::String)), "JobStatesToNotify", converter: ::JSON::ArrayConverter(AWS::Snowball::Converters::JobState)

    # Any change in job state will trigger a notification for this job.
    member notify_all : ::Bool, "NotifyAll", default: false

    # Used to send SNS notifications for the person picking up the device
    # (identified during job creation).
    member device_pickup_sns_topic_arn : ::String, "DevicePickupSnsTopicARN"

    define_shape_methods
  end

  # An object that represents the metadata and configuration settings for
  # services on an Amazon Web Services Snow Family device.
  class OnDeviceServiceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents the NFS (Network File System) service on a Snow Family
    # device.
    member nfs_on_device_service : AWS::Snowball::NFSOnDeviceServiceConfiguration, "NFSOnDeviceService"

    # Represents the Storage Gateway service Tape Gateway type on a Snow
    # Family device.
    member tgw_on_device_service : AWS::Snowball::TGWOnDeviceServiceConfiguration, "TGWOnDeviceService"

    # The configuration of EKS Anywhere on the Snow Family device.
    member eks_on_device_service : AWS::Snowball::EKSOnDeviceServiceConfiguration, "EKSOnDeviceService"

    # Configuration for Amazon S3 compatible storage on Snow family devices.
    member s3_on_device_service : AWS::Snowball::S3OnDeviceServiceConfiguration, "S3OnDeviceService"

    define_shape_methods
  end

  # Information identifying the person picking up the device.
  class PickupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the person picking up the device.
    member name : ::String, "Name"

    # The phone number of the person picking up the device.
    member phone_number : ::String, "PhoneNumber"

    # The email address of the person picking up the device.
    member email : ::String, "Email"

    # The number on the credential identifying the person picking up the
    # device.
    member identification_number : ::String, "IdentificationNumber"

    # Expiration date of the credential identifying the person picking up
    # the device.
    member identification_expiration_date : ::Time, "IdentificationExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Organization that issued the credential identifying the person picking
    # up the device.
    member identification_issuing_org : ::String, "IdentificationIssuingOrg"

    # The unique ID for a device that will be picked up.
    member device_pickup_id : ::String, "DevicePickupId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ", identification_number="
      @identification_number.inspect(io)
      io << ", identification_expiration_date="
      @identification_expiration_date.inspect(io)
      io << ", identification_issuing_org="
      @identification_issuing_org.inspect(io)
      io << ", device_pickup_id="
      @device_pickup_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::RemoteManagement, RemoteManagement,
    {InstalledOnly, "INSTALLED_ONLY", ""},
    {InstalledAutostart, "INSTALLED_AUTOSTART", ""},
    {NotInstalled, "NOT_INSTALLED", ""},
  )

  struct ReturnShippingLabelAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You get this exception if you call `CreateReturnShippingLabel` and a
  # valid return shipping label already exists. In this case, use
  # `DescribeReturnShippingLabel` to get the URL.
  class ReturnShippingLabelAlreadyExistsException < ServiceError
    cbor_error ReturnShippingLabelAlreadyExistsExceptionPayload, message: message
  end

  # Amazon S3 compatible storage on Snow family devices configuration items.
  class S3OnDeviceServiceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the specified storage limit value matches storage limit of one of
    # the defined configurations, that configuration will be used. If the
    # specified storage limit value does not match any defined
    # configuration, the request will fail. If more than one configuration
    # has the same storage limit as specified, the other input need to be
    # provided.
    member storage_limit : ::Float64, "StorageLimit", converter: AWS::JSON::Float64Converter

    # Storage unit. Currently the only supported unit is TB.
    member storage_unit : (AWS::Snowball::StorageUnit | ::String), "StorageUnit", converter: AWS::Snowball::Converters::StorageUnit

    # Applicable when creating a cluster. Specifies how many nodes are
    # needed for Amazon S3 compatible storage on Snow family devices. If
    # specified, the other input can be omitted.
    member service_size : ::Int32, "ServiceSize"

    # >Fault tolerance level of the cluster. This indicates the number of
    # nodes that can go down without degrading the performance of the
    # cluster. This additional input helps when the specified `StorageLimit`
    # matches more than one Amazon S3 compatible storage on Snow family
    # devices service configuration.
    member fault_tolerance : ::Int32, "FaultTolerance"

    define_shape_methods
  end

  # Each `S3Resource` object represents an Amazon S3 bucket that your
  # transferred data will be exported from or imported into. For export
  # jobs, this object can have an optional `KeyRange` value. The length of
  # the range is defined at job creation, and has either an inclusive
  # `BeginMarker`, an inclusive `EndMarker`, or both. Ranges are UTF-8
  # binary sorted.
  class S3Resource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of an Amazon S3 bucket.
    member bucket_arn : ::String, "BucketArn"

    # For export jobs, you can provide an optional `KeyRange` within a
    # specific Amazon S3 bucket. The length of the range is defined at job
    # creation, and has either an inclusive `BeginMarker`, an inclusive
    # `EndMarker`, or both. Ranges are UTF-8 binary sorted.
    member key_range : AWS::Snowball::KeyRange, "KeyRange"

    # Specifies the service or services on the Snow Family device that your
    # transferred data will be exported from or imported into. Amazon Web
    # Services Snow Family supports Amazon S3 and NFS (Network File System).
    member target_on_device_services : ::Array(AWS::Snowball::TargetOnDeviceService), "TargetOnDeviceServices"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::ServiceName, ServiceName,
    {Kubernetes, "KUBERNETES", ""},
    {EksAnywhere, "EKS_ANYWHERE", ""},
  )

  # The version of the requested service.
  class ServiceVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The version number of the requested service.
    member version : ::String, "Version"

    define_shape_methods
  end

  # The `Status` and `TrackingNumber` information for an inbound or outbound
  # shipment.
  class Shipment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Status information for a shipment.
    member status : ::String, "Status"

    # The tracking number for this job. Using this tracking number with your
    # region's carrier's website, you can track a Snow device as the carrier
    # transports it.
    #
    # For India, the carrier is Amazon Logistics. For all other regions, UPS
    # is the carrier.
    member tracking_number : ::String, "TrackingNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::ShipmentState, ShipmentState,
    {Received, "RECEIVED", ""},
    {Returned, "RETURNED", ""},
  )

  # A job's shipping information, including inbound and outbound tracking
  # numbers and shipping speed options.
  class ShippingDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The shipping speed for a particular job. This speed doesn't dictate
    # how soon you'll get the Snow device from the job's creation date. This
    # speed represents how quickly it moves to its destination while in
    # transit. Regional shipping speeds are as follows:
    #
    # - In Australia, you have access to express shipping. Typically, Snow
    #   devices shipped express are delivered in about a day.
    # - In the European Union (EU), you have access to express shipping.
    #   Typically, Snow devices shipped express are delivered in about a
    #   day. In addition, most countries in the EU have access to standard
    #   shipping, which typically takes less than a week, one way.
    # - In India, Snow devices are delivered in one to seven days.
    # - In the United States of America (US), you have access to one-day
    #   shipping and two-day shipping.
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption

    # The `Status` and `TrackingNumber` values for a Snow device being
    # returned to Amazon Web Services for a particular job.
    member inbound_shipment : AWS::Snowball::Shipment, "InboundShipment"

    # The `Status` and `TrackingNumber` values for a Snow device being
    # delivered to the address that you specified for a particular job.
    member outbound_shipment : AWS::Snowball::Shipment, "OutboundShipment"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::ShippingLabelStatus, ShippingLabelStatus,
    {InProgress, "InProgress", ""},
    {TimedOut, "TimedOut", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Snowball::ShippingOption, ShippingOption,
    {SecondDay, "SECOND_DAY", ""},
    {NextDay, "NEXT_DAY", ""},
    {Express, "EXPRESS", ""},
    {Standard, "STANDARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Snowball::SnowballCapacity, SnowballCapacity,
    {T50, "T50", ""},
    {T80, "T80", ""},
    {T100, "T100", ""},
    {T42, "T42", ""},
    {T98, "T98", ""},
    {T8, "T8", ""},
    {T14, "T14", ""},
    {T32, "T32", ""},
    {NoPreference, "NoPreference", ""},
    {T240, "T240", ""},
    {T13, "T13", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Snowball::SnowballType, SnowballType,
    {Standard, "STANDARD", ""},
    {Edge, "EDGE", ""},
    {EdgeC, "EDGE_C", ""},
    {EdgeCg, "EDGE_CG", ""},
    {EdgeS, "EDGE_S", ""},
    {Snc1Hdd, "SNC1_HDD", ""},
    {Snc1Ssd, "SNC1_SSD", ""},
    {V35C, "V3_5C", ""},
    {V35S, "V3_5S", ""},
    {Rack5UC, "RACK_5U_C", ""},
  )

  # Specifies the device configuration for an Snowball Edge job.
  class SnowconeDeviceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Configures the wireless connection for the Snowball Edge device.
    member wireless_connection : AWS::Snowball::WirelessConnection, "WirelessConnection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::StorageUnit, StorageUnit,
    {Tb, "TB", ""},
  )

  # An object that represents the metadata and configuration settings for
  # the Storage Gateway service Tape Gateway type on an Amazon Web Services
  # Snow Family device.
  class TGWOnDeviceServiceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of virtual tapes to store on one Snow Family
    # device. Due to physical resource limitations, this value must be set
    # to 80 for Snowball Edge.
    member storage_limit : ::Int32, "StorageLimit", default: 0

    # The scale unit of the virtual tapes on the device.
    member storage_unit : (AWS::Snowball::StorageUnit | ::String), "StorageUnit", converter: AWS::Snowball::Converters::StorageUnit

    define_shape_methods
  end

  # An object that represents the service or services on the Snow Family
  # device that your transferred data will be exported from or imported
  # into. Amazon Web Services Snow Family supports Amazon S3 and NFS
  # (Network File System).
  class TargetOnDeviceService
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the name of the service on the Snow Family device that your
    # transferred data will be exported from or imported into.
    member service_name : (AWS::Snowball::DeviceServiceName | ::String), "ServiceName", converter: AWS::Snowball::Converters::DeviceServiceName

    # Specifies whether the data is being imported or exported. You can
    # import or export the data, or use it locally on the device.
    member transfer_option : (AWS::Snowball::TransferOption | ::String), "TransferOption", converter: AWS::Snowball::Converters::TransferOption

    define_shape_methods
  end

  # The tax documents required in your Amazon Web Services Region.
  class TaxDocuments
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member ind : AWS::Snowball::INDTaxDocuments, "IND"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Snowball::TransferOption, TransferOption,
    {Import, "IMPORT", ""},
    {Export, "EXPORT", ""},
    {LocalUse, "LOCAL_USE", ""},
  )

  struct UnsupportedAddressExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The address is either outside the serviceable area for your region, or
  # an error occurred. Check the address with your region's carrier and try
  # again. If the issue persists, contact Amazon Web Services Support.
  class UnsupportedAddressException < ServiceError
    cbor_error UnsupportedAddressExceptionPayload, message: message
  end

  class UpdateClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cluster ID of the cluster that you want to update, for example
    # `CID123e4567-e89b-12d3-a456-426655440000`.
    member cluster_id : ::String, "ClusterId", required: true

    # The new role Amazon Resource Name (ARN) that you want to associate
    # with this cluster. To create a role ARN, use the
    # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)
    # API action in Identity and Access Management (IAM).
    member role_arn : ::String, "RoleARN"

    # The updated description of this cluster.
    member description : ::String, "Description"

    # The updated arrays of JobResource objects that can include updated
    # S3Resource objects or LambdaResource objects.
    member resources : AWS::Snowball::JobResource, "Resources"

    # Specifies the service or services on the Snow Family device that your
    # transferred data will be exported from or imported into. Amazon Web
    # Services Snow Family device clusters support Amazon S3 and NFS
    # (Network File System).
    member on_device_service_configuration : AWS::Snowball::OnDeviceServiceConfiguration, "OnDeviceServiceConfiguration"

    # The ID of the updated Address object.
    member address_id : ::String, "AddressId"

    # The updated shipping option value of this cluster's ShippingDetails
    # object.
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption

    # The new or updated Notification object.
    member notification : AWS::Snowball::Notification, "Notification"

    # The updated ID for the forwarding address for a cluster. This field is
    # not supported in most regions.
    member forwarding_address_id : ::String, "ForwardingAddressId"

    define_shape_methods
  end

  class UpdateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The job ID of the job that you want to update, for example
    # `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    # The new role Amazon Resource Name (ARN) that you want to associate
    # with this job. To create a role ARN, use the
    # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)Identity
    # and Access Management (IAM) API action.
    member role_arn : ::String, "RoleARN"

    # The new or updated Notification object.
    member notification : AWS::Snowball::Notification, "Notification"

    # The updated `JobResource` object, or the updated JobResource object.
    member resources : AWS::Snowball::JobResource, "Resources"

    # Specifies the service or services on the Snow Family device that your
    # transferred data will be exported from or imported into. Amazon Web
    # Services Snow Family supports Amazon S3 and NFS (Network File System)
    # and the Amazon Web Services Storage Gateway service Tape Gateway type.
    member on_device_service_configuration : AWS::Snowball::OnDeviceServiceConfiguration, "OnDeviceServiceConfiguration"

    # The ID of the updated Address object.
    member address_id : ::String, "AddressId"

    # The updated shipping option value of this job's ShippingDetails
    # object.
    member shipping_option : (AWS::Snowball::ShippingOption | ::String), "ShippingOption", converter: AWS::Snowball::Converters::ShippingOption

    # The updated description of this job's JobMetadata object.
    member description : ::String, "Description"

    # The updated `SnowballCapacityPreference` of this job's JobMetadata
    # object. The 50 TB Snowballs are only available in the US regions.
    #
    # For more information, see
    # "https://docs.aws.amazon.com/snowball/latest/snowcone-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide* or
    # "https://docs.aws.amazon.com/snowball/latest/developer-guide/snow-device-types.html"
    # (Snow Family Devices and Capacity) in the *Snowcone User Guide*.
    member snowball_capacity_preference : (AWS::Snowball::SnowballCapacity | ::String), "SnowballCapacityPreference", converter: AWS::Snowball::Converters::SnowballCapacity

    # The updated ID for the forwarding address for a job. This field is not
    # supported in most regions.
    member forwarding_address_id : ::String, "ForwardingAddressId"

    member pickup_details : AWS::Snowball::PickupDetails, "PickupDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", notification="
      @notification.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", on_device_service_configuration="
      @on_device_service_configuration.inspect(io)
      io << ", address_id="
      @address_id.inspect(io)
      io << ", shipping_option="
      @shipping_option.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", snowball_capacity_preference="
      @snowball_capacity_preference.inspect(io)
      io << ", forwarding_address_id="
      @forwarding_address_id.inspect(io)
      io << ", pickup_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateJobShipmentStateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The job ID of the job whose shipment date you want to update, for
    # example `JID123e4567-e89b-12d3-a456-426655440000`.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The state of a device when it is being shipped.
    #
    # Set to `RECEIVED` when the device arrives at your location.
    #
    # Set to `RETURNED` when you have returned the device to Amazon Web
    # Services.
    member shipment_state : (AWS::Snowball::ShipmentState | ::String), "ShipmentState", converter: AWS::Snowball::Converters::ShipmentState, required: true

    define_shape_methods
  end

  class UpdateJobShipmentStateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLongTermPricingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the long-term pricing type for the device.
    member long_term_pricing_id : ::String, "LongTermPricingId", required: true

    # Specifies that a device that is ordered with long-term pricing should
    # be replaced with a new device.
    member replacement_job : ::String, "ReplacementJob"

    # If set to `true`, specifies that the current long-term pricing type
    # for the device should be automatically renewed before the long-term
    # pricing contract expires.
    member is_long_term_pricing_auto_renew : ::Bool, "IsLongTermPricingAutoRenew"

    define_shape_methods
  end

  class UpdateLongTermPricingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Configures the wireless connection on an Snowball Edge device.
  class WirelessConnection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables the Wi-Fi adapter on an Snowball Edge device.
    member is_wifi_enabled : ::Bool, "IsWifiEnabled", default: false

    define_shape_methods
  end
end
