require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudDirectory
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access denied or directory not found. Either you don't have permissions
  # for this directory or the directory does not exist. Try calling
  # ListDirectories and check your permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AddFacetToObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Identifiers for the facet that you are adding to the object. See
    # SchemaFacet for details.
    member schema_facet : AWS::CloudDirectory::SchemaFacet, "SchemaFacet", required: true

    # Attributes on the facet that you are adding to the object.
    member object_attribute_list : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "ObjectAttributeList"

    # **Required.**
    # A reference to the object you are adding the specified facet to.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  class AddFacetToObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ApplySchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Published schema Amazon Resource Name (ARN) that needs to be copied.
    # For more information, see arns.
    member published_schema_arn : ::String, "PublishedSchemaArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # into which the schema is copied. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class ApplySchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The applied schema ARN that is associated with the copied schema in
    # the Directory. You can use this ARN to describe the schema information
    # applied on this directory. For more information, see arns.
    member applied_schema_arn : ::String, "AppliedSchemaArn"

    # The ARN that is associated with the Directory. For more information,
    # see arns.
    member directory_arn : ::String, "DirectoryArn"

    define_shape_methods
  end

  class AttachObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) that is associated with the Directory where
    # both objects reside. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The parent object reference.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference", required: true

    # **Required.**
    # The child object reference to be attached to the object.
    member child_reference : AWS::CloudDirectory::ObjectReference, "ChildReference", required: true

    # **Required.**
    # The link name with which the child object is attached to the parent.
    member link_name : ::String, "LinkName", required: true

    define_shape_methods
  end

  class AttachObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attached `ObjectIdentifier`, which is the child
    # `ObjectIdentifier`.
    member attached_object_identifier : ::String, "AttachedObjectIdentifier"

    define_shape_methods
  end

  class AttachPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where both objects reside. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that is associated with the policy object.
    member policy_reference : AWS::CloudDirectory::ObjectReference, "PolicyReference", required: true

    # **Required.**
    # The reference that identifies the object to which the policy will be
    # attached.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  class AttachPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AttachToIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the directory where the object and
    # index exist.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A reference to the index that you are attaching the object to.
    member index_reference : AWS::CloudDirectory::ObjectReference, "IndexReference", required: true

    # **Required.**
    # A reference to the object that you are attaching to the index.
    member target_reference : AWS::CloudDirectory::ObjectReference, "TargetReference", required: true

    define_shape_methods
  end

  class AttachToIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the object that was attached to the index.
    member attached_object_identifier : ::String, "AttachedObjectIdentifier"

    define_shape_methods
  end

  class AttachTypedLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the directory where you want to
    # attach the typed link.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Identifies the source object that the typed link will attach to.
    member source_object_reference : AWS::CloudDirectory::ObjectReference, "SourceObjectReference", required: true

    # **Required.**
    # Identifies the target object that the typed link will attach to.
    member target_object_reference : AWS::CloudDirectory::ObjectReference, "TargetObjectReference", required: true

    # **Required.**
    # Identifies the typed link facet that is associated with the typed
    # link.
    member typed_link_facet : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "TypedLinkFacet", required: true

    # **Required.**
    # A set of attributes that are associated with the typed link.
    member attributes : ::Array(AWS::CloudDirectory::AttributeNameAndValue), "Attributes", required: true

    define_shape_methods
  end

  class AttachTypedLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a typed link specifier as output.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier"

    define_shape_methods
  end

  # A unique identifier for an attribute.
  class AttributeKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the schema that contains the facet
    # and attribute.
    member schema_arn : ::String, "SchemaArn", required: true

    # **Required.**
    # The name of the facet that the attribute exists within.
    member facet_name : ::String, "FacetName", required: true

    # **Required.**
    # The name of the attribute.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # The combination of an attribute key and an attribute value.
  class AttributeKeyAndValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the attribute.
    member key : AWS::CloudDirectory::AttributeKey, "Key", required: true

    # **Required.**
    # The value of the attribute.
    member value : AWS::CloudDirectory::TypedAttributeValue::Type, "Value", converter: AWS::CloudDirectory::TypedAttributeValue, required: true

    define_shape_methods
  end

  # Identifies the attribute name and value for a typed link.
  class AttributeNameAndValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute name of the typed link.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The value for the typed link.
    member value : AWS::CloudDirectory::TypedAttributeValue::Type, "Value", converter: AWS::CloudDirectory::TypedAttributeValue, required: true

    define_shape_methods
  end

  # Represents the output of a batch add facet to object operation.
  class BatchAddFacetToObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents the facet being added to the object.
    member schema_facet : AWS::CloudDirectory::SchemaFacet, "SchemaFacet", required: true

    # **Required.**
    # The attributes to set on the object.
    member object_attribute_list : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "ObjectAttributeList", required: true

    # **Required.**
    # A reference to the object being mutated.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  # The result of a batch add facet to object operation.
  class BatchAddFacetToObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the output of an AttachObject operation.
  class BatchAttachObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The parent object reference.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference", required: true

    # **Required.**
    # The child object reference that is to be attached to the object.
    member child_reference : AWS::CloudDirectory::ObjectReference, "ChildReference", required: true

    # **Required.**
    # The name of the link.
    member link_name : ::String, "LinkName", required: true

    define_shape_methods
  end

  # Represents the output batch AttachObject response operation.
  class BatchAttachObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the object that has been attached.
    member attached_object_identifier : ::String, "attachedObjectIdentifier"

    define_shape_methods
  end

  # Attaches a policy object to a regular object inside a BatchRead
  # operation. For more information, see AttachPolicy and
  # BatchReadRequest$Operations.
  class BatchAttachPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that is associated with the policy object.
    member policy_reference : AWS::CloudDirectory::ObjectReference, "PolicyReference", required: true

    # **Required.**
    # The reference that identifies the object to which the policy will be
    # attached.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  # Represents the output of an AttachPolicy response operation.
  class BatchAttachPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Attaches the specified object to the specified index inside a BatchRead
  # operation. For more information, see AttachToIndex and
  # BatchReadRequest$Operations.
  class BatchAttachToIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to the index that you are attaching the object to.
    member index_reference : AWS::CloudDirectory::ObjectReference, "IndexReference", required: true

    # **Required.**
    # A reference to the object that you are attaching to the index.
    member target_reference : AWS::CloudDirectory::ObjectReference, "TargetReference", required: true

    define_shape_methods
  end

  # Represents the output of a AttachToIndex response operation.
  class BatchAttachToIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the object that was attached to the index.
    member attached_object_identifier : ::String, "AttachedObjectIdentifier"

    define_shape_methods
  end

  # Attaches a typed link to a specified source and target object inside a
  # BatchRead operation. For more information, see AttachTypedLink and
  # BatchReadRequest$Operations.
  class BatchAttachTypedLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the source object that the typed link will attach to.
    member source_object_reference : AWS::CloudDirectory::ObjectReference, "SourceObjectReference", required: true

    # **Required.**
    # Identifies the target object that the typed link will attach to.
    member target_object_reference : AWS::CloudDirectory::ObjectReference, "TargetObjectReference", required: true

    # **Required.**
    # Identifies the typed link facet that is associated with the typed
    # link.
    member typed_link_facet : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "TypedLinkFacet", required: true

    # **Required.**
    # A set of attributes that are associated with the typed link.
    member attributes : ::Array(AWS::CloudDirectory::AttributeNameAndValue), "Attributes", required: true

    define_shape_methods
  end

  # Represents the output of a AttachTypedLink response operation.
  class BatchAttachTypedLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a typed link specifier as output.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier"

    define_shape_methods
  end

  # Creates an index object inside of a BatchRead operation. For more
  # information, see CreateIndex and BatchReadRequest$Operations.
  class BatchCreateIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the attributes that should be indexed on. Currently only a
    # single attribute is supported.
    member ordered_indexed_attribute_list : ::Array(AWS::CloudDirectory::AttributeKey), "OrderedIndexedAttributeList", required: true

    # **Required.**
    # Indicates whether the attribute that is being indexed has unique
    # values or not.
    member is_unique : ::Bool, "IsUnique", default: false, required: true

    # A reference to the parent object that contains the index object.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference"

    # The name of the link between the parent object and the index object.
    member link_name : ::String, "LinkName"

    # The batch reference name. See [Transaction
    # Support](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/transaction_support.html)
    # for more information.
    member batch_reference_name : ::String, "BatchReferenceName"

    define_shape_methods
  end

  # Represents the output of a CreateIndex response operation.
  class BatchCreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the index created by this operation.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  # Represents the output of a CreateObject operation.
  class BatchCreateObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of `FacetArns` that will be associated with the object. For
    # more information, see arns.
    member schema_facet : ::Array(AWS::CloudDirectory::SchemaFacet), "SchemaFacet", required: true

    # **Required.**
    # An attribute map, which contains an attribute ARN as the key and
    # attribute value as the map value.
    member object_attribute_list : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "ObjectAttributeList", required: true

    # If specified, the parent reference to which this object will be
    # attached.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference"

    # The name of the link.
    member link_name : ::String, "LinkName"

    # The batch reference name. See [Transaction
    # Support](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/transaction_support.html)
    # for more information.
    member batch_reference_name : ::String, "BatchReferenceName"

    define_shape_methods
  end

  # Represents the output of a CreateObject response operation.
  class BatchCreateObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that is associated with the object.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  # Represents the output of a DeleteObject operation.
  class BatchDeleteObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that identifies the object.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  # Represents the output of a DeleteObject response operation.
  class BatchDeleteObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Detaches the specified object from the specified index inside a
  # BatchRead operation. For more information, see DetachFromIndex and
  # BatchReadRequest$Operations.
  class BatchDetachFromIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to the index object.
    member index_reference : AWS::CloudDirectory::ObjectReference, "IndexReference", required: true

    # **Required.**
    # A reference to the object being detached from the index.
    member target_reference : AWS::CloudDirectory::ObjectReference, "TargetReference", required: true

    define_shape_methods
  end

  # Represents the output of a DetachFromIndex response operation.
  class BatchDetachFromIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the object that was detached from the index.
    member detached_object_identifier : ::String, "DetachedObjectIdentifier"

    define_shape_methods
  end

  # Represents the output of a DetachObject operation.
  class BatchDetachObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Parent reference from which the object with the specified link name is
    # detached.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference", required: true

    # **Required.**
    # The name of the link.
    member link_name : ::String, "LinkName", required: true

    # The batch reference name. See [Transaction
    # Support](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/transaction_support.html)
    # for more information.
    member batch_reference_name : ::String, "BatchReferenceName"

    define_shape_methods
  end

  # Represents the output of a DetachObject response operation.
  class BatchDetachObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the detached object.
    member detached_object_identifier : ::String, "detachedObjectIdentifier"

    define_shape_methods
  end

  # Detaches the specified policy from the specified directory inside a
  # BatchWrite operation. For more information, see DetachPolicy and
  # BatchWriteRequest$Operations.
  class BatchDetachPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Reference that identifies the policy object.
    member policy_reference : AWS::CloudDirectory::ObjectReference, "PolicyReference", required: true

    # **Required.**
    # Reference that identifies the object whose policy object will be
    # detached.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  # Represents the output of a DetachPolicy response operation.
  class BatchDetachPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Detaches a typed link from a specified source and target object inside a
  # BatchRead operation. For more information, see DetachTypedLink and
  # BatchReadRequest$Operations.
  class BatchDetachTypedLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Used to accept a typed link specifier as input.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier", required: true

    define_shape_methods
  end

  # Represents the output of a DetachTypedLink response operation.
  class BatchDetachTypedLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Retrieves attributes that are associated with a typed link inside a
  # BatchRead operation. For more information, see GetLinkAttributes and
  # BatchReadRequest$Operations.
  class BatchGetLinkAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Allows a typed link specifier to be accepted as input.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier", required: true

    # **Required.**
    # A list of attribute names whose values will be retrieved.
    member attribute_names : ::Array(::String), "AttributeNames", required: true

    define_shape_methods
  end

  # Represents the output of a GetLinkAttributes response operation.
  class BatchGetLinkAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes that are associated with the typed link.
    member attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "Attributes"

    define_shape_methods
  end

  # Retrieves attributes within a facet that are associated with an object
  # inside an BatchRead operation. For more information, see
  # GetObjectAttributes and BatchReadRequest$Operations.
  class BatchGetObjectAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Reference that identifies the object whose attributes will be
    # retrieved.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # **Required.**
    # Identifier for the facet whose attributes will be retrieved. See
    # SchemaFacet for details.
    member schema_facet : AWS::CloudDirectory::SchemaFacet, "SchemaFacet", required: true

    # **Required.**
    # List of attribute names whose values will be retrieved.
    member attribute_names : ::Array(::String), "AttributeNames", required: true

    define_shape_methods
  end

  # Represents the output of a GetObjectAttributes response operation.
  class BatchGetObjectAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute values that are associated with an object.
    member attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "Attributes"

    define_shape_methods
  end

  # Retrieves metadata about an object inside a BatchRead operation. For
  # more information, see GetObjectInformation and
  # BatchReadRequest$Operations.
  class BatchGetObjectInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to the object.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  # Represents the output of a GetObjectInformation response operation.
  class BatchGetObjectInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The facets attached to the specified object.
    member schema_facets : ::Array(AWS::CloudDirectory::SchemaFacet), "SchemaFacets"

    # The `ObjectIdentifier` of the specified object.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  # Lists indices attached to an object inside a BatchRead operation. For
  # more information, see ListAttachedIndices and
  # BatchReadRequest$Operations.
  class BatchListAttachedIndices
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to the object that has indices attached.
    member target_reference : AWS::CloudDirectory::ObjectReference, "TargetReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListAttachedIndices response operation.
  class BatchListAttachedIndicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The indices attached to the specified object.
    member index_attachments : ::Array(AWS::CloudDirectory::IndexAttachment), "IndexAttachments"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns a paginated list of all the incoming TypedLinkSpecifier
  # information for an object inside a BatchRead operation. For more
  # information, see ListIncomingTypedLinks and BatchReadRequest$Operations.
  class BatchListIncomingTypedLinks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that identifies the object whose attributes will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # Provides range filters for multiple attributes. When providing ranges
    # to typed link selection, any inexact ranges must be specified at the
    # end. Any attributes that do not have a range specified are presumed to
    # match the entire range.
    member filter_attribute_ranges : ::Array(AWS::CloudDirectory::TypedLinkAttributeRange), "FilterAttributeRanges"

    # Filters are interpreted in the order of the attributes on the typed
    # link facet, not the order in which they are supplied to any API calls.
    member filter_typed_link : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "FilterTypedLink"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListIncomingTypedLinks response operation.
  class BatchListIncomingTypedLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns one or more typed link specifiers as output.
    member link_specifiers : ::Array(AWS::CloudDirectory::TypedLinkSpecifier), "LinkSpecifiers"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Lists objects attached to the specified index inside a BatchRead
  # operation. For more information, see ListIndex and
  # BatchReadRequest$Operations.
  class BatchListIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference to the index to list.
    member index_reference : AWS::CloudDirectory::ObjectReference, "IndexReference", required: true

    # Specifies the ranges of indexed values that you want to query.
    member ranges_on_indexed_values : ::Array(AWS::CloudDirectory::ObjectAttributeRange), "RangesOnIndexedValues"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the output of a ListIndex response operation.
  class BatchListIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The objects and indexed values attached to the index.
    member index_attachments : ::Array(AWS::CloudDirectory::IndexAttachment), "IndexAttachments"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the output of a ListObjectAttributes operation.
  class BatchListObjectAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Reference of the object whose attributes need to be listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    # Used to filter the list of object attributes that are associated with
    # a certain facet.
    member facet_filter : AWS::CloudDirectory::SchemaFacet, "FacetFilter"

    define_shape_methods
  end

  # Represents the output of a ListObjectAttributes response operation.
  class BatchListObjectAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes map that is associated with the object. `AttributeArn`
    # is the key; attribute value is the value.
    member attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "Attributes"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the output of a ListObjectChildren operation.
  class BatchListObjectChildren
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Reference of the object for which child objects are being listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # Maximum number of items to be retrieved in a single call. This is an
    # approximate number.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListObjectChildren response operation.
  class BatchListObjectChildrenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The children structure, which is a map with the key as the `LinkName`
    # and `ObjectIdentifier` as the value.
    member children : ::Hash(::String, ::String), "Children"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Retrieves all available parent paths for any object type such as node,
  # leaf node, policy node, and index node objects inside a BatchRead
  # operation. For more information, see ListObjectParentPaths and
  # BatchReadRequest$Operations.
  class BatchListObjectParentPaths
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that identifies the object whose attributes will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListObjectParentPaths response operation.
  class BatchListObjectParentPathsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the path to the `ObjectIdentifiers` that are associated with
    # the directory.
    member path_to_object_identifiers_list : ::Array(AWS::CloudDirectory::PathToObjectIdentifiers), "PathToObjectIdentifiersList"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Lists parent objects that are associated with a given object in
  # pagination fashion.
  class BatchListObjectParents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListObjectParents response operation.
  class BatchListObjectParentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of parent reference and LinkName Tuples.
    member parent_links : ::Array(AWS::CloudDirectory::ObjectIdentifierAndLinkNameTuple), "ParentLinks"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns policies attached to an object in pagination fashion inside a
  # BatchRead operation. For more information, see ListObjectPolicies and
  # BatchReadRequest$Operations.
  class BatchListObjectPolicies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that identifies the object whose attributes will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListObjectPolicies response operation.
  class BatchListObjectPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of policy `ObjectIdentifiers`, that are attached to the object.
    member attached_policy_ids : ::Array(::String), "AttachedPolicyIds"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns a paginated list of all the outgoing TypedLinkSpecifier
  # information for an object inside a BatchRead operation. For more
  # information, see ListOutgoingTypedLinks and BatchReadRequest$Operations.
  class BatchListOutgoingTypedLinks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that identifies the object whose attributes will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # Provides range filters for multiple attributes. When providing ranges
    # to typed link selection, any inexact ranges must be specified at the
    # end. Any attributes that do not have a range specified are presumed to
    # match the entire range.
    member filter_attribute_ranges : ::Array(AWS::CloudDirectory::TypedLinkAttributeRange), "FilterAttributeRanges"

    # Filters are interpreted in the order of the attributes defined on the
    # typed link facet, not the order they are supplied to any API calls.
    member filter_typed_link : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "FilterTypedLink"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListOutgoingTypedLinks response operation.
  class BatchListOutgoingTypedLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a typed link specifier as output.
    member typed_link_specifiers : ::Array(AWS::CloudDirectory::TypedLinkSpecifier), "TypedLinkSpecifiers"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns all of the `ObjectIdentifiers` to which a given policy is
  # attached inside a BatchRead operation. For more information, see
  # ListPolicyAttachments and BatchReadRequest$Operations.
  class BatchListPolicyAttachments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference that identifies the policy object.
    member policy_reference : AWS::CloudDirectory::ObjectReference, "PolicyReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a ListPolicyAttachments response operation.
  class BatchListPolicyAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ObjectIdentifiers` to which the policy is attached.
    member object_identifiers : ::Array(::String), "ObjectIdentifiers"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Lists all policies from the root of the Directory to the object
  # specified inside a BatchRead operation. For more information, see
  # LookupPolicy and BatchReadRequest$Operations.
  class BatchLookupPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Reference that identifies the object whose policies will be looked up.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Represents the output of a LookupPolicy response operation.
  class BatchLookupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides list of path to policies. Policies contain `PolicyId`,
    # `ObjectIdentifier`, and `PolicyType`. For more information, see
    # [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
    member policy_to_path_list : ::Array(AWS::CloudDirectory::PolicyToPath), "PolicyToPathList"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The batch read exception structure, which contains the exception type
  # and message.
  class BatchReadException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A type of exception, such as `InvalidArnException`.
    member type_ : (AWS::CloudDirectory::BatchReadExceptionType | ::String), "Type", converter: AWS::CloudDirectory::Converters::BatchReadExceptionType

    # An exception message that is associated with the failure.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::BatchReadExceptionType, BatchReadExceptionType,
    {ValidationException, "ValidationException", ""},
    {InvalidArnException, "InvalidArnException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {InvalidNextTokenException, "InvalidNextTokenException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {NotNodeException, "NotNodeException", ""},
    {FacetValidationException, "FacetValidationException", ""},
    {CannotListParentOfRootException, "CannotListParentOfRootException", ""},
    {NotIndexException, "NotIndexException", ""},
    {NotPolicyException, "NotPolicyException", ""},
    {DirectoryNotEnabledException, "DirectoryNotEnabledException", ""},
    {LimitExceededException, "LimitExceededException", ""},
    {InternalServiceException, "InternalServiceException", ""},
  )

  # Represents the output of a `BatchRead` operation.
  class BatchReadOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lists all attributes that are associated with an object.
    member list_object_attributes : AWS::CloudDirectory::BatchListObjectAttributes, "ListObjectAttributes"

    # Returns a paginated list of child objects that are associated with a
    # given object.
    member list_object_children : AWS::CloudDirectory::BatchListObjectChildren, "ListObjectChildren"

    # Lists indices attached to an object.
    member list_attached_indices : AWS::CloudDirectory::BatchListAttachedIndices, "ListAttachedIndices"

    # Retrieves all available parent paths for any object type such as node,
    # leaf node, policy node, and index node objects. For more information
    # about objects, see [Directory
    # Structure](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directorystructure.html).
    member list_object_parent_paths : AWS::CloudDirectory::BatchListObjectParentPaths, "ListObjectParentPaths"

    # Retrieves metadata about an object.
    member get_object_information : AWS::CloudDirectory::BatchGetObjectInformation, "GetObjectInformation"

    # Retrieves attributes within a facet that are associated with an
    # object.
    member get_object_attributes : AWS::CloudDirectory::BatchGetObjectAttributes, "GetObjectAttributes"

    # Lists parent objects that are associated with a given object in
    # pagination fashion.
    member list_object_parents : AWS::CloudDirectory::BatchListObjectParents, "ListObjectParents"

    # Returns policies attached to an object in pagination fashion.
    member list_object_policies : AWS::CloudDirectory::BatchListObjectPolicies, "ListObjectPolicies"

    # Returns all of the `ObjectIdentifiers` to which a given policy is
    # attached.
    member list_policy_attachments : AWS::CloudDirectory::BatchListPolicyAttachments, "ListPolicyAttachments"

    # Lists all policies from the root of the Directory to the object
    # specified. If there are no policies present, an empty list is
    # returned. If policies are present, and if some objects don't have the
    # policies attached, it returns the `ObjectIdentifier` for such objects.
    # If policies are present, it returns `ObjectIdentifier`, `policyId`,
    # and `policyType`. Paths that don't lead to the root from the target
    # object are ignored. For more information, see
    # [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
    member lookup_policy : AWS::CloudDirectory::BatchLookupPolicy, "LookupPolicy"

    # Lists objects attached to the specified index.
    member list_index : AWS::CloudDirectory::BatchListIndex, "ListIndex"

    # Returns a paginated list of all the outgoing TypedLinkSpecifier
    # information for an object. It also supports filtering by typed link
    # facet and identity attributes. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member list_outgoing_typed_links : AWS::CloudDirectory::BatchListOutgoingTypedLinks, "ListOutgoingTypedLinks"

    # Returns a paginated list of all the incoming TypedLinkSpecifier
    # information for an object. It also supports filtering by typed link
    # facet and identity attributes. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member list_incoming_typed_links : AWS::CloudDirectory::BatchListIncomingTypedLinks, "ListIncomingTypedLinks"

    # Retrieves attributes that are associated with a typed link.
    member get_link_attributes : AWS::CloudDirectory::BatchGetLinkAttributes, "GetLinkAttributes"

    define_shape_methods
  end

  # Represents the output of a `BatchRead` response operation.
  class BatchReadOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies which operation in a batch has succeeded.
    member successful_response : AWS::CloudDirectory::BatchReadSuccessfulResponse, "SuccessfulResponse"

    # Identifies which operation in a batch has failed.
    member exception_response : AWS::CloudDirectory::BatchReadException, "ExceptionResponse"

    define_shape_methods
  end

  class BatchReadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory.
    # For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A list of operations that are part of the batch.
    member operations : ::Array(AWS::CloudDirectory::BatchReadOperation), "Operations", required: true

    # Represents the manner and timing in which the successful write or
    # update of an object is reflected in a subsequent read operation of
    # that same object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class BatchReadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all the responses for each batch read.
    member responses : ::Array(AWS::CloudDirectory::BatchReadOperationResponse), "Responses"

    define_shape_methods
  end

  # Represents the output of a `BatchRead` success response operation.
  class BatchReadSuccessfulResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists all attributes that are associated with an object.
    member list_object_attributes : AWS::CloudDirectory::BatchListObjectAttributesResponse, "ListObjectAttributes"

    # Returns a paginated list of child objects that are associated with a
    # given object.
    member list_object_children : AWS::CloudDirectory::BatchListObjectChildrenResponse, "ListObjectChildren"

    # Retrieves metadata about an object.
    member get_object_information : AWS::CloudDirectory::BatchGetObjectInformationResponse, "GetObjectInformation"

    # Retrieves attributes within a facet that are associated with an
    # object.
    member get_object_attributes : AWS::CloudDirectory::BatchGetObjectAttributesResponse, "GetObjectAttributes"

    # Lists indices attached to an object.
    member list_attached_indices : AWS::CloudDirectory::BatchListAttachedIndicesResponse, "ListAttachedIndices"

    # Retrieves all available parent paths for any object type such as node,
    # leaf node, policy node, and index node objects. For more information
    # about objects, see [Directory
    # Structure](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directorystructure.html).
    member list_object_parent_paths : AWS::CloudDirectory::BatchListObjectParentPathsResponse, "ListObjectParentPaths"

    # Returns policies attached to an object in pagination fashion.
    member list_object_policies : AWS::CloudDirectory::BatchListObjectPoliciesResponse, "ListObjectPolicies"

    # Returns all of the `ObjectIdentifiers` to which a given policy is
    # attached.
    member list_policy_attachments : AWS::CloudDirectory::BatchListPolicyAttachmentsResponse, "ListPolicyAttachments"

    # Lists all policies from the root of the Directory to the object
    # specified. If there are no policies present, an empty list is
    # returned. If policies are present, and if some objects don't have the
    # policies attached, it returns the `ObjectIdentifier` for such objects.
    # If policies are present, it returns `ObjectIdentifier`, `policyId`,
    # and `policyType`. Paths that don't lead to the root from the target
    # object are ignored. For more information, see
    # [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
    member lookup_policy : AWS::CloudDirectory::BatchLookupPolicyResponse, "LookupPolicy"

    # Lists objects attached to the specified index.
    member list_index : AWS::CloudDirectory::BatchListIndexResponse, "ListIndex"

    # Returns a paginated list of all the outgoing TypedLinkSpecifier
    # information for an object. It also supports filtering by typed link
    # facet and identity attributes. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member list_outgoing_typed_links : AWS::CloudDirectory::BatchListOutgoingTypedLinksResponse, "ListOutgoingTypedLinks"

    # Returns a paginated list of all the incoming TypedLinkSpecifier
    # information for an object. It also supports filtering by typed link
    # facet and identity attributes. For more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member list_incoming_typed_links : AWS::CloudDirectory::BatchListIncomingTypedLinksResponse, "ListIncomingTypedLinks"

    # The list of attributes to retrieve from the typed link.
    member get_link_attributes : AWS::CloudDirectory::BatchGetLinkAttributesResponse, "GetLinkAttributes"

    # The list of parent objects to retrieve.
    member list_object_parents : AWS::CloudDirectory::BatchListObjectParentsResponse, "ListObjectParents"

    define_shape_methods
  end

  # A batch operation to remove a facet from an object.
  class BatchRemoveFacetFromObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The facet to remove from the object.
    member schema_facet : AWS::CloudDirectory::SchemaFacet, "SchemaFacet", required: true

    # **Required.**
    # A reference to the object whose facet will be removed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  # An empty result that represents success.
  class BatchRemoveFacetFromObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Updates a given typed link’s attributes inside a BatchRead operation.
  # Attributes to be updated must not contribute to the typed link’s
  # identity, as defined by its `IdentityAttributeOrder`. For more
  # information, see UpdateLinkAttributes and BatchReadRequest$Operations.
  class BatchUpdateLinkAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Allows a typed link specifier to be accepted as input.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier", required: true

    # **Required.**
    # The attributes update structure.
    member attribute_updates : ::Array(AWS::CloudDirectory::LinkAttributeUpdate), "AttributeUpdates", required: true

    define_shape_methods
  end

  # Represents the output of a UpdateLinkAttributes response operation.
  class BatchUpdateLinkAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the output of a `BatchUpdate` operation.
  class BatchUpdateObjectAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Reference that identifies the object.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # **Required.**
    # Attributes update structure.
    member attribute_updates : ::Array(AWS::CloudDirectory::ObjectAttributeUpdate), "AttributeUpdates", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchUpdate` response operation.
  class BatchUpdateObjectAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID that is associated with the object.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  struct BatchWriteExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member index : ::Int32, "Index"

    member type_ : (AWS::CloudDirectory::BatchWriteExceptionType | ::String), "Type", converter: AWS::CloudDirectory::Converters::BatchWriteExceptionType

    member message : ::String, "Message"

    define_shape_methods
  end

  # A `BatchWrite` exception has occurred.
  class BatchWriteException < ServiceError
    json_error BatchWriteExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::BatchWriteExceptionType, BatchWriteExceptionType,
    {InternalServiceException, "InternalServiceException", ""},
    {ValidationException, "ValidationException", ""},
    {InvalidArnException, "InvalidArnException", ""},
    {LinkNameAlreadyInUseException, "LinkNameAlreadyInUseException", ""},
    {StillContainsLinksException, "StillContainsLinksException", ""},
    {FacetValidationException, "FacetValidationException", ""},
    {ObjectNotDetachedException, "ObjectNotDetachedException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {InvalidAttachmentException, "InvalidAttachmentException", ""},
    {NotIndexException, "NotIndexException", ""},
    {NotNodeException, "NotNodeException", ""},
    {IndexedAttributeMissingException, "IndexedAttributeMissingException", ""},
    {ObjectAlreadyDetachedException, "ObjectAlreadyDetachedException", ""},
    {NotPolicyException, "NotPolicyException", ""},
    {DirectoryNotEnabledException, "DirectoryNotEnabledException", ""},
    {LimitExceededException, "LimitExceededException", ""},
    {UnsupportedIndexTypeException, "UnsupportedIndexTypeException", ""},
  )

  # Represents the output of a `BatchWrite` operation.
  class BatchWriteOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Creates an object.
    member create_object : AWS::CloudDirectory::BatchCreateObject, "CreateObject"

    # Attaches an object to a Directory.
    member attach_object : AWS::CloudDirectory::BatchAttachObject, "AttachObject"

    # Detaches an object from a Directory.
    member detach_object : AWS::CloudDirectory::BatchDetachObject, "DetachObject"

    # Updates a given object's attributes.
    member update_object_attributes : AWS::CloudDirectory::BatchUpdateObjectAttributes, "UpdateObjectAttributes"

    # Deletes an object in a Directory.
    member delete_object : AWS::CloudDirectory::BatchDeleteObject, "DeleteObject"

    # A batch operation that adds a facet to an object.
    member add_facet_to_object : AWS::CloudDirectory::BatchAddFacetToObject, "AddFacetToObject"

    # A batch operation that removes a facet from an object.
    member remove_facet_from_object : AWS::CloudDirectory::BatchRemoveFacetFromObject, "RemoveFacetFromObject"

    # Attaches a policy object to a regular object. An object can have a
    # limited number of attached policies.
    member attach_policy : AWS::CloudDirectory::BatchAttachPolicy, "AttachPolicy"

    # Detaches a policy from a Directory.
    member detach_policy : AWS::CloudDirectory::BatchDetachPolicy, "DetachPolicy"

    # Creates an index object. See [Indexing and
    # search](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/indexing_search.htm)
    # for more information.
    member create_index : AWS::CloudDirectory::BatchCreateIndex, "CreateIndex"

    # Attaches the specified object to the specified index.
    member attach_to_index : AWS::CloudDirectory::BatchAttachToIndex, "AttachToIndex"

    # Detaches the specified object from the specified index.
    member detach_from_index : AWS::CloudDirectory::BatchDetachFromIndex, "DetachFromIndex"

    # Attaches a typed link to a specified source and target object. For
    # more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member attach_typed_link : AWS::CloudDirectory::BatchAttachTypedLink, "AttachTypedLink"

    # Detaches a typed link from a specified source and target object. For
    # more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member detach_typed_link : AWS::CloudDirectory::BatchDetachTypedLink, "DetachTypedLink"

    # Updates a given object's attributes.
    member update_link_attributes : AWS::CloudDirectory::BatchUpdateLinkAttributes, "UpdateLinkAttributes"

    define_shape_methods
  end

  # Represents the output of a `BatchWrite` response operation.
  class BatchWriteOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Creates an object in a Directory.
    member create_object : AWS::CloudDirectory::BatchCreateObjectResponse, "CreateObject"

    # Attaches an object to a Directory.
    member attach_object : AWS::CloudDirectory::BatchAttachObjectResponse, "AttachObject"

    # Detaches an object from a Directory.
    member detach_object : AWS::CloudDirectory::BatchDetachObjectResponse, "DetachObject"

    # Updates a given object’s attributes.
    member update_object_attributes : AWS::CloudDirectory::BatchUpdateObjectAttributesResponse, "UpdateObjectAttributes"

    # Deletes an object in a Directory.
    member delete_object : AWS::CloudDirectory::BatchDeleteObjectResponse, "DeleteObject"

    # The result of an add facet to object batch operation.
    member add_facet_to_object : AWS::CloudDirectory::BatchAddFacetToObjectResponse, "AddFacetToObject"

    # The result of a batch remove facet from object operation.
    member remove_facet_from_object : AWS::CloudDirectory::BatchRemoveFacetFromObjectResponse, "RemoveFacetFromObject"

    # Attaches a policy object to a regular object. An object can have a
    # limited number of attached policies.
    member attach_policy : AWS::CloudDirectory::BatchAttachPolicyResponse, "AttachPolicy"

    # Detaches a policy from a Directory.
    member detach_policy : AWS::CloudDirectory::BatchDetachPolicyResponse, "DetachPolicy"

    # Creates an index object. See [Indexing and
    # search](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/indexing_search.htm)
    # for more information.
    member create_index : AWS::CloudDirectory::BatchCreateIndexResponse, "CreateIndex"

    # Attaches the specified object to the specified index.
    member attach_to_index : AWS::CloudDirectory::BatchAttachToIndexResponse, "AttachToIndex"

    # Detaches the specified object from the specified index.
    member detach_from_index : AWS::CloudDirectory::BatchDetachFromIndexResponse, "DetachFromIndex"

    # Attaches a typed link to a specified source and target object. For
    # more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member attach_typed_link : AWS::CloudDirectory::BatchAttachTypedLinkResponse, "AttachTypedLink"

    # Detaches a typed link from a specified source and target object. For
    # more information, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member detach_typed_link : AWS::CloudDirectory::BatchDetachTypedLinkResponse, "DetachTypedLink"

    # Represents the output of a `BatchWrite` response operation.
    member update_link_attributes : AWS::CloudDirectory::BatchUpdateLinkAttributesResponse, "UpdateLinkAttributes"

    define_shape_methods
  end

  class BatchWriteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory.
    # For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A list of operations that are part of the batch.
    member operations : ::Array(AWS::CloudDirectory::BatchWriteOperation), "Operations", required: true

    define_shape_methods
  end

  class BatchWriteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all the responses for each batch write.
    member responses : ::Array(AWS::CloudDirectory::BatchWriteOperationResponse), "Responses"

    define_shape_methods
  end

  struct CannotListParentOfRootExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Cannot list the parents of a Directory root.
  class CannotListParentOfRootException < ServiceError
    json_error CannotListParentOfRootExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::ConsistencyLevel, ConsistencyLevel,
    {Serializable, "SERIALIZABLE", ""},
    {Eventual, "EVENTUAL", ""},
  )

  class CreateDirectoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Directory. Should be unique per account, per region.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the published schema that will be
    # copied into the data Directory. For more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class CreateDirectoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that is associated with the Directory. For more information,
    # see arns.
    member directory_arn : ::String, "DirectoryArn", required: true

    # **Required.**
    # The name of the Directory.
    member name : ::String, "Name", required: true

    # **Required.**
    # The root object node of the created directory.
    member object_identifier : ::String, "ObjectIdentifier", required: true

    # **Required.**
    # The ARN of the published schema in the Directory. Once a published
    # schema is copied into the directory, it has its own ARN, which is
    # referred to applied schema ARN. For more information, see arns.
    member applied_schema_arn : ::String, "AppliedSchemaArn", required: true

    define_shape_methods
  end

  class CreateFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The schema ARN in which the new Facet will be created. For more
    # information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The name of the Facet, which is unique for a given schema.
    member name : ::String, "Name", required: true

    # The attributes that are associated with the Facet.
    member attributes : ::Array(AWS::CloudDirectory::FacetAttribute), "Attributes"

    # Specifies whether a given object created from this facet is of type
    # node, leaf node, policy or index.
    #
    # - Node: Can have multiple children but one parent.
    #
    # - Leaf node: Cannot have children but can have multiple parents.
    #
    # - Policy: Allows you to store a policy document and policy type. For
    #   more information, see
    #   [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
    #
    # - Index: Can be created with the Index API.
    member object_type : (AWS::CloudDirectory::ObjectType | ::String), "ObjectType", converter: AWS::CloudDirectory::Converters::ObjectType

    # There are two different styles that you can define on any given facet,
    # `Static` and `Dynamic`. For static facets, all attributes must be
    # defined in the schema. For dynamic facets, attributes can be defined
    # during data plane operations.
    member facet_style : (AWS::CloudDirectory::FacetStyle | ::String), "FacetStyle", converter: AWS::CloudDirectory::Converters::FacetStyle

    define_shape_methods
  end

  class CreateFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory where the index should be created.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Specifies the attributes that should be indexed on. Currently only a
    # single attribute is supported.
    member ordered_indexed_attribute_list : ::Array(AWS::CloudDirectory::AttributeKey), "OrderedIndexedAttributeList", required: true

    # **Required.**
    # Indicates whether the attribute that is being indexed has unique
    # values or not.
    member is_unique : ::Bool, "IsUnique", required: true

    # A reference to the parent object that contains the index object.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference"

    # The name of the link between the parent object and the index object.
    member link_name : ::String, "LinkName"

    define_shape_methods
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the index created by this operation.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  class CreateObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # in which the object will be created. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A list of schema facets to be associated with the object. Do not
    # provide minor version components. See SchemaFacet for details.
    member schema_facets : ::Array(AWS::CloudDirectory::SchemaFacet), "SchemaFacets", required: true

    # The attribute map whose attribute ARN contains the key and attribute
    # value as the map value.
    member object_attribute_list : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "ObjectAttributeList"

    # If specified, the parent reference to which this object will be
    # attached.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference"

    # The name of link that is used to attach this object to a parent.
    member link_name : ::String, "LinkName"

    define_shape_methods
  end

  class CreateObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier that is associated with the object.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  class CreateSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that is associated with the schema. This is unique to each
    # account and in each region.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn"

    define_shape_methods
  end

  class CreateTypedLinkFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Facet structure that is associated with the typed link facet.
    member facet : AWS::CloudDirectory::TypedLinkFacet, "Facet", required: true

    define_shape_methods
  end

  class CreateTypedLinkFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDirectoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory to delete.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class DeleteDirectoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted directory.
    member directory_arn : ::String, "DirectoryArn", required: true

    define_shape_methods
  end

  class DeleteFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Facet. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The name of the facet to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A reference that identifies the object.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  class DeleteObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the development schema. For more
    # information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class DeleteSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The input ARN that is returned as part of the response. For more
    # information, see arns.
    member schema_arn : ::String, "SchemaArn"

    define_shape_methods
  end

  class DeleteTypedLinkFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The unique name of the typed link facet.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteTypedLinkFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DetachFromIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the directory the index and object
    # exist in.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A reference to the index object.
    member index_reference : AWS::CloudDirectory::ObjectReference, "IndexReference", required: true

    # **Required.**
    # A reference to the object being detached from the index.
    member target_reference : AWS::CloudDirectory::ObjectReference, "TargetReference", required: true

    define_shape_methods
  end

  class DetachFromIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the object that was detached from the index.
    member detached_object_identifier : ::String, "DetachedObjectIdentifier"

    define_shape_methods
  end

  class DetachObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where objects reside. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The parent reference from which the object with the specified link
    # name is detached.
    member parent_reference : AWS::CloudDirectory::ObjectReference, "ParentReference", required: true

    # **Required.**
    # The link name associated with the object that needs to be detached.
    member link_name : ::String, "LinkName", required: true

    define_shape_methods
  end

  class DetachObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` that was detached from the object.
    member detached_object_identifier : ::String, "DetachedObjectIdentifier"

    define_shape_methods
  end

  class DetachPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where both objects reside. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Reference that identifies the policy object.
    member policy_reference : AWS::CloudDirectory::ObjectReference, "PolicyReference", required: true

    # **Required.**
    # Reference that identifies the object whose policy object will be
    # detached.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  class DetachPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DetachTypedLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the directory where you want to
    # detach the typed link.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Used to accept a typed link specifier as input.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier", required: true

    define_shape_methods
  end

  # Directory structure that includes the directory name and directory ARN.
  class Directory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the directory.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) that is associated with the directory.
    # For more information, see arns.
    member directory_arn : ::String, "DirectoryArn"

    # The state of the directory. Can be either `Enabled`, `Disabled`, or
    # `Deleted`.
    member state : (AWS::CloudDirectory::DirectoryState | ::String), "State", converter: AWS::CloudDirectory::Converters::DirectoryState

    # The date and time when the directory was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct DirectoryAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that a Directory could not be created due to a naming
  # conflict. Choose a different name and try again.
  class DirectoryAlreadyExistsException < ServiceError
    json_error DirectoryAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct DirectoryDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A directory that has been deleted and to which access has been
  # attempted. Note: The requested resource will eventually cease to exist.
  class DirectoryDeletedException < ServiceError
    json_error DirectoryDeletedExceptionPayload, message: message, message_key: "Message"
  end

  struct DirectoryNotDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An operation can only operate on a disabled directory.
  class DirectoryNotDisabledException < ServiceError
    json_error DirectoryNotDisabledExceptionPayload, message: message, message_key: "Message"
  end

  struct DirectoryNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Operations are only permitted on enabled directories.
  class DirectoryNotEnabledException < ServiceError
    json_error DirectoryNotEnabledExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::DirectoryState, DirectoryState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Deleted, "DELETED", ""},
  )

  class DisableDirectoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory to disable.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class DisableDirectoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the directory that has been disabled.
    member directory_arn : ::String, "DirectoryArn", required: true

    define_shape_methods
  end

  class EnableDirectoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory to enable.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class EnableDirectoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the enabled directory.
    member directory_arn : ::String, "DirectoryArn", required: true

    define_shape_methods
  end

  # A structure that contains `Name`, `ARN`, `Attributes`, `Rules`, and
  # `ObjectTypes`. See
  # [Facets](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_whatarefacets.html)
  # for more information.
  class Facet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Facet.
    member name : ::String, "Name"

    # The object type that is associated with the facet. See
    # CreateFacetRequest$ObjectType for more details.
    member object_type : (AWS::CloudDirectory::ObjectType | ::String), "ObjectType", converter: AWS::CloudDirectory::Converters::ObjectType

    # There are two different styles that you can define on any given facet,
    # `Static` and `Dynamic`. For static facets, all attributes must be
    # defined in the schema. For dynamic facets, attributes can be defined
    # during data plane operations.
    member facet_style : (AWS::CloudDirectory::FacetStyle | ::String), "FacetStyle", converter: AWS::CloudDirectory::Converters::FacetStyle

    define_shape_methods
  end

  struct FacetAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A facet with the same name already exists.
  class FacetAlreadyExistsException < ServiceError
    json_error FacetAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  # An attribute that is associated with the Facet.
  class FacetAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the facet attribute.
    member name : ::String, "Name", required: true

    # A facet attribute consists of either a definition or a reference. This
    # structure contains the attribute definition. See [Attribute
    # References](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_attributereferences.html)
    # for more information.
    member attribute_definition : AWS::CloudDirectory::FacetAttributeDefinition, "AttributeDefinition"

    # An attribute reference that is associated with the attribute. See
    # [Attribute
    # References](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_attributereferences.html)
    # for more information.
    member attribute_reference : AWS::CloudDirectory::FacetAttributeReference, "AttributeReference"

    # The required behavior of the `FacetAttribute`.
    member required_behavior : (AWS::CloudDirectory::RequiredAttributeBehavior | ::String), "RequiredBehavior", converter: AWS::CloudDirectory::Converters::RequiredAttributeBehavior

    define_shape_methods
  end

  # A facet attribute definition. See [Attribute
  # References](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_attributereferences.html)
  # for more information.
  class FacetAttributeDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the attribute.
    member type_ : (AWS::CloudDirectory::FacetAttributeType | ::String), "Type", converter: AWS::CloudDirectory::Converters::FacetAttributeType, required: true

    # The default value of the attribute (if configured).
    member default_value : AWS::CloudDirectory::TypedAttributeValue::Type, "DefaultValue", converter: AWS::CloudDirectory::TypedAttributeValue

    # Whether the attribute is mutable or not.
    member is_immutable : ::Bool, "IsImmutable", default: false

    # Validation rules attached to the attribute definition.
    member rules : ::Hash(::String, AWS::CloudDirectory::Rule), "Rules"

    define_shape_methods
  end

  # The facet attribute reference that specifies the attribute definition
  # that contains the attribute facet name and attribute name.
  class FacetAttributeReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target facet name that is associated with the facet reference. See
    # [Attribute
    # References](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_attributereferences.html)
    # for more information.
    member target_facet_name : ::String, "TargetFacetName", required: true

    # **Required.**
    # The target attribute name that is associated with the facet reference.
    # See [Attribute
    # References](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_attributereferences.html)
    # for more information.
    member target_attribute_name : ::String, "TargetAttributeName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::FacetAttributeType, FacetAttributeType,
    {String, "STRING", ""},
    {Binary, "BINARY", ""},
    {Boolean, "BOOLEAN", ""},
    {Number, "NUMBER", ""},
    {Datetime, "DATETIME", ""},
    {Variant, "VARIANT", ""},
  )

  # A structure that contains information used to update an attribute.
  class FacetAttributeUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attribute to update.
    member attribute : AWS::CloudDirectory::FacetAttribute, "Attribute"

    # The action to perform when updating the attribute.
    member action : (AWS::CloudDirectory::UpdateActionType | ::String), "Action", converter: AWS::CloudDirectory::Converters::UpdateActionType

    define_shape_methods
  end

  struct FacetInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when deleting a facet that contains an attribute that is a target
  # to an attribute reference in a different facet.
  class FacetInUseException < ServiceError
    json_error FacetInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct FacetNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified Facet could not be found.
  class FacetNotFoundException < ServiceError
    json_error FacetNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::FacetStyle, FacetStyle,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  struct FacetValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Facet that you provided was not well formed or could not be
  # validated with the schema.
  class FacetValidationException < ServiceError
    json_error FacetValidationExceptionPayload, message: message, message_key: "Message"
  end

  class GetAppliedSchemaVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the applied schema.
    member schema_arn : ::String, "SchemaArn", required: true

    define_shape_methods
  end

  class GetAppliedSchemaVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Current applied schema ARN, including the minor version in use if one
    # was provided.
    member applied_schema_arn : ::String, "AppliedSchemaArn"

    define_shape_methods
  end

  class GetDirectoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class GetDirectoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata about the directory.
    member directory : AWS::CloudDirectory::Directory, "Directory", required: true

    define_shape_methods
  end

  class GetFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Facet. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The name of the facet to retrieve.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Facet structure that is associated with the facet.
    member facet : AWS::CloudDirectory::Facet, "Facet"

    define_shape_methods
  end

  class GetLinkAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the typed link resides. For more information, see arns or [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Allows a typed link specifier to be accepted as input.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier", required: true

    # **Required.**
    # A list of attribute names whose values will be retrieved.
    member attribute_names : ::Array(::String), "AttributeNames", required: true

    # The consistency level at which to retrieve the attributes on a typed
    # link.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel

    define_shape_methods
  end

  class GetLinkAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes that are associated with the typed link.
    member attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "Attributes"

    define_shape_methods
  end

  class GetObjectAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Reference that identifies the object whose attributes will be
    # retrieved.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The consistency level at which to retrieve the attributes on an
    # object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    # **Required.**
    # Identifier for the facet whose attributes will be retrieved. See
    # SchemaFacet for details.
    member schema_facet : AWS::CloudDirectory::SchemaFacet, "SchemaFacet", required: true

    # **Required.**
    # List of attribute names whose values will be retrieved.
    member attribute_names : ::Array(::String), "AttributeNames", required: true

    define_shape_methods
  end

  class GetObjectAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes that are associated with the object.
    member attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "Attributes"

    define_shape_methods
  end

  class GetObjectInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory being retrieved.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A reference to the object.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The consistency level at which to retrieve the object information.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class GetObjectInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The facets attached to the specified object. Although the response
    # does not include minor version information, the most recently applied
    # minor version of each Facet is in effect. See GetAppliedSchemaVersion
    # for details.
    member schema_facets : ::Array(AWS::CloudDirectory::SchemaFacet), "SchemaFacets"

    # The `ObjectIdentifier` of the specified object.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  class GetSchemaAsJsonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the schema to retrieve.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    define_shape_methods
  end

  class GetSchemaAsJsonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the retrieved schema.
    member name : ::String, "Name"

    # The JSON representation of the schema document.
    member document : ::String, "Document"

    define_shape_methods
  end

  class GetTypedLinkFacetInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The unique name of the typed link facet.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetTypedLinkFacetInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The order of identity attributes for the facet, from most significant
    # to least significant. The ability to filter typed links considers the
    # order that the attributes are defined on the typed link facet. When
    # providing ranges to typed link selection, any inexact ranges must be
    # specified at the end. Any attributes that do not have a range
    # specified are presumed to match the entire range. Filters are
    # interpreted in the order of the attributes on the typed link facet,
    # not the order in which they are supplied to any API calls. For more
    # information about identity attributes, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member identity_attribute_order : ::Array(::String), "IdentityAttributeOrder"

    define_shape_methods
  end

  struct IncompatibleSchemaExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates a failure occurred while performing a check for backward
  # compatibility between the specified schema and the schema that is
  # currently applied to the directory.
  class IncompatibleSchemaException < ServiceError
    json_error IncompatibleSchemaExceptionPayload, message: message, message_key: "Message"
  end

  # Represents an index and an attached object.
  class IndexAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The indexed attribute values.
    member indexed_attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "IndexedAttributes"

    # In response to ListIndex, the `ObjectIdentifier` of the object
    # attached to the index. In response to ListAttachedIndices, the
    # `ObjectIdentifier` of the index attached to the object. This field
    # will always contain the `ObjectIdentifier` of the object on the
    # opposite side of the attachment specified in the query.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  struct IndexedAttributeMissingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An object has been attempted to be attached to an object that does not
  # have the appropriate attribute value.
  class IndexedAttributeMissingException < ServiceError
    json_error IndexedAttributeMissingExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates a problem that must be resolved by Amazon Web Services. This
  # might be a transient error in which case you can retry your request
  # until it succeeds. Otherwise, go to the [AWS Service Health
  # Dashboard](http://status.aws.amazon.com/) site to see if there are any
  # operational issues with the service.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the provided ARN value is not valid.
  class InvalidArnException < ServiceError
    json_error InvalidArnExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidAttachmentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that an attempt to make an attachment was invalid. For
  # example, attaching two nodes with a link type that is not applicable to
  # the nodes or attempting to apply a schema to a directory a second time.
  class InvalidAttachmentException < ServiceError
    json_error InvalidAttachmentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidFacetUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An attempt to modify a Facet resulted in an invalid schema exception.
  class InvalidFacetUpdateException < ServiceError
    json_error InvalidFacetUpdateExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the `NextToken` value is not valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRuleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when any of the rule parameter keys or values are invalid.
  class InvalidRuleException < ServiceError
    json_error InvalidRuleExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidSchemaDocExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the provided `SchemaDoc` value is not valid.
  class InvalidSchemaDocException < ServiceError
    json_error InvalidSchemaDocExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidTaggingRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Can occur for multiple reasons such as when you tag a resource that
  # doesn’t exist or if you specify a higher number of tags for a resource
  # than the allowed limit. Allowed limit is 50 tags per resource.
  class InvalidTaggingRequestException < ServiceError
    json_error InvalidTaggingRequestExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that limits are exceeded. See
  # [Limits](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/limits.html)
  # for more information.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The action to take on a typed link attribute value. Updates are only
  # supported for attributes which don’t contribute to link identity.
  class LinkAttributeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A type that can be either `UPDATE_OR_CREATE` or `DELETE`.
    member attribute_action_type : (AWS::CloudDirectory::UpdateActionType | ::String), "AttributeActionType", converter: AWS::CloudDirectory::Converters::UpdateActionType

    # The value that you want to update to.
    member attribute_update_value : AWS::CloudDirectory::TypedAttributeValue::Type, "AttributeUpdateValue", converter: AWS::CloudDirectory::TypedAttributeValue

    define_shape_methods
  end

  # Structure that contains attribute update information.
  class LinkAttributeUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the attribute being updated.
    member attribute_key : AWS::CloudDirectory::AttributeKey, "AttributeKey"

    # The action to perform as part of the attribute update.
    member attribute_action : AWS::CloudDirectory::LinkAttributeAction, "AttributeAction"

    define_shape_methods
  end

  struct LinkNameAlreadyInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that a link could not be created due to a naming conflict.
  # Choose a different name and then try again.
  class LinkNameAlreadyInUseException < ServiceError
    json_error LinkNameAlreadyInUseExceptionPayload, message: message, message_key: "Message"
  end

  class ListAppliedSchemaArnsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory you are listing.
    member directory_arn : ::String, "DirectoryArn", required: true

    # The response for `ListAppliedSchemaArns` when this parameter is used
    # will list all minor version ARNs for a major version.
    member schema_arn : ::String, "SchemaArn"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAppliedSchemaArnsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs of schemas that are applied to the directory.
    member schema_arns : ::Array(::String), "SchemaArns"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAttachedIndicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A reference to the object that has indices attached.
    member target_reference : AWS::CloudDirectory::ObjectReference, "TargetReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The consistency level to use for this operation.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class ListAttachedIndicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The indices attached to the specified object.
    member index_attachments : ::Array(AWS::CloudDirectory::IndexAttachment), "IndexAttachments"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDevelopmentSchemaArnsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDevelopmentSchemaArnsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs of retrieved development schemas.
    member schema_arns : ::Array(::String), "SchemaArns"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDirectoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The state of the directories in the list. Can be either Enabled,
    # Disabled, or Deleted.
    member state : (AWS::CloudDirectory::DirectoryState | ::String), "state", converter: AWS::CloudDirectory::Converters::DirectoryState

    define_shape_methods
  end

  class ListDirectoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists all directories that are associated with your account in
    # pagination fashion.
    member directories : ::Array(AWS::CloudDirectory::Directory), "Directories", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFacetAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the schema where the facet resides.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The name of the facet whose attributes will be retrieved.
    member name : ::String, "Name", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFacetAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes attached to the facet.
    member attributes : ::Array(AWS::CloudDirectory::FacetAttribute), "Attributes"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFacetNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to retrieve facet names from.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFacetNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of facets that exist within the schema.
    member facet_names : ::Array(::String), "FacetNames"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIncomingTypedLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the directory where you want to list
    # the typed links.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Reference that identifies the object whose attributes will be listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # Provides range filters for multiple attributes. When providing ranges
    # to typed link selection, any inexact ranges must be specified at the
    # end. Any attributes that do not have a range specified are presumed to
    # match the entire range.
    member filter_attribute_ranges : ::Array(AWS::CloudDirectory::TypedLinkAttributeRange), "FilterAttributeRanges"

    # Filters are interpreted in the order of the attributes on the typed
    # link facet, not the order in which they are supplied to any API calls.
    member filter_typed_link : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "FilterTypedLink"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The consistency level to execute the request at.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel

    define_shape_methods
  end

  class ListIncomingTypedLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns one or more typed link specifiers as output.
    member link_specifiers : ::Array(AWS::CloudDirectory::TypedLinkSpecifier), "LinkSpecifiers"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory that the index exists in.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # Specifies the ranges of indexed values that you want to query.
    member ranges_on_indexed_values : ::Array(AWS::CloudDirectory::ObjectAttributeRange), "RangesOnIndexedValues"

    # **Required.**
    # The reference to the index to list.
    member index_reference : AWS::CloudDirectory::ObjectReference, "IndexReference", required: true

    # The maximum number of objects in a single page to retrieve from the
    # index during a request. For more information, see [Amazon Cloud
    # Directory
    # Limits](http://docs.aws.amazon.com/clouddirectory/latest/developerguide/limits.html).
    member max_results : ::Int32, "MaxResults"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The consistency level to execute the request at.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class ListIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The objects and indexed values attached to the index.
    member index_attachments : ::Array(AWS::CloudDirectory::IndexAttachment), "IndexAttachments"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedSchemaArnsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The response for ListManagedSchemaArns. When this parameter is used,
    # all minor version ARNs for a major version are listed.
    member schema_arn : ::String, "SchemaArn"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListManagedSchemaArnsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs for all AWS managed schemas.
    member schema_arns : ::Array(::String), "SchemaArns"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObjectAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that identifies the object whose attributes will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    # Represents the manner and timing in which the successful write or
    # update of an object is reflected in a subsequent read operation of
    # that same object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    # Used to filter the list of object attributes that are associated with
    # a certain facet.
    member facet_filter : AWS::CloudDirectory::SchemaFacet, "FacetFilter"

    define_shape_methods
  end

  class ListObjectAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Attributes map that is associated with the object. `AttributeArn` is
    # the key, and attribute value is the value.
    member attributes : ::Array(AWS::CloudDirectory::AttributeKeyAndValue), "Attributes"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObjectChildrenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that identifies the object for which child objects are
    # being listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    # Represents the manner and timing in which the successful write or
    # update of an object is reflected in a subsequent read operation of
    # that same object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class ListObjectChildrenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Children structure, which is a map with key as the `LinkName` and
    # `ObjectIdentifier` as the value.
    member children : ::Hash(::String, ::String), "Children"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObjectParentPathsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory to which the parent path applies.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that identifies the object whose parent paths are
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListObjectParentPathsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the path to the `ObjectIdentifiers` that are associated with
    # the directory.
    member path_to_object_identifiers_list : ::Array(AWS::CloudDirectory::PathToObjectIdentifiers), "PathToObjectIdentifiersList"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObjectParentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that identifies the object for which parent objects are
    # being listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    # Represents the manner and timing in which the successful write or
    # update of an object is reflected in a subsequent read operation of
    # that same object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    # When set to True, returns all ListObjectParentsResponse$ParentLinks.
    # There could be multiple links between a parent-child pair.
    member include_all_links_to_each_parent : ::Bool, "IncludeAllLinksToEachParent"

    define_shape_methods
  end

  class ListObjectParentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parent structure, which is a map with key as the
    # `ObjectIdentifier` and LinkName as the value.
    member parents : ::Hash(::String, ::String), "Parents"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # Returns a list of parent reference and LinkName Tuples.
    member parent_links : ::Array(AWS::CloudDirectory::ObjectIdentifierAndLinkNameTuple), "ParentLinks"

    define_shape_methods
  end

  class ListObjectPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where objects reside. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Reference that identifies the object for which policies will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    # Represents the manner and timing in which the successful write or
    # update of an object is reflected in a subsequent read operation of
    # that same object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class ListObjectPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of policy `ObjectIdentifiers`, that are attached to the object.
    member attached_policy_ids : ::Array(::String), "AttachedPolicyIds"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOutgoingTypedLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the directory where you want to list
    # the typed links.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # A reference that identifies the object whose attributes will be
    # listed.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # Provides range filters for multiple attributes. When providing ranges
    # to typed link selection, any inexact ranges must be specified at the
    # end. Any attributes that do not have a range specified are presumed to
    # match the entire range.
    member filter_attribute_ranges : ::Array(AWS::CloudDirectory::TypedLinkAttributeRange), "FilterAttributeRanges"

    # Filters are interpreted in the order of the attributes defined on the
    # typed link facet, not the order they are supplied to any API calls.
    member filter_typed_link : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "FilterTypedLink"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    # The consistency level to execute the request at.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel

    define_shape_methods
  end

  class ListOutgoingTypedLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a typed link specifier as output.
    member typed_link_specifiers : ::Array(AWS::CloudDirectory::TypedLinkSpecifier), "TypedLinkSpecifiers"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPolicyAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where objects reside. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that identifies the policy object.
    member policy_reference : AWS::CloudDirectory::ObjectReference, "PolicyReference", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    # Represents the manner and timing in which the successful write or
    # update of an object is reflected in a subsequent read operation of
    # that same object.
    member consistency_level : (AWS::CloudDirectory::ConsistencyLevel | ::String), "ConsistencyLevel", converter: AWS::CloudDirectory::Converters::ConsistencyLevel, ignore_serialize: true, http: {location: :header, wire: "x-amz-consistency-level"}

    define_shape_methods
  end

  class ListPolicyAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ObjectIdentifiers` to which the policy is attached.
    member object_identifiers : ::Array(::String), "ObjectIdentifiers"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPublishedSchemaArnsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The response for `ListPublishedSchemaArns` when this parameter is used
    # will list all minor version ARNs for a major version.
    member schema_arn : ::String, "SchemaArn"

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPublishedSchemaArnsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs of published schemas.
    member schema_arns : ::Array(::String), "SchemaArns"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. Tagging is only
    # supported for directories.
    member resource_arn : ::String, "ResourceArn", required: true

    # The pagination token. This is for future use. Currently pagination is
    # not supported for tagging.
    member next_token : ::String, "NextToken"

    # The `MaxResults` parameter sets the maximum number of results returned
    # in a single page. This is for future use and is not supported
    # currently.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag key value pairs that are associated with the response.
    member tags : ::Array(AWS::CloudDirectory::Tag), "Tags"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTypedLinkFacetAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The unique name of the typed link facet.
    member name : ::String, "Name", required: true

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTypedLinkFacetAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ordered set of attributes associate with the typed link.
    member attributes : ::Array(AWS::CloudDirectory::TypedLinkAttributeDefinition), "Attributes"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTypedLinkFacetNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # The pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to retrieve.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTypedLinkFacetNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of typed link facets that exist within the schema.
    member facet_names : ::Array(::String), "FacetNames"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class LookupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory.
    # For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Reference that identifies the object whose policies will be looked up.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to be retrieved in a single call. This is
    # an approximate number.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class LookupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides list of path to policies. Policies contain `PolicyId`,
    # `ObjectIdentifier`, and `PolicyType`. For more information, see
    # [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
    member policy_to_path_list : ::Array(AWS::CloudDirectory::PolicyToPath), "PolicyToPathList"

    # The pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct NotIndexExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the requested operation can only operate on index
  # objects.
  class NotIndexException < ServiceError
    json_error NotIndexExceptionPayload, message: message, message_key: "Message"
  end

  struct NotNodeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when any invalid operations are performed on an object that is
  # not a node, such as calling `ListObjectChildren` for a leaf node object.
  class NotNodeException < ServiceError
    json_error NotNodeExceptionPayload, message: message, message_key: "Message"
  end

  struct NotPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the requested operation can only operate on policy
  # objects.
  class NotPolicyException < ServiceError
    json_error NotPolicyExceptionPayload, message: message, message_key: "Message"
  end

  struct ObjectAlreadyDetachedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the object is not attached to the index.
  class ObjectAlreadyDetachedException < ServiceError
    json_error ObjectAlreadyDetachedExceptionPayload, message: message, message_key: "Message"
  end

  # The action to take on the object attribute.
  class ObjectAttributeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A type that can be either `Update` or `Delete`.
    member object_attribute_action_type : (AWS::CloudDirectory::UpdateActionType | ::String), "ObjectAttributeActionType", converter: AWS::CloudDirectory::Converters::UpdateActionType

    # The value that you want to update to.
    member object_attribute_update_value : AWS::CloudDirectory::TypedAttributeValue::Type, "ObjectAttributeUpdateValue", converter: AWS::CloudDirectory::TypedAttributeValue

    define_shape_methods
  end

  # A range of attributes.
  class ObjectAttributeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the attribute that the attribute range covers.
    member attribute_key : AWS::CloudDirectory::AttributeKey, "AttributeKey"

    # The range of attribute values being selected.
    member range : AWS::CloudDirectory::TypedAttributeValueRange, "Range"

    define_shape_methods
  end

  # Structure that contains attribute update information.
  class ObjectAttributeUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the attribute being updated.
    member object_attribute_key : AWS::CloudDirectory::AttributeKey, "ObjectAttributeKey"

    # The action to perform as part of the attribute update.
    member object_attribute_action : AWS::CloudDirectory::ObjectAttributeAction, "ObjectAttributeAction"

    define_shape_methods
  end

  # A pair of ObjectIdentifier and LinkName.
  class ObjectIdentifierAndLinkNameTuple
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that is associated with the object.
    member object_identifier : ::String, "ObjectIdentifier"

    # The name of the link between the parent and the child object.
    member link_name : ::String, "LinkName"

    define_shape_methods
  end

  struct ObjectNotDetachedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the requested operation cannot be completed because the
  # object has not been detached from the tree.
  class ObjectNotDetachedException < ServiceError
    json_error ObjectNotDetachedExceptionPayload, message: message, message_key: "Message"
  end

  # The reference that identifies an object.
  class ObjectReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A path selector supports easy selection of an object by the
    # parent/child links leading to it from the directory root. Use the link
    # names from each parent/child link to construct the path. Path
    # selectors start with a slash (/) and link names are separated by
    # slashes. For more information about paths, see [Access
    # Objects](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_access_objects.html).
    # You can identify an object in one of the following ways:
    #
    # - *$ObjectIdentifier* - An object identifier is an opaque string
    #   provided by Amazon Cloud Directory. When creating objects, the
    #   system will provide you with the identifier of the created object.
    #   An object’s identifier is immutable and no two objects will ever
    #   share the same object identifier. To identify an object with
    #   ObjectIdentifier, the ObjectIdentifier must be wrapped in double
    #   quotes.
    # - */some/path* - Identifies the object based on path
    # - *#SomeBatchReference* - Identifies the object in a batch call
    member selector : ::String, "Selector"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::ObjectType, ObjectType,
    {Node, "NODE", ""},
    {LeafNode, "LEAF_NODE", ""},
    {Policy, "POLICY", ""},
    {Index, "INDEX", ""},
  )

  # Returns the path to the `ObjectIdentifiers` that is associated with the
  # directory.
  class PathToObjectIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path that is used to identify the object starting from directory
    # root.
    member path : ::String, "Path"

    # Lists `ObjectIdentifiers` starting from directory root to the object
    # in the request.
    member object_identifiers : ::Array(::String), "ObjectIdentifiers"

    define_shape_methods
  end

  # Contains the `PolicyType`, `PolicyId`, and the `ObjectIdentifier` to
  # which it is attached. For more information, see
  # [Policies](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/key_concepts_directory.html#key_concepts_policies).
  class PolicyAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of `PolicyAttachment`.
    member policy_id : ::String, "PolicyId"

    # The `ObjectIdentifier` that is associated with `PolicyAttachment`.
    member object_identifier : ::String, "ObjectIdentifier"

    # The type of policy that can be associated with `PolicyAttachment`.
    member policy_type : ::String, "PolicyType"

    define_shape_methods
  end

  # Used when a regular object exists in a Directory and you want to find
  # all of the policies that are associated with that object and the parent
  # to that object.
  class PolicyToPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path that is referenced from the root.
    member path : ::String, "Path"

    # List of policy objects.
    member policies : ::Array(AWS::CloudDirectory::PolicyAttachment), "Policies"

    define_shape_methods
  end

  class PublishSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the development
    # schema. For more information, see arns.
    member development_schema_arn : ::String, "DevelopmentSchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The major version under which the schema will be published. Schemas
    # have both a major and minor version associated with them.
    member version : ::String, "Version", required: true

    # The minor version under which the schema will be published. This
    # parameter is recommended. Schemas have both a major and minor version
    # associated with them.
    member minor_version : ::String, "MinorVersion"

    # The new name under which the schema will be published. If this is not
    # provided, the development schema is considered.
    member name : ::String, "Name"

    define_shape_methods
  end

  class PublishSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN that is associated with the published schema. For more
    # information, see arns.
    member published_schema_arn : ::String, "PublishedSchemaArn"

    define_shape_methods
  end

  class PutSchemaFromJsonRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the schema to update.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The replacement JSON schema.
    member document : ::String, "Document", required: true

    define_shape_methods
  end

  class PutSchemaFromJsonResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the schema to update.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::RangeMode, RangeMode,
    {First, "FIRST", ""},
    {Last, "LAST", ""},
    {LastBeforeMissingValues, "LAST_BEFORE_MISSING_VALUES", ""},
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
  )

  class RemoveFacetFromObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the directory in which the object resides.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The facet to remove. See SchemaFacet for details.
    member schema_facet : AWS::CloudDirectory::SchemaFacet, "SchemaFacet", required: true

    # **Required.**
    # A reference to the object to remove the facet from.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    define_shape_methods
  end

  class RemoveFacetFromObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::RequiredAttributeBehavior, RequiredAttributeBehavior,
    {RequiredAlways, "REQUIRED_ALWAYS", ""},
    {NotRequired, "NOT_REQUIRED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct RetryableConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a conflict with a previous successful write is detected. For
  # example, if a write operation occurs on an object and then an attempt is
  # made to read the object using “SERIALIZABLE” consistency, this
  # exception may result. This generally occurs when the previous write did
  # not have time to propagate to the host serving the current request. A
  # retry (with appropriate backoff logic) is the recommended response to
  # this exception.
  class RetryableConflictException < ServiceError
    json_error RetryableConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Contains an Amazon Resource Name (ARN) and parameters that are
  # associated with the rule.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of attribute validation rule.
    member type_ : (AWS::CloudDirectory::RuleType | ::String), "Type", converter: AWS::CloudDirectory::Converters::RuleType

    # The minimum and maximum parameters that are associated with the rule.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::RuleType, RuleType,
    {BinaryLength, "BINARY_LENGTH", ""},
    {NumberComparison, "NUMBER_COMPARISON", ""},
    {StringFromSet, "STRING_FROM_SET", ""},
    {StringLength, "STRING_LENGTH", ""},
  )

  struct SchemaAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that a schema could not be created due to a naming conflict.
  # Please select a different name and then try again.
  class SchemaAlreadyExistsException < ServiceError
    json_error SchemaAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct SchemaAlreadyPublishedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that a schema is already published.
  class SchemaAlreadyPublishedException < ServiceError
    json_error SchemaAlreadyPublishedExceptionPayload, message: message, message_key: "Message"
  end

  # A facet.
  class SchemaFacet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the schema that contains the facet with no minor component.
    # See arns and [In-Place Schema
    # Upgrade](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/schemas_inplaceschemaupgrade.html)
    # for a description of when to provide minor versions. If this value is
    # set, FacetName must also be set.
    member schema_arn : ::String, "SchemaArn"

    # The name of the facet. If this value is set, SchemaArn must also be
    # set.
    member facet_name : ::String, "FacetName"

    define_shape_methods
  end

  struct StillContainsLinksExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The object could not be deleted because links still exist. Remove the
  # links and then try the operation again.
  class StillContainsLinksException < ServiceError
    json_error StillContainsLinksExceptionPayload, message: message, message_key: "Message"
  end

  # The tag structure that contains a tag key and value.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key that is associated with the tag.
    member key : ::String, "Key"

    # The value that is associated with the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. Tagging is only
    # supported for directories.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tag key-value pairs.
    member tags : ::Array(AWS::CloudDirectory::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the data for a typed attribute. You can set one, and only one,
  # of the elements. Each attribute in an item is a name-value pair.
  # Attributes have a single value.
  module TypedAttributeValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_binary_value, Variants::BinaryValue, ::Bytes},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_number_value, Variants::NumberValue, ::String},
        {as_datetime_value, Variants::DatetimeValue, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string data value.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A binary data value.
      class BinaryValue
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_binary_value, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # A Boolean data value.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A number data value.
      class NumberValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_number_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A date and time value.
      class DatetimeValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_datetime_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::BinaryValue | Variants::BooleanValue | Variants::NumberValue | Variants::DatetimeValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {binary_value, BinaryValue, ::Bytes},
      {boolean_value, BooleanValue, ::Bool},
      {number_value, NumberValue, ::String},
      {datetime_value, DatetimeValue, ::Time},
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
                 when "StringValue"   then Variants::StringValue.new(pull)
                 when "BinaryValue"   then Variants::BinaryValue.new(pull)
                 when "BooleanValue"  then Variants::BooleanValue.new(pull)
                 when "NumberValue"   then Variants::NumberValue.new(pull)
                 when "DatetimeValue" then Variants::DatetimeValue.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TypedAttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TypedAttributeValue",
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
              in Variants::StringValue   then "StringValue"
              in Variants::BinaryValue   then "BinaryValue"
              in Variants::BooleanValue  then "BooleanValue"
              in Variants::NumberValue   then "NumberValue"
              in Variants::DatetimeValue then "DatetimeValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CloudDirectory::TypedAttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::CloudDirectory::TypedAttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CloudDirectory::TypedAttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CloudDirectory::TypedAttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CloudDirectory::TypedAttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  # A range of attribute values. For more information, see [Range
  # Filters](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_range_filters.html).
  class TypedAttributeValueRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The inclusive or exclusive range start.
    member start_mode : (AWS::CloudDirectory::RangeMode | ::String), "StartMode", converter: AWS::CloudDirectory::Converters::RangeMode, required: true

    # **Required.**
    # The inclusive or exclusive range end.
    member end_mode : (AWS::CloudDirectory::RangeMode | ::String), "EndMode", converter: AWS::CloudDirectory::Converters::RangeMode, required: true

    # The value to start the range at.
    member start_value : AWS::CloudDirectory::TypedAttributeValue::Type, "StartValue", converter: AWS::CloudDirectory::TypedAttributeValue

    # The attribute value to terminate the range at.
    member end_value : AWS::CloudDirectory::TypedAttributeValue::Type, "EndValue", converter: AWS::CloudDirectory::TypedAttributeValue

    define_shape_methods
  end

  # A typed link attribute definition.
  class TypedLinkAttributeDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the typed link attribute.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the attribute.
    member type_ : (AWS::CloudDirectory::FacetAttributeType | ::String), "Type", converter: AWS::CloudDirectory::Converters::FacetAttributeType, required: true

    # **Required.**
    # The required behavior of the `TypedLinkAttributeDefinition`.
    member required_behavior : (AWS::CloudDirectory::RequiredAttributeBehavior | ::String), "RequiredBehavior", converter: AWS::CloudDirectory::Converters::RequiredAttributeBehavior, required: true

    # The default value of the attribute (if configured).
    member default_value : AWS::CloudDirectory::TypedAttributeValue::Type, "DefaultValue", converter: AWS::CloudDirectory::TypedAttributeValue

    # Whether the attribute is mutable or not.
    member is_immutable : ::Bool, "IsImmutable", default: false

    # Validation rules that are attached to the attribute definition.
    member rules : ::Hash(::String, AWS::CloudDirectory::Rule), "Rules"

    define_shape_methods
  end

  # Identifies the range of attributes that are used by a specified filter.
  class TypedLinkAttributeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The range of attribute values that are being selected.
    member range : AWS::CloudDirectory::TypedAttributeValueRange, "Range", required: true

    # The unique name of the typed link attribute.
    member attribute_name : ::String, "AttributeName"

    define_shape_methods
  end

  # Defines the typed links structure and its attributes. To create a typed
  # link facet, use the CreateTypedLinkFacet API.
  class TypedLinkFacet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the typed link facet.
    member name : ::String, "Name", required: true

    # **Required.**
    # A set of key-value pairs associated with the typed link. Typed link
    # attributes are used when you have data values that are related to the
    # link itself, and not to one of the two objects being linked. Identity
    # attributes also serve to distinguish the link from others of the same
    # type between the same objects.
    member attributes : ::Array(AWS::CloudDirectory::TypedLinkAttributeDefinition), "Attributes", required: true

    # **Required.**
    # The set of attributes that distinguish links made from this facet from
    # each other, in the order of significance. Listing typed links can
    # filter on the values of these attributes. See ListOutgoingTypedLinks
    # and ListIncomingTypedLinks for details.
    member identity_attribute_order : ::Array(::String), "IdentityAttributeOrder", required: true

    define_shape_methods
  end

  # A typed link facet attribute update.
  class TypedLinkFacetAttributeUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to update.
    member attribute : AWS::CloudDirectory::TypedLinkAttributeDefinition, "Attribute", required: true

    # **Required.**
    # The action to perform when updating the attribute.
    member action : (AWS::CloudDirectory::UpdateActionType | ::String), "Action", converter: AWS::CloudDirectory::Converters::UpdateActionType, required: true

    define_shape_methods
  end

  # Identifies the schema Amazon Resource Name (ARN) and facet name for the
  # typed link.
  class TypedLinkSchemaAndFacetName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", required: true

    # **Required.**
    # The unique name of the typed link facet.
    member typed_link_name : ::String, "TypedLinkName", required: true

    define_shape_methods
  end

  # Contains all the information that is used to uniquely identify a typed
  # link. The parameters discussed in this topic are used to uniquely
  # specify the typed link being operated on. The AttachTypedLink API
  # returns a typed link specifier while the DetachTypedLink API accepts one
  # as input. Similarly, the ListIncomingTypedLinks and
  # ListOutgoingTypedLinks API operations provide typed link specifiers as
  # output. You can also construct a typed link specifier from scratch.
  class TypedLinkSpecifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the typed link facet that is associated with the typed
    # link.
    member typed_link_facet : AWS::CloudDirectory::TypedLinkSchemaAndFacetName, "TypedLinkFacet", required: true

    # **Required.**
    # Identifies the source object that the typed link will attach to.
    member source_object_reference : AWS::CloudDirectory::ObjectReference, "SourceObjectReference", required: true

    # **Required.**
    # Identifies the target object that the typed link will attach to.
    member target_object_reference : AWS::CloudDirectory::ObjectReference, "TargetObjectReference", required: true

    # **Required.**
    # Identifies the attribute value to update.
    member identity_attribute_values : ::Array(AWS::CloudDirectory::AttributeNameAndValue), "IdentityAttributeValues", required: true

    define_shape_methods
  end

  struct UnsupportedIndexTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the requested index type is not supported.
  class UnsupportedIndexTypeException < ServiceError
    json_error UnsupportedIndexTypeExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. Tagging is only
    # supported for directories.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Keys of the tag that need to be removed from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudDirectory::UpdateActionType, UpdateActionType,
    {CreateOrUpdate, "CREATE_OR_UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  class UpdateFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Facet. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The name of the facet.
    member name : ::String, "Name", required: true

    # List of attributes that need to be updated in a given schema Facet.
    # Each attribute is followed by `AttributeAction`, which specifies the
    # type of update operation to perform.
    member attribute_updates : ::Array(AWS::CloudDirectory::FacetAttributeUpdate), "AttributeUpdates"

    # The object type that is associated with the facet. See
    # CreateFacetRequest$ObjectType for more details.
    member object_type : (AWS::CloudDirectory::ObjectType | ::String), "ObjectType", converter: AWS::CloudDirectory::Converters::ObjectType

    define_shape_methods
  end

  class UpdateFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLinkAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the updated typed link resides. For more information, see arns
    # or [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # Allows a typed link specifier to be accepted as input.
    member typed_link_specifier : AWS::CloudDirectory::TypedLinkSpecifier, "TypedLinkSpecifier", required: true

    # **Required.**
    # The attributes update structure.
    member attribute_updates : ::Array(AWS::CloudDirectory::LinkAttributeUpdate), "AttributeUpdates", required: true

    define_shape_methods
  end

  class UpdateLinkAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateObjectAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the Directory
    # where the object resides. For more information, see arns.
    member directory_arn : ::String, "DirectoryArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The reference that identifies the object.
    member object_reference : AWS::CloudDirectory::ObjectReference, "ObjectReference", required: true

    # **Required.**
    # The attributes update structure.
    member attribute_updates : ::Array(AWS::CloudDirectory::ObjectAttributeUpdate), "AttributeUpdates", required: true

    define_shape_methods
  end

  class UpdateObjectAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ObjectIdentifier` of the updated object.
    member object_identifier : ::String, "ObjectIdentifier"

    define_shape_methods
  end

  class UpdateSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the development schema. For more
    # information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The name of the schema.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN that is associated with the updated schema. For more
    # information, see arns.
    member schema_arn : ::String, "SchemaArn"

    define_shape_methods
  end

  class UpdateTypedLinkFacetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that is associated with the schema. For
    # more information, see arns.
    member schema_arn : ::String, "SchemaArn", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-data-partition"}

    # **Required.**
    # The unique name of the typed link facet.
    member name : ::String, "Name", required: true

    # **Required.**
    # Attributes update structure.
    member attribute_updates : ::Array(AWS::CloudDirectory::TypedLinkFacetAttributeUpdate), "AttributeUpdates", required: true

    # **Required.**
    # The order of identity attributes for the facet, from most significant
    # to least significant. The ability to filter typed links considers the
    # order that the attributes are defined on the typed link facet. When
    # providing ranges to a typed link selection, any inexact ranges must be
    # specified at the end. Any attributes that do not have a range
    # specified are presumed to match the entire range. Filters are
    # interpreted in the order of the attributes on the typed link facet,
    # not the order in which they are supplied to any API calls. For more
    # information about identity attributes, see [Typed
    # Links](https://docs.aws.amazon.com/clouddirectory/latest/developerguide/directory_objects_links.html#directory_objects_links_typedlink).
    member identity_attribute_order : ::Array(::String), "IdentityAttributeOrder", required: true

    define_shape_methods
  end

  class UpdateTypedLinkFacetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpgradeAppliedSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The revision of the published schema to upgrade the directory to.
    member published_schema_arn : ::String, "PublishedSchemaArn", required: true

    # **Required.**
    # The ARN for the directory to which the upgraded schema will be
    # applied.
    member directory_arn : ::String, "DirectoryArn", required: true

    # Used for testing whether the major version schemas are backward
    # compatible or not. If schema compatibility fails, an exception would
    # be thrown else the call would succeed but no changes will be saved.
    # This parameter is optional.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class UpgradeAppliedSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the upgraded schema that is returned as part of the
    # response.
    member upgraded_schema_arn : ::String, "UpgradedSchemaArn"

    # The ARN of the directory that is returned as part of the response.
    member directory_arn : ::String, "DirectoryArn"

    define_shape_methods
  end

  class UpgradePublishedSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the development schema with the changes used for the
    # upgrade.
    member development_schema_arn : ::String, "DevelopmentSchemaArn", required: true

    # **Required.**
    # The ARN of the published schema to be upgraded.
    member published_schema_arn : ::String, "PublishedSchemaArn", required: true

    # **Required.**
    # Identifies the minor version of the published schema that will be
    # created. This parameter is NOT optional.
    member minor_version : ::String, "MinorVersion", required: true

    # Used for testing whether the Development schema provided is backwards
    # compatible, or not, with the publish schema provided by the user to be
    # upgraded. If schema compatibility fails, an exception would be thrown
    # else the call would succeed. This parameter is optional and defaults
    # to false.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class UpgradePublishedSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the upgraded schema that is returned as part of the
    # response.
    member upgraded_schema_arn : ::String, "UpgradedSchemaArn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that your request is malformed in some manner. See the
  # exception message.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
