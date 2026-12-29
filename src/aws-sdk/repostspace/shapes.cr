require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Repostspace
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class BatchAddChannelRoleToAccessorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", ignore_serialize: true, required: true, http: {location: :label, wire: "channelId"}

    # **Required.**
    # The user or group identifiers to add the role to.
    member accessor_ids : ::Array(::String), "accessorIds", required: true

    # **Required.**
    # The channel role to add to the users or groups.
    member channel_role : (AWS::Repostspace::ChannelRole | ::String), "channelRole", converter: AWS::Repostspace::Converters::ChannelRole, required: true

    define_shape_methods
  end

  class BatchAddChannelRoleToAccessorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of successfully updated identifiers.
    member added_accessor_ids : ::Array(::String), "addedAccessorIds", required: true

    # **Required.**
    # An array of errors that occurred when roles were added.
    member errors : ::Array(AWS::Repostspace::BatchError), "errors", required: true

    define_shape_methods
  end

  class BatchAddRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The user or group accessor identifiers to add the role to.
    member accessor_ids : ::Array(::String), "accessorIds", required: true

    # **Required.**
    # The role to add to the users or groups.
    member role : (AWS::Repostspace::Role | ::String), "role", converter: AWS::Repostspace::Converters::Role, required: true

    define_shape_methods
  end

  class BatchAddRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of successfully updated accessor identifiers.
    member added_accessor_ids : ::Array(::String), "addedAccessorIds", required: true

    # **Required.**
    # An array of errors that occurred when roles were added.
    member errors : ::Array(AWS::Repostspace::BatchError), "errors", required: true

    define_shape_methods
  end

  # An error that occurred during a batch operation.
  class BatchError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The accessor identifier that's related to the error.
    member accessor_id : ::String, "accessorId", required: true

    # **Required.**
    # The error code.
    member error : ::Int32, "error", required: true

    # **Required.**
    # Description of the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchRemoveChannelRoleFromAccessorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", ignore_serialize: true, required: true, http: {location: :label, wire: "channelId"}

    # **Required.**
    # The users or groups identifiers to remove the role from.
    member accessor_ids : ::Array(::String), "accessorIds", required: true

    # **Required.**
    # The channel role to remove from the users or groups.
    member channel_role : (AWS::Repostspace::ChannelRole | ::String), "channelRole", converter: AWS::Repostspace::Converters::ChannelRole, required: true

    define_shape_methods
  end

  class BatchRemoveChannelRoleFromAccessorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of successfully updated identifiers.
    member removed_accessor_ids : ::Array(::String), "removedAccessorIds", required: true

    # **Required.**
    # An array of errors that occurred when roles were removed.
    member errors : ::Array(AWS::Repostspace::BatchError), "errors", required: true

    define_shape_methods
  end

  class BatchRemoveRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The user or group accessor identifiers to remove the role from.
    member accessor_ids : ::Array(::String), "accessorIds", required: true

    # **Required.**
    # The role to remove from the users or groups.
    member role : (AWS::Repostspace::Role | ::String), "role", converter: AWS::Repostspace::Converters::Role, required: true

    define_shape_methods
  end

  class BatchRemoveRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of successfully updated accessor identifiers.
    member removed_accessor_ids : ::Array(::String), "removedAccessorIds", required: true

    # **Required.**
    # An array of errors that occurred when roles were removed.
    member errors : ::Array(AWS::Repostspace::BatchError), "errors", required: true

    define_shape_methods
  end

  # A structure that contains some information about a channel in a private
  # re:Post.
  class ChannelData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", required: true

    # **Required.**
    # The name for the channel. This must be unique per private re:Post.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The date when the channel was created.
    member create_date_time : ::Time, "createDateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status pf the channel.
    member channel_status : (AWS::Repostspace::ChannelStatus | ::String), "channelStatus", converter: AWS::Repostspace::Converters::ChannelStatus, required: true

    # **Required.**
    # The number of users that are part of the channel.
    member user_count : ::Int32, "userCount", required: true

    # **Required.**
    # The number of groups that are part of the channel.
    member group_count : ::Int32, "groupCount", required: true

    # A description for the channel. This is used only to help you identify
    # this channel.
    member channel_description : ::String, "channelDescription"

    # The date when the channel was deleted.
    member delete_date_time : ::Time, "deleteDateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", channel_id="
      @channel_id.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", create_date_time="
      @create_date_time.inspect(io)
      io << ", channel_status="
      @channel_status.inspect(io)
      io << ", user_count="
      @user_count.inspect(io)
      io << ", group_count="
      @group_count.inspect(io)
      io << ", channel_description="
      io << "[REDACTED]"
      io << ", delete_date_time="
      @delete_date_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::ChannelRole, ChannelRole,
    {Asker, "ASKER", ""},
    {Expert, "EXPERT", ""},
    {Moderator, "MODERATOR", ""},
    {Supportrequestor, "SUPPORTREQUESTOR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::ChannelStatus, ChannelStatus,
    {Created, "CREATED", ""},
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::ConfigurationStatus, ConfigurationStatus,
    {Configured, "CONFIGURED", ""},
    {Unconfigured, "UNCONFIGURED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The name for the channel. This must be unique per private re:Post.
    member channel_name : ::String, "channelName", required: true

    # A description for the channel. This is used only to help you identify
    # this channel.
    member channel_description : ::String, "channelDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", channel_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", required: true

    define_shape_methods
  end

  class CreateSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the private re:Post. This must be unique in your account.
    member name : ::String, "name", required: true

    # **Required.**
    # The subdomain that you use to access your AWS re:Post Private private
    # re:Post. All custom subdomains must be approved by AWS before use. In
    # addition to your custom subdomain, all private re:Posts are issued an
    # AWS generated subdomain for immediate use.
    member subdomain : ::String, "subdomain", required: true

    # **Required.**
    # The pricing tier for the private re:Post.
    member tier : (AWS::Repostspace::TierLevel | ::String), "tier", converter: AWS::Repostspace::Converters::TierLevel, required: true

    # A description for the private re:Post. This is used only to help you
    # identify this private re:Post.
    member description : ::String, "description"

    # The AWS KMS key ARN that’s used for the AWS KMS encryption. If you
    # don't provide a key, your data is encrypted by default with a key that
    # AWS owns and manages for you.
    member user_kms_key : ::String, "userKMSKey"

    # The list of tags associated with the private re:Post.
    member tags : ::Hash(::String, ::String), "tags"

    # The IAM role that grants permissions to the private re:Post to convert
    # unanswered questions into AWS support tickets.
    member role_arn : ::String, "roleArn"

    member supported_email_domains : AWS::Repostspace::SupportedEmailDomainsParameters, "supportedEmailDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", subdomain="
      @subdomain.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", user_kms_key="
      @user_kms_key.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", supported_email_domains="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", required: true

    define_shape_methods
  end

  class DeleteSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    define_shape_methods
  end

  class DeregisterAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the private re:Post to remove the admin from.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The ID of the admin to remove.
    member admin_id : ::String, "adminId", ignore_serialize: true, required: true, http: {location: :label, wire: "adminId"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::FeatureEnableParameter, FeatureEnableParameter,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::FeatureEnableStatus, FeatureEnableStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {NotAllowed, "NOT_ALLOWED", ""},
  )

  class GetChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", ignore_serialize: true, required: true, http: {location: :label, wire: "channelId"}

    define_shape_methods
  end

  class GetChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", required: true

    # **Required.**
    # The name for the channel. This must be unique per private re:Post.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The date when the channel was created.
    member create_date_time : ::Time, "createDateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status pf the channel.
    member channel_status : (AWS::Repostspace::ChannelStatus | ::String), "channelStatus", converter: AWS::Repostspace::Converters::ChannelStatus, required: true

    # A description for the channel. This is used only to help you identify
    # this channel.
    member channel_description : ::String, "channelDescription"

    # The date when the channel was deleted.
    member delete_date_time : ::Time, "deleteDateTime", converter: AWS::JSON::DateTimeStringConverter

    # The channel roles associated to the users and groups of the channel.
    member channel_roles : ::Hash(::String, ::Array((AWS::Repostspace::ChannelRole | ::String))), "channelRoles", converter: ::JSON::HashValueConverter(::JSON::ArrayConverter(AWS::Repostspace::Converters::ChannelRole))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", channel_id="
      @channel_id.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", create_date_time="
      @create_date_time.inspect(io)
      io << ", channel_status="
      @channel_status.inspect(io)
      io << ", channel_description="
      io << "[REDACTED]"
      io << ", delete_date_time="
      @delete_date_time.inspect(io)
      io << ", channel_roles="
      @channel_roles.inspect(io)
      io << ">"
    end
  end

  class GetSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    define_shape_methods
  end

  class GetSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The ARN of the private re:Post.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the private re:Post.
    member name : ::String, "name", required: true

    # **Required.**
    # The creation or deletion status of the private re:Post.
    member status : ::String, "status", required: true

    # **Required.**
    # The configuration status of the private re:Post.
    member configuration_status : (AWS::Repostspace::ConfigurationStatus | ::String), "configurationStatus", converter: AWS::Repostspace::Converters::ConfigurationStatus, required: true

    # **Required.**
    # The Identity Center identifier for the Application Instance.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The approval status of the custom subdomain.
    member vanity_domain_status : (AWS::Repostspace::VanityDomainStatus | ::String), "vanityDomainStatus", converter: AWS::Repostspace::Converters::VanityDomainStatus, required: true

    # **Required.**
    # The custom subdomain that you use to access your private re:Post. All
    # custom subdomains must be approved by AWS before use.
    member vanity_domain : ::String, "vanityDomain", required: true

    # **Required.**
    # The AWS generated subdomain of the private re:Post
    member random_domain : ::String, "randomDomain", required: true

    # **Required.**
    # The date when the private re:Post was created.
    member create_date_time : ::Time, "createDateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The pricing tier of the private re:Post.
    member tier : (AWS::Repostspace::TierLevel | ::String), "tier", converter: AWS::Repostspace::Converters::TierLevel, required: true

    # **Required.**
    # The storage limit of the private re:Post.
    member storage_limit : ::Int64, "storageLimit", required: true

    member identity_store_id : ::String, "identityStoreId"

    member application_arn : ::String, "applicationArn"

    # The description of the private re:Post.
    member description : ::String, "description"

    # The IAM role that grants permissions to the private re:Post to convert
    # unanswered questions into AWS support tickets.
    member customer_role_arn : ::String, "customerRoleArn"

    # The date when the private re:Post was deleted.
    member delete_date_time : ::Time, "deleteDateTime", converter: AWS::JSON::DateTimeStringConverter

    # **Deprecated.** This property has been depracted and will be replaced
    # by the roles property.
    #
    # The list of users that are administrators of the private re:Post.
    member user_admins : ::Array(::String), "userAdmins"

    # **Deprecated.** This property has been depracted and will be replaced
    # by the roles property.
    #
    # The list of groups that are administrators of the private re:Post.
    member group_admins : ::Array(::String), "groupAdmins"

    # A map of accessor identifiers and their roles.
    member roles : ::Hash(::String, ::Array((AWS::Repostspace::Role | ::String))), "roles", converter: ::JSON::HashValueConverter(::JSON::ArrayConverter(AWS::Repostspace::Converters::Role))

    # The custom AWS KMS key ARN that’s used for the AWS KMS encryption.
    member user_kms_key : ::String, "userKMSKey"

    # The number of users that have onboarded to the private re:Post.
    member user_count : ::Int32, "userCount"

    # The content size of the private re:Post.
    member content_size : ::Int64, "contentSize"

    member supported_email_domains : AWS::Repostspace::SupportedEmailDomainsStatus, "supportedEmailDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", configuration_status="
      @configuration_status.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", vanity_domain_status="
      @vanity_domain_status.inspect(io)
      io << ", vanity_domain="
      @vanity_domain.inspect(io)
      io << ", random_domain="
      @random_domain.inspect(io)
      io << ", create_date_time="
      @create_date_time.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", storage_limit="
      @storage_limit.inspect(io)
      io << ", identity_store_id="
      @identity_store_id.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", customer_role_arn="
      @customer_role_arn.inspect(io)
      io << ", delete_date_time="
      @delete_date_time.inspect(io)
      io << ", user_admins="
      @user_admins.inspect(io)
      io << ", group_admins="
      @group_admins.inspect(io)
      io << ", roles="
      @roles.inspect(io)
      io << ", user_kms_key="
      @user_kms_key.inspect(io)
      io << ", user_count="
      @user_count.inspect(io)
      io << ", content_size="
      @content_size.inspect(io)
      io << ", supported_email_domains="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # The token for the next set of channel to return. You receive this
    # token from a previous ListChannels operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of channels to include in the results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain some information about the
    # channels in the private re:Post.
    member channels : ::Array(AWS::Repostspace::ChannelData), "channels", required: true

    # The token that you use when you request the next set of channels.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channels="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSpacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of private re:Posts to return. You receive
    # this token from a previous ListSpaces operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of private re:Posts to include in the results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSpacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain some information about the private
    # re:Posts in the account.
    member spaces : ::Array(AWS::Repostspace::SpaceData), "spaces", required: true

    # The token that you use when you request the next set of private
    # re:Posts.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " spaces="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that the tags are associated with.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags that are associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RegisterAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The ID of the administrator.
    member admin_id : ::String, "adminId", ignore_serialize: true, required: true, http: {location: :label, wire: "adminId"}

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::Role, Role,
    {Expert, "EXPERT", ""},
    {Moderator, "MODERATOR", ""},
    {Administrator, "ADMINISTRATOR", ""},
    {Supportrequestor, "SUPPORTREQUESTOR", ""},
  )

  class SendInvitesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The array of identifiers for the users and groups.
    member accessor_ids : ::Array(::String), "accessorIds", required: true

    # **Required.**
    # The title of the invite.
    member title : ::String, "title", required: true

    # **Required.**
    # The body of the invite.
    member body : ::String, "body", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", accessor_ids="
      @accessor_ids.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The id of the resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The code to identify the service.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The code to identify the quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # A structure that contains some information about a private re:Post in
  # the account.
  class SpaceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The ARN of the private re:Post.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name for the private re:Post.
    member name : ::String, "name", required: true

    # **Required.**
    # The creation/deletion status of the private re:Post.
    member status : ::String, "status", required: true

    # **Required.**
    # The configuration status of the private re:Post.
    member configuration_status : (AWS::Repostspace::ConfigurationStatus | ::String), "configurationStatus", converter: AWS::Repostspace::Converters::ConfigurationStatus, required: true

    # **Required.**
    # This approval status of the custom subdomain.
    member vanity_domain_status : (AWS::Repostspace::VanityDomainStatus | ::String), "vanityDomainStatus", converter: AWS::Repostspace::Converters::VanityDomainStatus, required: true

    # **Required.**
    # This custom subdomain that you use to access your private re:Post. All
    # custom subdomains must be approved by AWS before use.
    member vanity_domain : ::String, "vanityDomain", required: true

    # **Required.**
    # The AWS generated subdomain of the private re:Post.
    member random_domain : ::String, "randomDomain", required: true

    # **Required.**
    # The pricing tier of the private re:Post.
    member tier : (AWS::Repostspace::TierLevel | ::String), "tier", converter: AWS::Repostspace::Converters::TierLevel, required: true

    # **Required.**
    # The storage limit of the private re:Post.
    member storage_limit : ::Int64, "storageLimit", required: true

    # **Required.**
    # The date when the private re:Post was created.
    member create_date_time : ::Time, "createDateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description for the private re:Post. This is used only to help you
    # identify this private re:Post.
    member description : ::String, "description"

    # The date when the private re:Post was deleted.
    member delete_date_time : ::Time, "deleteDateTime", converter: AWS::JSON::DateTimeStringConverter

    # The custom AWS KMS key ARN that’s used for the AWS KMS encryption.
    member user_kms_key : ::String, "userKMSKey"

    # The number of onboarded users to the private re:Post.
    member user_count : ::Int32, "userCount"

    # The content size of the private re:Post.
    member content_size : ::Int64, "contentSize"

    member supported_email_domains : AWS::Repostspace::SupportedEmailDomainsStatus, "supportedEmailDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", configuration_status="
      @configuration_status.inspect(io)
      io << ", vanity_domain_status="
      @vanity_domain_status.inspect(io)
      io << ", vanity_domain="
      @vanity_domain.inspect(io)
      io << ", random_domain="
      @random_domain.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", storage_limit="
      @storage_limit.inspect(io)
      io << ", create_date_time="
      @create_date_time.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", delete_date_time="
      @delete_date_time.inspect(io)
      io << ", user_kms_key="
      @user_kms_key.inspect(io)
      io << ", user_count="
      @user_count.inspect(io)
      io << ", content_size="
      @content_size.inspect(io)
      io << ", supported_email_domains="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SupportedEmailDomainsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member enabled : (AWS::Repostspace::FeatureEnableParameter | ::String), "enabled", converter: AWS::Repostspace::Converters::FeatureEnableParameter

    member allowed_domains : ::Array(::String), "allowedDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " enabled="
      @enabled.inspect(io)
      io << ", allowed_domains="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SupportedEmailDomainsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member enabled : (AWS::Repostspace::FeatureEnableStatus | ::String), "enabled", converter: AWS::Repostspace::Converters::FeatureEnableStatus

    member allowed_domains : ::Array(::String), "allowedDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " enabled="
      @enabled.inspect(io)
      io << ", allowed_domains="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that the tag is associated with.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys and values that must be associated with the
    # resource. You can associate tag keys only, tags (key and values) only,
    # or a combination of tag keys and tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The code to identify the service.
    member service_code : ::String, "serviceCode"

    # The code to identify the quota.
    member quota_code : ::String, "quotaCode"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::TierLevel, TierLevel,
    {Basic, "BASIC", ""},
    {Standard, "STANDARD", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The key values of the tag.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # **Required.**
    # The unique ID of the private re:Post channel.
    member channel_id : ::String, "channelId", ignore_serialize: true, required: true, http: {location: :label, wire: "channelId"}

    # **Required.**
    # The name for the channel. This must be unique per private re:Post.
    member channel_name : ::String, "channelName", required: true

    # A description for the channel. This is used only to help you identify
    # this channel.
    member channel_description : ::String, "channelDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", channel_id="
      @channel_id.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", channel_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of this private re:Post.
    member space_id : ::String, "spaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "spaceId"}

    # A description for the private re:Post. This is used only to help you
    # identify this private re:Post.
    member description : ::String, "description"

    # The pricing tier of this private re:Post.
    member tier : (AWS::Repostspace::TierLevel | ::String), "tier", converter: AWS::Repostspace::Converters::TierLevel

    # The IAM role that grants permissions to the private re:Post to convert
    # unanswered questions into AWS support tickets.
    member role_arn : ::String, "roleArn"

    member supported_email_domains : AWS::Repostspace::SupportedEmailDomainsParameters, "supportedEmailDomains"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " space_id="
      @space_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", tier="
      @tier.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", supported_email_domains="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason why the request failed validation.
    member reason : (AWS::Repostspace::ValidationExceptionReason | ::String), "reason", converter: AWS::Repostspace::Converters::ValidationExceptionReason

    # The field that caused the error, if applicable.
    member field_list : ::Array(AWS::Repostspace::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field that’s passed inside a request that
  # resulted in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message describing why the field failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Repostspace::VanityDomainStatus, VanityDomainStatus,
    {Pending, "PENDING", ""},
    {Approved, "APPROVED", ""},
    {Unapproved, "UNAPPROVED", ""},
  )
end
