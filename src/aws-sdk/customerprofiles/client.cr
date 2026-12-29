require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CustomerProfiles
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("profile", config, sdk_id: "Customer Profiles")
    end

    # Associates a new key value with a specific profile, such as a Contact
    # Record ContactId.
    #
    # A profile object can have a single unique key and any number of
    # additional keys that can be used to identify the profile that it
    # belongs to.
    rest_operation add_profile_key, "AddProfileKey", ::AWS::CustomerProfiles::AddProfileKeyRequest, ::AWS::CustomerProfiles::AddProfileKeyResponse, "POST", "/domains/{DomainName}/profiles/keys", path_shape: "AddProfileKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Associates an Amazon Kinesis data stream to receive segment membership
    # events for a given domain. This is a domain-level configuration that
    # applies to all segment subscriptions within the domain. A domain can
    # have only one associated stream at a time.
    rest_operation associate_stream_for_segments, "AssociateStreamForSegments", ::AWS::CustomerProfiles::AssociateStreamForSegmentsRequest, ::AWS::CustomerProfiles::AssociateStreamForSegmentsResponse, "POST", "/domains/{DomainName}/segment-streams", path_shape: "AssociateStreamForSegmentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Fetch the possible attribute values given the attribute name.
    rest_operation batch_get_calculated_attribute_for_profile, "BatchGetCalculatedAttributeForProfile", ::AWS::CustomerProfiles::BatchGetCalculatedAttributeForProfileRequest, ::AWS::CustomerProfiles::BatchGetCalculatedAttributeForProfileResponse, "POST", "/domains/{DomainName}/calculated-attributes/{CalculatedAttributeName}/batch-get-for-profiles", path_shape: "BatchGetCalculatedAttributeForProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns intents for a profile. Predictive Intent analyzes the recent
    # web clickstream activity of the profile to generate the requested
    # intents. The profile is identified using a search key, which consists
    # of a `KeyName` and a `KeyValues` list.
    #
    # The search key must match exactly one profile. If no profile matches
    # the search key, the operation returns a `ResourceNotFoundException`.
    # If more than one profile matches the search key, the operation returns
    # a `BadRequestException`.
    #
    # The operation supports partial success. Intents that can't be
    # generated, for example because the intent type isn't enabled in the
    # intent definition or the profile doesn't have enough recent activity,
    # are returned in `Errors`.
    rest_operation batch_get_intent_for_profile, "BatchGetIntentForProfile", ::AWS::CustomerProfiles::BatchGetIntentForProfileRequest, ::AWS::CustomerProfiles::BatchGetIntentForProfileResponse, "POST", "/domains/{DomainName}/intents/{IntentDomain}/batch-get-for-profile", path_shape: "BatchGetIntentForProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Get a batch of profiles.
    rest_operation batch_get_profile, "BatchGetProfile", ::AWS::CustomerProfiles::BatchGetProfileRequest, ::AWS::CustomerProfiles::BatchGetProfileResponse, "POST", "/domains/{DomainName}/batch-get-profiles", path_shape: "BatchGetProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Adds multiple profile objects to a domain of a given ObjectType in a
    # single API call.
    #
    # When adding a specific profile object, like a Contact Record, an
    # inferred profile can get created if it is not mapped to an existing
    # profile. The resulting profile will only have a phone number populated
    # in the standard ProfileObject. Any additional Contact Records with the
    # same phone number will be mapped to the same inferred profile.
    #
    # When a ProfileObject is created and if a ProfileObjectType already
    # exists for the ProfileObject, it will provide data to a standard
    # profile depending on the ProfileObjectType definition.
    #
    # BatchPutProfileObject needs an ObjectType, which can be created using
    # PutProfileObjectType.
    rest_operation batch_put_profile_object, "BatchPutProfileObject", ::AWS::CustomerProfiles::BatchPutProfileObjectRequest, ::AWS::CustomerProfiles::BatchPutProfileObjectResponse, "PUT", "/domains/{DomainName}/profiles/objects/batch-put-profile-object", path_shape: "BatchPutProfileObjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates a new calculated attribute definition. After creation, new
    # object data ingested into Customer Profiles will be included in the
    # calculated attribute, which can be retrieved for a profile using the
    # [GetCalculatedAttributeForProfile](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetCalculatedAttributeForProfile.html)
    # API. Defining a calculated attribute makes it available for all
    # profiles within a domain. Each calculated attribute can only reference
    # one `ObjectType` and at most, two fields from that `ObjectType`.
    rest_operation create_calculated_attribute_definition, "CreateCalculatedAttributeDefinition", ::AWS::CustomerProfiles::CreateCalculatedAttributeDefinitionRequest, ::AWS::CustomerProfiles::CreateCalculatedAttributeDefinitionResponse, "POST", "/domains/{DomainName}/calculated-attributes/{CalculatedAttributeName}", path_shape: "CreateCalculatedAttributeDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates a domain, which is a container for all customer data, such as
    # customer profile attributes, object types, profile keys, and
    # encryption keys. You can create multiple domains, and each domain can
    # have multiple third-party integrations.
    #
    # Each Connect Customer instance can be associated with only one domain.
    # Multiple Connect Customer instances can be associated with one domain.
    #
    # Use this API or
    # [UpdateDomain](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_UpdateDomain.html)
    # to enable [identity
    # resolution](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html):
    # set `Matching` to true.
    #
    # To prevent cross-service impersonation when you call this API, see
    # [Cross-service confused deputy
    # prevention](https://docs.aws.amazon.com/connect/latest/adminguide/cross-service-confused-deputy-prevention.html)
    # for sample policies that you should apply.
    #
    # **Note:**
    #
    # It is not possible to associate a Customer Profiles domain with an
    # Amazon Connect Instance directly from the API. If you would like to
    # create a domain and associate a Customer Profiles domain, use the
    # Amazon Connect admin website. For more information, see [Enable
    # Customer
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/enable-customer-profiles.html#enable-customer-profiles-step1).
    #
    # Each Amazon Connect instance can be associated with only one domain.
    # Multiple Amazon Connect instances can be associated with one domain.
    rest_operation create_domain, "CreateDomain", ::AWS::CustomerProfiles::CreateDomainRequest, ::AWS::CustomerProfiles::CreateDomainResponse, "POST", "/domains/{DomainName}", path_shape: "CreateDomainRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates the layout to view data for a specific domain. This API can
    # only be invoked from the Amazon Connect admin website.
    rest_operation create_domain_layout, "CreateDomainLayout", ::AWS::CustomerProfiles::CreateDomainLayoutRequest, ::AWS::CustomerProfiles::CreateDomainLayoutResponse, "POST", "/domains/{DomainName}/layouts/{LayoutDefinitionName}", path_shape: "CreateDomainLayoutRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates a replica definition for a domain. The replica definition
    # enables replication of the domain's Customer Profiles configuration to
    # the specified replica Region.
    #
    # This API is available only to Amazon Connect Global Resiliency
    # customers. To onboard Customer Profiles to Amazon Connect Global
    # Resiliency, contact AWS Support.
    #
    # A domain can have only one replica definition. Replication is
    # supported between US East (N. Virginia) and US West (Oregon), so the
    # replica Region is the other Region of this pair. You can create a
    # replica definition only for a domain that contains no profiles, and
    # you cannot create one for a domain that was itself created by
    # replication. After you create a replica definition, you cannot change
    # its `KmsKey`.
    #
    # If the domain is associated with an Amazon Connect instance, it must
    # be an Amazon Connect Customer instance, and the caller must have
    # permission to call `connect:DescribeInstanceAttribute` on it.
    rest_operation create_domain_replica_definition, "CreateDomainReplicaDefinition", ::AWS::CustomerProfiles::CreateDomainReplicaDefinitionRequest, ::AWS::CustomerProfiles::CreateDomainReplicaDefinitionResponse, "POST", "/domains/{DomainName}/replica-definitions", path_shape: "CreateDomainReplicaDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates an event stream, which is a subscription to real-time events,
    # such as when profiles are created and updated through Connect Customer
    # Customer Profiles.
    #
    # Each event stream can be associated with only one Kinesis Data Stream
    # destination in the same region and Amazon Web Services account as the
    # customer profiles domain
    rest_operation create_event_stream, "CreateEventStream", ::AWS::CustomerProfiles::CreateEventStreamRequest, ::AWS::CustomerProfiles::CreateEventStreamResponse, "POST", "/domains/{DomainName}/event-streams/{EventStreamName}", path_shape: "CreateEventStreamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates an event trigger, which specifies the rules when to perform
    # action based on customer's ingested data.
    #
    # Each event stream can be associated with only one integration in the
    # same region and AWS account as the event stream.
    rest_operation create_event_trigger, "CreateEventTrigger", ::AWS::CustomerProfiles::CreateEventTriggerRequest, ::AWS::CustomerProfiles::CreateEventTriggerResponse, "POST", "/domains/{DomainName}/event-triggers/{EventTriggerName}", path_shape: "CreateEventTriggerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates an integration workflow. An integration workflow is an async
    # process which ingests historic data and sets up an integration for
    # ongoing updates. The supported Amazon AppFlow sources are Salesforce,
    # ServiceNow, and Marketo.
    rest_operation create_integration_workflow, "CreateIntegrationWorkflow", ::AWS::CustomerProfiles::CreateIntegrationWorkflowRequest, ::AWS::CustomerProfiles::CreateIntegrationWorkflowResponse, "POST", "/domains/{DomainName}/workflows/integrations", path_shape: "CreateIntegrationWorkflowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates a standard profile.
    #
    # A standard profile represents the following attributes for a customer
    # profile in a domain.
    rest_operation create_profile, "CreateProfile", ::AWS::CustomerProfiles::CreateProfileRequest, ::AWS::CustomerProfiles::CreateProfileResponse, "POST", "/domains/{DomainName}/profiles", path_shape: "CreateProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates a recommender
    rest_operation create_recommender, "CreateRecommender", ::AWS::CustomerProfiles::CreateRecommenderRequest, ::AWS::CustomerProfiles::CreateRecommenderResponse, "POST", "/domains/{DomainName}/recommenders/{RecommenderName}", path_shape: "CreateRecommenderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates a recommender filter. A recommender filter specifies which
    # items to include or exclude from recommendations.
    rest_operation create_recommender_filter, "CreateRecommenderFilter", ::AWS::CustomerProfiles::CreateRecommenderFilterRequest, ::AWS::CustomerProfiles::CreateRecommenderFilterResponse, "POST", "/domains/{DomainName}/recommender-filters/{RecommenderFilterName}", path_shape: "CreateRecommenderFilterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates a recommender schema. A recommender schema defines the set of
    # data columns available for training recommenders and filters under a
    # domain.
    rest_operation create_recommender_schema, "CreateRecommenderSchema", ::AWS::CustomerProfiles::CreateRecommenderSchemaRequest, ::AWS::CustomerProfiles::CreateRecommenderSchemaResponse, "POST", "/domains/{DomainName}/recommender-schemas/{RecommenderSchemaName}", path_shape: "CreateRecommenderSchemaRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates a segment definition associated to the given domain.
    rest_operation create_segment_definition, "CreateSegmentDefinition", ::AWS::CustomerProfiles::CreateSegmentDefinitionRequest, ::AWS::CustomerProfiles::CreateSegmentDefinitionResponse, "POST", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}", path_shape: "CreateSegmentDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates a segment estimate query.
    rest_operation create_segment_estimate, "CreateSegmentEstimate", ::AWS::CustomerProfiles::CreateSegmentEstimateRequest, ::AWS::CustomerProfiles::CreateSegmentEstimateResponse, "POST", "/domains/{DomainName}/segment-estimates", path_shape: "CreateSegmentEstimateRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Triggers a job to export a segment to a specified destination.
    rest_operation create_segment_snapshot, "CreateSegmentSnapshot", ::AWS::CustomerProfiles::CreateSegmentSnapshotRequest, ::AWS::CustomerProfiles::CreateSegmentSnapshotResponse, "POST", "/domains/{DomainName}/segments/{SegmentDefinitionName}/snapshots", path_shape: "CreateSegmentSnapshotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates an Upload job to ingest data for segment imports. The metadata
    # is created for the job with the provided field mapping and unique key.
    rest_operation create_upload_job, "CreateUploadJob", ::AWS::CustomerProfiles::CreateUploadJobRequest, ::AWS::CustomerProfiles::CreateUploadJobResponse, "POST", "/domains/{DomainName}/upload-jobs", path_shape: "CreateUploadJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes an existing calculated attribute definition. Note that
    # deleting a default calculated attribute is possible, however once
    # deleted, you will be unable to undo that action and will need to
    # recreate it on your own using the CreateCalculatedAttributeDefinition
    # API if you want it back.
    rest_operation delete_calculated_attribute_definition, "DeleteCalculatedAttributeDefinition", ::AWS::CustomerProfiles::DeleteCalculatedAttributeDefinitionRequest, ::AWS::CustomerProfiles::DeleteCalculatedAttributeDefinitionResponse, "DELETE", "/domains/{DomainName}/calculated-attributes/{CalculatedAttributeName}", path_shape: "DeleteCalculatedAttributeDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes a specific domain and all of its customer data, such as
    # customer profile attributes and their related objects.
    rest_operation delete_domain, "DeleteDomain", ::AWS::CustomerProfiles::DeleteDomainRequest, ::AWS::CustomerProfiles::DeleteDomainResponse, "DELETE", "/domains/{DomainName}", path_shape: "DeleteDomainRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes the layout used to view data for a specific domain. This API
    # can only be invoked from the Amazon Connect admin website.
    rest_operation delete_domain_layout, "DeleteDomainLayout", ::AWS::CustomerProfiles::DeleteDomainLayoutRequest, ::AWS::CustomerProfiles::DeleteDomainLayoutResponse, "DELETE", "/domains/{DomainName}/layouts/{LayoutDefinitionName}", path_shape: "DeleteDomainLayoutRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Delete a DomainObjectType for the given Domain and ObjectType name.
    rest_operation delete_domain_object_type, "DeleteDomainObjectType", ::AWS::CustomerProfiles::DeleteDomainObjectTypeRequest, ::AWS::CustomerProfiles::DeleteDomainObjectTypeResponse, "DELETE", "/domains/{DomainName}/domain-object-types/{ObjectTypeName}", path_shape: "DeleteDomainObjectTypeRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Disables and deletes the specified event stream.
    rest_operation delete_event_stream, "DeleteEventStream", ::AWS::CustomerProfiles::DeleteEventStreamRequest, ::AWS::CustomerProfiles::DeleteEventStreamResponse, "DELETE", "/domains/{DomainName}/event-streams/{EventStreamName}", path_shape: "DeleteEventStreamRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Disable and deletes the Event Trigger.
    #
    # **Note:**
    #
    # You cannot delete an Event Trigger with an active Integration
    # associated.
    rest_operation delete_event_trigger, "DeleteEventTrigger", ::AWS::CustomerProfiles::DeleteEventTriggerRequest, ::AWS::CustomerProfiles::DeleteEventTriggerResponse, "DELETE", "/domains/{DomainName}/event-triggers/{EventTriggerName}", path_shape: "DeleteEventTriggerRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Removes an integration from a specific domain.
    rest_operation delete_integration, "DeleteIntegration", ::AWS::CustomerProfiles::DeleteIntegrationRequest, ::AWS::CustomerProfiles::DeleteIntegrationResponse, "POST", "/domains/{DomainName}/integrations/delete", path_shape: "DeleteIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes the intent definition for an intent domain in a domain.
    rest_operation delete_intent_definition, "DeleteIntentDefinition", ::AWS::CustomerProfiles::DeleteIntentDefinitionRequest, ::AWS::CustomerProfiles::DeleteIntentDefinitionResponse, "DELETE", "/domains/{DomainName}/intents/{IntentDomain}", path_shape: "DeleteIntentDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes the standard customer profile and all data pertaining to the
    # profile.
    rest_operation delete_profile, "DeleteProfile", ::AWS::CustomerProfiles::DeleteProfileRequest, ::AWS::CustomerProfiles::DeleteProfileResponse, "POST", "/domains/{DomainName}/profiles/delete", path_shape: "DeleteProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Removes a searchable key from a customer profile.
    rest_operation delete_profile_key, "DeleteProfileKey", ::AWS::CustomerProfiles::DeleteProfileKeyRequest, ::AWS::CustomerProfiles::DeleteProfileKeyResponse, "POST", "/domains/{DomainName}/profiles/keys/delete", path_shape: "DeleteProfileKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Removes an object associated with a profile of a given
    # ProfileObjectType.
    rest_operation delete_profile_object, "DeleteProfileObject", ::AWS::CustomerProfiles::DeleteProfileObjectRequest, ::AWS::CustomerProfiles::DeleteProfileObjectResponse, "POST", "/domains/{DomainName}/profiles/objects/delete", path_shape: "DeleteProfileObjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Removes a ProfileObjectType from a specific domain as well as removes
    # all the ProfileObjects of that type. It also disables integrations
    # from this specific ProfileObjectType. In addition, it scrubs all of
    # the fields of the standard profile that were populated from this
    # ProfileObjectType.
    rest_operation delete_profile_object_type, "DeleteProfileObjectType", ::AWS::CustomerProfiles::DeleteProfileObjectTypeRequest, ::AWS::CustomerProfiles::DeleteProfileObjectTypeResponse, "DELETE", "/domains/{DomainName}/object-types/{ObjectTypeName}", path_shape: "DeleteProfileObjectTypeRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes a recommender.
    rest_operation delete_recommender, "DeleteRecommender", ::AWS::CustomerProfiles::DeleteRecommenderRequest, ::AWS::CustomerProfiles::DeleteRecommenderResponse, "DELETE", "/domains/{DomainName}/recommenders/{RecommenderName}", path_shape: "DeleteRecommenderRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes a recommender filter from a domain.
    rest_operation delete_recommender_filter, "DeleteRecommenderFilter", ::AWS::CustomerProfiles::DeleteRecommenderFilterRequest, ::AWS::CustomerProfiles::DeleteRecommenderFilterResponse, "DELETE", "/domains/{DomainName}/recommender-filters/{RecommenderFilterName}", path_shape: "DeleteRecommenderFilterRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes a recommender schema from a domain.
    rest_operation delete_recommender_schema, "DeleteRecommenderSchema", ::AWS::CustomerProfiles::DeleteRecommenderSchemaRequest, ::AWS::CustomerProfiles::DeleteRecommenderSchemaResponse, "DELETE", "/domains/{DomainName}/recommender-schemas/{RecommenderSchemaName}", path_shape: "DeleteRecommenderSchemaRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes a segment definition from the domain.
    rest_operation delete_segment_definition, "DeleteSegmentDefinition", ::AWS::CustomerProfiles::DeleteSegmentDefinitionRequest, ::AWS::CustomerProfiles::DeleteSegmentDefinitionResponse, "DELETE", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}", path_shape: "DeleteSegmentDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes a segment subscription for membership events. All active event
    # notifications for this segment are stopped.
    rest_operation delete_segment_subscription, "DeleteSegmentSubscription", ::AWS::CustomerProfiles::DeleteSegmentSubscriptionRequest, ::AWS::CustomerProfiles::DeleteSegmentSubscriptionResponse, "DELETE", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}/subscriptions", path_shape: "DeleteSegmentSubscriptionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified workflow and all its corresponding resources.
    # This is an async process.
    rest_operation delete_workflow, "DeleteWorkflow", ::AWS::CustomerProfiles::DeleteWorkflowRequest, ::AWS::CustomerProfiles::DeleteWorkflowResponse, "DELETE", "/domains/{DomainName}/workflows/{WorkflowId}", path_shape: "DeleteWorkflowRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # The process of detecting profile object type mapping by using given
    # objects.
    rest_operation detect_profile_object_type, "DetectProfileObjectType", ::AWS::CustomerProfiles::DetectProfileObjectTypeRequest, ::AWS::CustomerProfiles::DetectProfileObjectTypeResponse, "POST", "/domains/{DomainName}/detect/object-types", path_shape: "DetectProfileObjectTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Disassociates the Amazon Kinesis data stream configured for segment
    # membership events. All active segment subscriptions delivering events
    # to this stream are eventually stopped.
    rest_operation disassociate_stream_for_segments, "DisassociateStreamForSegments", ::AWS::CustomerProfiles::DisassociateStreamForSegmentsRequest, ::AWS::CustomerProfiles::DisassociateStreamForSegmentsResponse, "DELETE", "/domains/{DomainName}/segment-streams", path_shape: "DisassociateStreamForSegmentsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Tests the auto-merging settings of your Identity Resolution Job
    # without merging your data. It randomly selects a sample of matching
    # groups from the existing matching results, and applies the automerging
    # settings that you provided. You can then view the number of profiles
    # in the sample, the number of matches, and the number of profiles
    # identified to be merged. This enables you to evaluate the accuracy of
    # the attributes in your matching list.
    #
    # You can't view which profiles are matched and would be merged.
    #
    # **Important:**
    #
    # We strongly recommend you use this API to do a dry run of the
    # automerging process before running the Identity Resolution Job.
    # Include **at least** two matching attributes. If your matching list
    # includes too few attributes (such as only `FirstName` or only
    # `LastName`), there may be a large number of matches. This increases
    # the chances of erroneous merges.
    rest_operation get_auto_merging_preview, "GetAutoMergingPreview", ::AWS::CustomerProfiles::GetAutoMergingPreviewRequest, ::AWS::CustomerProfiles::GetAutoMergingPreviewResponse, "POST", "/domains/{DomainName}/identity-resolution-jobs/auto-merging-preview", path_shape: "GetAutoMergingPreviewRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Provides more information on a calculated attribute definition for
    # Customer Profiles.
    rest_operation get_calculated_attribute_definition, "GetCalculatedAttributeDefinition", ::AWS::CustomerProfiles::GetCalculatedAttributeDefinitionRequest, ::AWS::CustomerProfiles::GetCalculatedAttributeDefinitionResponse, "GET", "/domains/{DomainName}/calculated-attributes/{CalculatedAttributeName}", path_shape: "GetCalculatedAttributeDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieve a calculated attribute for a customer profile.
    rest_operation get_calculated_attribute_for_profile, "GetCalculatedAttributeForProfile", ::AWS::CustomerProfiles::GetCalculatedAttributeForProfileRequest, ::AWS::CustomerProfiles::GetCalculatedAttributeForProfileResponse, "GET", "/domains/{DomainName}/profile/{ProfileId}/calculated-attributes/{CalculatedAttributeName}", path_shape: "GetCalculatedAttributeForProfileRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns information about a specific domain.
    rest_operation get_domain, "GetDomain", ::AWS::CustomerProfiles::GetDomainRequest, ::AWS::CustomerProfiles::GetDomainResponse, "GET", "/domains/{DomainName}", path_shape: "GetDomainRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Gets the layout to view data for a specific domain. This API can only
    # be invoked from the Amazon Connect admin website.
    rest_operation get_domain_layout, "GetDomainLayout", ::AWS::CustomerProfiles::GetDomainLayoutRequest, ::AWS::CustomerProfiles::GetDomainLayoutResponse, "GET", "/domains/{DomainName}/layouts/{LayoutDefinitionName}", path_shape: "GetDomainLayoutRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Return a DomainObjectType for the input Domain and ObjectType names.
    rest_operation get_domain_object_type, "GetDomainObjectType", ::AWS::CustomerProfiles::GetDomainObjectTypeRequest, ::AWS::CustomerProfiles::GetDomainObjectTypeResponse, "GET", "/domains/{DomainName}/domain-object-types/{ObjectTypeName}", path_shape: "GetDomainObjectTypeRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns the replica definition of a domain for the specified replica
    # Region.
    #
    # This API is available only to Amazon Connect Global Resiliency
    # customers. To onboard Customer Profiles to Amazon Connect Global
    # Resiliency, contact AWS Support.
    rest_operation get_domain_replica_definition, "GetDomainReplicaDefinition", ::AWS::CustomerProfiles::GetDomainReplicaDefinitionRequest, ::AWS::CustomerProfiles::GetDomainReplicaDefinitionResponse, "GET", "/domains/{DomainName}/replica-definitions/{Region}", path_shape: "GetDomainReplicaDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns information about the specified event stream in a specific
    # domain.
    rest_operation get_event_stream, "GetEventStream", ::AWS::CustomerProfiles::GetEventStreamRequest, ::AWS::CustomerProfiles::GetEventStreamResponse, "GET", "/domains/{DomainName}/event-streams/{EventStreamName}", path_shape: "GetEventStreamRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Get a specific Event Trigger from the domain.
    rest_operation get_event_trigger, "GetEventTrigger", ::AWS::CustomerProfiles::GetEventTriggerRequest, ::AWS::CustomerProfiles::GetEventTriggerResponse, "GET", "/domains/{DomainName}/event-triggers/{EventTriggerName}", path_shape: "GetEventTriggerRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns information about an Identity Resolution Job in a specific
    # domain.
    #
    # Identity Resolution Jobs are set up using the Amazon Connect admin
    # console. For more information, see [Use Identity Resolution to
    # consolidate similar
    # profiles](https://docs.aws.amazon.com/connect/latest/adminguide/use-identity-resolution.html).
    rest_operation get_identity_resolution_job, "GetIdentityResolutionJob", ::AWS::CustomerProfiles::GetIdentityResolutionJobRequest, ::AWS::CustomerProfiles::GetIdentityResolutionJobResponse, "GET", "/domains/{DomainName}/identity-resolution-jobs/{JobId}", path_shape: "GetIdentityResolutionJobRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns an integration for a domain.
    rest_operation get_integration, "GetIntegration", ::AWS::CustomerProfiles::GetIntegrationRequest, ::AWS::CustomerProfiles::GetIntegrationResponse, "POST", "/domains/{DomainName}/integrations", path_shape: "GetIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns the intent definition for an intent domain in a domain.
    rest_operation get_intent_definition, "GetIntentDefinition", ::AWS::CustomerProfiles::GetIntentDefinitionRequest, ::AWS::CustomerProfiles::GetIntentDefinitionResponse, "GET", "/domains/{DomainName}/intents/{IntentDomain}", path_shape: "GetIntentDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Before calling this API, use
    # [CreateDomain](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_CreateDomain.html)
    # or
    # [UpdateDomain](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_UpdateDomain.html)
    # to enable identity resolution: set `Matching` to true.
    #
    # GetMatches returns potentially matching profiles, based on the results
    # of the latest run of a machine learning process.
    #
    # **Important:**
    #
    # The process of matching duplicate profiles. If `Matching` = `true`,
    # Amazon Connect Customer Profiles starts a weekly batch process called
    # Identity Resolution Job. If you do not specify a date and time for
    # Identity Resolution Job to run, by default it runs every Saturday at
    # 12AM UTC to detect duplicate profiles in your domains.
    #
    # After the Identity Resolution Job completes, use the
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html)
    # API to return and review the results. Or, if you have configured
    # `ExportingConfig` in the `MatchingRequest`, you can download the
    # results from S3.
    #
    # Amazon Connect uses the following profile attributes to identify
    # matches:
    #
    # - PhoneNumber
    # - HomePhoneNumber
    # - BusinessPhoneNumber
    # - MobilePhoneNumber
    # - EmailAddress
    # - PersonalEmailAddress
    # - BusinessEmailAddress
    # - FullName
    #
    # For example, two or more profiles—with spelling mistakes such as
    # **John Doe** and **Jhn Doe**, or different casing email addresses such
    # as **JOHN_DOE@ANYCOMPANY.COM** and **johndoe@anycompany.com**, or
    # different phone number formats such as **555-010-0000** and
    # **+1-555-010-0000**—can be detected as belonging to the same
    # customer **John Doe** and merged into a unified profile.
    rest_operation get_matches, "GetMatches", ::AWS::CustomerProfiles::GetMatchesRequest, ::AWS::CustomerProfiles::GetMatchesResponse, "GET", "/domains/{DomainName}/matches", path_shape: "GetMatchesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # The GetObjectTypeAttributeValues API delivers statistical insights
    # about attributes within a specific object type, but is exclusively
    # available for domains with data store enabled. This API performs daily
    # calculations to provide statistical information about your attribute
    # values, helping you understand patterns and trends in your data. The
    # statistical calculations are performed once per day, providing a
    # consistent snapshot of your attribute data characteristics.
    #
    # **Note:**
    #
    # You'll receive null values in two scenarios:
    #
    # During the first period after enabling data vault (unless a
    # calculation cycle occurs, which happens once daily).
    #
    # For attributes that don't contain numeric values.
    rest_operation get_object_type_attribute_statistics, "GetObjectTypeAttributeStatistics", ::AWS::CustomerProfiles::GetObjectTypeAttributeStatisticsRequest, ::AWS::CustomerProfiles::GetObjectTypeAttributeStatisticsResponse, "POST", "/domains/{DomainName}/object-types/{ObjectTypeName}/attributes/{AttributeName}/statistics", path_shape: "GetObjectTypeAttributeStatisticsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a history record for a specific profile, for a specific
    # domain.
    rest_operation get_profile_history_record, "GetProfileHistoryRecord", ::AWS::CustomerProfiles::GetProfileHistoryRecordRequest, ::AWS::CustomerProfiles::GetProfileHistoryRecordResponse, "GET", "/domains/{DomainName}/profiles/{ProfileId}/history-records/{Id}", path_shape: "GetProfileHistoryRecordRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns the object types for a specific domain.
    rest_operation get_profile_object_type, "GetProfileObjectType", ::AWS::CustomerProfiles::GetProfileObjectTypeRequest, ::AWS::CustomerProfiles::GetProfileObjectTypeResponse, "GET", "/domains/{DomainName}/object-types/{ObjectTypeName}", path_shape: "GetProfileObjectTypeRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns the template information for a specific object type.
    #
    # A template is a predefined ProfileObjectType, such as
    # “Salesforce-Account” or “Salesforce-Contact.” When a user
    # sends a ProfileObject, using the PutProfileObject API, with an
    # ObjectTypeName that matches one of the TemplateIds, it uses the
    # mappings from the template.
    rest_operation get_profile_object_type_template, "GetProfileObjectTypeTemplate", ::AWS::CustomerProfiles::GetProfileObjectTypeTemplateRequest, ::AWS::CustomerProfiles::GetProfileObjectTypeTemplateResponse, "GET", "/templates/{TemplateId}", path_shape: "GetProfileObjectTypeTemplateRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Fetches the recommendations for a profile in the input Customer
    # Profiles domain. Fetches all the profile recommendations
    rest_operation get_profile_recommendations, "GetProfileRecommendations", ::AWS::CustomerProfiles::GetProfileRecommendationsRequest, ::AWS::CustomerProfiles::GetProfileRecommendationsResponse, "POST", "/domains/{DomainName}/profiles/{ProfileId}/recommendations", path_shape: "GetProfileRecommendationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieves a recommender.
    rest_operation get_recommender, "GetRecommender", ::AWS::CustomerProfiles::GetRecommenderRequest, ::AWS::CustomerProfiles::GetRecommenderResponse, "GET", "/domains/{DomainName}/recommenders/{RecommenderName}", path_shape: "GetRecommenderRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a specific recommender filter in a domain.
    rest_operation get_recommender_filter, "GetRecommenderFilter", ::AWS::CustomerProfiles::GetRecommenderFilterRequest, ::AWS::CustomerProfiles::GetRecommenderFilterResponse, "GET", "/domains/{DomainName}/recommender-filters/{RecommenderFilterName}", path_shape: "GetRecommenderFilterRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a specific recommender schema in a domain.
    rest_operation get_recommender_schema, "GetRecommenderSchema", ::AWS::CustomerProfiles::GetRecommenderSchemaRequest, ::AWS::CustomerProfiles::GetRecommenderSchemaResponse, "GET", "/domains/{DomainName}/recommender-schemas/{RecommenderSchemaName}", path_shape: "GetRecommenderSchemaRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Gets a segment definition from the domain.
    rest_operation get_segment_definition, "GetSegmentDefinition", ::AWS::CustomerProfiles::GetSegmentDefinitionRequest, ::AWS::CustomerProfiles::GetSegmentDefinitionResponse, "GET", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}", path_shape: "GetSegmentDefinitionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Gets the result of a segment estimate query.
    rest_operation get_segment_estimate, "GetSegmentEstimate", ::AWS::CustomerProfiles::GetSegmentEstimateRequest, ::AWS::CustomerProfiles::GetSegmentEstimateResponse, "GET", "/domains/{DomainName}/segment-estimates/{EstimateId}", path_shape: "GetSegmentEstimateRequest", decode: :response,
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Determines if the given profiles are within a segment.
    rest_operation get_segment_membership, "GetSegmentMembership", ::AWS::CustomerProfiles::GetSegmentMembershipRequest, ::AWS::CustomerProfiles::GetSegmentMembershipResponse, "POST", "/domains/{DomainName}/segments/{SegmentDefinitionName}/membership", path_shape: "GetSegmentMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieve the latest status of a segment snapshot.
    rest_operation get_segment_snapshot, "GetSegmentSnapshot", ::AWS::CustomerProfiles::GetSegmentSnapshotRequest, ::AWS::CustomerProfiles::GetSegmentSnapshotResponse, "GET", "/domains/{DomainName}/segments/{SegmentDefinitionName}/snapshots/{SnapshotId}", path_shape: "GetSegmentSnapshotRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns the current subscription configuration, execution schedule,
    # and status for segment membership events.
    rest_operation get_segment_subscription, "GetSegmentSubscription", ::AWS::CustomerProfiles::GetSegmentSubscriptionRequest, ::AWS::CustomerProfiles::GetSegmentSubscriptionResponse, "GET", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}/subscriptions", path_shape: "GetSegmentSubscriptionRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a set of profiles that belong to the same matching group using
    # the `matchId` or `profileId`. You can also specify the type of
    # matching that you want for finding similar profiles using either
    # `RULE_BASED_MATCHING` or `ML_BASED_MATCHING`.
    rest_operation get_similar_profiles, "GetSimilarProfiles", ::AWS::CustomerProfiles::GetSimilarProfilesRequest, ::AWS::CustomerProfiles::GetSimilarProfilesResponse, "POST", "/domains/{DomainName}/matches", path_shape: "GetSimilarProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns information about the segment membership event stream
    # configured for a specific domain, including the stream state and
    # associated segments.
    rest_operation get_stream_for_segments, "GetStreamForSegments", ::AWS::CustomerProfiles::GetStreamForSegmentsRequest, ::AWS::CustomerProfiles::GetStreamForSegmentsResponse, "GET", "/domains/{DomainName}/segment-streams", path_shape: "GetStreamForSegmentsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # This API retrieves the details of a specific upload job.
    rest_operation get_upload_job, "GetUploadJob", ::AWS::CustomerProfiles::GetUploadJobRequest, ::AWS::CustomerProfiles::GetUploadJobResponse, "GET", "/domains/{DomainName}/upload-jobs/{JobId}", path_shape: "GetUploadJobRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # This API retrieves the pre-signed URL and client token for uploading
    # the file associated with the upload job.
    rest_operation get_upload_job_path, "GetUploadJobPath", ::AWS::CustomerProfiles::GetUploadJobPathRequest, ::AWS::CustomerProfiles::GetUploadJobPathResponse, "GET", "/domains/{DomainName}/upload-jobs/{JobId}/path", path_shape: "GetUploadJobPathRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Get details of specified workflow.
    rest_operation get_workflow, "GetWorkflow", ::AWS::CustomerProfiles::GetWorkflowRequest, ::AWS::CustomerProfiles::GetWorkflowResponse, "GET", "/domains/{DomainName}/workflows/{WorkflowId}", path_shape: "GetWorkflowRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Get granular list of steps in workflow.
    rest_operation get_workflow_steps, "GetWorkflowSteps", ::AWS::CustomerProfiles::GetWorkflowStepsRequest, ::AWS::CustomerProfiles::GetWorkflowStepsResponse, "GET", "/domains/{DomainName}/workflows/{WorkflowId}/steps", path_shape: "GetWorkflowStepsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Lists all of the integrations associated to a specific URI in the AWS
    # account.
    rest_operation list_account_integrations, "ListAccountIntegrations", ::AWS::CustomerProfiles::ListAccountIntegrationsRequest, ::AWS::CustomerProfiles::ListAccountIntegrationsResponse, "POST", "/integrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Lists calculated attribute definitions for Customer Profiles
    rest_operation list_calculated_attribute_definitions, "ListCalculatedAttributeDefinitions", ::AWS::CustomerProfiles::ListCalculatedAttributeDefinitionsRequest, ::AWS::CustomerProfiles::ListCalculatedAttributeDefinitionsResponse, "GET", "/domains/{DomainName}/calculated-attributes", path_shape: "ListCalculatedAttributeDefinitionsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieve a list of calculated attributes for a customer profile.
    rest_operation list_calculated_attributes_for_profile, "ListCalculatedAttributesForProfile", ::AWS::CustomerProfiles::ListCalculatedAttributesForProfileRequest, ::AWS::CustomerProfiles::ListCalculatedAttributesForProfileResponse, "GET", "/domains/{DomainName}/profile/{ProfileId}/calculated-attributes", path_shape: "ListCalculatedAttributesForProfileRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Lists the existing layouts that can be used to view data for a
    # specific domain. This API can only be invoked from the Amazon Connect
    # admin website.
    rest_operation list_domain_layouts, "ListDomainLayouts", ::AWS::CustomerProfiles::ListDomainLayoutsRequest, ::AWS::CustomerProfiles::ListDomainLayoutsResponse, "GET", "/domains/{DomainName}/layouts", path_shape: "ListDomainLayoutsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # List all DomainObjectType(s) in a Customer Profiles domain.
    rest_operation list_domain_object_types, "ListDomainObjectTypes", ::AWS::CustomerProfiles::ListDomainObjectTypesRequest, ::AWS::CustomerProfiles::ListDomainObjectTypesResponse, "GET", "/domains/{DomainName}/domain-object-types", path_shape: "ListDomainObjectTypesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns the replica definitions of a domain.
    #
    # This API is available only to Amazon Connect Global Resiliency
    # customers. To onboard Customer Profiles to Amazon Connect Global
    # Resiliency, contact AWS Support.
    rest_operation list_domain_replica_definitions, "ListDomainReplicaDefinitions", ::AWS::CustomerProfiles::ListDomainReplicaDefinitionsRequest, ::AWS::CustomerProfiles::ListDomainReplicaDefinitionsResponse, "GET", "/domains/{DomainName}/replica-definitions", path_shape: "ListDomainReplicaDefinitionsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of all the domains for an AWS account that have been
    # created.
    rest_operation list_domains, "ListDomains", ::AWS::CustomerProfiles::ListDomainsRequest, ::AWS::CustomerProfiles::ListDomainsResponse, "GET", "/domains",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of all the event streams in a specific domain.
    rest_operation list_event_streams, "ListEventStreams", ::AWS::CustomerProfiles::ListEventStreamsRequest, ::AWS::CustomerProfiles::ListEventStreamsResponse, "GET", "/domains/{DomainName}/event-streams", path_shape: "ListEventStreamsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # List all Event Triggers under a domain.
    rest_operation list_event_triggers, "ListEventTriggers", ::AWS::CustomerProfiles::ListEventTriggersRequest, ::AWS::CustomerProfiles::ListEventTriggersResponse, "GET", "/domains/{DomainName}/event-triggers", path_shape: "ListEventTriggersRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists all of the Identity Resolution Jobs in your domain. The response
    # sorts the list by `JobStartTime`.
    rest_operation list_identity_resolution_jobs, "ListIdentityResolutionJobs", ::AWS::CustomerProfiles::ListIdentityResolutionJobsRequest, ::AWS::CustomerProfiles::ListIdentityResolutionJobsResponse, "GET", "/domains/{DomainName}/identity-resolution-jobs", path_shape: "ListIdentityResolutionJobsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Lists all of the integrations in your domain.
    rest_operation list_integrations, "ListIntegrations", ::AWS::CustomerProfiles::ListIntegrationsRequest, ::AWS::CustomerProfiles::ListIntegrationsResponse, "GET", "/domains/{DomainName}/integrations", path_shape: "ListIntegrationsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns the Predictive Intent types that you can enable in an intent
    # definition, grouped by intent domain.
    rest_operation list_intent_types, "ListIntentTypes", ::AWS::CustomerProfiles::ListIntentTypesRequest, ::AWS::CustomerProfiles::ListIntentTypesResponse, "GET", "/intent-types",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ThrottlingException]

    # Fetch the possible attribute values given the attribute name.
    rest_operation list_object_type_attributes, "ListObjectTypeAttributes", ::AWS::CustomerProfiles::ListObjectTypeAttributesRequest, ::AWS::CustomerProfiles::ListObjectTypeAttributesResponse, "GET", "/domains/{DomainName}/object-types/{ObjectTypeName}/attributes", path_shape: "ListObjectTypeAttributesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # The ListObjectTypeAttributeValues API provides access to the most
    # recent distinct values for any specified attribute, making it valuable
    # for real-time data validation and consistency checks within your
    # object types. This API works across domain, supporting both custom and
    # standard object types. The API accepts the object type name, attribute
    # name, and domain name as input parameters and returns values up to the
    # storage limit of approximately 350KB.
    rest_operation list_object_type_attribute_values, "ListObjectTypeAttributeValues", ::AWS::CustomerProfiles::ListObjectTypeAttributeValuesRequest, ::AWS::CustomerProfiles::ListObjectTypeAttributeValuesResponse, "GET", "/domains/{DomainName}/object-types/{ObjectTypeName}/attributes/{AttributeName}/values", path_shape: "ListObjectTypeAttributeValuesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Fetch the possible attribute values given the attribute name.
    rest_operation list_profile_attribute_values, "ListProfileAttributeValues", ::AWS::CustomerProfiles::ProfileAttributeValuesRequest, ::AWS::CustomerProfiles::ProfileAttributeValuesResponse, "GET", "/domains/{DomainName}/profile-attributes/{AttributeName}/values", path_shape: "ProfileAttributeValuesRequest", decode: :response,
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of history records for a specific profile, for a
    # specific domain.
    rest_operation list_profile_history_records, "ListProfileHistoryRecords", ::AWS::CustomerProfiles::ListProfileHistoryRecordsRequest, ::AWS::CustomerProfiles::ListProfileHistoryRecordsResponse, "POST", "/domains/{DomainName}/profiles/history-records", path_shape: "ListProfileHistoryRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of objects associated with a profile of a given
    # ProfileObjectType.
    rest_operation list_profile_objects, "ListProfileObjects", ::AWS::CustomerProfiles::ListProfileObjectsRequest, ::AWS::CustomerProfiles::ListProfileObjectsResponse, "POST", "/domains/{DomainName}/profiles/objects", path_shape: "ListProfileObjectsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists all of the templates available within the service.
    rest_operation list_profile_object_types, "ListProfileObjectTypes", ::AWS::CustomerProfiles::ListProfileObjectTypesRequest, ::AWS::CustomerProfiles::ListProfileObjectTypesResponse, "GET", "/domains/{DomainName}/object-types", path_shape: "ListProfileObjectTypesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists all of the template information for object types.
    rest_operation list_profile_object_type_templates, "ListProfileObjectTypeTemplates", ::AWS::CustomerProfiles::ListProfileObjectTypeTemplatesRequest, ::AWS::CustomerProfiles::ListProfileObjectTypeTemplatesResponse, "GET", "/templates",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of recommender filters in the specified domain.
    rest_operation list_recommender_filters, "ListRecommenderFilters", ::AWS::CustomerProfiles::ListRecommenderFiltersRequest, ::AWS::CustomerProfiles::ListRecommenderFiltersResponse, "GET", "/domains/{DomainName}/recommender-filters", path_shape: "ListRecommenderFiltersRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns a list of available recommender recipes that can be used to
    # create recommenders.
    rest_operation list_recommender_recipes, "ListRecommenderRecipes", ::AWS::CustomerProfiles::ListRecommenderRecipesRequest, ::AWS::CustomerProfiles::ListRecommenderRecipesResponse, "GET", "/recommender-recipes",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ThrottlingException]

    # Returns a list of recommenders in the specified domain.
    rest_operation list_recommenders, "ListRecommenders", ::AWS::CustomerProfiles::ListRecommendersRequest, ::AWS::CustomerProfiles::ListRecommendersResponse, "GET", "/domains/{DomainName}/recommenders", path_shape: "ListRecommendersRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns a list of recommender schemas in the specified domain.
    rest_operation list_recommender_schemas, "ListRecommenderSchemas", ::AWS::CustomerProfiles::ListRecommenderSchemasRequest, ::AWS::CustomerProfiles::ListRecommenderSchemasResponse, "GET", "/domains/{DomainName}/recommender-schemas", path_shape: "ListRecommenderSchemasRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Returns a set of `MatchIds` that belong to the given domain.
    rest_operation list_rule_based_matches, "ListRuleBasedMatches", ::AWS::CustomerProfiles::ListRuleBasedMatchesRequest, ::AWS::CustomerProfiles::ListRuleBasedMatchesResponse, "GET", "/domains/{DomainName}/profiles/ruleBasedMatches", path_shape: "ListRuleBasedMatchesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Lists all segment definitions under a domain.
    rest_operation list_segment_definitions, "ListSegmentDefinitions", ::AWS::CustomerProfiles::ListSegmentDefinitionsRequest, ::AWS::CustomerProfiles::ListSegmentDefinitionsResponse, "GET", "/domains/{DomainName}/segment-definitions", path_shape: "ListSegmentDefinitionsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns the most recent membership events for a segment. Each event
    # represents a profile that entered or exited the segment.
    #
    # This operation is paginated.
    rest_operation list_segment_subscription_events, "ListSegmentSubscriptionEvents", ::AWS::CustomerProfiles::ListSegmentSubscriptionEventsRequest, ::AWS::CustomerProfiles::ListSegmentSubscriptionEventsResponse, "GET", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}/subscription-events", path_shape: "ListSegmentSubscriptionEventsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Displays the tags associated with an Amazon Connect Customer Profiles
    # resource. In Connect Customer Profiles, domains, profile object types,
    # and integrations can be tagged.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CustomerProfiles::ListTagsForResourceRequest, ::AWS::CustomerProfiles::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # This API retrieves a list of upload jobs for the specified domain.
    rest_operation list_upload_jobs, "ListUploadJobs", ::AWS::CustomerProfiles::ListUploadJobsRequest, ::AWS::CustomerProfiles::ListUploadJobsResponse, "GET", "/domains/{DomainName}/upload-jobs", path_shape: "ListUploadJobsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Query to list all workflows.
    rest_operation list_workflows, "ListWorkflows", ::AWS::CustomerProfiles::ListWorkflowsRequest, ::AWS::CustomerProfiles::ListWorkflowsResponse, "POST", "/domains/{DomainName}/workflows", path_shape: "ListWorkflowsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Runs an AWS Lambda job that does the following:
    #
    # - All the profileKeys in the `ProfileToBeMerged` will be moved to the
    #   main profile.
    # - All the objects in the `ProfileToBeMerged` will be moved to the main
    #   profile.
    # - All the `ProfileToBeMerged` will be deleted at the end.
    # - All the profileKeys in the `ProfileIdsToBeMerged` will be moved to
    #   the main profile.
    # - Standard fields are merged as follows: Fields are always "union"-ed
    #   if there are no conflicts in standard fields or attributeKeys.
    # - When there are conflicting fields: If no `SourceProfileIds` entry is
    #   specified, the main Profile value is always taken.
    # - If a `SourceProfileIds` entry is specified, the specified profileId
    #   is always taken, even if it is a NULL value.
    #
    # You can use MergeProfiles together with
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html),
    # which returns potentially matching profiles, or use it with the
    # results of another matching system. After profiles have been merged,
    # they cannot be separated (unmerged).
    rest_operation merge_profiles, "MergeProfiles", ::AWS::CustomerProfiles::MergeProfilesRequest, ::AWS::CustomerProfiles::MergeProfilesResponse, "POST", "/domains/{DomainName}/profiles/objects/merge", path_shape: "MergeProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Create/Update a DomainObjectType in a Customer Profiles domain. To
    # create a new DomainObjectType, Data Store needs to be enabled on the
    # Domain.
    rest_operation put_domain_object_type, "PutDomainObjectType", ::AWS::CustomerProfiles::PutDomainObjectTypeRequest, ::AWS::CustomerProfiles::PutDomainObjectTypeResponse, "PUT", "/domains/{DomainName}/domain-object-types/{ObjectTypeName}", path_shape: "PutDomainObjectTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Adds an integration between the service and a third-party service,
    # which includes Amazon AppFlow and Amazon Connect.
    #
    # An integration can belong to only one domain.
    #
    # To add or remove tags on an existing Integration, see
    # [TagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_TagResource.html)/[UntagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_UntagResource.html).
    rest_operation put_integration, "PutIntegration", ::AWS::CustomerProfiles::PutIntegrationRequest, ::AWS::CustomerProfiles::PutIntegrationResponse, "PUT", "/domains/{DomainName}/integrations", path_shape: "PutIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Creates or updates the intent definition for an intent domain in a
    # domain. The intent definition specifies which Predictive Intent types
    # are enabled. Each request replaces the full set of intent
    # configurations, so include every intent type that you want to keep.
    #
    # To add or remove tags on an existing intent definition, see
    # [TagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_TagResource.html)/[UntagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_UntagResource.html).
    rest_operation put_intent_definition, "PutIntentDefinition", ::AWS::CustomerProfiles::PutIntentDefinitionRequest, ::AWS::CustomerProfiles::PutIntentDefinitionResponse, "PUT", "/domains/{DomainName}/intents/{IntentDomain}", path_shape: "PutIntentDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Adds additional objects to customer profiles of a given ObjectType.
    #
    # When adding a specific profile object, like a Contact Record, an
    # inferred profile can get created if it is not mapped to an existing
    # profile. The resulting profile will only have a phone number populated
    # in the standard ProfileObject. Any additional Contact Records with the
    # same phone number will be mapped to the same inferred profile.
    #
    # When a ProfileObject is created and if a ProfileObjectType already
    # exists for the ProfileObject, it will provide data to a standard
    # profile depending on the ProfileObjectType definition.
    #
    # PutProfileObject needs an ObjectType, which can be created using
    # PutProfileObjectType.
    rest_operation put_profile_object, "PutProfileObject", ::AWS::CustomerProfiles::PutProfileObjectRequest, ::AWS::CustomerProfiles::PutProfileObjectResponse, "PUT", "/domains/{DomainName}/profiles/objects", path_shape: "PutProfileObjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Defines a ProfileObjectType.
    #
    # To add or remove tags on an existing ObjectType, see
    # [TagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_TagResource.html)/[UntagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_UntagResource.html).
    rest_operation put_profile_object_type, "PutProfileObjectType", ::AWS::CustomerProfiles::PutProfileObjectTypeRequest, ::AWS::CustomerProfiles::PutProfileObjectTypeResponse, "PUT", "/domains/{DomainName}/object-types/{ObjectTypeName}", path_shape: "PutProfileObjectTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates or updates a segment subscription for membership events. When
    # a subscription is created, an initial snapshot is taken and the system
    # begins monitoring for membership changes.
    #
    # You can optionally set a schedule configuration interval to control
    # how often membership snapshots are run. The interval can be from 1 to
    # 24 hours. If not set, the interval defaults to 24 hours. Scheduled
    # snapshots run on a best-effort basis. If a scheduled snapshot takes
    # longer than the configured interval, the next scheduled run does not
    # start until the in-progress snapshot completes, so a run might be
    # delayed or skipped and is not guaranteed to occur at exactly the
    # requested time.
    #
    # For Classic segments, membership events are generated from these
    # scheduled snapshots and also in near real-time as profile attribute
    # changes occur. For SQL segments, membership events are generated only
    # from the scheduled snapshots.
    rest_operation put_segment_subscription, "PutSegmentSubscription", ::AWS::CustomerProfiles::PutSegmentSubscriptionRequest, ::AWS::CustomerProfiles::PutSegmentSubscriptionResponse, "PUT", "/domains/{DomainName}/segment-definitions/{SegmentDefinitionName}/subscriptions", path_shape: "PutSegmentSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Searches for profiles within a specific domain using one or more
    # predefined search keys (e.g., _fullName, _phone, _email, _account,
    # etc.) and/or custom-defined search keys. A search key is a data type
    # pair that consists of a `KeyName` and `Values` list.
    #
    # This operation supports searching for profiles with a minimum of 1
    # key-value(s) pair and up to 5 key-value(s) pairs using either `AND` or
    # `OR` logic.
    rest_operation search_profiles, "SearchProfiles", ::AWS::CustomerProfiles::SearchProfilesRequest, ::AWS::CustomerProfiles::SearchProfilesResponse, "POST", "/domains/{DomainName}/profiles/search", path_shape: "SearchProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieves recommendations for a profile in a specific domain. The
    # profile is identified using a search key, which consists of a
    # `KeyName` and a `KeyValues` list. The `KeyName` can be a predefined
    # key (for example, `_profileId`, `_phone`, `_email`) or a
    # custom-defined key.
    #
    # The search key must match exactly one profile. If no profile matches
    # the search key, the operation returns a `ResourceNotFoundException`.
    # If more than one profile matches the search key, the operation returns
    # a `BadRequestException`. You can use the SearchProfiles API to review
    # the matching profiles.
    rest_operation search_recommendations, "SearchRecommendations", ::AWS::CustomerProfiles::SearchRecommendationsRequest, ::AWS::CustomerProfiles::SearchRecommendationsResponse, "POST", "/domains/{DomainName}/recommendations", path_shape: "SearchRecommendationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Starts a recommender that was previously stopped. Starting a
    # recommender resumes its ability to generate recommendations.
    rest_operation start_recommender, "StartRecommender", ::AWS::CustomerProfiles::StartRecommenderRequest, ::AWS::CustomerProfiles::StartRecommenderResponse, "PUT", "/domains/{DomainName}/recommenders/{RecommenderName}/start", path_shape: "StartRecommenderRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # This API starts the processing of an upload job to ingest profile
    # data.
    rest_operation start_upload_job, "StartUploadJob", ::AWS::CustomerProfiles::StartUploadJobRequest, ::AWS::CustomerProfiles::StartUploadJobResponse, "PUT", "/domains/{DomainName}/upload-jobs/{JobId}", path_shape: "StartUploadJobRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Stops a recommender, suspending its ability to generate
    # recommendations. The recommender can be restarted later using
    # StartRecommender.
    rest_operation stop_recommender, "StopRecommender", ::AWS::CustomerProfiles::StopRecommenderRequest, ::AWS::CustomerProfiles::StopRecommenderResponse, "PUT", "/domains/{DomainName}/recommenders/{RecommenderName}/stop", path_shape: "StopRecommenderRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # This API stops the processing of an upload job.
    rest_operation stop_upload_job, "StopUploadJob", ::AWS::CustomerProfiles::StopUploadJobRequest, ::AWS::CustomerProfiles::StopUploadJobResponse, "PUT", "/domains/{DomainName}/upload-jobs/{JobId}/stop", path_shape: "StopUploadJobRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Assigns one or more tags (key-value pairs) to the specified Amazon
    # Connect Customer Profiles resource. Tags can help you organize and
    # categorize your resources. You can also use them to scope user
    # permissions by granting a user permission to access or change only
    # resources with certain tag values. In Connect Customer Profiles,
    # domains, profile object types, and integrations can be tagged.
    #
    # Tags don't have any semantic meaning to AWS and are interpreted
    # strictly as strings of characters.
    #
    # You can use the TagResource action with a resource that already has
    # tags. If you specify a new tag key, this tag is appended to the list
    # of tags associated with the resource. If you specify a tag key that is
    # already associated with the resource, the new tag value that you
    # specify replaces the previous value for that tag.
    #
    # You can associate as many as 50 tags with a resource.
    rest_operation tag_resource, "TagResource", ::AWS::CustomerProfiles::TagResourceRequest, ::AWS::CustomerProfiles::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Removes one or more tags from the specified Amazon Connect Customer
    # Profiles resource. In Connect Customer Profiles, domains, profile
    # object types, and integrations can be tagged.
    rest_operation untag_resource, "UntagResource", ::AWS::CustomerProfiles::UntagResourceRequest, ::AWS::CustomerProfiles::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Updates an existing calculated attribute definition. When updating the
    # Conditions, note that increasing the date range of a calculated
    # attribute will not trigger inclusion of historical data greater than
    # the current date range.
    rest_operation update_calculated_attribute_definition, "UpdateCalculatedAttributeDefinition", ::AWS::CustomerProfiles::UpdateCalculatedAttributeDefinitionRequest, ::AWS::CustomerProfiles::UpdateCalculatedAttributeDefinitionResponse, "PUT", "/domains/{DomainName}/calculated-attributes/{CalculatedAttributeName}", path_shape: "UpdateCalculatedAttributeDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Updates the properties of a domain, including creating or selecting a
    # dead letter queue or an encryption key.
    #
    # After a domain is created, the name can’t be changed.
    #
    # Use this API or
    # [CreateDomain](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_CreateDomain.html)
    # to enable [identity
    # resolution](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html):
    # set `Matching` to true.
    #
    # To prevent cross-service impersonation when you call this API, see
    # [Cross-service confused deputy
    # prevention](https://docs.aws.amazon.com/connect/latest/adminguide/cross-service-confused-deputy-prevention.html)
    # for sample policies that you should apply.
    #
    # To add or remove tags on an existing Domain, see
    # [TagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_TagResource.html)/[UntagResource](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_UntagResource.html).
    rest_operation update_domain, "UpdateDomain", ::AWS::CustomerProfiles::UpdateDomainRequest, ::AWS::CustomerProfiles::UpdateDomainResponse, "PUT", "/domains/{DomainName}", path_shape: "UpdateDomainRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Updates the layout used to view data for a specific domain. This API
    # can only be invoked from the Amazon Connect admin website.
    rest_operation update_domain_layout, "UpdateDomainLayout", ::AWS::CustomerProfiles::UpdateDomainLayoutRequest, ::AWS::CustomerProfiles::UpdateDomainLayoutResponse, "PUT", "/domains/{DomainName}/layouts/{LayoutDefinitionName}", path_shape: "UpdateDomainLayoutRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Updates the replica definition of a domain for the specified replica
    # Region. Only `DeadLetterQueueUrl` can be updated. `Region` and
    # `KmsKey` cannot be changed.
    #
    # If the domain is associated with an Amazon Connect instance, it must
    # be an Amazon Connect Customer instance, and the caller must have
    # permission to call `connect:DescribeInstanceAttribute` on it.
    #
    # This API is available only to Amazon Connect Global Resiliency
    # customers. To onboard Customer Profiles to Amazon Connect Global
    # Resiliency, contact AWS Support.
    rest_operation update_domain_replica_definition, "UpdateDomainReplicaDefinition", ::AWS::CustomerProfiles::UpdateDomainReplicaDefinitionRequest, ::AWS::CustomerProfiles::UpdateDomainReplicaDefinitionResponse, "POST", "/domains/{DomainName}/replica-definitions/{Region}", path_shape: "UpdateDomainReplicaDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Update the properties of an Event Trigger.
    rest_operation update_event_trigger, "UpdateEventTrigger", ::AWS::CustomerProfiles::UpdateEventTriggerRequest, ::AWS::CustomerProfiles::UpdateEventTriggerResponse, "PUT", "/domains/{DomainName}/event-triggers/{EventTriggerName}", path_shape: "UpdateEventTriggerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Updates the properties of a profile. The ProfileId is required for
    # updating a customer profile.
    #
    # When calling the UpdateProfile API, specifying an empty string value
    # means that any existing value will be removed. Not specifying a string
    # value means that any value already there will be kept.
    rest_operation update_profile, "UpdateProfile", ::AWS::CustomerProfiles::UpdateProfileRequest, ::AWS::CustomerProfiles::UpdateProfileResponse, "PUT", "/domains/{DomainName}/profiles", path_shape: "UpdateProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Updates the properties of an existing recommender, allowing you to
    # modify its configuration and description.
    rest_operation update_recommender, "UpdateRecommender", ::AWS::CustomerProfiles::UpdateRecommenderRequest, ::AWS::CustomerProfiles::UpdateRecommenderResponse, "PATCH", "/domains/{DomainName}/recommenders/{RecommenderName}", path_shape: "UpdateRecommenderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    def get_similar_profiles_pages(input : GetSimilarProfilesRequest) : ::Iterator(GetSimilarProfilesResponse)
      Paginators::GetSimilarProfiles.new(self, input)
    end

    define_kwargs_overload(:get_similar_profiles_pages, GetSimilarProfilesRequest, ::Iterator(GetSimilarProfilesResponse))

    def get_similar_profiles_each_item(input : GetSimilarProfilesRequest) : ::Iterator(::String)
      get_similar_profiles_pages(input).flat_map do |page|
        page.profile_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_similar_profiles_each_item, GetSimilarProfilesRequest, ::Iterator(::String))

    def list_domain_layouts_pages(input : ListDomainLayoutsRequest) : ::Iterator(ListDomainLayoutsResponse)
      Paginators::ListDomainLayouts.new(self, input)
    end

    define_kwargs_overload(:list_domain_layouts_pages, ListDomainLayoutsRequest, ::Iterator(ListDomainLayoutsResponse))

    def list_domain_layouts_each_item(input : ListDomainLayoutsRequest) : ::Iterator(LayoutItem)
      list_domain_layouts_pages(input).flat_map do |page|
        page.items || ::Array(LayoutItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_layouts_each_item, ListDomainLayoutsRequest, ::Iterator(LayoutItem))

    def list_domain_object_types_pages(input : ListDomainObjectTypesRequest) : ::Iterator(ListDomainObjectTypesResponse)
      Paginators::ListDomainObjectTypes.new(self, input)
    end

    define_kwargs_overload(:list_domain_object_types_pages, ListDomainObjectTypesRequest, ::Iterator(ListDomainObjectTypesResponse))

    def list_domain_object_types_each_item(input : ListDomainObjectTypesRequest) : ::Iterator(DomainObjectTypesListItem)
      list_domain_object_types_pages(input).flat_map do |page|
        page.items || ::Array(DomainObjectTypesListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_object_types_each_item, ListDomainObjectTypesRequest, ::Iterator(DomainObjectTypesListItem))

    def list_domain_replica_definitions_pages(input : ListDomainReplicaDefinitionsRequest) : ::Iterator(ListDomainReplicaDefinitionsResponse)
      Paginators::ListDomainReplicaDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_domain_replica_definitions_pages, ListDomainReplicaDefinitionsRequest, ::Iterator(ListDomainReplicaDefinitionsResponse))

    def list_domain_replica_definitions_each_item(input : ListDomainReplicaDefinitionsRequest) : ::Iterator(DomainReplicaDefinition)
      list_domain_replica_definitions_pages(input).flat_map do |page|
        page.domain_replica_definitions || ::Array(DomainReplicaDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_replica_definitions_each_item, ListDomainReplicaDefinitionsRequest, ::Iterator(DomainReplicaDefinition))

    def list_event_streams_pages(input : ListEventStreamsRequest) : ::Iterator(ListEventStreamsResponse)
      Paginators::ListEventStreams.new(self, input)
    end

    define_kwargs_overload(:list_event_streams_pages, ListEventStreamsRequest, ::Iterator(ListEventStreamsResponse))

    def list_event_streams_each_item(input : ListEventStreamsRequest) : ::Iterator(EventStreamSummary)
      list_event_streams_pages(input).flat_map do |page|
        page.items || ::Array(EventStreamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_streams_each_item, ListEventStreamsRequest, ::Iterator(EventStreamSummary))

    def list_event_triggers_pages(input : ListEventTriggersRequest) : ::Iterator(ListEventTriggersResponse)
      Paginators::ListEventTriggers.new(self, input)
    end

    define_kwargs_overload(:list_event_triggers_pages, ListEventTriggersRequest, ::Iterator(ListEventTriggersResponse))

    def list_event_triggers_each_item(input : ListEventTriggersRequest) : ::Iterator(EventTriggerSummaryItem)
      list_event_triggers_pages(input).flat_map do |page|
        page.items || ::Array(EventTriggerSummaryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_triggers_each_item, ListEventTriggersRequest, ::Iterator(EventTriggerSummaryItem))

    def list_intent_types_pages(input : ListIntentTypesRequest) : ::Iterator(ListIntentTypesResponse)
      Paginators::ListIntentTypes.new(self, input)
    end

    define_kwargs_overload(:list_intent_types_pages, ListIntentTypesRequest, ::Iterator(ListIntentTypesResponse))

    def list_intent_types_each_item(input : ListIntentTypesRequest) : ::Iterator(IntentTypeGroup)
      list_intent_types_pages(input).flat_map do |page|
        page.items || ::Array(IntentTypeGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_intent_types_each_item, ListIntentTypesRequest, ::Iterator(IntentTypeGroup))

    def list_object_type_attributes_pages(input : ListObjectTypeAttributesRequest) : ::Iterator(ListObjectTypeAttributesResponse)
      Paginators::ListObjectTypeAttributes.new(self, input)
    end

    define_kwargs_overload(:list_object_type_attributes_pages, ListObjectTypeAttributesRequest, ::Iterator(ListObjectTypeAttributesResponse))

    def list_object_type_attributes_each_item(input : ListObjectTypeAttributesRequest) : ::Iterator(ListObjectTypeAttributeItem)
      list_object_type_attributes_pages(input).flat_map do |page|
        page.items || ::Array(ListObjectTypeAttributeItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_object_type_attributes_each_item, ListObjectTypeAttributesRequest, ::Iterator(ListObjectTypeAttributeItem))

    def list_recommender_filters_pages(input : ListRecommenderFiltersRequest) : ::Iterator(ListRecommenderFiltersResponse)
      Paginators::ListRecommenderFilters.new(self, input)
    end

    define_kwargs_overload(:list_recommender_filters_pages, ListRecommenderFiltersRequest, ::Iterator(ListRecommenderFiltersResponse))

    def list_recommender_filters_each_item(input : ListRecommenderFiltersRequest) : ::Iterator(RecommenderFilterSummary)
      list_recommender_filters_pages(input).flat_map do |page|
        page.recommender_filters || ::Array(RecommenderFilterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommender_filters_each_item, ListRecommenderFiltersRequest, ::Iterator(RecommenderFilterSummary))

    def list_recommender_recipes_pages(input : ListRecommenderRecipesRequest) : ::Iterator(ListRecommenderRecipesResponse)
      Paginators::ListRecommenderRecipes.new(self, input)
    end

    define_kwargs_overload(:list_recommender_recipes_pages, ListRecommenderRecipesRequest, ::Iterator(ListRecommenderRecipesResponse))

    def list_recommender_recipes_each_item(input : ListRecommenderRecipesRequest) : ::Iterator(RecommenderRecipe)
      list_recommender_recipes_pages(input).flat_map do |page|
        page.recommender_recipes || ::Array(RecommenderRecipe?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommender_recipes_each_item, ListRecommenderRecipesRequest, ::Iterator(RecommenderRecipe))

    def list_recommenders_pages(input : ListRecommendersRequest) : ::Iterator(ListRecommendersResponse)
      Paginators::ListRecommenders.new(self, input)
    end

    define_kwargs_overload(:list_recommenders_pages, ListRecommendersRequest, ::Iterator(ListRecommendersResponse))

    def list_recommenders_each_item(input : ListRecommendersRequest) : ::Iterator(RecommenderSummary)
      list_recommenders_pages(input).flat_map do |page|
        page.recommenders || ::Array(RecommenderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommenders_each_item, ListRecommendersRequest, ::Iterator(RecommenderSummary))

    def list_recommender_schemas_pages(input : ListRecommenderSchemasRequest) : ::Iterator(ListRecommenderSchemasResponse)
      Paginators::ListRecommenderSchemas.new(self, input)
    end

    define_kwargs_overload(:list_recommender_schemas_pages, ListRecommenderSchemasRequest, ::Iterator(ListRecommenderSchemasResponse))

    def list_recommender_schemas_each_item(input : ListRecommenderSchemasRequest) : ::Iterator(RecommenderSchemaSummary)
      list_recommender_schemas_pages(input).flat_map do |page|
        page.recommender_schemas || ::Array(RecommenderSchemaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommender_schemas_each_item, ListRecommenderSchemasRequest, ::Iterator(RecommenderSchemaSummary))

    def list_rule_based_matches_pages(input : ListRuleBasedMatchesRequest) : ::Iterator(ListRuleBasedMatchesResponse)
      Paginators::ListRuleBasedMatches.new(self, input)
    end

    define_kwargs_overload(:list_rule_based_matches_pages, ListRuleBasedMatchesRequest, ::Iterator(ListRuleBasedMatchesResponse))

    def list_rule_based_matches_each_item(input : ListRuleBasedMatchesRequest) : ::Iterator(::String)
      list_rule_based_matches_pages(input).flat_map do |page|
        page.match_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rule_based_matches_each_item, ListRuleBasedMatchesRequest, ::Iterator(::String))

    def list_segment_definitions_pages(input : ListSegmentDefinitionsRequest) : ::Iterator(ListSegmentDefinitionsResponse)
      Paginators::ListSegmentDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_segment_definitions_pages, ListSegmentDefinitionsRequest, ::Iterator(ListSegmentDefinitionsResponse))

    def list_segment_definitions_each_item(input : ListSegmentDefinitionsRequest) : ::Iterator(SegmentDefinitionItem)
      list_segment_definitions_pages(input).flat_map do |page|
        page.items || ::Array(SegmentDefinitionItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_segment_definitions_each_item, ListSegmentDefinitionsRequest, ::Iterator(SegmentDefinitionItem))

    def list_segment_subscription_events_pages(input : ListSegmentSubscriptionEventsRequest) : ::Iterator(ListSegmentSubscriptionEventsResponse)
      Paginators::ListSegmentSubscriptionEvents.new(self, input)
    end

    define_kwargs_overload(:list_segment_subscription_events_pages, ListSegmentSubscriptionEventsRequest, ::Iterator(ListSegmentSubscriptionEventsResponse))

    def list_segment_subscription_events_each_item(input : ListSegmentSubscriptionEventsRequest) : ::Iterator(SubscriptionEventItem)
      list_segment_subscription_events_pages(input).flat_map do |page|
        page.events || ::Array(SubscriptionEventItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_segment_subscription_events_each_item, ListSegmentSubscriptionEventsRequest, ::Iterator(SubscriptionEventItem))

    def list_upload_jobs_pages(input : ListUploadJobsRequest) : ::Iterator(ListUploadJobsResponse)
      Paginators::ListUploadJobs.new(self, input)
    end

    define_kwargs_overload(:list_upload_jobs_pages, ListUploadJobsRequest, ::Iterator(ListUploadJobsResponse))

    def list_upload_jobs_each_item(input : ListUploadJobsRequest) : ::Iterator(UploadJobItem)
      list_upload_jobs_pages(input).flat_map do |page|
        page.items || ::Array(UploadJobItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_upload_jobs_each_item, ListUploadJobsRequest, ::Iterator(UploadJobItem))
    OPERATIONS = {
      {name: :add_profile_key, input: AddProfileKeyRequest, output: AddProfileKeyResponse, kind: :request},
      {name: :associate_stream_for_segments, input: AssociateStreamForSegmentsRequest, output: AssociateStreamForSegmentsResponse, kind: :request},
      {name: :batch_get_calculated_attribute_for_profile, input: BatchGetCalculatedAttributeForProfileRequest, output: BatchGetCalculatedAttributeForProfileResponse, kind: :request},
      {name: :batch_get_intent_for_profile, input: BatchGetIntentForProfileRequest, output: BatchGetIntentForProfileResponse, kind: :request},
      {name: :batch_get_profile, input: BatchGetProfileRequest, output: BatchGetProfileResponse, kind: :request},
      {name: :batch_put_profile_object, input: BatchPutProfileObjectRequest, output: BatchPutProfileObjectResponse, kind: :request},
      {name: :create_calculated_attribute_definition, input: CreateCalculatedAttributeDefinitionRequest, output: CreateCalculatedAttributeDefinitionResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_domain_layout, input: CreateDomainLayoutRequest, output: CreateDomainLayoutResponse, kind: :request},
      {name: :create_domain_replica_definition, input: CreateDomainReplicaDefinitionRequest, output: CreateDomainReplicaDefinitionResponse, kind: :request},
      {name: :create_event_stream, input: CreateEventStreamRequest, output: CreateEventStreamResponse, kind: :request},
      {name: :create_event_trigger, input: CreateEventTriggerRequest, output: CreateEventTriggerResponse, kind: :request},
      {name: :create_integration_workflow, input: CreateIntegrationWorkflowRequest, output: CreateIntegrationWorkflowResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :create_recommender, input: CreateRecommenderRequest, output: CreateRecommenderResponse, kind: :request},
      {name: :create_recommender_filter, input: CreateRecommenderFilterRequest, output: CreateRecommenderFilterResponse, kind: :request},
      {name: :create_recommender_schema, input: CreateRecommenderSchemaRequest, output: CreateRecommenderSchemaResponse, kind: :request},
      {name: :create_segment_definition, input: CreateSegmentDefinitionRequest, output: CreateSegmentDefinitionResponse, kind: :request},
      {name: :create_segment_estimate, input: CreateSegmentEstimateRequest, output: CreateSegmentEstimateResponse, kind: :request},
      {name: :create_segment_snapshot, input: CreateSegmentSnapshotRequest, output: CreateSegmentSnapshotResponse, kind: :request},
      {name: :create_upload_job, input: CreateUploadJobRequest, output: CreateUploadJobResponse, kind: :request},
      {name: :delete_calculated_attribute_definition, input: DeleteCalculatedAttributeDefinitionRequest, output: DeleteCalculatedAttributeDefinitionResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_domain_layout, input: DeleteDomainLayoutRequest, output: DeleteDomainLayoutResponse, kind: :request},
      {name: :delete_domain_object_type, input: DeleteDomainObjectTypeRequest, output: DeleteDomainObjectTypeResponse, kind: :request},
      {name: :delete_event_stream, input: DeleteEventStreamRequest, output: DeleteEventStreamResponse, kind: :request},
      {name: :delete_event_trigger, input: DeleteEventTriggerRequest, output: DeleteEventTriggerResponse, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: DeleteIntegrationResponse, kind: :request},
      {name: :delete_intent_definition, input: DeleteIntentDefinitionRequest, output: DeleteIntentDefinitionResponse, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: DeleteProfileResponse, kind: :request},
      {name: :delete_profile_key, input: DeleteProfileKeyRequest, output: DeleteProfileKeyResponse, kind: :request},
      {name: :delete_profile_object, input: DeleteProfileObjectRequest, output: DeleteProfileObjectResponse, kind: :request},
      {name: :delete_profile_object_type, input: DeleteProfileObjectTypeRequest, output: DeleteProfileObjectTypeResponse, kind: :request},
      {name: :delete_recommender, input: DeleteRecommenderRequest, output: DeleteRecommenderResponse, kind: :request},
      {name: :delete_recommender_filter, input: DeleteRecommenderFilterRequest, output: DeleteRecommenderFilterResponse, kind: :request},
      {name: :delete_recommender_schema, input: DeleteRecommenderSchemaRequest, output: DeleteRecommenderSchemaResponse, kind: :request},
      {name: :delete_segment_definition, input: DeleteSegmentDefinitionRequest, output: DeleteSegmentDefinitionResponse, kind: :request},
      {name: :delete_segment_subscription, input: DeleteSegmentSubscriptionRequest, output: DeleteSegmentSubscriptionResponse, kind: :request},
      {name: :delete_workflow, input: DeleteWorkflowRequest, output: DeleteWorkflowResponse, kind: :request},
      {name: :detect_profile_object_type, input: DetectProfileObjectTypeRequest, output: DetectProfileObjectTypeResponse, kind: :request},
      {name: :disassociate_stream_for_segments, input: DisassociateStreamForSegmentsRequest, output: DisassociateStreamForSegmentsResponse, kind: :request},
      {name: :get_auto_merging_preview, input: GetAutoMergingPreviewRequest, output: GetAutoMergingPreviewResponse, kind: :request},
      {name: :get_calculated_attribute_definition, input: GetCalculatedAttributeDefinitionRequest, output: GetCalculatedAttributeDefinitionResponse, kind: :request},
      {name: :get_calculated_attribute_for_profile, input: GetCalculatedAttributeForProfileRequest, output: GetCalculatedAttributeForProfileResponse, kind: :request},
      {name: :get_domain, input: GetDomainRequest, output: GetDomainResponse, kind: :request},
      {name: :get_domain_layout, input: GetDomainLayoutRequest, output: GetDomainLayoutResponse, kind: :request},
      {name: :get_domain_object_type, input: GetDomainObjectTypeRequest, output: GetDomainObjectTypeResponse, kind: :request},
      {name: :get_domain_replica_definition, input: GetDomainReplicaDefinitionRequest, output: GetDomainReplicaDefinitionResponse, kind: :request},
      {name: :get_event_stream, input: GetEventStreamRequest, output: GetEventStreamResponse, kind: :request},
      {name: :get_event_trigger, input: GetEventTriggerRequest, output: GetEventTriggerResponse, kind: :request},
      {name: :get_identity_resolution_job, input: GetIdentityResolutionJobRequest, output: GetIdentityResolutionJobResponse, kind: :request},
      {name: :get_integration, input: GetIntegrationRequest, output: GetIntegrationResponse, kind: :request},
      {name: :get_intent_definition, input: GetIntentDefinitionRequest, output: GetIntentDefinitionResponse, kind: :request},
      {name: :get_matches, input: GetMatchesRequest, output: GetMatchesResponse, kind: :request},
      {name: :get_object_type_attribute_statistics, input: GetObjectTypeAttributeStatisticsRequest, output: GetObjectTypeAttributeStatisticsResponse, kind: :request},
      {name: :get_profile_history_record, input: GetProfileHistoryRecordRequest, output: GetProfileHistoryRecordResponse, kind: :request},
      {name: :get_profile_object_type, input: GetProfileObjectTypeRequest, output: GetProfileObjectTypeResponse, kind: :request},
      {name: :get_profile_object_type_template, input: GetProfileObjectTypeTemplateRequest, output: GetProfileObjectTypeTemplateResponse, kind: :request},
      {name: :get_profile_recommendations, input: GetProfileRecommendationsRequest, output: GetProfileRecommendationsResponse, kind: :request},
      {name: :get_recommender, input: GetRecommenderRequest, output: GetRecommenderResponse, kind: :request},
      {name: :get_recommender_filter, input: GetRecommenderFilterRequest, output: GetRecommenderFilterResponse, kind: :request},
      {name: :get_recommender_schema, input: GetRecommenderSchemaRequest, output: GetRecommenderSchemaResponse, kind: :request},
      {name: :get_segment_definition, input: GetSegmentDefinitionRequest, output: GetSegmentDefinitionResponse, kind: :request},
      {name: :get_segment_estimate, input: GetSegmentEstimateRequest, output: GetSegmentEstimateResponse, kind: :request},
      {name: :get_segment_membership, input: GetSegmentMembershipRequest, output: GetSegmentMembershipResponse, kind: :request},
      {name: :get_segment_snapshot, input: GetSegmentSnapshotRequest, output: GetSegmentSnapshotResponse, kind: :request},
      {name: :get_segment_subscription, input: GetSegmentSubscriptionRequest, output: GetSegmentSubscriptionResponse, kind: :request},
      {name: :get_similar_profiles, input: GetSimilarProfilesRequest, output: GetSimilarProfilesResponse, kind: :request},
      {name: :get_stream_for_segments, input: GetStreamForSegmentsRequest, output: GetStreamForSegmentsResponse, kind: :request},
      {name: :get_upload_job, input: GetUploadJobRequest, output: GetUploadJobResponse, kind: :request},
      {name: :get_upload_job_path, input: GetUploadJobPathRequest, output: GetUploadJobPathResponse, kind: :request},
      {name: :get_workflow, input: GetWorkflowRequest, output: GetWorkflowResponse, kind: :request},
      {name: :get_workflow_steps, input: GetWorkflowStepsRequest, output: GetWorkflowStepsResponse, kind: :request},
      {name: :list_account_integrations, input: ListAccountIntegrationsRequest, output: ListAccountIntegrationsResponse, kind: :request},
      {name: :list_calculated_attribute_definitions, input: ListCalculatedAttributeDefinitionsRequest, output: ListCalculatedAttributeDefinitionsResponse, kind: :request},
      {name: :list_calculated_attributes_for_profile, input: ListCalculatedAttributesForProfileRequest, output: ListCalculatedAttributesForProfileResponse, kind: :request},
      {name: :list_domain_layouts, input: ListDomainLayoutsRequest, output: ListDomainLayoutsResponse, kind: :request},
      {name: :list_domain_object_types, input: ListDomainObjectTypesRequest, output: ListDomainObjectTypesResponse, kind: :request},
      {name: :list_domain_replica_definitions, input: ListDomainReplicaDefinitionsRequest, output: ListDomainReplicaDefinitionsResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_event_streams, input: ListEventStreamsRequest, output: ListEventStreamsResponse, kind: :request},
      {name: :list_event_triggers, input: ListEventTriggersRequest, output: ListEventTriggersResponse, kind: :request},
      {name: :list_identity_resolution_jobs, input: ListIdentityResolutionJobsRequest, output: ListIdentityResolutionJobsResponse, kind: :request},
      {name: :list_integrations, input: ListIntegrationsRequest, output: ListIntegrationsResponse, kind: :request},
      {name: :list_intent_types, input: ListIntentTypesRequest, output: ListIntentTypesResponse, kind: :request},
      {name: :list_object_type_attributes, input: ListObjectTypeAttributesRequest, output: ListObjectTypeAttributesResponse, kind: :request},
      {name: :list_object_type_attribute_values, input: ListObjectTypeAttributeValuesRequest, output: ListObjectTypeAttributeValuesResponse, kind: :request},
      {name: :list_profile_attribute_values, input: ProfileAttributeValuesRequest, output: ProfileAttributeValuesResponse, kind: :request},
      {name: :list_profile_history_records, input: ListProfileHistoryRecordsRequest, output: ListProfileHistoryRecordsResponse, kind: :request},
      {name: :list_profile_objects, input: ListProfileObjectsRequest, output: ListProfileObjectsResponse, kind: :request},
      {name: :list_profile_object_types, input: ListProfileObjectTypesRequest, output: ListProfileObjectTypesResponse, kind: :request},
      {name: :list_profile_object_type_templates, input: ListProfileObjectTypeTemplatesRequest, output: ListProfileObjectTypeTemplatesResponse, kind: :request},
      {name: :list_recommender_filters, input: ListRecommenderFiltersRequest, output: ListRecommenderFiltersResponse, kind: :request},
      {name: :list_recommender_recipes, input: ListRecommenderRecipesRequest, output: ListRecommenderRecipesResponse, kind: :request},
      {name: :list_recommenders, input: ListRecommendersRequest, output: ListRecommendersResponse, kind: :request},
      {name: :list_recommender_schemas, input: ListRecommenderSchemasRequest, output: ListRecommenderSchemasResponse, kind: :request},
      {name: :list_rule_based_matches, input: ListRuleBasedMatchesRequest, output: ListRuleBasedMatchesResponse, kind: :request},
      {name: :list_segment_definitions, input: ListSegmentDefinitionsRequest, output: ListSegmentDefinitionsResponse, kind: :request},
      {name: :list_segment_subscription_events, input: ListSegmentSubscriptionEventsRequest, output: ListSegmentSubscriptionEventsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_upload_jobs, input: ListUploadJobsRequest, output: ListUploadJobsResponse, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
      {name: :merge_profiles, input: MergeProfilesRequest, output: MergeProfilesResponse, kind: :request},
      {name: :put_domain_object_type, input: PutDomainObjectTypeRequest, output: PutDomainObjectTypeResponse, kind: :request},
      {name: :put_integration, input: PutIntegrationRequest, output: PutIntegrationResponse, kind: :request},
      {name: :put_intent_definition, input: PutIntentDefinitionRequest, output: PutIntentDefinitionResponse, kind: :request},
      {name: :put_profile_object, input: PutProfileObjectRequest, output: PutProfileObjectResponse, kind: :request},
      {name: :put_profile_object_type, input: PutProfileObjectTypeRequest, output: PutProfileObjectTypeResponse, kind: :request},
      {name: :put_segment_subscription, input: PutSegmentSubscriptionRequest, output: PutSegmentSubscriptionResponse, kind: :request},
      {name: :search_profiles, input: SearchProfilesRequest, output: SearchProfilesResponse, kind: :request},
      {name: :search_recommendations, input: SearchRecommendationsRequest, output: SearchRecommendationsResponse, kind: :request},
      {name: :start_recommender, input: StartRecommenderRequest, output: StartRecommenderResponse, kind: :request},
      {name: :start_upload_job, input: StartUploadJobRequest, output: StartUploadJobResponse, kind: :request},
      {name: :stop_recommender, input: StopRecommenderRequest, output: StopRecommenderResponse, kind: :request},
      {name: :stop_upload_job, input: StopUploadJobRequest, output: StopUploadJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_calculated_attribute_definition, input: UpdateCalculatedAttributeDefinitionRequest, output: UpdateCalculatedAttributeDefinitionResponse, kind: :request},
      {name: :update_domain, input: UpdateDomainRequest, output: UpdateDomainResponse, kind: :request},
      {name: :update_domain_layout, input: UpdateDomainLayoutRequest, output: UpdateDomainLayoutResponse, kind: :request},
      {name: :update_domain_replica_definition, input: UpdateDomainReplicaDefinitionRequest, output: UpdateDomainReplicaDefinitionResponse, kind: :request},
      {name: :update_event_trigger, input: UpdateEventTriggerRequest, output: UpdateEventTriggerResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: UpdateProfileResponse, kind: :request},
      {name: :update_recommender, input: UpdateRecommenderRequest, output: UpdateRecommenderResponse, kind: :request},
    }
  end
end
