require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AIOps
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This operation couldn't be completed because of a conflict in resource
  # states.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateInvestigationGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Provides a name for the investigation group.
    member name : ::String, "name", required: true

    # **Required.**
    # Specify the ARN of the IAM role that CloudWatch investigations will
    # use when it gathers investigation data. The permissions in this role
    # determine which of your resources that CloudWatch investigations will
    # have access to during investigations.
    #
    # For more information, see [How to control what data CloudWatch
    # investigations has access to during
    # investigations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Investigations-Security.html#Investigations-Security-Data).
    member role_arn : ::String, "roleArn", required: true

    # Use this structure if you want to use a customer managed KMS key to
    # encrypt your investigation data. If you omit this parameter,
    # CloudWatch investigations will use an Amazon Web Services key to
    # encrypt the data. For more information, see [Encryption of
    # investigation
    # data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Investigations-Security.html#Investigations-KMS).
    member encryption_configuration : AWS::AIOps::EncryptionConfiguration, "encryptionConfiguration"

    # Specify how long that investigation data is kept. For more
    # information, see [Operational investigation data
    # retention](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Investigations-Retention.html).
    #
    # If you omit this parameter, the default of 90 days is used.
    member retention_in_days : ::Int64, "retentionInDays"

    # A list of key-value pairs to associate with the investigation group.
    # You can associate as many as 50 tags with an investigation group. To
    # be able to associate tags when you create the investigation group, you
    # must have the `cloudwatch:TagResource` permission.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    member tags : ::Hash(::String, ::String), "tags"

    # Enter the existing custom tag keys for custom applications in your
    # system. Resource tags help CloudWatch investigations narrow the search
    # space when it is unable to discover definite relationships between
    # resources. For example, to discover that an Amazon ECS service depends
    # on an Amazon RDS database, CloudWatch investigations can discover this
    # relationship using data sources such as X-Ray and CloudWatch
    # Application Signals. However, if you haven't deployed these features,
    # CloudWatch investigations will attempt to identify possible
    # relationships. Tag boundaries can be used to narrow the resources that
    # will be discovered by CloudWatch investigations in these cases.
    #
    # You don't need to enter tags created by myApplications or
    # CloudFormation, because CloudWatch investigations can automatically
    # detect those tags.
    member tag_key_boundaries : ::Array(::String), "tagKeyBoundaries"

    # Use this structure to integrate CloudWatch investigations with chat
    # applications. This structure is a string array. For the first string,
    # specify the ARN of an Amazon SNS topic. For the array of strings,
    # specify the ARNs of one or more chat applications configurations that
    # you want to associate with that topic. For more information about
    # these configuration ARNs, see [Getting started with Amazon Q in chat
    # applications](https://docs.aws.amazon.com/chatbot/latest/adminguide/getting-started.html)
    # and [Resource type defined by Amazon Web Services
    # Chatbot](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awschatbot.html#awschatbot-resources-for-iam-policies).
    member chatbot_notification_channel : ::Hash(::String, ::Array(::String)), "chatbotNotificationChannel"

    # Specify `true` to enable CloudWatch investigations to have access to
    # change events that are recorded by CloudTrail. The default is `true`.
    member is_cloud_trail_event_history_enabled : ::Bool, "isCloudTrailEventHistoryEnabled"

    # List of `sourceRoleArn` values that have been configured for
    # cross-account access.
    member cross_account_configurations : ::Array(AWS::AIOps::CrossAccountConfiguration), "crossAccountConfigurations"

    define_shape_methods
  end

  class CreateInvestigationGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the investigation group that you just created.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # This structure contains information about the cross-account
  # configuration in the account.
  class CrossAccountConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of an existing role which will be used to do investigations on
    # your behalf.
    member source_role_arn : ::String, "sourceRoleArn"

    define_shape_methods
  end

  class DeleteInvestigationGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInvestigationGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify either the name or the ARN of the investigation group that you
    # want to remove the policy from.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  class DeleteInvestigationGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify either the name or the ARN of the investigation group that you
    # want to delete.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  # Use this structure to specify a customer managed KMS key to use to
  # encrypt investigation data.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Displays whether investigation data is encrypted by a customer managed
    # key or an Amazon Web Services owned key.
    member type_ : (AWS::AIOps::EncryptionConfigurationType | ::String), "type", converter: AWS::AIOps::Converters::EncryptionConfigurationType

    # If the investigation group uses a customer managed key for encryption,
    # this field displays the ID of that key.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AIOps::EncryptionConfigurationType, EncryptionConfigurationType,
    {AwsOwnedKey, "AWS_OWNED_KEY", ""},
    {CustomerManagedKmsKey, "CUSTOMER_MANAGED_KMS_KEY", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Access id denied for this operation, or this operation is not valid for
  # the specified resource.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  class GetInvestigationGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify either the name or the ARN of the investigation group that you
    # want to view the policy of.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  class GetInvestigationGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the investigation group that you
    # want to view the policy of.
    member investigation_group_arn : ::String, "investigationGroupArn"

    # The policy, in JSON format.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetInvestigationGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify either the name or the ARN of the investigation group that you
    # want to view. This is used to set the name of the investigation group.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  class GetInvestigationGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the user who created the investigation group.
    member created_by : ::String, "createdBy"

    # The date and time that the investigation group was created.
    member created_at : ::Int64, "createdAt"

    # The name of the user who created the investigation group.
    member last_modified_by : ::String, "lastModifiedBy"

    # The date and time that the investigation group was most recently
    # modified.
    member last_modified_at : ::Int64, "lastModifiedAt"

    # The name of the investigation group.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the investigation group.
    member arn : ::String, "arn"

    # The ARN of the IAM role that the investigation group uses for
    # permissions to gather data.
    member role_arn : ::String, "roleArn"

    # Specifies the customer managed KMS key that the investigation group
    # uses to encrypt data, if there is one. If not, the investigation group
    # uses an Amazon Web Services key to encrypt the data.
    member encryption_configuration : AWS::AIOps::EncryptionConfiguration, "encryptionConfiguration"

    # Specifies how long that investigation data is kept.
    member retention_in_days : ::Int64, "retentionInDays"

    # This structure is a string array. The first string is the ARN of a
    # Amazon SNS topic. The array of strings display the ARNs of chat
    # applications configurations that are associated with that topic. For
    # more information about these configuration ARNs, see [Getting started
    # with Amazon Q in chat
    # applications](https://docs.aws.amazon.com/chatbot/latest/adminguide/getting-started.html)
    # and [Resource type defined by Amazon Web Services
    # Chatbot](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awschatbot.html#awschatbot-resources-for-iam-policies).
    member chatbot_notification_channel : ::Hash(::String, ::Array(::String)), "chatbotNotificationChannel"

    # Displays the custom tag keys for custom applications in your system
    # that you have specified in the investigation group. Resource tags help
    # CloudWatch investigations narrow the search space when it is unable to
    # discover definite relationships between resources.
    member tag_key_boundaries : ::Array(::String), "tagKeyBoundaries"

    # Specifies whether CloudWatch investigationshas access to change events
    # that are recorded by CloudTrail.
    member is_cloud_trail_event_history_enabled : ::Bool, "isCloudTrailEventHistoryEnabled"

    # Lists the `AWSAccountId` of the accounts configured for cross-account
    # access and the results of the last scan performed on each account.
    member cross_account_configurations : ::Array(AWS::AIOps::CrossAccountConfiguration), "crossAccountConfigurations"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. You can try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListInvestigationGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include this value, if it was returned by the previous operation, to
    # get the next set of service operations.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in one operation. If you omit
    # this parameter, the default of 50 is used.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  # This structure contains information about one investigation group in the
  # account.
  class ListInvestigationGroupsModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the investigation group.
    member arn : ::String, "arn"

    # The name of the investigation group.
    member name : ::String, "name"

    define_shape_methods
  end

  class ListInvestigationGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Include this value in your next use of this operation to get the next
    # set of service operations.
    member next_token : ::String, "nextToken"

    # An array of structures, where each structure contains the information
    # about one investigation group in the account.
    member investigation_groups : ::Array(AWS::AIOps::ListInvestigationGroupsModel), "investigationGroups"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      io << "[REDACTED]"
      io << ", investigation_groups="
      @investigation_groups.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tag keys and values associated with the resource you
    # specified.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch investigations resource that you want to
    # view tags for. You can use the `ListInvestigationGroups` operation to
    # find the ARNs of investigation groups.
    #
    # The ARN format for an investigation group is
    # `arn:aws:aiops:Region:account-id:investigation-group:investigation-group-id`.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class PutInvestigationGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify either the name or the ARN of the investigation group that you
    # want to assign the policy to.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # **Required.**
    # The policy, in JSON format.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutInvestigationGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the investigation group that will use this policy.
    member investigation_group_arn : ::String, "investigationGroupArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The resource that caused the quota exception.
    member resource_id : ::String, "resourceId"

    # The type of resource that caused the quota exception.
    member resource_type : ::String, "resourceType"

    # This name of the service associated with the error.
    member service_code : ::String, "serviceCode"

    # This quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # This request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to apply
    # the tags to. You can use the `ListInvestigationGroups` operation to
    # find the ARNs of investigation groups.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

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

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled because of quota limits. You can try again
  # later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # the tags from. You can use the`ListInvestigationGroups` operation to
    # find the ARNs of investigation groups.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateInvestigationGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateInvestigationGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify either the name or the ARN of the investigation group that you
    # want to modify.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # Specify this field if you want to change the IAM role that CloudWatch
    # investigations will use when it gathers investigation data. To do so,
    # specify the ARN of the new role.
    #
    # The permissions in this role determine which of your resources that
    # CloudWatch investigations will have access to during investigations.
    #
    # For more information, see [How to control what data CloudWatch
    # investigations has access to during
    # investigations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Investigations-Security.html#Investigations-Security-Data).
    member role_arn : ::String, "roleArn"

    # Use this structure if you want to use a customer managed KMS key to
    # encrypt your investigation data. If you omit this parameter,
    # CloudWatch investigations will use an Amazon Web Services key to
    # encrypt the data. For more information, see [Encryption of
    # investigation
    # data](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Investigations-Security.html#Investigations-KMS).
    member encryption_configuration : AWS::AIOps::EncryptionConfiguration, "encryptionConfiguration"

    # Enter the existing custom tag keys for custom applications in your
    # system. Resource tags help CloudWatch investigations narrow the search
    # space when it is unable to discover definite relationships between
    # resources. For example, to discover that an Amazon ECS service depends
    # on an Amazon RDS database, CloudWatch investigations can discover this
    # relationship using data sources such as X-Ray and CloudWatch
    # Application Signals. However, if you haven't deployed these features,
    # CloudWatch investigations will attempt to identify possible
    # relationships. Tag boundaries can be used to narrow the resources that
    # will be discovered by CloudWatch investigations in these cases.
    #
    # You don't need to enter tags created by myApplications or
    # CloudFormation, because CloudWatch investigations can automatically
    # detect those tags.
    member tag_key_boundaries : ::Array(::String), "tagKeyBoundaries"

    # Use this structure to integrate CloudWatch investigations with chat
    # applications. This structure is a string array. For the first string,
    # specify the ARN of an Amazon SNS topic. For the array of strings,
    # specify the ARNs of one or more chat applications configurations that
    # you want to associate with that topic. For more information about
    # these configuration ARNs, see [Getting started with Amazon Q in chat
    # applications](https://docs.aws.amazon.com/chatbot/latest/adminguide/getting-started.html)
    # and [Resource type defined by Amazon Web Services
    # Chatbot](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awschatbot.html#awschatbot-resources-for-iam-policies).
    member chatbot_notification_channel : ::Hash(::String, ::Array(::String)), "chatbotNotificationChannel"

    # Specify `true` to enable CloudWatch investigations to have access to
    # change events that are recorded by CloudTrail. The default is `true`.
    member is_cloud_trail_event_history_enabled : ::Bool, "isCloudTrailEventHistoryEnabled"

    # Used to configure cross-account access for an investigation group. It
    # allows the investigation group to access resources in other accounts.
    member cross_account_configurations : ::Array(AWS::AIOps::CrossAccountConfiguration), "crossAccountConfigurations"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This operation or its parameters aren't formatted correctly.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
