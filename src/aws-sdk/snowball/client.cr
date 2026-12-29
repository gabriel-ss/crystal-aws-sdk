require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Snowball
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSIESnowballJobManagementService", "snowball", config, sdk_id: "Snowball")
    end

    # Cancels a cluster job. You can only cancel a cluster job while it's in
    # the `AwaitingQuorum` status. You'll have at least an hour after
    # creating a cluster job to cancel it.
    cbor_operation cancel_cluster, "CancelCluster", ::AWS::Snowball::CancelClusterRequest, ::AWS::Snowball::CancelClusterResponse,
      errors: [InvalidJobStateException, InvalidResourceException, KMSRequestFailedException]

    # Cancels the specified job. You can only cancel a job before its
    # `JobState` value changes to `PreparingAppliance`. Requesting the
    # `ListJobs` or `DescribeJob` action returns a job's `JobState` as part
    # of the response element data returned.
    cbor_operation cancel_job, "CancelJob", ::AWS::Snowball::CancelJobRequest, ::AWS::Snowball::CancelJobResponse,
      errors: [InvalidJobStateException, InvalidResourceException, KMSRequestFailedException]

    # Creates an address for a Snow device to be shipped to. In most
    # regions, addresses are validated at the time of creation. The address
    # you provide must be located within the serviceable area of your
    # region. If the address is invalid or unsupported, then an exception is
    # thrown. If providing an address as a JSON file through the
    # `cli-input-json` option, include the full file path. For example,
    # `--cli-input-json file://create-address.json`.
    cbor_operation create_address, "CreateAddress", ::AWS::Snowball::CreateAddressRequest, ::AWS::Snowball::CreateAddressResponse,
      errors: [InvalidAddressException, UnsupportedAddressException]

    # Creates an empty cluster. Each cluster supports five nodes. You use
    # the CreateJob action separately to create the jobs for each of these
    # nodes. The cluster does not ship until these five node jobs have been
    # created.
    cbor_operation create_cluster, "CreateCluster", ::AWS::Snowball::CreateClusterRequest, ::AWS::Snowball::CreateClusterResponse,
      errors: [Ec2RequestFailedException, InvalidInputCombinationException, InvalidResourceException, KMSRequestFailedException]

    # Creates a job to import or export data between Amazon S3 and your
    # on-premises data center. Your Amazon Web Services account must have
    # the right trust policies and permissions in place to create a job for
    # a Snow device. If you're creating a job for a node in a cluster, you
    # only need to provide the `clusterId` value; the other job attributes
    # are inherited from the cluster.
    #
    # **Note:**
    #
    # Only the Snowball; Edge device type is supported when ordering
    # clustered jobs.
    #
    # The device capacity is optional.
    #
    # Availability of device types differ by Amazon Web Services Region. For
    # more information about Region availability, see [Amazon Web Services
    # Regional
    # Services](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/?p=ngi&loc=4).
    #
    # **Snow Family devices and their capacities.**
    #
    # - Device type: **SNC1_SSD** Capacity: T14
    # - Description: Snowcone
    #
    # Device type: **SNC1_HDD**
    #
    # - Capacity: T8
    # - Description: Snowcone
    #
    # Device type: **EDGE_S**
    #
    # - Capacity: T98
    # - Description: Snowball Edge Storage Optimized for data transfer only
    #
    # Device type: **EDGE_CG**
    #
    # - Capacity: T42
    # - Description: Snowball Edge Compute Optimized with GPU
    #
    # Device type: **EDGE_C**
    #
    # - Capacity: T42
    # - Description: Snowball Edge Compute Optimized without GPU
    #
    # Device type: **EDGE**
    #
    # - Capacity: T100
    # - Description: Snowball Edge Storage Optimized with EC2 Compute
    #
    # **Note:**
    #
    # This device is replaced with T98.
    #
    # Device type: **STANDARD**
    #
    # - Capacity: T50
    # - Description: Original Snowball device This device is only available
    #   in the Ningxia, Beijing, and Singapore Amazon Web Services Region
    #
    # Device type: **STANDARD**
    #
    # - Capacity: T80
    # - Description: Original Snowball device This device is only available
    #   in the Ningxia, Beijing, and Singapore Amazon Web Services Region.
    #
    # Snow Family device type: **RACK_5U_C**
    #
    # - Capacity: T13
    # - Description: Snowblade.
    #
    # Device type: **V3_5S**
    #
    # - Capacity: T240
    # - Description: Snowball Edge Storage Optimized 210TB
    cbor_operation create_job, "CreateJob", ::AWS::Snowball::CreateJobRequest, ::AWS::Snowball::CreateJobResponse,
      errors: [ClusterLimitExceededException, Ec2RequestFailedException, InvalidInputCombinationException, InvalidResourceException, KMSRequestFailedException]

    # Creates a job with the long-term usage option for a device. The
    # long-term usage is a 1-year or 3-year long-term pricing type for the
    # device. You are billed upfront, and Amazon Web Services provides
    # discounts for long-term pricing.
    cbor_operation create_long_term_pricing, "CreateLongTermPricing", ::AWS::Snowball::CreateLongTermPricingRequest, ::AWS::Snowball::CreateLongTermPricingResponse,
      errors: [InvalidResourceException]

    # Creates a shipping label that will be used to return the Snow device
    # to Amazon Web Services.
    cbor_operation create_return_shipping_label, "CreateReturnShippingLabel", ::AWS::Snowball::CreateReturnShippingLabelRequest, ::AWS::Snowball::CreateReturnShippingLabelResponse,
      errors: [ConflictException, InvalidInputCombinationException, InvalidJobStateException, InvalidResourceException, ReturnShippingLabelAlreadyExistsException]

    # Takes an `AddressId` and returns specific details about that address
    # in the form of an `Address` object.
    cbor_operation describe_address, "DescribeAddress", ::AWS::Snowball::DescribeAddressRequest, ::AWS::Snowball::DescribeAddressResponse,
      errors: [InvalidResourceException]

    # Returns a specified number of `ADDRESS` objects. Calling this API in
    # one of the US regions will return addresses from the list of all
    # addresses associated with this account in all US regions.
    cbor_operation describe_addresses, "DescribeAddresses", ::AWS::Snowball::DescribeAddressesRequest, ::AWS::Snowball::DescribeAddressesResponse,
      errors: [InvalidNextTokenException, InvalidResourceException]

    # Returns information about a specific cluster including shipping
    # information, cluster status, and other important metadata.
    cbor_operation describe_cluster, "DescribeCluster", ::AWS::Snowball::DescribeClusterRequest, ::AWS::Snowball::DescribeClusterResponse,
      errors: [InvalidResourceException]

    # Returns information about a specific job including shipping
    # information, job status, and other important metadata.
    cbor_operation describe_job, "DescribeJob", ::AWS::Snowball::DescribeJobRequest, ::AWS::Snowball::DescribeJobResponse,
      errors: [InvalidResourceException],
      traits: {response_contains_sensitive: true}

    # Information on the shipping label of a Snow device that is being
    # returned to Amazon Web Services.
    cbor_operation describe_return_shipping_label, "DescribeReturnShippingLabel", ::AWS::Snowball::DescribeReturnShippingLabelRequest, ::AWS::Snowball::DescribeReturnShippingLabelResponse,
      errors: [ConflictException, InvalidJobStateException, InvalidResourceException]

    # Returns a link to an Amazon S3 presigned URL for the manifest file
    # associated with the specified `JobId` value. You can access the
    # manifest file for up to 60 minutes after this request has been made.
    # To access the manifest file after 60 minutes have passed, you'll have
    # to make another call to the `GetJobManifest` action.
    #
    # The manifest is an encrypted file that you can download after your job
    # enters the `WithCustomer` status. This is the only valid status for
    # calling this API as the manifest and `UnlockCode` code value are used
    # for securing your device and should only be used when you have the
    # device. The manifest is decrypted by using the `UnlockCode` code
    # value, when you pass both values to the Snow device through the
    # Snowball client when the client is started for the first time.
    #
    # As a best practice, we recommend that you don't save a copy of an
    # `UnlockCode` value in the same location as the manifest file for that
    # job. Saving these separately helps prevent unauthorized parties from
    # gaining access to the Snow device associated with that job.
    #
    # The credentials of a given job, including its manifest file and unlock
    # code, expire 360 days after the job is created.
    cbor_operation get_job_manifest, "GetJobManifest", ::AWS::Snowball::GetJobManifestRequest, ::AWS::Snowball::GetJobManifestResponse,
      errors: [InvalidJobStateException, InvalidResourceException]

    # Returns the `UnlockCode` code value for the specified job. A
    # particular `UnlockCode` value can be accessed for up to 360 days after
    # the associated job has been created.
    #
    # The `UnlockCode` value is a 29-character code with 25 alphanumeric
    # characters and 4 hyphens. This code is used to decrypt the manifest
    # file when it is passed along with the manifest to the Snow device
    # through the Snowball client when the client is started for the first
    # time. The only valid status for calling this API is `WithCustomer` as
    # the manifest and `Unlock` code values are used for securing your
    # device and should only be used when you have the device.
    #
    # As a best practice, we recommend that you don't save a copy of the
    # `UnlockCode` in the same location as the manifest file for that job.
    # Saving these separately helps prevent unauthorized parties from
    # gaining access to the Snow device associated with that job.
    cbor_operation get_job_unlock_code, "GetJobUnlockCode", ::AWS::Snowball::GetJobUnlockCodeRequest, ::AWS::Snowball::GetJobUnlockCodeResponse,
      errors: [InvalidJobStateException, InvalidResourceException]

    # Returns information about the Snow Family service limit for your
    # account, and also the number of Snow devices your account has in use.
    #
    # The default service limit for the number of Snow devices that you can
    # have at one time is 1. If you want to increase your service limit,
    # contact Amazon Web Services Support.
    cbor_operation get_snowball_usage, "GetSnowballUsage", ::AWS::Snowball::GetSnowballUsageRequest, ::AWS::Snowball::GetSnowballUsageResponse

    # Returns an Amazon S3 presigned URL for an update file associated with
    # a specified `JobId`.
    cbor_operation get_software_updates, "GetSoftwareUpdates", ::AWS::Snowball::GetSoftwareUpdatesRequest, ::AWS::Snowball::GetSoftwareUpdatesResponse,
      errors: [InvalidJobStateException, InvalidResourceException]

    # Returns an array of `JobListEntry` objects of the specified length.
    # Each `JobListEntry` object is for a job in the specified cluster and
    # contains a job's state, a job's ID, and other information.
    cbor_operation list_cluster_jobs, "ListClusterJobs", ::AWS::Snowball::ListClusterJobsRequest, ::AWS::Snowball::ListClusterJobsResponse,
      errors: [InvalidNextTokenException, InvalidResourceException]

    # Returns an array of `ClusterListEntry` objects of the specified
    # length. Each `ClusterListEntry` object contains a cluster's state, a
    # cluster's ID, and other important status information.
    cbor_operation list_clusters, "ListClusters", ::AWS::Snowball::ListClustersRequest, ::AWS::Snowball::ListClustersResponse,
      errors: [InvalidNextTokenException]

    # This action returns a list of the different Amazon EC2-compatible
    # Amazon Machine Images (AMIs) that are owned by your Amazon Web
    # Services accountthat would be supported for use on a Snow device.
    # Currently, supported AMIs are based on the Amazon Linux-2, Ubuntu
    # 20.04 LTS - Focal, or Ubuntu 22.04 LTS - Jammy images, available on
    # the Amazon Web Services Marketplace. Ubuntu 16.04 LTS - Xenial (HVM)
    # images are no longer supported in the Market, but still supported for
    # use on devices through Amazon EC2 VM Import/Export and running locally
    # in AMIs.
    cbor_operation list_compatible_images, "ListCompatibleImages", ::AWS::Snowball::ListCompatibleImagesRequest, ::AWS::Snowball::ListCompatibleImagesResponse,
      errors: [Ec2RequestFailedException, InvalidNextTokenException]

    # Returns an array of `JobListEntry` objects of the specified length.
    # Each `JobListEntry` object contains a job's state, a job's ID, and a
    # value that indicates whether the job is a job part, in the case of
    # export jobs. Calling this API action in one of the US regions will
    # return jobs from the list of all jobs associated with this account in
    # all US regions.
    cbor_operation list_jobs, "ListJobs", ::AWS::Snowball::ListJobsRequest, ::AWS::Snowball::ListJobsResponse,
      errors: [InvalidNextTokenException]

    # Lists all long-term pricing types.
    cbor_operation list_long_term_pricing, "ListLongTermPricing", ::AWS::Snowball::ListLongTermPricingRequest, ::AWS::Snowball::ListLongTermPricingResponse,
      errors: [InvalidNextTokenException, InvalidResourceException]

    # A list of locations from which the customer can choose to pickup a
    # device.
    cbor_operation list_pickup_locations, "ListPickupLocations", ::AWS::Snowball::ListPickupLocationsRequest, ::AWS::Snowball::ListPickupLocationsResponse,
      errors: [InvalidResourceException]

    # Lists all supported versions for Snow on-device services. Returns an
    # array of `ServiceVersion` object containing the supported versions for
    # a particular service.
    cbor_operation list_service_versions, "ListServiceVersions", ::AWS::Snowball::ListServiceVersionsRequest, ::AWS::Snowball::ListServiceVersionsResponse,
      errors: [InvalidNextTokenException, InvalidResourceException]

    # While a cluster's `ClusterState` value is in the `AwaitingQuorum`
    # state, you can update some of the information associated with a
    # cluster. Once the cluster changes to a different job state, usually 60
    # minutes after the cluster being created, this action is no longer
    # available.
    cbor_operation update_cluster, "UpdateCluster", ::AWS::Snowball::UpdateClusterRequest, ::AWS::Snowball::UpdateClusterResponse,
      errors: [Ec2RequestFailedException, InvalidInputCombinationException, InvalidJobStateException, InvalidResourceException, KMSRequestFailedException]

    # While a job's `JobState` value is `New`, you can update some of the
    # information associated with a job. Once the job changes to a different
    # job state, usually within 60 minutes of the job being created, this
    # action is no longer available.
    cbor_operation update_job, "UpdateJob", ::AWS::Snowball::UpdateJobRequest, ::AWS::Snowball::UpdateJobResponse,
      errors: [ClusterLimitExceededException, Ec2RequestFailedException, InvalidInputCombinationException, InvalidJobStateException, InvalidResourceException, KMSRequestFailedException]

    # Updates the state when a shipment state changes to a different state.
    cbor_operation update_job_shipment_state, "UpdateJobShipmentState", ::AWS::Snowball::UpdateJobShipmentStateRequest, ::AWS::Snowball::UpdateJobShipmentStateResponse,
      errors: [InvalidJobStateException, InvalidResourceException]

    # Updates the long-term pricing type.
    cbor_operation update_long_term_pricing, "UpdateLongTermPricing", ::AWS::Snowball::UpdateLongTermPricingRequest, ::AWS::Snowball::UpdateLongTermPricingResponse,
      errors: [InvalidResourceException]

    def describe_addresses_pages(input : DescribeAddressesRequest) : ::Iterator(DescribeAddressesResponse)
      Paginators::DescribeAddresses.new(self, input)
    end

    define_kwargs_overload(:describe_addresses_pages, DescribeAddressesRequest, ::Iterator(DescribeAddressesResponse))

    def describe_addresses_each_item(input : DescribeAddressesRequest) : ::Iterator(Address)
      describe_addresses_pages(input).flat_map do |page|
        page.addresses || ::Array(Address?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_addresses_each_item, DescribeAddressesRequest, ::Iterator(Address))

    def list_cluster_jobs_pages(input : ListClusterJobsRequest) : ::Iterator(ListClusterJobsResponse)
      Paginators::ListClusterJobs.new(self, input)
    end

    define_kwargs_overload(:list_cluster_jobs_pages, ListClusterJobsRequest, ::Iterator(ListClusterJobsResponse))

    def list_cluster_jobs_each_item(input : ListClusterJobsRequest) : ::Iterator(JobListEntry)
      list_cluster_jobs_pages(input).flat_map do |page|
        page.job_list_entries || ::Array(JobListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_jobs_each_item, ListClusterJobsRequest, ::Iterator(JobListEntry))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(ClusterListEntry)
      list_clusters_pages(input).flat_map do |page|
        page.cluster_list_entries || ::Array(ClusterListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(ClusterListEntry))

    def list_compatible_images_pages(input : ListCompatibleImagesRequest) : ::Iterator(ListCompatibleImagesResponse)
      Paginators::ListCompatibleImages.new(self, input)
    end

    define_kwargs_overload(:list_compatible_images_pages, ListCompatibleImagesRequest, ::Iterator(ListCompatibleImagesResponse))

    def list_compatible_images_each_item(input : ListCompatibleImagesRequest) : ::Iterator(CompatibleImage)
      list_compatible_images_pages(input).flat_map do |page|
        page.compatible_images || ::Array(CompatibleImage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compatible_images_each_item, ListCompatibleImagesRequest, ::Iterator(CompatibleImage))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobListEntry)
      list_jobs_pages(input).flat_map do |page|
        page.job_list_entries || ::Array(JobListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobListEntry))

    def list_long_term_pricing_pages(input : ListLongTermPricingRequest) : ::Iterator(ListLongTermPricingResponse)
      Paginators::ListLongTermPricing.new(self, input)
    end

    define_kwargs_overload(:list_long_term_pricing_pages, ListLongTermPricingRequest, ::Iterator(ListLongTermPricingResponse))

    def list_long_term_pricing_each_item(input : ListLongTermPricingRequest) : ::Iterator(LongTermPricingListEntry)
      list_long_term_pricing_pages(input).flat_map do |page|
        page.long_term_pricing_entries || ::Array(LongTermPricingListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_long_term_pricing_each_item, ListLongTermPricingRequest, ::Iterator(LongTermPricingListEntry))

    def list_pickup_locations_pages(input : ListPickupLocationsRequest) : ::Iterator(ListPickupLocationsResponse)
      Paginators::ListPickupLocations.new(self, input)
    end

    define_kwargs_overload(:list_pickup_locations_pages, ListPickupLocationsRequest, ::Iterator(ListPickupLocationsResponse))

    def list_pickup_locations_each_item(input : ListPickupLocationsRequest) : ::Iterator(Address)
      list_pickup_locations_pages(input).flat_map do |page|
        page.addresses || ::Array(Address?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pickup_locations_each_item, ListPickupLocationsRequest, ::Iterator(Address))
    OPERATIONS = {
      {name: :cancel_cluster, input: CancelClusterRequest, output: CancelClusterResponse, kind: :request},
      {name: :cancel_job, input: CancelJobRequest, output: CancelJobResponse, kind: :request},
      {name: :create_address, input: CreateAddressRequest, output: CreateAddressResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_long_term_pricing, input: CreateLongTermPricingRequest, output: CreateLongTermPricingResponse, kind: :request},
      {name: :create_return_shipping_label, input: CreateReturnShippingLabelRequest, output: CreateReturnShippingLabelResponse, kind: :request},
      {name: :describe_address, input: DescribeAddressRequest, output: DescribeAddressResponse, kind: :request},
      {name: :describe_addresses, input: DescribeAddressesRequest, output: DescribeAddressesResponse, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_job, input: DescribeJobRequest, output: DescribeJobResponse, kind: :request},
      {name: :describe_return_shipping_label, input: DescribeReturnShippingLabelRequest, output: DescribeReturnShippingLabelResponse, kind: :request},
      {name: :get_job_manifest, input: GetJobManifestRequest, output: GetJobManifestResponse, kind: :request},
      {name: :get_job_unlock_code, input: GetJobUnlockCodeRequest, output: GetJobUnlockCodeResponse, kind: :request},
      {name: :get_snowball_usage, input: GetSnowballUsageRequest, output: GetSnowballUsageResponse, kind: :request},
      {name: :get_software_updates, input: GetSoftwareUpdatesRequest, output: GetSoftwareUpdatesResponse, kind: :request},
      {name: :list_cluster_jobs, input: ListClusterJobsRequest, output: ListClusterJobsResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_compatible_images, input: ListCompatibleImagesRequest, output: ListCompatibleImagesResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_long_term_pricing, input: ListLongTermPricingRequest, output: ListLongTermPricingResponse, kind: :request},
      {name: :list_pickup_locations, input: ListPickupLocationsRequest, output: ListPickupLocationsResponse, kind: :request},
      {name: :list_service_versions, input: ListServiceVersionsRequest, output: ListServiceVersionsResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :update_job, input: UpdateJobRequest, output: UpdateJobResponse, kind: :request},
      {name: :update_job_shipment_state, input: UpdateJobShipmentStateRequest, output: UpdateJobShipmentStateResponse, kind: :request},
      {name: :update_long_term_pricing, input: UpdateLongTermPricingRequest, output: UpdateLongTermPricingResponse, kind: :request},
    }
  end
end
