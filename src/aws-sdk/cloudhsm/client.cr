require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudHSM
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CloudHsmFrontendService", "cloudhsm", "1.1", config, sdk_id: "CloudHSM")
    end

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Adds or overwrites one or more tags for the specified AWS CloudHSM
    # resource.
    #
    # Each tag consists of a key and a value. Tag keys must be unique to
    # each resource.
    @[Deprecated("This API is deprecated.")]
    json_operation add_tags_to_resource, "AddTagsToResource", ::AWS::CloudHSM::AddTagsToResourceRequest, ::AWS::CloudHSM::AddTagsToResourceResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Creates a high-availability partition group. A high-availability
    # partition group is a group of partitions that spans multiple physical
    # HSMs.
    @[Deprecated("This API is deprecated.")]
    json_operation create_hapg, "CreateHapg", ::AWS::CloudHSM::CreateHapgRequest, ::AWS::CloudHSM::CreateHapgResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Creates an uninitialized HSM instance.
    #
    # There is an upfront fee charged for each HSM instance that you create
    # with the `CreateHsm` operation. If you accidentally provision an HSM
    # and want to request a refund, delete the instance using the DeleteHsm
    # operation, go to the [AWS Support
    # Center](https://console.aws.amazon.com/support/home), create a new
    # case, and select **Account and Billing Support**.
    #
    # **Important:**
    #
    # It can take up to 20 minutes to create and provision an HSM. You can
    # monitor the status of the HSM with the DescribeHsm operation. The HSM
    # is ready to be initialized when the status changes to `RUNNING`.
    @[Deprecated("This API is deprecated.")]
    json_operation create_hsm, "CreateHsm", ::AWS::CloudHSM::CreateHsmRequest, ::AWS::CloudHSM::CreateHsmResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Creates an HSM client.
    @[Deprecated("This API is deprecated.")]
    json_operation create_luna_client, "CreateLunaClient", ::AWS::CloudHSM::CreateLunaClientRequest, ::AWS::CloudHSM::CreateLunaClientResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Deletes a high-availability partition group.
    @[Deprecated("This API is deprecated.")]
    json_operation delete_hapg, "DeleteHapg", ::AWS::CloudHSM::DeleteHapgRequest, ::AWS::CloudHSM::DeleteHapgResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Deletes an HSM. After completion, this operation cannot be undone and
    # your key material cannot be recovered.
    @[Deprecated("This API is deprecated.")]
    json_operation delete_hsm, "DeleteHsm", ::AWS::CloudHSM::DeleteHsmRequest, ::AWS::CloudHSM::DeleteHsmResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Deletes a client.
    @[Deprecated("This API is deprecated.")]
    json_operation delete_luna_client, "DeleteLunaClient", ::AWS::CloudHSM::DeleteLunaClientRequest, ::AWS::CloudHSM::DeleteLunaClientResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Retrieves information about a high-availability partition group.
    @[Deprecated("This API is deprecated.")]
    json_operation describe_hapg, "DescribeHapg", ::AWS::CloudHSM::DescribeHapgRequest, ::AWS::CloudHSM::DescribeHapgResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Retrieves information about an HSM. You can identify the HSM by its
    # ARN or its serial number.
    @[Deprecated("This API is deprecated.")]
    json_operation describe_hsm, "DescribeHsm", ::AWS::CloudHSM::DescribeHsmRequest, ::AWS::CloudHSM::DescribeHsmResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Retrieves information about an HSM client.
    @[Deprecated("This API is deprecated.")]
    json_operation describe_luna_client, "DescribeLunaClient", ::AWS::CloudHSM::DescribeLunaClientRequest, ::AWS::CloudHSM::DescribeLunaClientResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Gets the configuration files necessary to connect to all high
    # availability partition groups the client is associated with.
    @[Deprecated("This API is deprecated.")]
    json_operation get_config, "GetConfig", ::AWS::CloudHSM::GetConfigRequest, ::AWS::CloudHSM::GetConfigResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Lists the Availability Zones that have available AWS CloudHSM
    # capacity.
    @[Deprecated("This API is deprecated.")]
    json_operation list_available_zones, "ListAvailableZones", ::AWS::CloudHSM::ListAvailableZonesRequest, ::AWS::CloudHSM::ListAvailableZonesResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Lists the high-availability partition groups for the account.
    #
    # This operation supports pagination with the use of the `NextToken`
    # member. If more results are available, the `NextToken` member of the
    # response contains a token that you pass in the next call to
    # `ListHapgs` to retrieve the next set of items.
    @[Deprecated("This API is deprecated.")]
    json_operation list_hapgs, "ListHapgs", ::AWS::CloudHSM::ListHapgsRequest, ::AWS::CloudHSM::ListHapgsResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Retrieves the identifiers of all of the HSMs provisioned for the
    # current customer.
    #
    # This operation supports pagination with the use of the `NextToken`
    # member. If more results are available, the `NextToken` member of the
    # response contains a token that you pass in the next call to `ListHsms`
    # to retrieve the next set of items.
    @[Deprecated("This API is deprecated.")]
    json_operation list_hsms, "ListHsms", ::AWS::CloudHSM::ListHsmsRequest, ::AWS::CloudHSM::ListHsmsResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Lists all of the clients.
    #
    # This operation supports pagination with the use of the `NextToken`
    # member. If more results are available, the `NextToken` member of the
    # response contains a token that you pass in the next call to
    # `ListLunaClients` to retrieve the next set of items.
    @[Deprecated("This API is deprecated.")]
    json_operation list_luna_clients, "ListLunaClients", ::AWS::CloudHSM::ListLunaClientsRequest, ::AWS::CloudHSM::ListLunaClientsResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Returns a list of all tags for the specified AWS CloudHSM resource.
    @[Deprecated("This API is deprecated.")]
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CloudHSM::ListTagsForResourceRequest, ::AWS::CloudHSM::ListTagsForResourceResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Modifies an existing high-availability partition group.
    @[Deprecated("This API is deprecated.")]
    json_operation modify_hapg, "ModifyHapg", ::AWS::CloudHSM::ModifyHapgRequest, ::AWS::CloudHSM::ModifyHapgResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Modifies an HSM.
    #
    # **Important:**
    #
    # This operation can result in the HSM being offline for up to 15
    # minutes while the AWS CloudHSM service is reconfigured. If you are
    # modifying a production HSM, you should ensure that your AWS CloudHSM
    # service is configured for high availability, and consider executing
    # this operation during a maintenance window.
    @[Deprecated("This API is deprecated.")]
    json_operation modify_hsm, "ModifyHsm", ::AWS::CloudHSM::ModifyHsmRequest, ::AWS::CloudHSM::ModifyHsmResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Modifies the certificate used by the client.
    #
    # This action can potentially start a workflow to install the new
    # certificate on the client's HSMs.
    @[Deprecated("This API is deprecated.")]
    json_operation modify_luna_client, "ModifyLunaClient", ::AWS::CloudHSM::ModifyLunaClientRequest, ::AWS::CloudHSM::ModifyLunaClientResponse,
      errors: [CloudHsmServiceException]

    # **Deprecated.** This API is deprecated.
    #
    # This is documentation for **AWS CloudHSM Classic**. For more
    # information, see [AWS CloudHSM Classic
    # FAQs](http://aws.amazon.com/cloudhsm/faqs-classic/), the [AWS CloudHSM
    # Classic User
    # Guide](https://docs.aws.amazon.com/cloudhsm/classic/userguide/), and
    # the [AWS CloudHSM Classic API
    # Reference](https://docs.aws.amazon.com/cloudhsm/classic/APIReference/).
    #
    # **For information about the current version of AWS CloudHSM**, see
    # [AWS CloudHSM](http://aws.amazon.com/cloudhsm/), the [AWS CloudHSM
    # User Guide](https://docs.aws.amazon.com/cloudhsm/latest/userguide/),
    # and the [AWS CloudHSM API
    # Reference](https://docs.aws.amazon.com/cloudhsm/latest/APIReference/).
    #
    # Removes one or more tags from the specified AWS CloudHSM resource.
    #
    # To remove a tag, specify only the tag key to remove (not the value).
    # To overwrite the value for an existing tag, use AddTagsToResource.
    @[Deprecated("This API is deprecated.")]
    json_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::CloudHSM::RemoveTagsFromResourceRequest, ::AWS::CloudHSM::RemoveTagsFromResourceResponse,
      errors: [CloudHsmInternalException, CloudHsmServiceException, InvalidRequestException]

    OPERATIONS = {
      {name: :add_tags_to_resource, input: AddTagsToResourceRequest, output: AddTagsToResourceResponse, kind: :request},
      {name: :create_hapg, input: CreateHapgRequest, output: CreateHapgResponse, kind: :request},
      {name: :create_hsm, input: CreateHsmRequest, output: CreateHsmResponse, kind: :request},
      {name: :create_luna_client, input: CreateLunaClientRequest, output: CreateLunaClientResponse, kind: :request},
      {name: :delete_hapg, input: DeleteHapgRequest, output: DeleteHapgResponse, kind: :request},
      {name: :delete_hsm, input: DeleteHsmRequest, output: DeleteHsmResponse, kind: :request},
      {name: :delete_luna_client, input: DeleteLunaClientRequest, output: DeleteLunaClientResponse, kind: :request},
      {name: :describe_hapg, input: DescribeHapgRequest, output: DescribeHapgResponse, kind: :request},
      {name: :describe_hsm, input: DescribeHsmRequest, output: DescribeHsmResponse, kind: :request},
      {name: :describe_luna_client, input: DescribeLunaClientRequest, output: DescribeLunaClientResponse, kind: :request},
      {name: :get_config, input: GetConfigRequest, output: GetConfigResponse, kind: :request},
      {name: :list_available_zones, input: ListAvailableZonesRequest, output: ListAvailableZonesResponse, kind: :request},
      {name: :list_hapgs, input: ListHapgsRequest, output: ListHapgsResponse, kind: :request},
      {name: :list_hsms, input: ListHsmsRequest, output: ListHsmsResponse, kind: :request},
      {name: :list_luna_clients, input: ListLunaClientsRequest, output: ListLunaClientsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :modify_hapg, input: ModifyHapgRequest, output: ModifyHapgResponse, kind: :request},
      {name: :modify_hsm, input: ModifyHsmRequest, output: ModifyHsmResponse, kind: :request},
      {name: :modify_luna_client, input: ModifyLunaClientRequest, output: ModifyLunaClientResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceRequest, output: RemoveTagsFromResourceResponse, kind: :request},
    }
  end
end
