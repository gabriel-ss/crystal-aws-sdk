require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudDirectory
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("clouddirectory", config, sdk_id: "CloudDirectory")
    end

    # Adds a new Facet to an object. An object can have more than one facet
    # applied on it.
    rest_operation add_facet_to_object, "AddFacetToObject", ::AWS::CloudDirectory::AddFacetToObjectRequest, ::AWS::CloudDirectory::AddFacetToObjectResponse, "PUT", "/amazonclouddirectory/2017-01-11/object/facets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Copies the input published schema, at the specified version, into the
    # Directory with the same name and version as that of the published
    # schema.
    rest_operation apply_schema, "ApplySchema", ::AWS::CloudDirectory::ApplySchemaRequest, ::AWS::CloudDirectory::ApplySchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/apply",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidAttachmentException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, SchemaAlreadyExistsException, ValidationException]

    # Attaches an existing object to another object. An object can be
    # accessed in two ways:
    #
    # - Using the path
    # - Using `ObjectIdentifier`
    rest_operation attach_object, "AttachObject", ::AWS::CloudDirectory::AttachObjectRequest, ::AWS::CloudDirectory::AttachObjectResponse, "PUT", "/amazonclouddirectory/2017-01-11/object/attach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidAttachmentException, LimitExceededException, LinkNameAlreadyInUseException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Attaches a policy object to a regular object. An object can have a
    # limited number of attached policies.
    rest_operation attach_policy, "AttachPolicy", ::AWS::CloudDirectory::AttachPolicyRequest, ::AWS::CloudDirectory::AttachPolicyResponse, "PUT", "/amazonclouddirectory/2017-01-11/policy/attach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, NotPolicyException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Attaches the specified object to the specified index.
    rest_operation attach_to_index, "AttachToIndex", ::AWS::CloudDirectory::AttachToIndexRequest, ::AWS::CloudDirectory::AttachToIndexResponse, "PUT", "/amazonclouddirectory/2017-01-11/index/attach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, IndexedAttributeMissingException, InternalServiceException, InvalidArnException, InvalidAttachmentException, LimitExceededException, LinkNameAlreadyInUseException, NotIndexException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Attaches a typed link to a specified source and target object. For
    # more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation attach_typed_link, "AttachTypedLink", ::AWS::CloudDirectory::AttachTypedLinkRequest, ::AWS::CloudDirectory::AttachTypedLinkResponse, "PUT", "/amazonclouddirectory/2017-01-11/typedlink/attach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidAttachmentException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Performs all the read operations in a batch.
    rest_operation batch_read, "BatchRead", ::AWS::CloudDirectory::BatchReadRequest, ::AWS::CloudDirectory::BatchReadResponse, "POST", "/amazonclouddirectory/2017-01-11/batchread",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, RetryableConflictException, ValidationException]

    # Performs all the write operations in a batch. Either all the
    # operations succeed or none.
    rest_operation batch_write, "BatchWrite", ::AWS::CloudDirectory::BatchWriteRequest, ::AWS::CloudDirectory::BatchWriteResponse, "PUT", "/amazonclouddirectory/2017-01-11/batchwrite",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BatchWriteException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, RetryableConflictException, ValidationException]

    # Creates a Directory by copying the published schema into the
    # directory. A directory cannot be created without a schema.
    #
    # You can also quickly create a directory using a managed schema, called
    # the `QuickStartSchema`. For more information, see [Managed
    # Schema](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_managed.html)
    # in the *Amazon Cloud Directory Developer Guide*.
    rest_operation create_directory, "CreateDirectory", ::AWS::CloudDirectory::CreateDirectoryRequest, ::AWS::CloudDirectory::CreateDirectoryResponse, "PUT", "/amazonclouddirectory/2017-01-11/directory/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryAlreadyExistsException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Creates a new Facet in a schema. Facet creation is allowed only in
    # development or applied schemas.
    rest_operation create_facet, "CreateFacet", ::AWS::CloudDirectory::CreateFacetRequest, ::AWS::CloudDirectory::CreateFacetResponse, "PUT", "/amazonclouddirectory/2017-01-11/facet/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetAlreadyExistsException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidRuleException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Creates an index object. See [Indexing and
    # search](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/indexing_search.html)
    # for more information.
    rest_operation create_index, "CreateIndex", ::AWS::CloudDirectory::CreateIndexRequest, ::AWS::CloudDirectory::CreateIndexResponse, "PUT", "/amazonclouddirectory/2017-01-11/index",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, LinkNameAlreadyInUseException, ResourceNotFoundException, RetryableConflictException, UnsupportedIndexTypeException, ValidationException]

    # Creates an object in a Directory. Additionally attaches the object to
    # a parent, if a parent reference and `LinkName` is specified. An object
    # is simply a collection of Facet attributes. You can also use this API
    # call to create a policy object, if the facet from which you create the
    # object is a policy facet.
    rest_operation create_object, "CreateObject", ::AWS::CloudDirectory::CreateObjectRequest, ::AWS::CloudDirectory::CreateObjectResponse, "PUT", "/amazonclouddirectory/2017-01-11/object",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, LinkNameAlreadyInUseException, ResourceNotFoundException, RetryableConflictException, UnsupportedIndexTypeException, ValidationException]

    # Creates a new schema in a development state. A schema can exist in
    # three phases:
    #
    # - *Development:* This is a mutable phase of the schema. All new
    #   schemas are in the development phase. Once the schema is finalized,
    #   it can be published.
    # - *Published:* Published schemas are immutable and have a version
    #   associated with them.
    # - *Applied:* Applied schemas are mutable in a way that allows you to
    #   add new schema facets. You can also add new, nonrequired attributes
    #   to existing schema facets. You can apply only published schemas to
    #   directories.
    rest_operation create_schema, "CreateSchema", ::AWS::CloudDirectory::CreateSchemaRequest, ::AWS::CloudDirectory::CreateSchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, RetryableConflictException, SchemaAlreadyExistsException, ValidationException]

    # Creates a TypedLinkFacet. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation create_typed_link_facet, "CreateTypedLinkFacet", ::AWS::CloudDirectory::CreateTypedLinkFacetRequest, ::AWS::CloudDirectory::CreateTypedLinkFacetResponse, "PUT", "/amazonclouddirectory/2017-01-11/typedlink/facet/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetAlreadyExistsException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidRuleException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Deletes a directory. Only disabled directories can be deleted. A
    # deleted directory cannot be undone. Exercise extreme caution when
    # deleting directories.
    rest_operation delete_directory, "DeleteDirectory", ::AWS::CloudDirectory::DeleteDirectoryRequest, ::AWS::CloudDirectory::DeleteDirectoryResponse, "PUT", "/amazonclouddirectory/2017-01-11/directory",
      errors: [AccessDeniedException, DirectoryDeletedException, DirectoryNotDisabledException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Deletes a given Facet. All attributes and Rules that are associated
    # with the facet will be deleted. Only development schema facets are
    # allowed deletion.
    rest_operation delete_facet, "DeleteFacet", ::AWS::CloudDirectory::DeleteFacetRequest, ::AWS::CloudDirectory::DeleteFacetResponse, "PUT", "/amazonclouddirectory/2017-01-11/facet/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetInUseException, FacetNotFoundException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Deletes an object and its associated attributes. Only objects with no
    # children and no parents can be deleted. The maximum number of
    # attributes that can be deleted during an object deletion is 30. For
    # more information, see [Amazon Cloud Directory
    # Limits](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/limits.html).
    rest_operation delete_object, "DeleteObject", ::AWS::CloudDirectory::DeleteObjectRequest, ::AWS::CloudDirectory::DeleteObjectResponse, "PUT", "/amazonclouddirectory/2017-01-11/object/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, ObjectNotDetachedException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Deletes a given schema. Schemas in a development and published state
    # can only be deleted.
    rest_operation delete_schema, "DeleteSchema", ::AWS::CloudDirectory::DeleteSchemaRequest, ::AWS::CloudDirectory::DeleteSchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, StillContainsLinksException, ValidationException]

    # Deletes a TypedLinkFacet. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation delete_typed_link_facet, "DeleteTypedLinkFacet", ::AWS::CloudDirectory::DeleteTypedLinkFacetRequest, ::AWS::CloudDirectory::DeleteTypedLinkFacetResponse, "PUT", "/amazonclouddirectory/2017-01-11/typedlink/facet/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Detaches the specified object from the specified index.
    rest_operation detach_from_index, "DetachFromIndex", ::AWS::CloudDirectory::DetachFromIndexRequest, ::AWS::CloudDirectory::DetachFromIndexResponse, "PUT", "/amazonclouddirectory/2017-01-11/index/detach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, NotIndexException, ObjectAlreadyDetachedException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Detaches a given object from the parent object. The object that is to
    # be detached from the parent is specified by the link name.
    rest_operation detach_object, "DetachObject", ::AWS::CloudDirectory::DetachObjectRequest, ::AWS::CloudDirectory::DetachObjectResponse, "PUT", "/amazonclouddirectory/2017-01-11/object/detach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, NotNodeException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Detaches a policy from an object.
    rest_operation detach_policy, "DetachPolicy", ::AWS::CloudDirectory::DetachPolicyRequest, ::AWS::CloudDirectory::DetachPolicyResponse, "PUT", "/amazonclouddirectory/2017-01-11/policy/detach",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, NotPolicyException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Detaches a typed link from a specified source and target object. For
    # more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation detach_typed_link, "DetachTypedLink", ::AWS::CloudDirectory::DetachTypedLinkRequest, nil, "PUT", "/amazonclouddirectory/2017-01-11/typedlink/detach", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Disables the specified directory. Disabled directories cannot be read
    # or written to. Only enabled directories can be disabled. Disabled
    # directories may be reenabled.
    rest_operation disable_directory, "DisableDirectory", ::AWS::CloudDirectory::DisableDirectoryRequest, ::AWS::CloudDirectory::DisableDirectoryResponse, "PUT", "/amazonclouddirectory/2017-01-11/directory/disable",
      errors: [AccessDeniedException, DirectoryDeletedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Enables the specified directory. Only disabled directories can be
    # enabled. Once enabled, the directory can then be read and written to.
    rest_operation enable_directory, "EnableDirectory", ::AWS::CloudDirectory::EnableDirectoryRequest, ::AWS::CloudDirectory::EnableDirectoryResponse, "PUT", "/amazonclouddirectory/2017-01-11/directory/enable",
      errors: [AccessDeniedException, DirectoryDeletedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns current applied schema version ARN, including the minor
    # version in use.
    rest_operation get_applied_schema_version, "GetAppliedSchemaVersion", ::AWS::CloudDirectory::GetAppliedSchemaVersionRequest, ::AWS::CloudDirectory::GetAppliedSchemaVersionResponse, "POST", "/amazonclouddirectory/2017-01-11/schema/getappliedschema",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves metadata about a directory.
    rest_operation get_directory, "GetDirectory", ::AWS::CloudDirectory::GetDirectoryRequest, ::AWS::CloudDirectory::GetDirectoryResponse, "POST", "/amazonclouddirectory/2017-01-11/directory/get",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, RetryableConflictException, ValidationException]

    # Gets details of the Facet, such as facet name, attributes, Rules, or
    # `ObjectType`. You can call this on all kinds of schema facets --
    # published, development, or applied.
    rest_operation get_facet, "GetFacet", ::AWS::CloudDirectory::GetFacetRequest, ::AWS::CloudDirectory::GetFacetResponse, "POST", "/amazonclouddirectory/2017-01-11/facet",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves attributes that are associated with a typed link.
    rest_operation get_link_attributes, "GetLinkAttributes", ::AWS::CloudDirectory::GetLinkAttributesRequest, ::AWS::CloudDirectory::GetLinkAttributesResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/attributes/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves attributes within a facet that are associated with an
    # object.
    rest_operation get_object_attributes, "GetObjectAttributes", ::AWS::CloudDirectory::GetObjectAttributesRequest, ::AWS::CloudDirectory::GetObjectAttributesResponse, "POST", "/amazonclouddirectory/2017-01-11/object/attributes/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves metadata about an object.
    rest_operation get_object_information, "GetObjectInformation", ::AWS::CloudDirectory::GetObjectInformationRequest, ::AWS::CloudDirectory::GetObjectInformationResponse, "POST", "/amazonclouddirectory/2017-01-11/object/information",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves a JSON representation of the schema. See [JSON Schema
    # Format](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_jsonformat.html#schemas_json)
    # for more information.
    rest_operation get_schema_as_json, "GetSchemaAsJson", ::AWS::CloudDirectory::GetSchemaAsJsonRequest, ::AWS::CloudDirectory::GetSchemaAsJsonResponse, "POST", "/amazonclouddirectory/2017-01-11/schema/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns the identity attribute order for a specific TypedLinkFacet.
    # For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation get_typed_link_facet_information, "GetTypedLinkFacetInformation", ::AWS::CloudDirectory::GetTypedLinkFacetInformationRequest, ::AWS::CloudDirectory::GetTypedLinkFacetInformationResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/facet/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists schema major versions applied to a directory. If `SchemaArn` is
    # provided, lists the minor version.
    rest_operation list_applied_schema_arns, "ListAppliedSchemaArns", ::AWS::CloudDirectory::ListAppliedSchemaArnsRequest, ::AWS::CloudDirectory::ListAppliedSchemaArnsResponse, "POST", "/amazonclouddirectory/2017-01-11/schema/applied",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists indices attached to the specified object.
    rest_operation list_attached_indices, "ListAttachedIndices", ::AWS::CloudDirectory::ListAttachedIndicesRequest, ::AWS::CloudDirectory::ListAttachedIndicesResponse, "POST", "/amazonclouddirectory/2017-01-11/object/indices",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves each Amazon Resource Name (ARN) of schemas in the
    # development state.
    rest_operation list_development_schema_arns, "ListDevelopmentSchemaArns", ::AWS::CloudDirectory::ListDevelopmentSchemaArnsRequest, ::AWS::CloudDirectory::ListDevelopmentSchemaArnsResponse, "POST", "/amazonclouddirectory/2017-01-11/schema/development",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists directories created within an account.
    rest_operation list_directories, "ListDirectories", ::AWS::CloudDirectory::ListDirectoriesRequest, ::AWS::CloudDirectory::ListDirectoriesResponse, "POST", "/amazonclouddirectory/2017-01-11/directory/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, RetryableConflictException, ValidationException]

    # Retrieves attributes attached to the facet.
    rest_operation list_facet_attributes, "ListFacetAttributes", ::AWS::CloudDirectory::ListFacetAttributesRequest, ::AWS::CloudDirectory::ListFacetAttributesResponse, "POST", "/amazonclouddirectory/2017-01-11/facet/attributes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves the names of facets that exist in a schema.
    rest_operation list_facet_names, "ListFacetNames", ::AWS::CloudDirectory::ListFacetNamesRequest, ::AWS::CloudDirectory::ListFacetNamesResponse, "POST", "/amazonclouddirectory/2017-01-11/facet/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns a paginated list of all the incoming TypedLinkSpecifier
    # information for an object. It also supports filtering by typed link
    # facet and identity attributes. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation list_incoming_typed_links, "ListIncomingTypedLinks", ::AWS::CloudDirectory::ListIncomingTypedLinksRequest, ::AWS::CloudDirectory::ListIncomingTypedLinksResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/incoming",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists objects attached to the specified index.
    rest_operation list_index, "ListIndex", ::AWS::CloudDirectory::ListIndexRequest, ::AWS::CloudDirectory::ListIndexResponse, "POST", "/amazonclouddirectory/2017-01-11/index/targets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, NotIndexException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists the major version families of each managed schema. If a major
    # version ARN is provided as SchemaArn, the minor version revisions in
    # that family are listed instead.
    rest_operation list_managed_schema_arns, "ListManagedSchemaArns", ::AWS::CloudDirectory::ListManagedSchemaArnsRequest, ::AWS::CloudDirectory::ListManagedSchemaArnsResponse, "POST", "/amazonclouddirectory/2017-01-11/schema/managed",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, ResourceNotFoundException, ValidationException]

    # Lists all attributes that are associated with an object.
    rest_operation list_object_attributes, "ListObjectAttributes", ::AWS::CloudDirectory::ListObjectAttributesRequest, ::AWS::CloudDirectory::ListObjectAttributesResponse, "POST", "/amazonclouddirectory/2017-01-11/object/attributes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns a paginated list of child objects that are associated with a
    # given object.
    rest_operation list_object_children, "ListObjectChildren", ::AWS::CloudDirectory::ListObjectChildrenRequest, ::AWS::CloudDirectory::ListObjectChildrenResponse, "POST", "/amazonclouddirectory/2017-01-11/object/children",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, NotNodeException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Retrieves all available parent paths for any object type such as node,
    # leaf node, policy node, and index node objects. For more information
    # about objects, see [Directory
    # Structure](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directorystructure.html).
    #
    # Use this API to evaluate all parents for an object. The call returns
    # all objects from the root of the directory up to the requested object.
    # The API returns the number of paths based on user-defined
    # `MaxResults`, in case there are multiple paths to the parent. The
    # order of the paths and nodes returned is consistent among multiple API
    # calls unless the objects are deleted or moved. Paths not leading to
    # the directory root are ignored from the target object.
    rest_operation list_object_parent_paths, "ListObjectParentPaths", ::AWS::CloudDirectory::ListObjectParentPathsRequest, ::AWS::CloudDirectory::ListObjectParentPathsResponse, "POST", "/amazonclouddirectory/2017-01-11/object/parentpaths",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists parent objects that are associated with a given object in
    # pagination fashion.
    rest_operation list_object_parents, "ListObjectParents", ::AWS::CloudDirectory::ListObjectParentsRequest, ::AWS::CloudDirectory::ListObjectParentsResponse, "POST", "/amazonclouddirectory/2017-01-11/object/parent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, CannotListParentOfRootException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns policies attached to an object in pagination fashion.
    rest_operation list_object_policies, "ListObjectPolicies", ::AWS::CloudDirectory::ListObjectPoliciesRequest, ::AWS::CloudDirectory::ListObjectPoliciesResponse, "POST", "/amazonclouddirectory/2017-01-11/object/policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns a paginated list of all the outgoing TypedLinkSpecifier
    # information for an object. It also supports filtering by typed link
    # facet and identity attributes. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation list_outgoing_typed_links, "ListOutgoingTypedLinks", ::AWS::CloudDirectory::ListOutgoingTypedLinksRequest, ::AWS::CloudDirectory::ListOutgoingTypedLinksResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/outgoing",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns all of the `ObjectIdentifiers` to which a given policy is
    # attached.
    rest_operation list_policy_attachments, "ListPolicyAttachments", ::AWS::CloudDirectory::ListPolicyAttachmentsRequest, ::AWS::CloudDirectory::ListPolicyAttachmentsResponse, "POST", "/amazonclouddirectory/2017-01-11/policy/attachment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, NotPolicyException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists the major version families of each published schema. If a major
    # version ARN is provided as `SchemaArn`, the minor version revisions in
    # that family are listed instead.
    rest_operation list_published_schema_arns, "ListPublishedSchemaArns", ::AWS::CloudDirectory::ListPublishedSchemaArnsRequest, ::AWS::CloudDirectory::ListPublishedSchemaArnsResponse, "POST", "/amazonclouddirectory/2017-01-11/schema/published",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns tags for a resource. Tagging is currently supported only for
    # directories with a limit of 50 tags per directory. All 50 tags are
    # returned for a given directory with this API call.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CloudDirectory::ListTagsForResourceRequest, ::AWS::CloudDirectory::ListTagsForResourceResponse, "POST", "/amazonclouddirectory/2017-01-11/tags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidTaggingRequestException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns a paginated list of all attribute definitions for a particular
    # TypedLinkFacet. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation list_typed_link_facet_attributes, "ListTypedLinkFacetAttributes", ::AWS::CloudDirectory::ListTypedLinkFacetAttributesRequest, ::AWS::CloudDirectory::ListTypedLinkFacetAttributesResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/facet/attributes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Returns a paginated list of `TypedLink` facet names for a particular
    # schema. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation list_typed_link_facet_names, "ListTypedLinkFacetNames", ::AWS::CloudDirectory::ListTypedLinkFacetNamesRequest, ::AWS::CloudDirectory::ListTypedLinkFacetNamesResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/facet/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Lists all policies from the root of the Directory to the object
    # specified. If there are no policies present, an empty list is
    # returned. If policies are present, and if some objects don't have the
    # policies attached, it returns the `ObjectIdentifier` for such objects.
    # If policies are present, it returns `ObjectIdentifier`, `policyId`,
    # and `policyType`. Paths that don't lead to the root from the target
    # object are ignored. For more information, see
    # [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
    rest_operation lookup_policy, "LookupPolicy", ::AWS::CloudDirectory::LookupPolicyRequest, ::AWS::CloudDirectory::LookupPolicyResponse, "POST", "/amazonclouddirectory/2017-01-11/policy/lookup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, InternalServiceException, InvalidArnException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Publishes a development schema with a major version and a recommended
    # minor version.
    rest_operation publish_schema, "PublishSchema", ::AWS::CloudDirectory::PublishSchemaRequest, ::AWS::CloudDirectory::PublishSchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/publish",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, SchemaAlreadyPublishedException, ValidationException]

    # Allows a schema to be updated using JSON upload. Only available for
    # development schemas. See [JSON Schema
    # Format](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_jsonformat.html#schemas_json)
    # for more information.
    rest_operation put_schema_from_json, "PutSchemaFromJson", ::AWS::CloudDirectory::PutSchemaFromJsonRequest, ::AWS::CloudDirectory::PutSchemaFromJsonResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/json",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidRuleException, InvalidSchemaDocException, LimitExceededException, RetryableConflictException, ValidationException]

    # Removes the specified facet from the specified object.
    rest_operation remove_facet_from_object, "RemoveFacetFromObject", ::AWS::CloudDirectory::RemoveFacetFromObjectRequest, ::AWS::CloudDirectory::RemoveFacetFromObjectResponse, "PUT", "/amazonclouddirectory/2017-01-11/object/facets/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # An API operation for adding tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::CloudDirectory::TagResourceRequest, ::AWS::CloudDirectory::TagResourceResponse, "PUT", "/amazonclouddirectory/2017-01-11/tags/add",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidTaggingRequestException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # An API operation for removing tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::CloudDirectory::UntagResourceRequest, ::AWS::CloudDirectory::UntagResourceResponse, "PUT", "/amazonclouddirectory/2017-01-11/tags/remove",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, InvalidTaggingRequestException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Does the following:
    #
    # - Adds new `Attributes`, `Rules`, or `ObjectTypes`.
    # - Updates existing `Attributes`, `Rules`, or `ObjectTypes`.
    # - Deletes existing `Attributes`, `Rules`, or `ObjectTypes`.
    rest_operation update_facet, "UpdateFacet", ::AWS::CloudDirectory::UpdateFacetRequest, ::AWS::CloudDirectory::UpdateFacetResponse, "PUT", "/amazonclouddirectory/2017-01-11/facet",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidFacetUpdateException, InvalidRuleException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Updates a given typed link’s attributes. Attributes to be updated
    # must not contribute to the typed link’s identity, as defined by its
    # `IdentityAttributeOrder`.
    rest_operation update_link_attributes, "UpdateLinkAttributes", ::AWS::CloudDirectory::UpdateLinkAttributesRequest, ::AWS::CloudDirectory::UpdateLinkAttributesResponse, "POST", "/amazonclouddirectory/2017-01-11/typedlink/attributes/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Updates a given object's attributes.
    rest_operation update_object_attributes, "UpdateObjectAttributes", ::AWS::CloudDirectory::UpdateObjectAttributesRequest, ::AWS::CloudDirectory::UpdateObjectAttributesResponse, "PUT", "/amazonclouddirectory/2017-01-11/object/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryNotEnabledException, FacetValidationException, InternalServiceException, InvalidArnException, LimitExceededException, LinkNameAlreadyInUseException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Updates the schema name with a new name. Only development schema names
    # can be updated.
    rest_operation update_schema, "UpdateSchema", ::AWS::CloudDirectory::UpdateSchemaRequest, ::AWS::CloudDirectory::UpdateSchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidArnException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Updates a TypedLinkFacet. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    rest_operation update_typed_link_facet, "UpdateTypedLinkFacet", ::AWS::CloudDirectory::UpdateTypedLinkFacetRequest, ::AWS::CloudDirectory::UpdateTypedLinkFacetResponse, "PUT", "/amazonclouddirectory/2017-01-11/typedlink/facet",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, FacetNotFoundException, FacetValidationException, InternalServiceException, InvalidArnException, InvalidFacetUpdateException, InvalidRuleException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    # Upgrades a single directory in-place using the `PublishedSchemaArn`
    # with schema updates found in `MinorVersion`. Backwards-compatible
    # minor version upgrades are instantaneously available for readers on
    # all objects in the directory. Note: This is a synchronous API call and
    # upgrades only one schema on a given directory per call. To upgrade
    # multiple directories from one schema, you would need to call this API
    # on each directory.
    rest_operation upgrade_applied_schema, "UpgradeAppliedSchema", ::AWS::CloudDirectory::UpgradeAppliedSchemaRequest, ::AWS::CloudDirectory::UpgradeAppliedSchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/upgradeapplied",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IncompatibleSchemaException, InternalServiceException, InvalidArnException, InvalidAttachmentException, ResourceNotFoundException, RetryableConflictException, SchemaAlreadyExistsException, ValidationException]

    # Upgrades a published schema under a new minor version revision using
    # the current contents of `DevelopmentSchemaArn`.
    rest_operation upgrade_published_schema, "UpgradePublishedSchema", ::AWS::CloudDirectory::UpgradePublishedSchemaRequest, ::AWS::CloudDirectory::UpgradePublishedSchemaResponse, "PUT", "/amazonclouddirectory/2017-01-11/schema/upgradepublished",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IncompatibleSchemaException, InternalServiceException, InvalidArnException, InvalidAttachmentException, LimitExceededException, ResourceNotFoundException, RetryableConflictException, ValidationException]

    def list_applied_schema_arns_pages(input : ListAppliedSchemaArnsRequest) : ::Iterator(ListAppliedSchemaArnsResponse)
      Paginators::ListAppliedSchemaArns.new(self, input)
    end

    define_kwargs_overload(:list_applied_schema_arns_pages, ListAppliedSchemaArnsRequest, ::Iterator(ListAppliedSchemaArnsResponse))

    def list_applied_schema_arns_each_item(input : ListAppliedSchemaArnsRequest) : ::Iterator(::String)
      list_applied_schema_arns_pages(input).flat_map do |page|
        page.schema_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applied_schema_arns_each_item, ListAppliedSchemaArnsRequest, ::Iterator(::String))

    def list_attached_indices_pages(input : ListAttachedIndicesRequest) : ::Iterator(ListAttachedIndicesResponse)
      Paginators::ListAttachedIndices.new(self, input)
    end

    define_kwargs_overload(:list_attached_indices_pages, ListAttachedIndicesRequest, ::Iterator(ListAttachedIndicesResponse))

    def list_attached_indices_each_item(input : ListAttachedIndicesRequest) : ::Iterator(IndexAttachment)
      list_attached_indices_pages(input).flat_map do |page|
        page.index_attachments || ::Array(IndexAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_indices_each_item, ListAttachedIndicesRequest, ::Iterator(IndexAttachment))

    def list_development_schema_arns_pages(input : ListDevelopmentSchemaArnsRequest) : ::Iterator(ListDevelopmentSchemaArnsResponse)
      Paginators::ListDevelopmentSchemaArns.new(self, input)
    end

    define_kwargs_overload(:list_development_schema_arns_pages, ListDevelopmentSchemaArnsRequest, ::Iterator(ListDevelopmentSchemaArnsResponse))

    def list_development_schema_arns_each_item(input : ListDevelopmentSchemaArnsRequest) : ::Iterator(::String)
      list_development_schema_arns_pages(input).flat_map do |page|
        page.schema_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_development_schema_arns_each_item, ListDevelopmentSchemaArnsRequest, ::Iterator(::String))

    def list_directories_pages(input : ListDirectoriesRequest) : ::Iterator(ListDirectoriesResponse)
      Paginators::ListDirectories.new(self, input)
    end

    define_kwargs_overload(:list_directories_pages, ListDirectoriesRequest, ::Iterator(ListDirectoriesResponse))

    def list_directories_each_item(input : ListDirectoriesRequest) : ::Iterator(Directory)
      list_directories_pages(input).flat_map do |page|
        page.directories || ::Array(Directory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_directories_each_item, ListDirectoriesRequest, ::Iterator(Directory))

    def list_facet_attributes_pages(input : ListFacetAttributesRequest) : ::Iterator(ListFacetAttributesResponse)
      Paginators::ListFacetAttributes.new(self, input)
    end

    define_kwargs_overload(:list_facet_attributes_pages, ListFacetAttributesRequest, ::Iterator(ListFacetAttributesResponse))

    def list_facet_attributes_each_item(input : ListFacetAttributesRequest) : ::Iterator(FacetAttribute)
      list_facet_attributes_pages(input).flat_map do |page|
        page.attributes || ::Array(FacetAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_facet_attributes_each_item, ListFacetAttributesRequest, ::Iterator(FacetAttribute))

    def list_facet_names_pages(input : ListFacetNamesRequest) : ::Iterator(ListFacetNamesResponse)
      Paginators::ListFacetNames.new(self, input)
    end

    define_kwargs_overload(:list_facet_names_pages, ListFacetNamesRequest, ::Iterator(ListFacetNamesResponse))

    def list_facet_names_each_item(input : ListFacetNamesRequest) : ::Iterator(::String)
      list_facet_names_pages(input).flat_map do |page|
        page.facet_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_facet_names_each_item, ListFacetNamesRequest, ::Iterator(::String))

    def list_index_pages(input : ListIndexRequest) : ::Iterator(ListIndexResponse)
      Paginators::ListIndex.new(self, input)
    end

    define_kwargs_overload(:list_index_pages, ListIndexRequest, ::Iterator(ListIndexResponse))

    def list_index_each_item(input : ListIndexRequest) : ::Iterator(IndexAttachment)
      list_index_pages(input).flat_map do |page|
        page.index_attachments || ::Array(IndexAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_index_each_item, ListIndexRequest, ::Iterator(IndexAttachment))

    def list_managed_schema_arns_pages(input : ListManagedSchemaArnsRequest) : ::Iterator(ListManagedSchemaArnsResponse)
      Paginators::ListManagedSchemaArns.new(self, input)
    end

    define_kwargs_overload(:list_managed_schema_arns_pages, ListManagedSchemaArnsRequest, ::Iterator(ListManagedSchemaArnsResponse))

    def list_managed_schema_arns_each_item(input : ListManagedSchemaArnsRequest) : ::Iterator(::String)
      list_managed_schema_arns_pages(input).flat_map do |page|
        page.schema_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_schema_arns_each_item, ListManagedSchemaArnsRequest, ::Iterator(::String))

    def list_object_attributes_pages(input : ListObjectAttributesRequest) : ::Iterator(ListObjectAttributesResponse)
      Paginators::ListObjectAttributes.new(self, input)
    end

    define_kwargs_overload(:list_object_attributes_pages, ListObjectAttributesRequest, ::Iterator(ListObjectAttributesResponse))

    def list_object_attributes_each_item(input : ListObjectAttributesRequest) : ::Iterator(AttributeKeyAndValue)
      list_object_attributes_pages(input).flat_map do |page|
        page.attributes || ::Array(AttributeKeyAndValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_object_attributes_each_item, ListObjectAttributesRequest, ::Iterator(AttributeKeyAndValue))

    def list_object_children_pages(input : ListObjectChildrenRequest) : ::Iterator(ListObjectChildrenResponse)
      Paginators::ListObjectChildren.new(self, input)
    end

    define_kwargs_overload(:list_object_children_pages, ListObjectChildrenRequest, ::Iterator(ListObjectChildrenResponse))

    def list_object_parent_paths_pages(input : ListObjectParentPathsRequest) : ::Iterator(ListObjectParentPathsResponse)
      Paginators::ListObjectParentPaths.new(self, input)
    end

    define_kwargs_overload(:list_object_parent_paths_pages, ListObjectParentPathsRequest, ::Iterator(ListObjectParentPathsResponse))

    def list_object_parent_paths_each_item(input : ListObjectParentPathsRequest) : ::Iterator(PathToObjectIdentifiers)
      list_object_parent_paths_pages(input).flat_map do |page|
        page.path_to_object_identifiers_list || ::Array(PathToObjectIdentifiers?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_object_parent_paths_each_item, ListObjectParentPathsRequest, ::Iterator(PathToObjectIdentifiers))

    def list_object_parents_pages(input : ListObjectParentsRequest) : ::Iterator(ListObjectParentsResponse)
      Paginators::ListObjectParents.new(self, input)
    end

    define_kwargs_overload(:list_object_parents_pages, ListObjectParentsRequest, ::Iterator(ListObjectParentsResponse))

    def list_object_parents_each_item(input : ListObjectParentsRequest) : ::Iterator(ObjectIdentifierAndLinkNameTuple)
      list_object_parents_pages(input).flat_map do |page|
        page.parent_links || ::Array(ObjectIdentifierAndLinkNameTuple?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_object_parents_each_item, ListObjectParentsRequest, ::Iterator(ObjectIdentifierAndLinkNameTuple))

    def list_object_policies_pages(input : ListObjectPoliciesRequest) : ::Iterator(ListObjectPoliciesResponse)
      Paginators::ListObjectPolicies.new(self, input)
    end

    define_kwargs_overload(:list_object_policies_pages, ListObjectPoliciesRequest, ::Iterator(ListObjectPoliciesResponse))

    def list_object_policies_each_item(input : ListObjectPoliciesRequest) : ::Iterator(::String)
      list_object_policies_pages(input).flat_map do |page|
        page.attached_policy_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_object_policies_each_item, ListObjectPoliciesRequest, ::Iterator(::String))

    def list_policy_attachments_pages(input : ListPolicyAttachmentsRequest) : ::Iterator(ListPolicyAttachmentsResponse)
      Paginators::ListPolicyAttachments.new(self, input)
    end

    define_kwargs_overload(:list_policy_attachments_pages, ListPolicyAttachmentsRequest, ::Iterator(ListPolicyAttachmentsResponse))

    def list_policy_attachments_each_item(input : ListPolicyAttachmentsRequest) : ::Iterator(::String)
      list_policy_attachments_pages(input).flat_map do |page|
        page.object_identifiers || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_attachments_each_item, ListPolicyAttachmentsRequest, ::Iterator(::String))

    def list_published_schema_arns_pages(input : ListPublishedSchemaArnsRequest) : ::Iterator(ListPublishedSchemaArnsResponse)
      Paginators::ListPublishedSchemaArns.new(self, input)
    end

    define_kwargs_overload(:list_published_schema_arns_pages, ListPublishedSchemaArnsRequest, ::Iterator(ListPublishedSchemaArnsResponse))

    def list_published_schema_arns_each_item(input : ListPublishedSchemaArnsRequest) : ::Iterator(::String)
      list_published_schema_arns_pages(input).flat_map do |page|
        page.schema_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_published_schema_arns_each_item, ListPublishedSchemaArnsRequest, ::Iterator(::String))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_typed_link_facet_attributes_pages(input : ListTypedLinkFacetAttributesRequest) : ::Iterator(ListTypedLinkFacetAttributesResponse)
      Paginators::ListTypedLinkFacetAttributes.new(self, input)
    end

    define_kwargs_overload(:list_typed_link_facet_attributes_pages, ListTypedLinkFacetAttributesRequest, ::Iterator(ListTypedLinkFacetAttributesResponse))

    def list_typed_link_facet_attributes_each_item(input : ListTypedLinkFacetAttributesRequest) : ::Iterator(TypedLinkAttributeDefinition)
      list_typed_link_facet_attributes_pages(input).flat_map do |page|
        page.attributes || ::Array(TypedLinkAttributeDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_typed_link_facet_attributes_each_item, ListTypedLinkFacetAttributesRequest, ::Iterator(TypedLinkAttributeDefinition))

    def list_typed_link_facet_names_pages(input : ListTypedLinkFacetNamesRequest) : ::Iterator(ListTypedLinkFacetNamesResponse)
      Paginators::ListTypedLinkFacetNames.new(self, input)
    end

    define_kwargs_overload(:list_typed_link_facet_names_pages, ListTypedLinkFacetNamesRequest, ::Iterator(ListTypedLinkFacetNamesResponse))

    def list_typed_link_facet_names_each_item(input : ListTypedLinkFacetNamesRequest) : ::Iterator(::String)
      list_typed_link_facet_names_pages(input).flat_map do |page|
        page.facet_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_typed_link_facet_names_each_item, ListTypedLinkFacetNamesRequest, ::Iterator(::String))

    def lookup_policy_pages(input : LookupPolicyRequest) : ::Iterator(LookupPolicyResponse)
      Paginators::LookupPolicy.new(self, input)
    end

    define_kwargs_overload(:lookup_policy_pages, LookupPolicyRequest, ::Iterator(LookupPolicyResponse))

    def lookup_policy_each_item(input : LookupPolicyRequest) : ::Iterator(PolicyToPath)
      lookup_policy_pages(input).flat_map do |page|
        page.policy_to_path_list || ::Array(PolicyToPath?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:lookup_policy_each_item, LookupPolicyRequest, ::Iterator(PolicyToPath))
    OPERATIONS = {
      {name: :add_facet_to_object, input: AddFacetToObjectRequest, output: AddFacetToObjectResponse, kind: :request},
      {name: :apply_schema, input: ApplySchemaRequest, output: ApplySchemaResponse, kind: :request},
      {name: :attach_object, input: AttachObjectRequest, output: AttachObjectResponse, kind: :request},
      {name: :attach_policy, input: AttachPolicyRequest, output: AttachPolicyResponse, kind: :request},
      {name: :attach_to_index, input: AttachToIndexRequest, output: AttachToIndexResponse, kind: :request},
      {name: :attach_typed_link, input: AttachTypedLinkRequest, output: AttachTypedLinkResponse, kind: :request},
      {name: :batch_read, input: BatchReadRequest, output: BatchReadResponse, kind: :request},
      {name: :batch_write, input: BatchWriteRequest, output: BatchWriteResponse, kind: :request},
      {name: :create_directory, input: CreateDirectoryRequest, output: CreateDirectoryResponse, kind: :request},
      {name: :create_facet, input: CreateFacetRequest, output: CreateFacetResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :create_object, input: CreateObjectRequest, output: CreateObjectResponse, kind: :request},
      {name: :create_schema, input: CreateSchemaRequest, output: CreateSchemaResponse, kind: :request},
      {name: :create_typed_link_facet, input: CreateTypedLinkFacetRequest, output: CreateTypedLinkFacetResponse, kind: :request},
      {name: :delete_directory, input: DeleteDirectoryRequest, output: DeleteDirectoryResponse, kind: :request},
      {name: :delete_facet, input: DeleteFacetRequest, output: DeleteFacetResponse, kind: :request},
      {name: :delete_object, input: DeleteObjectRequest, output: DeleteObjectResponse, kind: :request},
      {name: :delete_schema, input: DeleteSchemaRequest, output: DeleteSchemaResponse, kind: :request},
      {name: :delete_typed_link_facet, input: DeleteTypedLinkFacetRequest, output: DeleteTypedLinkFacetResponse, kind: :request},
      {name: :detach_from_index, input: DetachFromIndexRequest, output: DetachFromIndexResponse, kind: :request},
      {name: :detach_object, input: DetachObjectRequest, output: DetachObjectResponse, kind: :request},
      {name: :detach_policy, input: DetachPolicyRequest, output: DetachPolicyResponse, kind: :request},
      {name: :detach_typed_link, input: DetachTypedLinkRequest, output: Nil, kind: :request},
      {name: :disable_directory, input: DisableDirectoryRequest, output: DisableDirectoryResponse, kind: :request},
      {name: :enable_directory, input: EnableDirectoryRequest, output: EnableDirectoryResponse, kind: :request},
      {name: :get_applied_schema_version, input: GetAppliedSchemaVersionRequest, output: GetAppliedSchemaVersionResponse, kind: :request},
      {name: :get_directory, input: GetDirectoryRequest, output: GetDirectoryResponse, kind: :request},
      {name: :get_facet, input: GetFacetRequest, output: GetFacetResponse, kind: :request},
      {name: :get_link_attributes, input: GetLinkAttributesRequest, output: GetLinkAttributesResponse, kind: :request},
      {name: :get_object_attributes, input: GetObjectAttributesRequest, output: GetObjectAttributesResponse, kind: :request},
      {name: :get_object_information, input: GetObjectInformationRequest, output: GetObjectInformationResponse, kind: :request},
      {name: :get_schema_as_json, input: GetSchemaAsJsonRequest, output: GetSchemaAsJsonResponse, kind: :request},
      {name: :get_typed_link_facet_information, input: GetTypedLinkFacetInformationRequest, output: GetTypedLinkFacetInformationResponse, kind: :request},
      {name: :list_applied_schema_arns, input: ListAppliedSchemaArnsRequest, output: ListAppliedSchemaArnsResponse, kind: :request},
      {name: :list_attached_indices, input: ListAttachedIndicesRequest, output: ListAttachedIndicesResponse, kind: :request},
      {name: :list_development_schema_arns, input: ListDevelopmentSchemaArnsRequest, output: ListDevelopmentSchemaArnsResponse, kind: :request},
      {name: :list_directories, input: ListDirectoriesRequest, output: ListDirectoriesResponse, kind: :request},
      {name: :list_facet_attributes, input: ListFacetAttributesRequest, output: ListFacetAttributesResponse, kind: :request},
      {name: :list_facet_names, input: ListFacetNamesRequest, output: ListFacetNamesResponse, kind: :request},
      {name: :list_incoming_typed_links, input: ListIncomingTypedLinksRequest, output: ListIncomingTypedLinksResponse, kind: :request},
      {name: :list_index, input: ListIndexRequest, output: ListIndexResponse, kind: :request},
      {name: :list_managed_schema_arns, input: ListManagedSchemaArnsRequest, output: ListManagedSchemaArnsResponse, kind: :request},
      {name: :list_object_attributes, input: ListObjectAttributesRequest, output: ListObjectAttributesResponse, kind: :request},
      {name: :list_object_children, input: ListObjectChildrenRequest, output: ListObjectChildrenResponse, kind: :request},
      {name: :list_object_parent_paths, input: ListObjectParentPathsRequest, output: ListObjectParentPathsResponse, kind: :request},
      {name: :list_object_parents, input: ListObjectParentsRequest, output: ListObjectParentsResponse, kind: :request},
      {name: :list_object_policies, input: ListObjectPoliciesRequest, output: ListObjectPoliciesResponse, kind: :request},
      {name: :list_outgoing_typed_links, input: ListOutgoingTypedLinksRequest, output: ListOutgoingTypedLinksResponse, kind: :request},
      {name: :list_policy_attachments, input: ListPolicyAttachmentsRequest, output: ListPolicyAttachmentsResponse, kind: :request},
      {name: :list_published_schema_arns, input: ListPublishedSchemaArnsRequest, output: ListPublishedSchemaArnsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_typed_link_facet_attributes, input: ListTypedLinkFacetAttributesRequest, output: ListTypedLinkFacetAttributesResponse, kind: :request},
      {name: :list_typed_link_facet_names, input: ListTypedLinkFacetNamesRequest, output: ListTypedLinkFacetNamesResponse, kind: :request},
      {name: :lookup_policy, input: LookupPolicyRequest, output: LookupPolicyResponse, kind: :request},
      {name: :publish_schema, input: PublishSchemaRequest, output: PublishSchemaResponse, kind: :request},
      {name: :put_schema_from_json, input: PutSchemaFromJsonRequest, output: PutSchemaFromJsonResponse, kind: :request},
      {name: :remove_facet_from_object, input: RemoveFacetFromObjectRequest, output: RemoveFacetFromObjectResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_facet, input: UpdateFacetRequest, output: UpdateFacetResponse, kind: :request},
      {name: :update_link_attributes, input: UpdateLinkAttributesRequest, output: UpdateLinkAttributesResponse, kind: :request},
      {name: :update_object_attributes, input: UpdateObjectAttributesRequest, output: UpdateObjectAttributesResponse, kind: :request},
      {name: :update_schema, input: UpdateSchemaRequest, output: UpdateSchemaResponse, kind: :request},
      {name: :update_typed_link_facet, input: UpdateTypedLinkFacetRequest, output: UpdateTypedLinkFacetResponse, kind: :request},
      {name: :upgrade_applied_schema, input: UpgradeAppliedSchemaRequest, output: UpgradeAppliedSchemaResponse, kind: :request},
      {name: :upgrade_published_schema, input: UpgradePublishedSchemaRequest, output: UpgradePublishedSchemaResponse, kind: :request},
    }
  end
end
