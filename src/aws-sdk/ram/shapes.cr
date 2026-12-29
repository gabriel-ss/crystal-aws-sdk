require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RAM
  class AcceptResourceShareInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the invitation that you want to accept.
    member resource_share_invitation_arn : ::String, "resourceShareInvitationArn", required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class AcceptResourceShareInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the specified invitation.
    member resource_share_invitation : AWS::RAM::ResourceShareInvitation, "resourceShareInvitation"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class AssociateResourceSharePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share to which you want to add or replace permissions.
    member resource_share_arn : ::String, "resourceShareArn", required: true

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the RAM permission to associate with the resource share. To find
    # the ARN for a permission, use either the ListPermissions operation or
    # go to the [Permissions
    # library](https://console.aws.amazon.com/ram/home#Permissions:) page in
    # the RAM console and then choose the name of the permission. The ARN is
    # displayed on the detail page.
    member permission_arn : ::String, "permissionArn", required: true

    # Specifies the template parameter values for the permission being
    # associated. You must provide values for all parameters declared in the
    # permission template. This parameter is required only if the specified
    # permission has template parameters.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterInput), "permissionTemplateParameters"

    # Specifies whether the specified permission should replace the existing
    # permission associated with the resource share. Use `true` to replace
    # the current permissions. Use `false` to add the permission to a
    # resource share that currently doesn't have a permission. The default
    # value is `false`.
    #
    # **Note:**
    #
    # A resource share can have only one permission per resource type. If a
    # resource share already has a permission for the specified resource
    # type and you don't set `replace` to `true` then the operation returns
    # an error. This helps prevent accidental overwriting of a permission.
    member replace : ::Bool, "replace"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # Specifies the version of the RAM permission to associate with the
    # resource share. You can specify *only* the version that is currently
    # set as the default version for the permission. If you also set the
    # `replace` pararameter to `true`, then this operation updates an
    # outdated version of the permission to the current default version.
    #
    # **Note:**
    #
    # You don't need to specify this parameter because the default behavior
    # is to use the version that is currently set as the default version for
    # the permission. This parameter is supported for backwards
    # compatibility.
    member permission_version : ::Int32, "permissionVersion"

    define_shape_methods
  end

  class AssociateResourceSharePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A return value of `true` indicates that the request succeeded. A value
    # of `false` indicates that the request failed.
    member return_value : ::Bool, "returnValue"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class AssociateResourceShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share that you want to add principals or resources to.
    member resource_share_arn : ::String, "resourceShareArn", required: true

    # Specifies a list of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resources that you want to share. This can be `null` if you
    # want to add only principals.
    member resource_arns : ::Array(::String), "resourceArns"

    # Specifies a list of principals to whom you want to the resource share.
    # This can be `null` if you want to add only resources.
    #
    # What the principals can do with the resources in the share is
    # determined by the RAM permissions that you associate with the resource
    # share. See AssociateResourceSharePermission.
    #
    # You can include the following values:
    #
    # - An Amazon Web Services account ID, for example: `123456789012`
    # - An [Amazon Resource Name
    #   (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    #   of an organization in Organizations, for example:
    #   `organizations::123456789012:organization/o-exampleorgid`
    # - An ARN of an organizational unit (OU) in Organizations, for example:
    #   `organizations::123456789012:ou/o-exampleorgid/ou-examplerootid-exampleouid123`
    # - An ARN of an IAM role, for example:
    #   `iam::123456789012:role/rolename`
    # - An ARN of an IAM user, for example: `iam::123456789012user/username`
    # - A service principal name, for example: `service-id.amazonaws.com`
    #
    # **Note:**
    #
    # Not all resource types can be shared with IAM roles and users. For
    # more information, see [Sharing with IAM roles and
    # users](https://docs.aws.amazon.com/ram/latest/userguide/permissions.html#permissions-rbp-supported-resource-types)
    # in the *Resource Access Manager User Guide*.
    member principals : ::Array(::String), "principals"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # Specifies source constraints (accounts, ARNs, organization IDs, or
    # organization paths) that limit when service principals can access
    # resources in this resource share. When a service principal attempts to
    # access a shared resource, validation is performed to ensure the
    # request originates from one of the specified sources. This helps
    # prevent confused deputy attacks by applying constraints on where
    # service principals can access resources from.
    member sources : ::Array(::String), "sources"

    define_shape_methods
  end

  class AssociateResourceShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain information about the associations.
    member resource_share_associations : ::Array(AWS::RAM::ResourceShareAssociation), "resourceShareAssociations"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  # An object that describes a managed permission associated with a resource
  # share.
  class AssociatedPermission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the associated managed permission.
    member arn : ::String, "arn"

    # The version of the permission currently associated with the resource
    # share.
    member permission_version : ::String, "permissionVersion"

    # Indicates whether the associated resource share is using the default
    # version of the permission.
    member default_version : ::Bool, "defaultVersion"

    # The resource type to which this permission applies.
    member resource_type : ::String, "resourceType"

    # The current status of the association between the permission and the
    # resource share. The following are the possible values:
    #
    # - `ATTACHABLE` – This permission or version can be associated with
    #   resource shares.
    # - `UNATTACHABLE` – This permission or version can't currently be
    #   associated with resource shares.
    # - `DELETING` – This permission or version is in the process of being
    #   deleted.
    # - `DELETED` – This permission or version is deleted.
    # - `DEPRECATED` – The permission owner deprecated this permission. It
    #   can't be associated with new resource shares, but existing
    #   associations continue to function.
    member status : ::String, "status"

    # Indicates what features are available for this resource share. This
    # parameter can have one of the following values:
    #
    # - **STANDARD** – A resource share that supports all functionality.
    #   These resource shares are visible to all principals you share the
    #   resource share with. You can modify these resource shares in RAM
    #   using the console or APIs. This resource share might have been
    #   created by RAM, or it might have been **CREATED_FROM_POLICY** and
    #   then promoted.
    # - **CREATED_FROM_POLICY** – The customer manually shared a resource
    #   by attaching a resource-based policy. That policy did not match any
    #   existing managed permissions, so RAM created this customer managed
    #   permission automatically on the customer's behalf based on the
    #   attached policy document. This type of resource share is visible
    #   only to the Amazon Web Services account that created it. You can't
    #   modify it in RAM unless you promote it. For more information, see
    #   PromoteResourceShareCreatedFromPolicy.
    # - **PROMOTING_TO_STANDARD** – This resource share was originally
    #   `CREATED_FROM_POLICY`, but the customer ran the
    #   PromoteResourceShareCreatedFromPolicy and that operation is still in
    #   progress. This value changes to `STANDARD` when complete.
    member feature_set : (AWS::RAM::PermissionFeatureSet | ::String), "featureSet", converter: AWS::RAM::Converters::PermissionFeatureSet

    # The date and time when the association between the permission and the
    # resource share was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of a resource share associated with this permission.
    member resource_share_arn : ::String, "resourceShareArn"

    # The template parameter values provided when the permission was
    # associated with this resource share. If the permission has no declared
    # template parameters, this member doesn't appear in the response.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameter), "permissionTemplateParameters"

    define_shape_methods
  end

  # Information about a source association in a resource share. Source
  # associations control which sources can be used with service principals.
  class AssociatedSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource share that contains the
    # source association.
    member resource_share_arn : ::String, "resourceShareArn"

    # The identifier of the source. This can be an account ID, Amazon
    # Resource Name (ARN), organization ID, or organization path.
    member source_id : ::String, "sourceId"

    # The type of source.
    member source_type : ::String, "sourceType"

    # The current status of the source association.
    member status : ::String, "status"

    # The date and time when the source association was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the source association was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # A message about the status of the source association.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  class CreatePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the name of the customer managed permission. The name must
    # be unique within the Amazon Web Services Region.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies the name of the resource type that this customer managed
    # permission applies to.
    #
    # The format is `:` and is case sensitive. For example, to specify an
    # Amazon EC2 Subnet, you can use the string `ec2:Subnet`. To see the
    # list of valid values for this parameter, query the ListResourceTypes
    # operation. This value must match the display name of the resource
    # (available in `ListResourceTypes`).
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # A string in JSON format string that contains the following elements of
    # a resource-based policy:
    #
    # - **Effect**: must be set to `ALLOW`.
    # - **Action**: specifies the actions that are allowed by this customer
    #   managed permission. The list must contain only actions that are
    #   supported by the specified resource type. For a list of all actions
    #   supported by each resource type, see [Actions, resources, and
    #   condition keys for Amazon Web Services
    #   services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    #   in the *Identity and Access Management User Guide*.
    # - **Condition**: (optional) specifies conditional parameters that must
    #   evaluate to true when a user attempts an action for that action to
    #   be allowed. For more information about the Condition element, see
    #   [IAM policies: Condition
    #   element](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_condition.html)
    #   in the *Identity and Access Management User Guide*.
    #
    # This template can't include either the `Resource` or `Principal`
    # elements. Those are both filled in by RAM when it instantiates the
    # resource-based policy on each resource shared using this managed
    # permission. The `Resource` comes from the ARN of the specific resource
    # that you are sharing. The `Principal` comes from the list of
    # identities added to the resource share.
    member policy_template : ::String, "policyTemplate", required: true

    # Specifies a list of template parameter declarations for this
    # permission. Each declaration defines a named placeholder that can be
    # used in the policy template using the syntax `@{parameterName}`.
    # Template parameters can only appear in Condition Key and Condition
    # Value fields of the policy. When you associate this permission with a
    # resource share, you must provide values for all declared parameters.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterDeclaration), "permissionTemplateParameters"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # Specifies a list of one or more tag key and value pairs to attach to
    # the permission.
    member tags : ::Array(AWS::RAM::Tag), "tags"

    define_shape_methods
  end

  class CreatePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure with information about this customer managed permission.
    member permission : AWS::RAM::ResourceSharePermissionSummary, "permission"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class CreatePermissionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the customer managed permission you're creating a new version for.
    member permission_arn : ::String, "permissionArn", required: true

    # **Required.**
    # A string in JSON format string that contains the following elements of
    # a resource-based policy:
    #
    # - **Effect**: must be set to `ALLOW`.
    # - **Action**: specifies the actions that are allowed by this customer
    #   managed permission. The list must contain only actions that are
    #   supported by the specified resource type. For a list of all actions
    #   supported by each resource type, see [Actions, resources, and
    #   condition keys for Amazon Web Services
    #   services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    #   in the *Identity and Access Management User Guide*.
    # - **Condition**: (optional) specifies conditional parameters that must
    #   evaluate to true when a user attempts an action for that action to
    #   be allowed. For more information about the Condition element, see
    #   [IAM policies: Condition
    #   element](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_condition.html)
    #   in the *Identity and Access Management User Guide*.
    #
    # This template can't include either the `Resource` or `Principal`
    # elements. Those are both filled in by RAM when it instantiates the
    # resource-based policy on each resource shared using this managed
    # permission. The `Resource` comes from the ARN of the specific resource
    # that you are sharing. The `Principal` comes from the list of
    # identities added to the resource share.
    member policy_template : ::String, "policyTemplate", required: true

    # Specifies a list of template parameter declarations for this version
    # of the permission. Each declaration defines a named placeholder that
    # can be used in the policy template. Because each version is
    # independent, you can define the same or a different set of template
    # parameters for each version.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterDeclaration), "permissionTemplateParameters"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class CreatePermissionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the new permission version, including its [Amazon
    # Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html),
    # version number, status, and policy document.
    member permission : AWS::RAM::ResourceSharePermissionDetail, "permission"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class CreateResourceShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the name of the resource share.
    member name : ::String, "name", required: true

    # Specifies a list of one or more ARNs of the resources to associate
    # with the resource share.
    member resource_arns : ::Array(::String), "resourceArns"

    # Specifies a list of one or more principals to associate with the
    # resource share.
    #
    # You can include the following values:
    #
    # - An Amazon Web Services account ID, for example: `123456789012`
    # - An [Amazon Resource Name
    #   (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    #   of an organization in Organizations, for example:
    #   `organizations::123456789012:organization/o-exampleorgid`
    # - An ARN of an organizational unit (OU) in Organizations, for example:
    #   `organizations::123456789012:ou/o-exampleorgid/ou-examplerootid-exampleouid123`
    # - An ARN of an IAM role, for example:
    #   `iam::123456789012:role/rolename`
    # - An ARN of an IAM user, for example: `iam::123456789012user/username`
    # - A service principal name, for example: `service-id.amazonaws.com`
    #
    # **Note:**
    #
    # Not all resource types can be shared with IAM roles and users. For
    # more information, see [Sharing with IAM roles and
    # users](https://docs.aws.amazon.com/ram/latest/userguide/permissions.html#permissions-rbp-supported-resource-types)
    # in the *Resource Access Manager User Guide*.
    member principals : ::Array(::String), "principals"

    # Specifies one or more tags to attach to the resource share itself. It
    # doesn't attach the tags to the resources associated with the resource
    # share.
    member tags : ::Array(AWS::RAM::Tag), "tags"

    # Specifies whether principals outside your organization in
    # Organizations can be associated with a resource share. A value of
    # `true` lets you share with individual Amazon Web Services accounts
    # that are *not* in your organization. A value of `false` only has
    # meaning if your account is a member of an Amazon Web Services
    # Organization. The default value is `true`.
    member allow_external_principals : ::Bool, "allowExternalPrincipals"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # Specifies the [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the RAM permission to associate with the resource share. If you do
    # not specify an ARN for the permission, RAM automatically attaches the
    # default version of the permission for each resource type. You can
    # associate only one permission with each resource type included in the
    # resource share.
    member permission_arns : ::Array(::String), "permissionArns"

    # Specifies source constraints (accounts, ARNs, organization IDs, or
    # organization paths) that limit when service principals can access
    # resources in this resource share. When a service principal attempts to
    # access a shared resource, validation is performed to ensure the
    # request originates from one of the specified sources. This helps
    # prevent confused deputy attacks by applying constraints on where
    # service principals can access resources from.
    member sources : ::Array(::String), "sources"

    # Specifies the template parameter values for each permission being
    # associated that has template parameters. Each entry maps a permission
    # ARN to the parameter values to use when rendering the permission
    # template for this resource share. You must provide values for all
    # parameters declared in each permission template.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionArnAndTemplateParameters), "permissionTemplateParameters"

    # Specifies the configuration of this resource share.
    member resource_share_configuration : AWS::RAM::ResourceShareConfiguration, "resourceShareConfiguration"

    define_shape_methods
  end

  class CreateResourceShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object with information about the new resource share.
    member resource_share : AWS::RAM::ResourceShare, "resourceShare"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class DeletePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the customer managed permission that you want to delete.
    member permission_arn : ::String, "permissionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "permissionArn"}

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods
  end

  class DeletePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A boolean that indicates whether the delete operations succeeded.
    member return_value : ::Bool, "returnValue"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    # This operation is performed asynchronously, and this response
    # parameter indicates the current status.
    member permission_status : (AWS::RAM::PermissionStatus | ::String), "permissionStatus", converter: AWS::RAM::Converters::PermissionStatus

    define_shape_methods
  end

  class DeletePermissionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the permission with the version you want to delete.
    member permission_arn : ::String, "permissionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "permissionArn"}

    # **Required.**
    # Specifies the version number to delete.
    #
    # You can't delete the default version for a customer managed
    # permission.
    #
    # You can't delete a version if it's the only version of the permission.
    # You must either first create another version, or delete the permission
    # completely.
    #
    # You can't delete a version if it is attached to any resource shares.
    # If the version is the default, you must first use
    # SetDefaultPermissionVersion to set a different version as the default
    # for the customer managed permission, and then use
    # AssociateResourceSharePermission to update your resource shares to use
    # the new default version.
    member permission_version : ::Int32, "permissionVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "permissionVersion"}

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods
  end

  class DeletePermissionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A boolean value that indicates whether the operation is successful.
    member return_value : ::Bool, "returnValue"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    # This operation is performed asynchronously, and this response
    # parameter indicates the current status.
    member permission_status : (AWS::RAM::PermissionStatus | ::String), "permissionStatus", converter: AWS::RAM::Converters::PermissionStatus

    define_shape_methods
  end

  class DeleteResourceShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share to delete.
    member resource_share_arn : ::String, "resourceShareArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceShareArn"}

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods
  end

  class DeleteResourceShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A return value of `true` indicates that the request succeeded. A value
    # of `false` indicates that the request failed.
    member return_value : ::Bool, "returnValue"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class DisassociateResourceSharePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share that you want to remove the managed permission
    # from.
    member resource_share_arn : ::String, "resourceShareArn", required: true

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed permission to disassociate from the resource share.
    # Changes to permissions take effect immediately.
    member permission_arn : ::String, "permissionArn", required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class DisassociateResourceSharePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A return value of `true` indicates that the request succeeded. A value
    # of `false` indicates that the request failed.
    member return_value : ::Bool, "returnValue"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class DisassociateResourceShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share that you want to remove resources or principals
    # from.
    member resource_share_arn : ::String, "resourceShareArn", required: true

    # Specifies a list of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # for one or more resources that you want to remove from the resource
    # share. After the operation runs, these resources are no longer shared
    # with principals associated with the resource share.
    member resource_arns : ::Array(::String), "resourceArns"

    # Specifies a list of one or more principals that no longer are to have
    # access to the resources in this resource share.
    #
    # You can include the following values:
    #
    # - An Amazon Web Services account ID, for example: `123456789012`
    # - An [Amazon Resource Name
    #   (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    #   of an organization in Organizations, for example:
    #   `organizations::123456789012:organization/o-exampleorgid`
    # - An ARN of an organizational unit (OU) in Organizations, for example:
    #   `organizations::123456789012:ou/o-exampleorgid/ou-examplerootid-exampleouid123`
    # - An ARN of an IAM role, for example:
    #   `iam::123456789012:role/rolename`
    # - An ARN of an IAM user, for example: `iam::123456789012user/username`
    # - A service principal name, for example: `service-id.amazonaws.com`
    #
    # **Note:**
    #
    # Not all resource types can be shared with IAM roles and users. For
    # more information, see [Sharing with IAM roles and
    # users](https://docs.aws.amazon.com/ram/latest/userguide/permissions.html#permissions-rbp-supported-resource-types)
    # in the *Resource Access Manager User Guide*.
    member principals : ::Array(::String), "principals"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # Specifies source constraints (accounts, ARNs, organization IDs, or
    # organization paths) to remove from the resource share. This enables
    # granular management of source constraints while maintaining service
    # principal associations. At least one source must remain when service
    # principals are present.
    member sources : ::Array(::String), "sources"

    define_shape_methods
  end

  class DisassociateResourceShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects with information about the updated associations
    # for this resource share.
    member resource_share_associations : ::Array(AWS::RAM::ResourceShareAssociation), "resourceShareAssociations"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class EnableSharingWithAwsOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class EnableSharingWithAwsOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A return value of `true` indicates that the request succeeded. A value
    # of `false` indicates that the request failed.
    member return_value : ::Bool, "returnValue"

    define_shape_methods
  end

  class GetPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the permission whose contents you want to retrieve. To find the ARN
    # for a permission, use either the ListPermissions operation or go to
    # the [Permissions
    # library](https://console.aws.amazon.com/ram/home#Permissions:) page in
    # the RAM console and then choose the name of the permission. The ARN is
    # displayed on the detail page.
    member permission_arn : ::String, "permissionArn", required: true

    # Specifies the version number of the RAM permission to retrieve. If you
    # don't specify this parameter, the operation retrieves the default
    # version.
    #
    # To see the list of available versions, use ListPermissionVersions.
    member permission_version : ::Int32, "permissionVersion"

    # Specifies the template parameter values to use when rendering the
    # permission's policy template. Each entry supplies a parameter name and
    # its values. When you provide this parameter, the response contains the
    # rendered policy with the specified values in place of the template
    # parameter placeholders.
    #
    # For `STRING` type parameters, provide a single value. For
    # `STRING_LIST` type parameters, provide one or more values.
    #
    # You can specify this parameter only for permissions that declare
    # template parameters. You must provide values for all parameters
    # declared in the permission template.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterInput), "permissionTemplateParameters"

    define_shape_methods
  end

  class GetPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object with details about the permission.
    member permission : AWS::RAM::ResourceSharePermissionDetail, "permission"

    define_shape_methods
  end

  class GetResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resources whose policies you want to retrieve.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    # Specifies the principal.
    member principal : ::String, "principal"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of resource policy documents in JSON format.
    member policies : ::Array(::String), "policies"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetResourceShareAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether you want to retrieve the associations that involve a
    # specified resource or principal.
    #
    # - `PRINCIPAL` – list the principals whose associations you want to
    #   see.
    # - `RESOURCE` – list the resources whose associations you want to
    #   see.
    member association_type : (AWS::RAM::ResourceShareAssociationType | ::String), "associationType", converter: AWS::RAM::Converters::ResourceShareAssociationType, required: true

    # Specifies a list of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share whose associations you want to retrieve.
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of a resource whose resource shares you want to retrieve.
    #
    # You cannot specify this parameter if the association type is
    # `PRINCIPAL`.
    member resource_arn : ::String, "resourceArn"

    # Specifies the ID of the principal whose resource shares you want to
    # retrieve. This can be an Amazon Web Services account ID, an
    # organization ID, an organizational unit ID, or the [Amazon Resource
    # Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of an individual IAM role or user.
    #
    # You cannot specify this parameter if the association type is
    # `RESOURCE`.
    member principal : ::String, "principal"

    # Specifies that you want to retrieve only associations that have this
    # status.
    member association_status : (AWS::RAM::ResourceShareAssociationStatus | ::String), "associationStatus", converter: AWS::RAM::Converters::ResourceShareAssociationStatus

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetResourceShareAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain the details about the associations.
    member resource_share_associations : ::Array(AWS::RAM::ResourceShareAssociation), "resourceShareAssociations"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetResourceShareInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share invitations you want information about.
    member resource_share_invitation_arns : ::Array(::String), "resourceShareInvitationArns"

    # Specifies that you want details about invitations only for the
    # resource shares described by this list of [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetResourceShareInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain the details about the invitations.
    member resource_share_invitations : ::Array(AWS::RAM::ResourceShareInvitation), "resourceShareInvitations"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetResourceSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of individual resource shares that you want information about.
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # Specifies that you want to retrieve details of only those resource
    # shares that have this status.
    member resource_share_status : (AWS::RAM::ResourceShareStatus | ::String), "resourceShareStatus", converter: AWS::RAM::Converters::ResourceShareStatus

    # **Required.**
    # Specifies that you want to retrieve details of only those resource
    # shares that match the following:
    #
    # - **`SELF`** – resource shares that your account shares with other
    #   accounts
    # - **`OTHER-ACCOUNTS`** – resource shares that other accounts share
    #   with your account
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner, required: true

    # Specifies the name of an individual resource share that you want to
    # retrieve details about.
    member name : ::String, "name"

    # Specifies that you want to retrieve details of only those resource
    # shares that match the specified tag keys and values.
    member tag_filters : ::Array(AWS::RAM::TagFilter), "tagFilters"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to retrieve details of only those resource
    # shares that use the managed permission with this [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member permission_arn : ::String, "permissionArn"

    # Specifies that you want to retrieve details for only those resource
    # shares that use the specified version of the managed permission.
    member permission_version : ::Int32, "permissionVersion"

    define_shape_methods
  end

  class GetResourceSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain the information about the resource
    # shares.
    member resource_shares : ::Array(AWS::RAM::ResourceShare), "resourceShares"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the client token input parameter matched
  # one that was used with a previous call to the operation, but at least
  # one of the other input parameters is different from the previous call.
  class IdempotentParameterMismatchException < ServiceError
    json_error IdempotentParameterMismatchExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidClientTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified client token isn't valid.
  class InvalidClientTokenException < ServiceError
    json_error InvalidClientTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidMaxResultsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified value for `MaxResults` isn't
  # valid.
  class InvalidMaxResultsException < ServiceError
    json_error InvalidMaxResultsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified value for `NextToken` isn't
  # valid. You must specify a value you received in the `NextToken` response
  # of a previous call to this operation.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because a parameter you specified isn't valid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because a policy you specified isn't valid.
  class InvalidPolicyException < ServiceError
    json_error InvalidPolicyExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidResourceTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified resource type isn't valid.
  class InvalidResourceTypeException < ServiceError
    json_error InvalidResourceTypeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateTransitionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the requested operation isn't valid for the
  # resource share in its current state.
  class InvalidStateTransitionException < ServiceError
    json_error InvalidStateTransitionExceptionPayload, message: message, message_key: "message"
  end

  class ListPendingInvitationResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the invitation. You can use GetResourceShareInvitations to find the
    # ARN of the invitation.
    member resource_share_invitation_arn : ::String, "resourceShareInvitationArn", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want the results to include only resources that
    # have the specified scope.
    #
    # - `ALL` – the results include both global and regional resources or
    #   resource types.
    # - `GLOBAL` – the results include only global resources or resource
    #   types.
    # - `REGIONAL` – the results include only regional resources or
    #   resource types.
    #
    # The default value is `ALL`.
    member resource_region_scope : (AWS::RAM::ResourceRegionScopeFilter | ::String), "resourceRegionScope", converter: AWS::RAM::Converters::ResourceRegionScopeFilter

    define_shape_methods
  end

  class ListPendingInvitationResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain the information about the resources
    # included the specified resource share.
    member resources : ::Array(AWS::RAM::Resource), "resources"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed permission.
    member permission_arn : ::String, "permissionArn"

    # Specifies that you want to list only those associations with resource
    # shares that use this version of the managed permission. If you don't
    # provide a value for this parameter, then the operation returns
    # information about associations with resource shares that use any
    # version of the managed permission.
    member permission_version : ::Int32, "permissionVersion"

    # Specifies that you want to list only those associations with resource
    # shares that match this status.
    member association_status : (AWS::RAM::ResourceShareAssociationStatus | ::String), "associationStatus", converter: AWS::RAM::Converters::ResourceShareAssociationStatus

    # Specifies that you want to list only those associations with resource
    # shares that include at least one resource of this resource type.
    member resource_type : ::String, "resourceType"

    # Specifies that you want to list only those associations with resource
    # shares that have a `featureSet` with this value.
    member feature_set : (AWS::RAM::PermissionFeatureSet | ::String), "featureSet", converter: AWS::RAM::Converters::PermissionFeatureSet

    # When `true`, specifies that you want to list only those associations
    # with resource shares that use the default version of the specified
    # managed permission.
    #
    # When `false` (the default value), lists associations with resource
    # shares that use any version of the specified managed permission.
    member default_version : ::Bool, "defaultVersion"

    # Specifies that you want to list only those associations with resource
    # shares owned by a specific entity:
    #
    # - `SELF` – returns only associations with resource shares owned by
    #   the calling account.
    # - `OTHER-ACCOUNTS` – returns only associations with resource shares
    #   owned by other Amazon Web Services accounts.
    #
    # If you don't specify this parameter, the default is `SELF`.
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share for which you want to retrieve permission
    # associations.
    member resource_share_arn : ::String, "resourceShareArn"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPermissionAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure with information about this customer managed permission.
    member permissions : ::Array(AWS::RAM::AssociatedPermission), "permissions"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the RAM permission whose versions you want to list. You can use the
    # `permissionVersion` parameter on the AssociateResourceSharePermission
    # operation to specify a non-default version to attach.
    member permission_arn : ::String, "permissionArn", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPermissionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain details for each of the available
    # versions.
    member permissions : ::Array(AWS::RAM::ResourceSharePermissionSummary), "permissions"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies that you want to list only those permissions that apply to
    # the specified resource type. This parameter is not case sensitive.
    #
    # For example, to list only permissions that apply to Amazon EC2
    # subnets, specify `ec2:subnet`. You can use the ListResourceTypes
    # operation to get the specific string required.
    member resource_type : ::String, "resourceType"

    # Specifies that you want to list only permissions owned by a specific
    # entity:
    #
    # - `SELF` – returns only permissions owned by the calling account.
    # - `OTHER-ACCOUNTS` – returns only permissions shared with the
    #   calling account by other accounts.
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want to list only permissions of this type:
    #
    # - `AWS` – returns only Amazon Web Services managed permissions.
    # - `LOCAL` – returns only customer managed permissions
    # - `ALL` – returns both Amazon Web Services managed permissions and
    #   customer managed permissions.
    #
    # If you don't specify this parameter, the default is `All`.
    member permission_type : (AWS::RAM::PermissionTypeFilter | ::String), "permissionType", converter: AWS::RAM::Converters::PermissionTypeFilter

    # Specifies that you want to filter the results to include only
    # permissions with the specified status. For example, use `ATTACHABLE`
    # to list only permissions that can be associated with resource shares,
    # or `DEPRECATED` to list only deprecated permissions.
    member permission_status : (AWS::RAM::PermissionStatus | ::String), "permissionStatus", converter: AWS::RAM::Converters::PermissionStatus

    define_shape_methods
  end

  class ListPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects with information about the permissions.
    member permissions : ::Array(AWS::RAM::ResourceSharePermissionSummary), "permissions"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrincipalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies that you want to list information for only resource shares
    # that match the following:
    #
    # - **`SELF`** – principals that your account is sharing resources
    #   with
    # - **`OTHER-ACCOUNTS`** – principals that are sharing resources with
    #   your account
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner, required: true

    # Specifies that you want to list principal information for the resource
    # share with the specified [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_arn : ::String, "resourceArn"

    # Specifies that you want to list information for only the listed
    # principals.
    #
    # You can include the following values:
    #
    # - An Amazon Web Services account ID, for example: `123456789012`
    # - An [Amazon Resource Name
    #   (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    #   of an organization in Organizations, for example:
    #   `organizations::123456789012:organization/o-exampleorgid`
    # - An ARN of an organizational unit (OU) in Organizations, for example:
    #   `organizations::123456789012:ou/o-exampleorgid/ou-examplerootid-exampleouid123`
    # - An ARN of an IAM role, for example:
    #   `iam::123456789012:role/rolename`
    # - An ARN of an IAM user, for example: `iam::123456789012user/username`
    # - A service principal name, for example: `service-id.amazonaws.com`
    #
    # **Note:**
    #
    # Not all resource types can be shared with IAM roles and users. For
    # more information, see [Sharing with IAM roles and
    # users](https://docs.aws.amazon.com/ram/latest/userguide/permissions.html#permissions-rbp-supported-resource-types)
    # in the *Resource Access Manager User Guide*.
    member principals : ::Array(::String), "principals"

    # Specifies that you want to list information for only principals
    # associated with resource shares that include the specified resource
    # type.
    #
    # For a list of valid values, query the ListResourceTypes operation.
    member resource_type : ::String, "resourceType"

    # Specifies that you want to list information for only principals
    # associated with the resource shares specified by a list the [Amazon
    # Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPrincipalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain the details about the principals.
    member principals : ::Array(AWS::RAM::Principal), "principals"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReplacePermissionAssociationsWorkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of IDs. These values come from the `id`field of the
    # `replacePermissionAssociationsWork`structure returned by the
    # ReplacePermissionAssociations operation.
    member work_ids : ::Array(::String), "workIds"

    # Specifies that you want to see only the details about requests with a
    # status that matches this value.
    member status : (AWS::RAM::ReplacePermissionAssociationsWorkStatus | ::String), "status", converter: AWS::RAM::Converters::ReplacePermissionAssociationsWorkStatus

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListReplacePermissionAssociationsWorkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of data structures that provide details of the matching work
    # IDs.
    member replace_permission_associations_works : ::Array(AWS::RAM::ReplacePermissionAssociationsWork), "replacePermissionAssociationsWorks"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceSharePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share for which you want to retrieve the associated
    # permissions.
    member resource_share_arn : ::String, "resourceShareArn", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListResourceSharePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the permissions associated with the
    # resource share.
    member permissions : ::Array(AWS::RAM::ResourceSharePermissionSummary), "permissions"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want the results to include only resources that
    # have the specified scope.
    #
    # - `ALL` – the results include both global and regional resources or
    #   resource types.
    # - `GLOBAL` – the results include only global resources or resource
    #   types.
    # - `REGIONAL` – the results include only regional resources or
    #   resource types.
    #
    # The default value is `ALL`.
    member resource_region_scope : (AWS::RAM::ResourceRegionScopeFilter | ::String), "resourceRegionScope", converter: AWS::RAM::Converters::ResourceRegionScopeFilter

    define_shape_methods
  end

  class ListResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain information about the resource types
    # that can be shared using RAM.
    member resource_types : ::Array(AWS::RAM::ServiceNameAndResourceType), "resourceTypes"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies that you want to list only the resource shares that match
    # the following:
    #
    # - **`SELF`** – resources that your account shares with other
    #   accounts
    # - **`OTHER-ACCOUNTS`** – resources that other accounts share with
    #   your account
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner, required: true

    # Specifies that you want to list only the resource shares that are
    # associated with the specified principal.
    member principal : ::String, "principal"

    # Specifies that you want to list only the resource shares that include
    # resources of the specified resource type.
    #
    # For valid values, query the ListResourceTypes operation.
    member resource_type : ::String, "resourceType"

    # Specifies that you want to list only the resource shares that include
    # resources with the specified [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_arns : ::Array(::String), "resourceArns"

    # Specifies that you want to list only resources in the resource shares
    # identified by the specified [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value that is specific to the operation. If additional
    # items exist beyond the number you specify, the `NextToken` response
    # element is returned with a value (not null). Include the specified
    # value as the `NextToken` request parameter in the next call to the
    # operation to get the next part of the results. Note that the service
    # might return fewer results than the maximum even when there are more
    # results available. You should check `NextToken` after every operation
    # to ensure that you receive all of the results.
    member max_results : ::Int32, "maxResults"

    # Specifies that you want the results to include only resources that
    # have the specified scope.
    #
    # - `ALL` – the results include both global and regional resources or
    #   resource types.
    # - `GLOBAL` – the results include only global resources or resource
    #   types.
    # - `REGIONAL` – the results include only regional resources or
    #   resource types.
    #
    # The default value is `ALL`.
    member resource_region_scope : (AWS::RAM::ResourceRegionScopeFilter | ::String), "resourceRegionScope", converter: AWS::RAM::Converters::ResourceRegionScopeFilter

    define_shape_methods
  end

  class ListResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain information about the resources.
    member resources : ::Array(AWS::RAM::Resource), "resources"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSourceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Names (ARNs) of the resource shares for which you
    # want to retrieve source associations.
    member resource_share_arns : ::Array(::String), "resourceShareArns"

    # The identifier of the source for which you want to retrieve
    # associations. This can be an account ID, Amazon Resource Name (ARN),
    # organization ID, or organization path.
    member source_id : ::String, "sourceId"

    # The type of source for which you want to retrieve associations.
    member source_type : ::String, "sourceType"

    # The status of the source associations that you want to retrieve.
    member association_status : (AWS::RAM::ResourceShareAssociationStatus | ::String), "associationStatus", converter: AWS::RAM::Converters::ResourceShareAssociationStatus

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `nextToken`
    # value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSourceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the source associations.
    member source_associations : ::Array(AWS::RAM::AssociatedSource), "sourceAssociations"

    # The pagination token to use to retrieve the next page of results. This
    # value is `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct MalformedArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified [Amazon Resource Name
  # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
  # has a format that isn't valid.
  class MalformedArnException < ServiceError
    json_error MalformedArnExceptionPayload, message: message, message_key: "message"
  end

  struct MalformedPolicyTemplateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the policy template that you provided isn't
  # valid.
  class MalformedPolicyTemplateException < ServiceError
    json_error MalformedPolicyTemplateExceptionPayload, message: message, message_key: "message"
  end

  struct MissingRequiredParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because a required input parameter is missing.
  class MissingRequiredParameterException < ServiceError
    json_error MissingRequiredParameterExceptionPayload, message: message, message_key: "message"
  end

  struct OperationNotPermittedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the requested operation isn't permitted.
  class OperationNotPermittedException < ServiceError
    json_error OperationNotPermittedExceptionPayload, message: message, message_key: "message"
  end

  struct PermissionAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because a permission with the specified name
  # already exists in the requested Amazon Web Services Region. Choose a
  # different name.
  class PermissionAlreadyExistsException < ServiceError
    json_error PermissionAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # Contains a permission ARN and its associated template parameter values.
  # The CreateResourceShare operation uses this structure when associating
  # permissions that have template parameters.
  class PermissionArnAndTemplateParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the permission to associate with the resource share.
    member permission_arn : ::String, "permissionArn"

    # The list of template parameter values to assign for this permission.
    # You must provide values for all parameters declared in the permission
    # template.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterInput), "permissionTemplateParameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::PermissionFeatureSet, PermissionFeatureSet,
    {CreatedFromPolicy, "CREATED_FROM_POLICY", ""},
    {PromotingToStandard, "PROMOTING_TO_STANDARD", ""},
    {Standard, "STANDARD", ""},
  )

  struct PermissionLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because it would exceed the maximum number of
  # permissions you can create in each Amazon Web Services Region. To view
  # the limits for your Amazon Web Services account, see the [RAM page in
  # the Service Quotas
  # console](https://console.aws.amazon.com/servicequotas/home/services/ram/quotas).
  class PermissionLimitExceededException < ServiceError
    json_error PermissionLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::PermissionStatus, PermissionStatus,
    {Attachable, "ATTACHABLE", ""},
    {Unattachable, "UNATTACHABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # Contains the declaration of a template parameter for a customer managed
  # permission. When returned in the context of a permission association, it
  # also includes the values assigned to that parameter.
  class PermissionTemplateParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the template parameter.
    member name : ::String, "name"

    # The type of the template parameter. This can be one of the following
    # values:
    #
    # - `STRING` – A single string value.
    # - `STRING_LIST` – One or more string values.
    member type_ : (AWS::RAM::PermissionTemplateParameterType | ::String), "type", converter: AWS::RAM::Converters::PermissionTemplateParameterType

    # A description of the template parameter.
    member description : ::String, "description"

    # The values assigned to this template parameter in the context of a
    # permission association. This field is present only when the parameter
    # has been assigned values (for example, in the response from
    # ListPermissionAssociations or ListResourceSharePermissions).
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Describes a template parameter declaration for a customer managed
  # permission. Each declaration defines a named placeholder that can be
  # used in the permission's policy template.
  class PermissionTemplateParameterDeclaration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the template parameter. This name is used as the
    # placeholder in the policy template using the syntax
    # `@{parameterName}`.
    member name : ::String, "name"

    # The type of the template parameter. This can be one of the following
    # values:
    #
    # - `STRING` – A single string value that is substituted directly into
    #   the template.
    # - `STRING_LIST` – One or more string values that expand to an array
    #   in the rendered policy.
    member type_ : (AWS::RAM::PermissionTemplateParameterType | ::String), "type", converter: AWS::RAM::Converters::PermissionTemplateParameterType

    # A description of the template parameter that helps consumers
    # understand what value to provide.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains the name and values to assign to a template parameter when
  # associating a permission template with a resource share.
  class PermissionTemplateParameterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the template parameter to assign a value to. This must
    # match a parameter name declared in the permission template.
    member name : ::String, "name"

    # The values to assign to the template parameter. For `STRING` type
    # parameters, provide a single value. For `STRING_LIST` type parameters,
    # provide one or more values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::PermissionTemplateParameterType, PermissionTemplateParameterType,
    {String, "STRING", ""},
    {StringList, "STRING_LIST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RAM::PermissionType, PermissionType,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {AwsManaged, "AWS_MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RAM::PermissionTypeFilter, PermissionTypeFilter,
    {All, "ALL", ""},
    {AwsManaged, "AWS_MANAGED", ""},
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
  )

  struct PermissionVersionsLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because it would exceed the limit for the number of
  # versions you can have for a permission. To view the limits for your
  # Amazon Web Services account, see the [RAM page in the Service Quotas
  # console](https://console.aws.amazon.com/servicequotas/home/services/ram/quotas).
  class PermissionVersionsLimitExceededException < ServiceError
    json_error PermissionVersionsLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Describes a principal for use with Resource Access Manager.
  class Principal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the principal that can be associated with a resource share.
    member id : ::String, "id"

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of a resource share the principal is associated with.
    member resource_share_arn : ::String, "resourceShareArn"

    # The date and time when the principal was associated with the resource
    # share.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the association between the resource share and
    # the principal was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the relationship between the Amazon Web Services account the
    # principal belongs to and the account that owns the resource share:
    #
    # - `True` – The two accounts belong to same organization.
    # - `False` – The two accounts do not belong to the same organization.
    member external : ::Bool, "external"

    define_shape_methods
  end

  class PromotePermissionCreatedFromPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the `CREATED_FROM_POLICY` permission that you want to promote. You
    # can get this [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # by calling the ListResourceSharePermissions operation.
    member permission_arn : ::String, "permissionArn", required: true

    # **Required.**
    # Specifies a name for the promoted customer managed permission.
    member name : ::String, "name", required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class PromotePermissionCreatedFromPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the promoted customer managed permission, including its
    # [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html),
    # version, and status.
    member permission : AWS::RAM::ResourceSharePermissionSummary, "permission"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class PromoteResourceShareCreatedFromPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share to promote.
    member resource_share_arn : ::String, "resourceShareArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceShareArn"}

    define_shape_methods
  end

  class PromoteResourceShareCreatedFromPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A return value of `true` indicates that the request succeeded. A value
    # of `false` indicates that the request failed.
    member return_value : ::Bool, "returnValue"

    define_shape_methods
  end

  class RejectResourceShareInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the invitation that you want to reject.
    member resource_share_invitation_arn : ::String, "resourceShareInvitationArn", required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class RejectResourceShareInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains the details about the rejected invitation.
    member resource_share_invitation : AWS::RAM::ResourceShareInvitation, "resourceShareInvitation"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class ReplacePermissionAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed permission that you want to replace.
    member from_permission_arn : ::String, "fromPermissionArn", required: true

    # Specifies that you want to updated the permissions for only those
    # resource shares that use the specified version of the managed
    # permission.
    member from_permission_version : ::Int32, "fromPermissionVersion"

    # **Required.**
    # Specifies the ARN of the managed permission that you want to associate
    # with resource shares in place of the one specified by
    # `fromPerssionArn` and `fromPermissionVersion`.
    #
    # The operation always associates the version that is currently the
    # default for the specified managed permission.
    member to_permission_arn : ::String, "toPermissionArn", required: true

    # Specifies the template parameter values to apply when replacing the
    # permission. You must provide values for all parameters declared in the
    # target permission template. This parameter is required only if the
    # target permission (`toPermissionArn`) has template parameters.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterInput), "permissionTemplateParameters"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class ReplacePermissionAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a data structure that you can use to track the asynchronous
    # tasks that RAM performs to complete this operation. You can use the
    # ListReplacePermissionAssociationsWork operation and pass the `id`
    # value returned in this structure.
    member replace_permission_associations_work : AWS::RAM::ReplacePermissionAssociationsWork, "replacePermissionAssociationsWork"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  # A structure that represents the background work that RAM performs when
  # you invoke the ReplacePermissionAssociations operation.
  class ReplacePermissionAssociationsWork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the background task associated with one
    # ReplacePermissionAssociations request.
    member id : ::String, "id"

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed permission that this background task is replacing.
    member from_permission_arn : ::String, "fromPermissionArn"

    # The version of the managed permission that this background task is
    # replacing.
    member from_permission_version : ::String, "fromPermissionVersion"

    # The ARN of the managed permission that this background task is
    # associating with the resource shares in place of the managed
    # permission and version specified in `fromPermissionArn` and
    # `fromPermissionVersion`.
    member to_permission_arn : ::String, "toPermissionArn"

    # The version of the managed permission that this background task is
    # associating with the resource shares. This is always the version that
    # is currently the default for this managed permission.
    member to_permission_version : ::String, "toPermissionVersion"

    # The template parameter values to apply when replacing the permission.
    # This field is present only if the target permission is a template with
    # declared parameters.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameter), "permissionTemplateParameters"

    # Specifies the current status of the background tasks for the specified
    # ID. The output is one of the following strings:
    #
    # - `IN_PROGRESS`
    # - `COMPLETED`
    # - `FAILED`
    member status : (AWS::RAM::ReplacePermissionAssociationsWorkStatus | ::String), "status", converter: AWS::RAM::Converters::ReplacePermissionAssociationsWorkStatus

    # Specifies the reason for a `FAILED` status. This field is present only
    # when there `status` is `FAILED`.
    member status_message : ::String, "statusMessage"

    # The date and time when this asynchronous background task was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the status of this background task was last
    # updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::ReplacePermissionAssociationsWorkStatus, ReplacePermissionAssociationsWorkStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes a resource associated with a resource share in RAM.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource.
    member arn : ::String, "arn"

    # The resource type. This takes the form of:
    # `service-code`:`resource-code`, and is case-insensitive. For example,
    # an Amazon EC2 Subnet would be represented by the string `ec2:subnet`.
    member type_ : ::String, "type"

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share this resource is associated with.
    member resource_share_arn : ::String, "resourceShareArn"

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource group. This value is available only if the resource is
    # part of a resource group.
    member resource_group_arn : ::String, "resourceGroupArn"

    # The current status of the resource.
    member status : (AWS::RAM::ResourceStatus | ::String), "status", converter: AWS::RAM::Converters::ResourceStatus

    # A message about the status of the resource.
    member status_message : ::String, "statusMessage"

    # The date and time when the resource was associated with the resource
    # share.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date an time when the association between the resource and the
    # resource share was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the scope of visibility of this resource:
    #
    # - **REGIONAL** – The resource can be accessed only by using requests
    #   that target the Amazon Web Services Region in which the resource
    #   exists.
    # - **GLOBAL** – The resource can be accessed from any Amazon Web
    #   Services Region.
    member resource_region_scope : (AWS::RAM::ResourceRegionScope | ::String), "resourceRegionScope", converter: AWS::RAM::Converters::ResourceRegionScope

    define_shape_methods
  end

  struct ResourceArnNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified [Amazon Resource Name
  # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
  # was not found.
  class ResourceArnNotFoundException < ServiceError
    json_error ResourceArnNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceOwner, ResourceOwner,
    {Self, "SELF", ""},
    {OtherAccounts, "OTHER-ACCOUNTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceRegionScope, ResourceRegionScope,
    {Regional, "REGIONAL", ""},
    {Global, "GLOBAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceRegionScopeFilter, ResourceRegionScopeFilter,
    {All, "ALL", ""},
    {Regional, "REGIONAL", ""},
    {Global, "GLOBAL", ""},
  )

  # Describes a resource share in RAM.
  class ResourceShare
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share
    member resource_share_arn : ::String, "resourceShareArn"

    # The name of the resource share.
    member name : ::String, "name"

    # The ID of the Amazon Web Services account that owns the resource
    # share.
    member owning_account_id : ::String, "owningAccountId"

    # Indicates whether principals outside your organization in
    # Organizations can be associated with a resource share.
    #
    # - `True` – the resource share can be shared with any Amazon Web
    #   Services account.
    # - `False` – the resource share can be shared with only accounts in
    #   the same organization as the account that owns the resource share.
    member allow_external_principals : ::Bool, "allowExternalPrincipals"

    # The current status of the resource share.
    member status : (AWS::RAM::ResourceShareStatus | ::String), "status", converter: AWS::RAM::Converters::ResourceShareStatus

    # A message about the status of the resource share.
    member status_message : ::String, "statusMessage"

    # The tag key and value pairs attached to the resource share.
    member tags : ::Array(AWS::RAM::Tag), "tags"

    # The date and time when the resource share was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the resource share was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates what features are available for this resource share. This
    # parameter can have one of the following values:
    #
    # - **STANDARD** – A resource share that supports all functionality.
    #   These resource shares are visible to all principals you share the
    #   resource share with. You can modify these resource shares in RAM
    #   using the console or APIs. This resource share might have been
    #   created by RAM, or it might have been **CREATED_FROM_POLICY** and
    #   then promoted.
    # - **CREATED_FROM_POLICY** – The customer manually shared a resource
    #   by attaching a resource-based policy. That policy did not match any
    #   existing managed permissions, so RAM created this customer managed
    #   permission automatically on the customer's behalf based on the
    #   attached policy document. This type of resource share is visible
    #   only to the Amazon Web Services account that created it. You can't
    #   modify it in RAM unless you promote it. For more information, see
    #   PromoteResourceShareCreatedFromPolicy.
    # - **PROMOTING_TO_STANDARD** – This resource share was originally
    #   `CREATED_FROM_POLICY`, but the customer ran the
    #   PromoteResourceShareCreatedFromPolicy and that operation is still in
    #   progress. This value changes to `STANDARD` when complete.
    member feature_set : (AWS::RAM::ResourceShareFeatureSet | ::String), "featureSet", converter: AWS::RAM::Converters::ResourceShareFeatureSet

    # The configuration of the resource share
    member resource_share_configuration : AWS::RAM::ResourceShareConfiguration, "resourceShareConfiguration"

    define_shape_methods
  end

  # Describes an association between a resource share and either a principal
  # or a resource.
  class ResourceShareAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share.
    member resource_share_arn : ::String, "resourceShareArn"

    # The name of the resource share.
    member resource_share_name : ::String, "resourceShareName"

    # The associated entity. This can be either of the following:
    #
    # - For a resource association, this is the [Amazon Resource Name
    #   (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    #   of the resource.
    # - For principal associations, this is one of the following: The ID of
    #   an Amazon Web Services account
    # - The [Amazon Resource Name
    #   (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    #   of an organization in Organizations
    # - The ARN of an organizational unit (OU) in Organizations
    # - The ARN of an IAM role
    # - The ARN of an IAM user
    member associated_entity : ::String, "associatedEntity"

    # The type of entity included in this association.
    member association_type : (AWS::RAM::ResourceShareAssociationType | ::String), "associationType", converter: AWS::RAM::Converters::ResourceShareAssociationType

    # The current status of the association.
    member status : (AWS::RAM::ResourceShareAssociationStatus | ::String), "status", converter: AWS::RAM::Converters::ResourceShareAssociationStatus

    # A message about the status of the association.
    member status_message : ::String, "statusMessage"

    # The date and time when the association was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the association was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the principal belongs to the same organization in
    # Organizations as the Amazon Web Services account that owns the
    # resource share.
    member external : ::Bool, "external"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceShareAssociationStatus, ResourceShareAssociationStatus,
    {Associating, "ASSOCIATING", ""},
    {Associated, "ASSOCIATED", ""},
    {Failed, "FAILED", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {Disassociated, "DISASSOCIATED", ""},
    {Suspended, "SUSPENDED", ""},
    {Suspending, "SUSPENDING", ""},
    {Restoring, "RESTORING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceShareAssociationType, ResourceShareAssociationType,
    {Principal, "PRINCIPAL", ""},
    {Resource, "RESOURCE", ""},
    {Source, "SOURCE", ""},
  )

  # The configuration of the resource share
  class ResourceShareConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the consumer account retains access to the resource
    # share after leaving the organization.
    member retain_sharing_on_account_leave_organization : ::Bool, "retainSharingOnAccountLeaveOrganization"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceShareFeatureSet, ResourceShareFeatureSet,
    {CreatedFromPolicy, "CREATED_FROM_POLICY", ""},
    {PromotingToStandard, "PROMOTING_TO_STANDARD", ""},
    {Standard, "STANDARD", ""},
  )

  # Describes an invitation for an Amazon Web Services account to join a
  # resource share.
  class ResourceShareInvitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the invitation.
    member resource_share_invitation_arn : ::String, "resourceShareInvitationArn"

    # The name of the resource share.
    member resource_share_name : ::String, "resourceShareName"

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share
    member resource_share_arn : ::String, "resourceShareArn"

    # The ID of the Amazon Web Services account that sent the invitation.
    member sender_account_id : ::String, "senderAccountId"

    # The ID of the Amazon Web Services account that received the
    # invitation.
    member receiver_account_id : ::String, "receiverAccountId"

    # The date and time when the invitation was sent.
    member invitation_timestamp : ::Time, "invitationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the invitation.
    member status : (AWS::RAM::ResourceShareInvitationStatus | ::String), "status", converter: AWS::RAM::Converters::ResourceShareInvitationStatus

    # **Deprecated.** This member has been deprecated. Use
    # ListPendingInvitationResources.
    #
    # To view the resources associated with a pending resource share
    # invitation, use ListPendingInvitationResources.
    member resource_share_associations : ::Array(AWS::RAM::ResourceShareAssociation), "resourceShareAssociations"

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IAM user or role that received the invitation.
    member receiver_arn : ::String, "receiverArn"

    define_shape_methods
  end

  struct ResourceShareInvitationAlreadyAcceptedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified invitation was already
  # accepted.
  class ResourceShareInvitationAlreadyAcceptedException < ServiceError
    json_error ResourceShareInvitationAlreadyAcceptedExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceShareInvitationAlreadyRejectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified invitation was already
  # rejected.
  class ResourceShareInvitationAlreadyRejectedException < ServiceError
    json_error ResourceShareInvitationAlreadyRejectedExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceShareInvitationArnNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified [Amazon Resource Name
  # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
  # for an invitation was not found.
  class ResourceShareInvitationArnNotFoundException < ServiceError
    json_error ResourceShareInvitationArnNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceShareInvitationExpiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified invitation is past its
  # expiration date and time.
  class ResourceShareInvitationExpiredException < ServiceError
    json_error ResourceShareInvitationExpiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceShareInvitationStatus, ResourceShareInvitationStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
  )

  struct ResourceShareLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because it would exceed the limit for resource
  # shares for your account. You can associate up to 100 resources per call.
  # To view the limits for your Amazon Web Services account, see the [RAM
  # page in the Service Quotas
  # console](https://console.aws.amazon.com/servicequotas/home/services/ram/quotas).
  class ResourceShareLimitExceededException < ServiceError
    json_error ResourceShareLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about a RAM managed permission.
  class ResourceSharePermissionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of this RAM managed permission.
    member arn : ::String, "arn"

    # The version of the permission described in this response.
    member version : ::String, "version"

    # Specifies whether the version of the permission represented in this
    # response is the default version for this permission.
    member default_version : ::Bool, "defaultVersion"

    # The name of this permission.
    member name : ::String, "name"

    # The resource type to which this permission applies.
    member resource_type : ::String, "resourceType"

    # The permission's effect and actions in JSON format. The `effect`
    # indicates whether the specified actions are allowed or denied. The
    # `actions` list the operations to which the principal is granted or
    # denied access.
    member permission : ::String, "permission"

    # The list of template parameter declarations defined for this
    # permission. Each declaration includes the parameter name, type, and
    # description. This field is present only if the permission is a
    # template with declared parameters.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameterDeclaration), "permissionTemplateParameters"

    # The date and time when the permission was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the permission was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the version of the permission represented in this
    # response is the default version for all resources of this resource
    # type.
    member is_resource_type_default : ::Bool, "isResourceTypeDefault"

    # The type of managed permission. This can be one of the following
    # values:
    #
    # - `AWS_MANAGED` – Amazon Web Services created and manages this
    #   managed permission. You can associate it with your resource shares,
    #   but you can't modify it.
    # - `CUSTOMER_MANAGED` – You, or another principal in your account
    #   created this managed permission. You can associate it with your
    #   resource shares and create new versions that have different
    #   permissions.
    member permission_type : (AWS::RAM::PermissionType | ::String), "permissionType", converter: AWS::RAM::Converters::PermissionType

    # Indicates what features are available for this resource share. This
    # parameter can have one of the following values:
    #
    # - **STANDARD** – A resource share that supports all functionality.
    #   These resource shares are visible to all principals you share the
    #   resource share with. You can modify these resource shares in RAM
    #   using the console or APIs. This resource share might have been
    #   created by RAM, or it might have been **CREATED_FROM_POLICY** and
    #   then promoted.
    # - **CREATED_FROM_POLICY** – The customer manually shared a resource
    #   by attaching a resource-based policy. That policy did not match any
    #   existing managed permissions, so RAM created this customer managed
    #   permission automatically on the customer's behalf based on the
    #   attached policy document. This type of resource share is visible
    #   only to the Amazon Web Services account that created it. You can't
    #   modify it in RAM unless you promote it. For more information, see
    #   PromoteResourceShareCreatedFromPolicy.
    # - **PROMOTING_TO_STANDARD** – This resource share was originally
    #   `CREATED_FROM_POLICY`, but the customer ran the
    #   PromoteResourceShareCreatedFromPolicy and that operation is still in
    #   progress. This value changes to `STANDARD` when complete.
    member feature_set : (AWS::RAM::PermissionFeatureSet | ::String), "featureSet", converter: AWS::RAM::Converters::PermissionFeatureSet

    # The current status of the association between the permission and the
    # resource share. The following are the possible values:
    #
    # - `ATTACHABLE` – This permission or version can be associated with
    #   resource shares.
    # - `UNATTACHABLE` – This permission or version can't currently be
    #   associated with resource shares.
    # - `DELETING` – This permission or version is in the process of being
    #   deleted.
    # - `DELETED` – This permission or version is deleted.
    # - `DEPRECATED` – The permission owner deprecated this permission. It
    #   can't be associated with new resource shares, but existing
    #   associations continue to function.
    member status : (AWS::RAM::PermissionStatus | ::String), "status", converter: AWS::RAM::Converters::PermissionStatus

    # The tag key and value pairs attached to the resource share.
    member tags : ::Array(AWS::RAM::Tag), "tags"

    # The owner of the permission. This can be one of the following values:
    #
    # - `SELF` – The permission is owned by the current account.
    # - `OTHER-ACCOUNTS` – The permission is owned by another account and
    #   shared with the current account.
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner

    define_shape_methods
  end

  # Information about an RAM permission.
  class ResourceSharePermissionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the permission you want information about.
    member arn : ::String, "arn"

    # The version of the permission associated with this resource share.
    member version : ::String, "version"

    # Specifies whether the version of the managed permission used by this
    # resource share is the default version for this managed permission.
    member default_version : ::Bool, "defaultVersion"

    # The name of this managed permission.
    member name : ::String, "name"

    # The type of resource to which this permission applies. This takes the
    # form of: `service-code`:`resource-code`, and is case-insensitive. For
    # example, an Amazon EC2 Subnet would be represented by the string
    # `ec2:subnet`.
    member resource_type : ::String, "resourceType"

    # The current status of the permission.
    member status : ::String, "status"

    # The date and time when the permission was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the permission was last updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the managed permission associated with this resource
    # share is the default managed permission for all resources of this
    # resource type.
    member is_resource_type_default : ::Bool, "isResourceTypeDefault"

    # The type of managed permission. This can be one of the following
    # values:
    #
    # - `AWS_MANAGED` – Amazon Web Services created and manages this
    #   managed permission. You can associate it with your resource shares,
    #   but you can't modify it.
    # - `CUSTOMER_MANAGED` – You, or another principal in your account
    #   created this managed permission. You can associate it with your
    #   resource shares and create new versions that have different
    #   permissions.
    member permission_type : (AWS::RAM::PermissionType | ::String), "permissionType", converter: AWS::RAM::Converters::PermissionType

    # Indicates what features are available for this resource share. This
    # parameter can have one of the following values:
    #
    # - **STANDARD** – A resource share that supports all functionality.
    #   These resource shares are visible to all principals you share the
    #   resource share with. You can modify these resource shares in RAM
    #   using the console or APIs. This resource share might have been
    #   created by RAM, or it might have been **CREATED_FROM_POLICY** and
    #   then promoted.
    # - **CREATED_FROM_POLICY** – The customer manually shared a resource
    #   by attaching a resource-based policy. That policy did not match any
    #   existing managed permissions, so RAM created this customer managed
    #   permission automatically on the customer's behalf based on the
    #   attached policy document. This type of resource share is visible
    #   only to the Amazon Web Services account that created it. You can't
    #   modify it in RAM unless you promote it. For more information, see
    #   PromoteResourceShareCreatedFromPolicy.
    # - **PROMOTING_TO_STANDARD** – This resource share was originally
    #   `CREATED_FROM_POLICY`, but the customer ran the
    #   PromoteResourceShareCreatedFromPolicy and that operation is still in
    #   progress. This value changes to `STANDARD` when complete.
    member feature_set : (AWS::RAM::PermissionFeatureSet | ::String), "featureSet", converter: AWS::RAM::Converters::PermissionFeatureSet

    # The list of template parameters defined for this permission, including
    # their names, types, descriptions, and values. This field is present
    # only if the permission is a template with declared parameters. When
    # returned in the context of a permission association, the values are
    # also included.
    member permission_template_parameters : ::Array(AWS::RAM::PermissionTemplateParameter), "permissionTemplateParameters"

    # A list of the tag key value pairs currently attached to the
    # permission.
    member tags : ::Array(AWS::RAM::Tag), "tags"

    # The owner of the permission. This can be one of the following values:
    #
    # - `SELF` – The permission is owned by the current account.
    # - `OTHER-ACCOUNTS` – The permission is owned by another account and
    #   shared with the current account.
    member resource_owner : (AWS::RAM::ResourceOwner | ::String), "resourceOwner", converter: AWS::RAM::Converters::ResourceOwner

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceShareStatus, ResourceShareStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RAM::ResourceStatus, ResourceStatus,
    {Available, "AVAILABLE", ""},
    {ZonalResourceInaccessible, "ZONAL_RESOURCE_INACCESSIBLE", ""},
    {LimitExceeded, "LIMIT_EXCEEDED", ""},
    {Unavailable, "UNAVAILABLE", ""},
    {Pending, "PENDING", ""},
  )

  struct ServerInternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the service could not respond to the
  # request due to an internal problem. Try again later.
  class ServerInternalException < ServiceError
    json_error ServerInternalExceptionPayload, message: message, message_key: "message"
  end

  # Information about a shareable resource type and the Amazon Web Services
  # service to which resources of that type belong.
  class ServiceNameAndResourceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the resource. This takes the form of:
    # `service-code`:`resource-code`, and is case-insensitive. For example,
    # an Amazon EC2 Subnet would be represented by the string `ec2:subnet`.
    member resource_type : ::String, "resourceType"

    # The name of the Amazon Web Services service to which resources of this
    # type belong.
    member service_name : ::String, "serviceName"

    # Specifies the scope of visibility of resources of this type:
    #
    # - **REGIONAL** – The resource can be accessed only by using requests
    #   that target the Amazon Web Services Region in which the resource
    #   exists.
    # - **GLOBAL** – The resource can be accessed from any Amazon Web
    #   Services Region.
    member resource_region_scope : (AWS::RAM::ResourceRegionScope | ::String), "resourceRegionScope", converter: AWS::RAM::Converters::ResourceRegionScope

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the service isn't available. Try again
  # later.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class SetDefaultPermissionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the customer managed permission whose default version you want to
    # change.
    member permission_arn : ::String, "permissionArn", required: true

    # **Required.**
    # Specifies the version number that you want to designate as the default
    # for customer managed permission. To see a list of all available
    # version numbers, use ListPermissionVersions.
    member permission_version : ::Int32, "permissionVersion", required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class SetDefaultPermissionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A boolean value that indicates whether the operation was successful.
    member return_value : ::Bool, "returnValue"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  # A structure containing a tag. A tag is metadata that you can attach to
  # your resources to help organize and categorize them. You can also use
  # them to help you secure your resources. For more information, see
  # [Controlling access to Amazon Web Services resources using
  # tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html).
  #
  # For more information about tags, see [Tagging Amazon Web Services
  # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
  # in the *Amazon Web Services General Reference Guide*.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key, or name, attached to the tag. Every tag must have a key. Key
    # names are case sensitive.
    member key : ::String, "key"

    # The string value attached to the tag. The value can be an empty
    # string. Key values are case sensitive.
    member value : ::String, "value"

    define_shape_methods
  end

  # A tag key and optional list of possible values that you can use to
  # filter results for tagged resources.
  #
  # **Note:**
  #
  # Multiple tag filters are evaluated as an OR condition.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tag key. This must have a valid string value and can't be empty.
    member tag_key : ::String, "tagKey"

    # A list of zero or more tag values. If no values are provided, then the
    # filter matches any tag with the specified key, regardless of its
    # value.
    member tag_values : ::Array(::String), "tagValues"

    define_shape_methods
  end

  struct TagLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because it would exceed the limit for tags for your
  # Amazon Web Services account.
  class TagLimitExceededException < ServiceError
    json_error TagLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct TagPolicyViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because the specified tag key is a reserved word
  # and can't be used.
  class TagPolicyViolationException < ServiceError
    json_error TagPolicyViolationExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share that you want to add tags to. You must specify
    # *either* `resourceShareArn`, or `resourceArn`, but not both.
    member resource_share_arn : ::String, "resourceShareArn"

    # **Required.**
    # A list of one or more tag key and value pairs. The tag key must be
    # present and not be an empty string. The tag value must be present but
    # can be an empty string.
    member tags : ::Array(AWS::RAM::Tag), "tags", required: true

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed permission that you want to add tags to. You must
    # specify *either* `resourceArn`, or `resourceShareArn`, but not both.
    member resource_arn : ::String, "resourceArn"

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
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because it exceeded the rate at which you are
  # allowed to perform this operation. Please try again later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnknownResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed because a specified resource couldn't be found.
  class UnknownResourceException < ServiceError
    json_error UnknownResourceExceptionPayload, message: message, message_key: "message"
  end

  struct UnmatchedPolicyPermissionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # There isn't an existing managed permission defined in RAM that has the
  # same IAM permissions as the resource-based policy attached to the
  # resource. You should first run PromotePermissionCreatedFromPolicy to
  # create that managed permission.
  class UnmatchedPolicyPermissionException < ServiceError
    json_error UnmatchedPolicyPermissionExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share that you want to remove tags from. The tags are
    # removed from the resource share, not the resources in the resource
    # share. You must specify either `resourceShareArn`, or `resourceArn`,
    # but not both.
    member resource_share_arn : ::String, "resourceShareArn"

    # **Required.**
    # Specifies a list of one or more tag keys that you want to remove.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed permission that you want to remove tags from. You must
    # specify either `resourceArn`, or `resourceShareArn`, but not both.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the customer managed permission that you want to update.
    member permission_arn : ::String, "permissionArn", required: true

    # **Required.**
    # Specifies the new status for the permission. This can be one of the
    # following values:
    #
    # - `ATTACHABLE` – Restores a previously deprecated permission so it
    #   can be associated with resource shares again.
    # - `DEPRECATED` – Deprecates the permission so it can no longer be
    #   associated with new resource shares.
    member status : (AWS::RAM::UpdatePermissionStatus | ::String), "status", converter: AWS::RAM::Converters::UpdatePermissionStatus, required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class UpdatePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    # The updated status of the permission.
    member permission_status : (AWS::RAM::UpdatePermissionStatus | ::String), "permissionStatus", converter: AWS::RAM::Converters::UpdatePermissionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RAM::UpdatePermissionStatus, UpdatePermissionStatus,
    {Attachable, "ATTACHABLE", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  class UpdateResourceShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource share that you want to modify.
    member resource_share_arn : ::String, "resourceShareArn", required: true

    # If specified, the new name that you want to attach to the resource
    # share.
    member name : ::String, "name"

    # Specifies whether principals outside your organization in
    # Organizations can be associated with a resource share.
    member allow_external_principals : ::Bool, "allowExternalPrincipals"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class UpdateResourceShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the resource share.
    member resource_share : AWS::RAM::ResourceShare, "resourceShare"

    # The idempotency identifier associated with this request. If you want
    # to repeat the same operation in an idempotent manner then you must
    # include this value in the `clientToken` request parameter of that
    # later call. All other parameters must also have the same values that
    # you used in the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end
end
