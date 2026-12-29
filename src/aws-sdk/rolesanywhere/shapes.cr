require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RolesAnywhere
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A mapping applied to the authenticating end-entity certificate.
  class AttributeMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Fields (x509Subject, x509Issuer and x509SAN) within X.509
    # certificates.
    member certificate_field : (AWS::RolesAnywhere::CertificateField | ::String), "certificateField", converter: AWS::RolesAnywhere::Converters::CertificateField

    # A list of mapping entries for every supported specifier or sub-field.
    member mapping_rules : ::Array(AWS::RolesAnywhere::MappingRule), "mappingRules"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::CertificateField, CertificateField,
    {X509Subject, "x509Subject", ""},
    {X509Issuer, "x509Issuer", ""},
    {X509San, "x509SAN", ""},
  )

  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # A list of IAM roles that this profile can assume in a temporary
    # credential request.
    member role_arns : ::Array(::String), "roleArns", required: true

    # Unused, saved for future use. Will likely specify whether instance
    # properties are required in temporary credential requests with this
    # profile.
    member require_instance_properties : ::Bool, "requireInstanceProperties"

    # A session policy that applies to the trust boundary of the vended
    # session credentials.
    member session_policy : ::String, "sessionPolicy"

    # A list of managed policy ARNs that apply to the vended session
    # credentials.
    member managed_policy_arns : ::Array(::String), "managedPolicyArns"

    # Used to determine how long sessions vended using this profile are
    # valid for. See the `Expiration` section of the [CreateSession API
    # documentation](https://docs.aws.amazon.com/rolesanywhere/latest/userguide/authentication-create-session.html#credentials-object)
    # page for more details. In requests, if this value is not provided, the
    # default value will be 3600.
    member duration_seconds : ::Int32, "durationSeconds"

    # Specifies whether the profile is enabled.
    member enabled : ::Bool, "enabled"

    # The tags to attach to the profile.
    member tags : ::Array(AWS::RolesAnywhere::Tag), "tags"

    # Used to determine if a custom role session name will be accepted in a
    # temporary credential request.
    member accept_role_session_name : ::Bool, "acceptRoleSessionName"

    # An alias for the profile. When you set an alias, the response includes
    # the alias ARN of the profile in `aliasArn`.
    #
    # An alias name contains 1 to 256 characters. It must begin with a
    # letter (A-Z or a-z). It can contain only letters (A-Z and a-z),
    # numbers (0-9), underscores (_), hyphens (-), and forward slashes (/).
    # A forward slash can appear only between two other characters, so an
    # alias name can't end with a forward slash or contain two in a row.
    # Alias names that begin with `aws/`, in any combination of uppercase
    # and lowercase letters, are reserved. Alias names are case sensitive.
    #
    # The alias name must be unique among resources of the same type in your
    # account and Region. If another resource of the same type already has
    # the alias, the request fails with a `ValidationException`. An invalid
    # or reserved alias name also causes a `ValidationException`.
    #
    # If you omit this parameter or specify an empty string, the resource is
    # created without an alias.
    member alias_name : ::String, "aliasName"

    # The trusted identity propagation (TIP) settings for the profile. When
    # you enable TIP, sessions from the profile include the identity from
    # the certificate in `aws:OriginIdentity` condition keys.
    #
    # If you omit this parameter, the profile doesn't use TIP.
    member tip_configuration : AWS::RolesAnywhere::TipConfiguration, "tipConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", role_arns="
      @role_arns.inspect(io)
      io << ", require_instance_properties="
      @require_instance_properties.inspect(io)
      io << ", session_policy="
      @session_policy.inspect(io)
      io << ", managed_policy_arns="
      @managed_policy_arns.inspect(io)
      io << ", duration_seconds="
      @duration_seconds.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", accept_role_session_name="
      @accept_role_session_name.inspect(io)
      io << ", alias_name="
      @alias_name.inspect(io)
      io << ", tip_configuration="
      @tip_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateTrustAnchorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the trust anchor.
    member name : ::String, "name", required: true

    # **Required.**
    # The trust anchor type and its related certificate data.
    member source : AWS::RolesAnywhere::Source, "source", required: true

    # Specifies whether the trust anchor is enabled.
    member enabled : ::Bool, "enabled"

    # Specifies whether the trust anchor checks certificate revocation
    # status against CRL distribution points.
    member crl_dp_revocation_enabled : ::Bool, "crlDpRevocationEnabled"

    # The tags to attach to the trust anchor.
    member tags : ::Array(AWS::RolesAnywhere::Tag), "tags"

    # A list of notification settings to be associated to the trust anchor.
    member notification_settings : ::Array(AWS::RolesAnywhere::NotificationSetting), "notificationSettings"

    # An alias for the trust anchor. When you set an alias, the response
    # includes the alias ARN of the trust anchor in `aliasArn`.
    #
    # An alias name contains 1 to 256 characters. It must begin with a
    # letter (A-Z or a-z). It can contain only letters (A-Z and a-z),
    # numbers (0-9), underscores (_), hyphens (-), and forward slashes (/).
    # A forward slash can appear only between two other characters, so an
    # alias name can't end with a forward slash or contain two in a row.
    # Alias names that begin with `aws/`, in any combination of uppercase
    # and lowercase letters, are reserved. Alias names are case sensitive.
    #
    # The alias name must be unique among resources of the same type in your
    # account and Region. If another resource of the same type already has
    # the alias, the request fails with a `ValidationException`. An invalid
    # or reserved alias name also causes a `ValidationException`.
    #
    # If you omit this parameter or specify an empty string, the resource is
    # created without an alias.
    member alias_name : ::String, "aliasName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", crl_dp_revocation_enabled="
      @crl_dp_revocation_enabled.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", notification_settings="
      @notification_settings.inspect(io)
      io << ", alias_name="
      @alias_name.inspect(io)
      io << ">"
    end
  end

  # A record of a presented X509 credential from a temporary credential
  # request.
  class CredentialSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ISO-8601 time stamp of when the certificate was last used in a
    # temporary credential request.
    member seen_at : ::Time, "seenAt", converter: AWS::JSON::DateTimeStringConverter

    # The serial number of the certificate.
    member serial_number : ::String, "serialNumber"

    # The fully qualified domain name of the issuing certificate for the
    # presented end-entity certificate.
    member issuer : ::String, "issuer"

    # Indicates whether the credential is enabled.
    member enabled : ::Bool, "enabled"

    # The PEM-encoded data of the certificate.
    member x509_certificate_data : ::String, "x509CertificateData"

    # Indicates whether the temporary credential request was successful.
    member failed : ::Bool, "failed"

    define_shape_methods
  end

  # The state of the certificate revocation list (CRL) after a read or write
  # operation.
  class CrlDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the certificate revocation list (CRL).
    member crl_id : ::String, "crlId"

    # The ARN of the certificate revocation list (CRL).
    member crl_arn : ::String, "crlArn"

    # The name of the certificate revocation list (CRL).
    member name : ::String, "name"

    # Indicates whether the certificate revocation list (CRL) is enabled.
    member enabled : ::Bool, "enabled"

    # The state of the certificate revocation list (CRL) after a read or
    # write operation.
    member crl_data : ::Bytes, "crlData", converter: AWS::JSON::Base64Converter

    # The ARN of the TrustAnchor the certificate revocation list (CRL) will
    # provide revocation for.
    member trust_anchor_arn : ::String, "trustAnchorArn"

    # The ISO-8601 timestamp when the certificate revocation list (CRL) was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp when the certificate revocation list (CRL) was
    # last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The alias of the certificate revocation list (CRL). Present only if
    # the CRL has an alias.
    member alias_name : ::String, "aliasName"

    # The alias ARN of the certificate revocation list (CRL), in the form
    # `arn:partition:rolesanywhere:region:account:alias/crl/alias-name`.
    # Present only if the CRL has an alias.
    #
    # You can use the alias ARN in place of the resource ID or ARN in the
    # request parameters whose descriptions say that they accept an alias
    # ARN. Don't use the alias ARN in Identity and Access Management (IAM)
    # policies. A policy statement that names an alias ARN doesn't apply to
    # the resource that holds the alias. Write policies with the ARN that
    # contains the resource ID instead.
    member alias_arn : ::String, "aliasArn"

    # The alias that the resource had before the update request. IAM Roles
    # Anywhere returns this value only in the response to an update request
    # that changed or removed an existing alias. It isn't returned when the
    # alias was unchanged, when the resource had no alias before the
    # request, or by other operations.
    member previous_alias_name : ::String, "previousAliasName"

    define_shape_methods
  end

  class CrlDetailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the certificate revocation list (CRL) after a read or
    # write operation.
    member crl : AWS::RolesAnywhere::CrlDetail, "crl", required: true

    define_shape_methods
  end

  class DeleteAttributeMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile to act on. You can specify one of the following:
    #
    # - The profile ID.
    # - The profile ARN.
    # - The alias ARN of the profile.
    #
    # An ARN must be for a profile in your account and Region.
    member profile_id : ::String, "profileId", ignore_serialize: true, required: true, http: {location: :label, wire: "profileId"}

    # **Required.**
    # Fields (x509Subject, x509Issuer and x509SAN) within X.509
    # certificates.
    member certificate_field : (AWS::RolesAnywhere::CertificateField | ::String), "certificateField", converter: AWS::RolesAnywhere::Converters::CertificateField, ignore_serialize: true, required: true, http: {location: :query, wire: "certificateField"}

    # A list of specifiers of a certificate field; for example, CN, OU, UID
    # from a Subject.
    member specifiers : ::Array(::String), "specifiers", ignore_serialize: true, http: {location: :query, wire: "specifiers", list: true}

    define_shape_methods
  end

  class DeleteAttributeMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the profile after a read or write operation.
    member profile : AWS::RolesAnywhere::ProfileDetail, "profile", required: true

    define_shape_methods
  end

  class ImportCrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the certificate revocation list (CRL).
    member name : ::String, "name", required: true

    # **Required.**
    # The x509 v3 specified certificate revocation list (CRL).
    member crl_data : ::Bytes, "crlData", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The ARN of the trust anchor that the certificate revocation list (CRL)
    # provides revocation for. Specify the trust anchor ARN that contains
    # the trust anchor ID. This parameter doesn't support alias ARNs. If you
    # specify an alias ARN, the request fails with
    # `ResourceNotFoundException`.
    member trust_anchor_arn : ::String, "trustAnchorArn", required: true

    # Specifies whether the certificate revocation list (CRL) is enabled.
    member enabled : ::Bool, "enabled"

    # A list of tags to attach to the certificate revocation list (CRL).
    member tags : ::Array(AWS::RolesAnywhere::Tag), "tags"

    # An alias for the certificate revocation list (CRL). When you set an
    # alias, the response includes the alias ARN of the CRL in `aliasArn`.
    #
    # An alias name contains 1 to 256 characters. It must begin with a
    # letter (A-Z or a-z). It can contain only letters (A-Z and a-z),
    # numbers (0-9), underscores (_), hyphens (-), and forward slashes (/).
    # A forward slash can appear only between two other characters, so an
    # alias name can't end with a forward slash or contain two in a row.
    # Alias names that begin with `aws/`, in any combination of uppercase
    # and lowercase letters, are reserved. Alias names are case sensitive.
    #
    # The alias name must be unique among resources of the same type in your
    # account and Region. If another resource of the same type already has
    # the alias, the request fails with a `ValidationException`. An invalid
    # or reserved alias name also causes a `ValidationException`.
    #
    # If you omit this parameter or specify an empty string, the resource is
    # created without an alias.
    member alias_name : ::String, "aliasName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", crl_data="
      @crl_data.inspect(io)
      io << ", trust_anchor_arn="
      @trust_anchor_arn.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", alias_name="
      @alias_name.inspect(io)
      io << ">"
    end
  end

  # A key-value pair you set that identifies a property of the
  # authenticating instance.
  class InstanceProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ISO-8601 time stamp of when the certificate was last used in a
    # temporary credential request.
    member seen_at : ::Time, "seenAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of instanceProperty objects.
    member properties : ::Hash(::String, ::String), "properties"

    # Indicates whether the temporary credential request was successful.
    member failed : ::Bool, "failed"

    define_shape_methods
  end

  class ListCrlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates where the output should continue from, if a
    # previous request did not show all results. To get the next results,
    # make the request again with this value.
    member next_token : ::String, "nextToken"

    # A list of certificate revocation lists (CRL).
    member crls : ::Array(AWS::RolesAnywhere::CrlDetail), "crls"

    define_shape_methods
  end

  class ListProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates where the output should continue from, if a
    # previous request did not show all results. To get the next results,
    # make the request again with this value.
    member next_token : ::String, "nextToken"

    # A list of profiles.
    member profiles : ::Array(AWS::RolesAnywhere::ProfileDetail), "profiles"

    define_shape_methods
  end

  class ListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that indicates where the output should continue from, if a
    # previous request did not show all results. To get the next results,
    # make the request again with this value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of resources in the paginated list.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    define_shape_methods
  end

  class ListSubjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of subjects.
    member subjects : ::Array(AWS::RolesAnywhere::SubjectSummary), "subjects"

    # A token that indicates where the output should continue from, if a
    # previous request did not show all results. To get the next results,
    # make the request again with this value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags attached to the resource.
    member tags : ::Array(AWS::RolesAnywhere::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTrustAnchorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates where the output should continue from, if a
    # previous request did not show all results. To get the next results,
    # make the request again with this value.
    member next_token : ::String, "nextToken"

    # A list of trust anchors.
    member trust_anchors : ::Array(AWS::RolesAnywhere::TrustAnchorDetail), "trustAnchors"

    define_shape_methods
  end

  # A single mapping entry for each supported specifier or sub-field.
  class MappingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifier within a certificate field, such as CN, OU, or UID from the
    # Subject field.
    member specifier : ::String, "specifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::NotificationChannel, NotificationChannel,
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::NotificationEvent, NotificationEvent,
    {CaCertificateExpiry, "CA_CERTIFICATE_EXPIRY", ""},
    {EndEntityCertificateExpiry, "END_ENTITY_CERTIFICATE_EXPIRY", ""},
  )

  # Customizable notification settings that will be applied to notification
  # events. IAM Roles Anywhere consumes these settings while notifying
  # across multiple channels - CloudWatch metrics, EventBridge, and Health
  # Dashboard.
  class NotificationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the notification setting is enabled.
    member enabled : ::Bool, "enabled", required: true

    # **Required.**
    # The event to which this notification setting is applied.
    member event : (AWS::RolesAnywhere::NotificationEvent | ::String), "event", converter: AWS::RolesAnywhere::Converters::NotificationEvent, required: true

    # The number of days before a notification event. This value is required
    # for a notification setting that is enabled.
    member threshold : ::Int32, "threshold"

    # The specified channel of notification. IAM Roles Anywhere uses
    # CloudWatch metrics, EventBridge, and Health Dashboard to notify for an
    # event.
    #
    # **Note:**
    #
    # In the absence of a specific channel, IAM Roles Anywhere applies this
    # setting to 'ALL' channels.
    member channel : (AWS::RolesAnywhere::NotificationChannel | ::String), "channel", converter: AWS::RolesAnywhere::Converters::NotificationChannel

    define_shape_methods
  end

  # The state of a notification setting.
  #
  # A notification setting includes information such as event name,
  # threshold, status of the notification setting, and the channel to
  # notify.
  class NotificationSettingDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether the notification setting is enabled.
    member enabled : ::Bool, "enabled", required: true

    # **Required.**
    # The event to which this notification setting is applied.
    member event : (AWS::RolesAnywhere::NotificationEvent | ::String), "event", converter: AWS::RolesAnywhere::Converters::NotificationEvent, required: true

    # The number of days before a notification event.
    member threshold : ::Int32, "threshold"

    # The specified channel of notification. IAM Roles Anywhere uses
    # CloudWatch metrics, EventBridge, and Health Dashboard to notify for an
    # event.
    #
    # **Note:**
    #
    # In the absence of a specific channel, IAM Roles Anywhere applies this
    # setting to 'ALL' channels.
    member channel : (AWS::RolesAnywhere::NotificationChannel | ::String), "channel", converter: AWS::RolesAnywhere::Converters::NotificationChannel

    # The principal that configured the notification setting. For default
    # settings configured by IAM Roles Anywhere, the value is
    # `rolesanywhere.amazonaws.com`, and for customized notifications
    # settings, it is the respective account ID.
    member configured_by : ::String, "configuredBy"

    define_shape_methods
  end

  # A notification setting key to reset. A notification setting key includes
  # the event and the channel.
  class NotificationSettingKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The notification setting event to reset.
    member event : (AWS::RolesAnywhere::NotificationEvent | ::String), "event", converter: AWS::RolesAnywhere::Converters::NotificationEvent, required: true

    # The specified channel of notification.
    member channel : (AWS::RolesAnywhere::NotificationChannel | ::String), "channel", converter: AWS::RolesAnywhere::Converters::NotificationChannel

    define_shape_methods
  end

  # The state of the profile after a read or write operation.
  class ProfileDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the profile.
    member profile_id : ::String, "profileId"

    # The ARN of the profile.
    member profile_arn : ::String, "profileArn"

    # The name of the profile.
    member name : ::String, "name"

    # Unused, saved for future use. Will likely specify whether instance
    # properties are required in temporary credential requests with this
    # profile.
    member require_instance_properties : ::Bool, "requireInstanceProperties"

    # Indicates whether the profile is enabled.
    member enabled : ::Bool, "enabled"

    # The Amazon Web Services account that created the profile.
    member created_by : ::String, "createdBy"

    # A session policy that applies to the trust boundary of the vended
    # session credentials.
    member session_policy : ::String, "sessionPolicy"

    # A list of IAM roles that this profile can assume in a temporary
    # credential request.
    member role_arns : ::Array(::String), "roleArns"

    # A list of managed policy ARNs that apply to the vended session
    # credentials.
    member managed_policy_arns : ::Array(::String), "managedPolicyArns"

    # The ISO-8601 timestamp when the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp when the profile was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Used to determine how long sessions vended using this profile are
    # valid for. See the `Expiration` section of the [CreateSession API
    # documentation](https://docs.aws.amazon.com/rolesanywhere/latest/userguide/authentication-create-session.html#credentials-object)
    # page for more details. In requests, if this value is not provided, the
    # default value will be 3600.
    member duration_seconds : ::Int32, "durationSeconds"

    # Used to determine if a custom role session name will be accepted in a
    # temporary credential request.
    member accept_role_session_name : ::Bool, "acceptRoleSessionName"

    # A mapping applied to the authenticating end-entity certificate.
    member attribute_mappings : ::Array(AWS::RolesAnywhere::AttributeMapping), "attributeMappings"

    # The alias of the profile. Present only if the profile has an alias.
    member alias_name : ::String, "aliasName"

    # The alias ARN of the profile, in the form
    # `arn:partition:rolesanywhere:region:account:alias/profile/alias-name`.
    # Present only if the profile has an alias.
    #
    # You can use the alias ARN in place of the resource ID or ARN in the
    # request parameters whose descriptions say that they accept an alias
    # ARN. Don't use the alias ARN in Identity and Access Management (IAM)
    # policies. A policy statement that names an alias ARN doesn't apply to
    # the resource that holds the alias. Write policies with the ARN that
    # contains the resource ID instead.
    member alias_arn : ::String, "aliasArn"

    # The trusted identity propagation (TIP) settings of the profile.
    member tip_configuration : AWS::RolesAnywhere::TipConfiguration, "tipConfiguration"

    # The alias that the resource had before the update request. IAM Roles
    # Anywhere returns this value only in the response to an update request
    # that changed or removed an existing alias. It isn't returned when the
    # alias was unchanged, when the resource had no alias before the
    # request, or by other operations.
    member previous_alias_name : ::String, "previousAliasName"

    define_shape_methods
  end

  class ProfileDetailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the profile after a read or write operation.
    member profile : AWS::RolesAnywhere::ProfileDetail, "profile"

    define_shape_methods
  end

  class PutAttributeMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile to act on. You can specify one of the following:
    #
    # - The profile ID.
    # - The profile ARN.
    # - The alias ARN of the profile.
    #
    # An ARN must be for a profile in your account and Region.
    member profile_id : ::String, "profileId", ignore_serialize: true, required: true, http: {location: :label, wire: "profileId"}

    # **Required.**
    # Fields (x509Subject, x509Issuer and x509SAN) within X.509
    # certificates.
    member certificate_field : (AWS::RolesAnywhere::CertificateField | ::String), "certificateField", converter: AWS::RolesAnywhere::Converters::CertificateField, required: true

    # **Required.**
    # A list of mapping entries for every supported specifier or sub-field.
    member mapping_rules : ::Array(AWS::RolesAnywhere::MappingRule), "mappingRules", required: true

    define_shape_methods
  end

  class PutAttributeMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the profile after a read or write operation.
    member profile : AWS::RolesAnywhere::ProfileDetail, "profile", required: true

    define_shape_methods
  end

  class PutNotificationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the trust anchor.
    member trust_anchor_id : ::String, "trustAnchorId", required: true

    # **Required.**
    # A list of notification settings to be associated to the trust anchor.
    member notification_settings : ::Array(AWS::RolesAnywhere::NotificationSetting), "notificationSettings", required: true

    define_shape_methods
  end

  class PutNotificationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member trust_anchor : AWS::RolesAnywhere::TrustAnchorDetail, "trustAnchor", required: true

    define_shape_methods
  end

  class ResetNotificationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the trust anchor.
    member trust_anchor_id : ::String, "trustAnchorId", required: true

    # **Required.**
    # A list of notification setting keys to reset. A notification setting
    # key includes the event and the channel.
    member notification_setting_keys : ::Array(AWS::RolesAnywhere::NotificationSettingKey), "notificationSettingKeys", required: true

    define_shape_methods
  end

  class ResetNotificationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member trust_anchor : AWS::RolesAnywhere::TrustAnchorDetail, "trustAnchor", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class ScalarCrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate revocation list (CRL) to act on. You can specify one
    # of the following:
    #
    # - The CRL ID.
    # - The CRL ARN.
    # - The alias ARN of the CRL.
    #
    # An ARN must be for a CRL in your account and Region.
    member crl_id : ::String, "crlId", ignore_serialize: true, required: true, http: {location: :label, wire: "crlId"}

    define_shape_methods
  end

  class ScalarProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile to act on. You can specify one of the following:
    #
    # - The profile ID.
    # - The profile ARN.
    # - The alias ARN of the profile.
    #
    # An ARN must be for a profile in your account and Region.
    member profile_id : ::String, "profileId", ignore_serialize: true, required: true, http: {location: :label, wire: "profileId"}

    define_shape_methods
  end

  class ScalarSubjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the subject.
    member subject_id : ::String, "subjectId", ignore_serialize: true, required: true, http: {location: :label, wire: "subjectId"}

    define_shape_methods
  end

  class ScalarTrustAnchorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The trust anchor to act on. You can specify one of the following:
    #
    # - The trust anchor ID.
    # - The trust anchor ARN.
    # - The alias ARN of the trust anchor.
    #
    # An ARN must be for a trust anchor in your account and Region.
    member trust_anchor_id : ::String, "trustAnchorId", ignore_serialize: true, required: true, http: {location: :label, wire: "trustAnchorId"}

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    # The recommended number of seconds after which the client should retry
    # the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request has failed due to a temporary failure of the service.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # The trust anchor type and its related certificate data.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of the trust anchor.
    member source_type : (AWS::RolesAnywhere::TrustAnchorType | ::String), "sourceType", converter: AWS::RolesAnywhere::Converters::TrustAnchorType

    # The data field of the trust anchor depending on its type.
    member source_data : AWS::RolesAnywhere::SourceData::Type, "sourceData", converter: AWS::RolesAnywhere::SourceData

    define_shape_methods
  end

  # The data field of the trust anchor depending on its type.
  module SourceData
    module Readers
      define_variant_readers(
        {as_x509_certificate_data, Variants::X509CertificateData, ::String},
        {as_acm_pca_arn, Variants::AcmPcaArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The PEM-encoded data for the certificate anchor. Included for trust
      # anchors of type `CERTIFICATE_BUNDLE`.
      class X509CertificateData
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_x509_certificate_data, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The root certificate of the Private Certificate Authority specified by
      # this ARN is used in trust validation for temporary credential
      # requests. Included for trust anchors of type `AWS_ACM_PCA`.
      class AcmPcaArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_acm_pca_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::X509CertificateData | Variants::AcmPcaArn | Unknown

    define_variant_factories(
      {x509_certificate_data, X509CertificateData, ::String},
      {acm_pca_arn, AcmPcaArn, ::String},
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
                 when "x509CertificateData" then Variants::X509CertificateData.new(pull)
                 when "acmPcaArn"           then Variants::AcmPcaArn.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceData",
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
              in Variants::X509CertificateData then "x509CertificateData"
              in Variants::AcmPcaArn           then "acmPcaArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RolesAnywhere::SourceData::Unknown"))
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
        pull.read_array { arr << ::AWS::RolesAnywhere::SourceData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RolesAnywhere::SourceData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RolesAnywhere::SourceData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RolesAnywhere::SourceData.to_json(__v, json) } }
        end
      end
    end
  end

  # The state of the subject after a read or write operation.
  class SubjectDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the resource.
    member subject_arn : ::String, "subjectArn"

    # The id of the resource
    member subject_id : ::String, "subjectId"

    # The enabled status of the subject.
    member enabled : ::Bool, "enabled"

    # The x509 principal identifier of the authenticating certificate.
    member x509_subject : ::String, "x509Subject"

    # The ISO-8601 timestamp of the last time this subject requested
    # temporary session credentials.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp when the subject was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp when the subject was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The temporary session credentials vended at the last authenticating
    # call with this subject.
    member credentials : ::Array(AWS::RolesAnywhere::CredentialSummary), "credentials"

    # The specified instance properties associated with the request.
    member instance_properties : ::Array(AWS::RolesAnywhere::InstanceProperty), "instanceProperties"

    define_shape_methods
  end

  class SubjectDetailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the subject after a read or write operation.
    member subject : AWS::RolesAnywhere::SubjectDetail, "subject"

    define_shape_methods
  end

  # A summary representation of subjects.
  class SubjectSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the resource.
    member subject_arn : ::String, "subjectArn"

    # The id of the resource.
    member subject_id : ::String, "subjectId"

    # The enabled status of the subject.
    member enabled : ::Bool, "enabled"

    # The x509 principal identifier of the authenticating certificate.
    member x509_subject : ::String, "x509Subject"

    # The ISO-8601 time stamp of when the certificate was last used in a
    # temporary credential request.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 time stamp of when the certificate was first used in a
    # temporary credential request.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp when the subject was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A label that consists of a key and value you define.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to attach to the resource.
    member tags : ::Array(AWS::RolesAnywhere::Tag), "tags", required: true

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

  # The trusted identity propagation (TIP) settings of a profile. When you
  # enable TIP, sessions from the profile include the identity from the
  # certificate in `aws:OriginIdentity` condition keys, which callers can't
  # set.
  class TipConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether you use trusted identity propagation (TIP) for the
    # profile. This field supports the following values:
    #
    # - `ENABLED` – Sessions from the profile include the
    #   `aws:OriginIdentity` condition keys.
    # - `DISABLED` – Sessions from the profile don't include these keys.
    member status : (AWS::RolesAnywhere::TipStatus | ::String), "status", converter: AWS::RolesAnywhere::Converters::TipStatus, required: true

    # Specifies whether the certificates for the profile identify workloads
    # or people. This field supports the following values:
    #
    # - `workload` – The certificates identify workloads.
    # - `user` – The certificates identify people.
    #
    # Sessions include the value in `aws:OriginIdentity/SubjectType`. If you
    # omit this field, sessions don't include that key.
    member subject_type : (AWS::RolesAnywhere::TipSubjectType | ::String), "subjectType", converter: AWS::RolesAnywhere::Converters::TipSubjectType

    # The certificate field whose value becomes the subject,
    # `aws:OriginIdentity/Subject`. This field supports the following
    # values:
    #
    # - `x509Subject/CN` (default) – The common name (CN) in the
    #   certificate's Subject.
    # - `x509SAN/URI` – The first URI in the certificate's Subject
    #   Alternative Name (SAN) extension.
    #
    # The profile's attribute mappings must include a rule for this field,
    # and the default attribute mappings include one for each value. If the
    # certificate has no value for the field, `CreateSession` denies the
    # request.
    member subject_source : (AWS::RolesAnywhere::TipSubjectSource | ::String), "subjectSource", converter: AWS::RolesAnywhere::Converters::TipSubjectSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::TipStatus, TipStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::TipSubjectSource, TipSubjectSource,
    {X509SanUri, "x509SAN/URI", ""},
    {X509SubjectCn, "x509Subject/CN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::TipSubjectType, TipSubjectType,
    {User, "user", ""},
    {Workload, "workload", ""},
  )

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Too many tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # The state of the trust anchor after a read or write operation.
  class TrustAnchorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trust anchor.
    member trust_anchor_id : ::String, "trustAnchorId"

    # The ARN of the trust anchor.
    member trust_anchor_arn : ::String, "trustAnchorArn"

    # The name of the trust anchor.
    member name : ::String, "name"

    # The trust anchor type and its related certificate data.
    member source : AWS::RolesAnywhere::Source, "source"

    # Indicates whether the trust anchor is enabled.
    member enabled : ::Bool, "enabled"

    # Specifies whether the trust anchor checks certificate revocation
    # status against CRL distribution points.
    member crl_dp_revocation_enabled : ::Bool, "crlDpRevocationEnabled"

    # The ISO-8601 timestamp when the trust anchor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp when the trust anchor was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of notification settings to be associated to the trust anchor.
    member notification_settings : ::Array(AWS::RolesAnywhere::NotificationSettingDetail), "notificationSettings"

    # The alias of the trust anchor. Present only if the trust anchor has an
    # alias.
    member alias_name : ::String, "aliasName"

    # The alias ARN of the trust anchor, in the form
    # `arn:partition:rolesanywhere:region:account:alias/trust-anchor/alias-name`.
    # Present only if the trust anchor has an alias.
    #
    # You can use the alias ARN in place of the resource ID or ARN in the
    # request parameters whose descriptions say that they accept an alias
    # ARN. Don't use the alias ARN in Identity and Access Management (IAM)
    # policies. A policy statement that names an alias ARN doesn't apply to
    # the resource that holds the alias. Write policies with the ARN that
    # contains the resource ID instead.
    member alias_arn : ::String, "aliasArn"

    # The alias that the resource had before the update request. IAM Roles
    # Anywhere returns this value only in the response to an update request
    # that changed or removed an existing alias. It isn't returned when the
    # alias was unchanged, when the resource had no alias before the
    # request, or by other operations.
    member previous_alias_name : ::String, "previousAliasName"

    define_shape_methods
  end

  class TrustAnchorDetailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the trust anchor after a read or write operation.
    member trust_anchor : AWS::RolesAnywhere::TrustAnchorDetail, "trustAnchor", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RolesAnywhere::TrustAnchorType, TrustAnchorType,
    {AwsAcmPca, "AWS_ACM_PCA", ""},
    {CertificateBundle, "CERTIFICATE_BUNDLE", ""},
    {SelfSignedRepository, "SELF_SIGNED_REPOSITORY", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of keys. Tag keys are the unique identifiers of tags.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate revocation list (CRL) to act on. You can specify one
    # of the following:
    #
    # - The CRL ID.
    # - The CRL ARN.
    # - The alias ARN of the CRL.
    #
    # An ARN must be for a CRL in your account and Region.
    member crl_id : ::String, "crlId", ignore_serialize: true, required: true, http: {location: :label, wire: "crlId"}

    # The name of the Crl.
    member name : ::String, "name"

    # The x509 v3 specified certificate revocation list (CRL).
    member crl_data : ::Bytes, "crlData", converter: AWS::JSON::Base64Converter

    # The alias for the certificate revocation list (CRL).
    #
    # You can use this parameter in the following ways:
    #
    # - To set or change the alias, specify the new alias name. After the
    #   change, the previous alias ARN no longer identifies the resource.
    #   You can then assign the previous alias to another resource of the
    #   same type. A change can take a short time to take effect for
    #   requests that use an alias ARN.
    # - To remove the alias, specify an empty string.
    # - To keep the current alias, omit this parameter.
    #
    # An alias name contains 1 to 256 characters. It must begin with a
    # letter (A-Z or a-z). It can contain only letters (A-Z and a-z),
    # numbers (0-9), underscores (_), hyphens (-), and forward slashes (/).
    # A forward slash can appear only between two other characters, so an
    # alias name can't end with a forward slash or contain two in a row.
    # Alias names that begin with `aws/`, in any combination of uppercase
    # and lowercase letters, are reserved. Alias names are case sensitive.
    #
    # The alias name must be unique among resources of the same type in your
    # account and Region. If another resource of the same type already has
    # the alias, the request fails with a `ValidationException`. An invalid
    # or reserved alias name also causes a `ValidationException`.
    member alias_name : ::String, "aliasName"

    define_shape_methods
  end

  class UpdateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile to act on. You can specify one of the following:
    #
    # - The profile ID.
    # - The profile ARN.
    # - The alias ARN of the profile.
    #
    # An ARN must be for a profile in your account and Region.
    member profile_id : ::String, "profileId", ignore_serialize: true, required: true, http: {location: :label, wire: "profileId"}

    # The name of the profile.
    member name : ::String, "name"

    # A session policy that applies to the trust boundary of the vended
    # session credentials.
    member session_policy : ::String, "sessionPolicy"

    # A list of IAM roles that this profile can assume in a temporary
    # credential request.
    member role_arns : ::Array(::String), "roleArns"

    # A list of managed policy ARNs that apply to the vended session
    # credentials.
    member managed_policy_arns : ::Array(::String), "managedPolicyArns"

    # Used to determine how long sessions vended using this profile are
    # valid for. See the `Expiration` section of the [CreateSession API
    # documentation](https://docs.aws.amazon.com/rolesanywhere/latest/userguide/authentication-create-session.html#credentials-object)
    # page for more details. In requests, if this value is not provided, the
    # default value will be 3600.
    member duration_seconds : ::Int32, "durationSeconds"

    # Used to determine if a custom role session name will be accepted in a
    # temporary credential request.
    member accept_role_session_name : ::Bool, "acceptRoleSessionName"

    # The alias for the profile.
    #
    # You can use this parameter in the following ways:
    #
    # - To set or change the alias, specify the new alias name. After the
    #   change, the previous alias ARN no longer identifies the resource.
    #   You can then assign the previous alias to another resource of the
    #   same type. A change can take a short time to take effect for
    #   requests that use an alias ARN.
    # - To remove the alias, specify an empty string.
    # - To keep the current alias, omit this parameter.
    #
    # An alias name contains 1 to 256 characters. It must begin with a
    # letter (A-Z or a-z). It can contain only letters (A-Z and a-z),
    # numbers (0-9), underscores (_), hyphens (-), and forward slashes (/).
    # A forward slash can appear only between two other characters, so an
    # alias name can't end with a forward slash or contain two in a row.
    # Alias names that begin with `aws/`, in any combination of uppercase
    # and lowercase letters, are reserved. Alias names are case sensitive.
    #
    # The alias name must be unique among resources of the same type in your
    # account and Region. If another resource of the same type already has
    # the alias, the request fails with a `ValidationException`. An invalid
    # or reserved alias name also causes a `ValidationException`.
    member alias_name : ::String, "aliasName"

    # The trusted identity propagation (TIP) settings for the profile. The
    # settings that you specify replace the current settings, and a field
    # that you omit returns to its default. If you omit this parameter, the
    # TIP settings don't change.
    member tip_configuration : AWS::RolesAnywhere::TipConfiguration, "tipConfiguration"

    define_shape_methods
  end

  class UpdateTrustAnchorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The trust anchor to act on. You can specify one of the following:
    #
    # - The trust anchor ID.
    # - The trust anchor ARN.
    # - The alias ARN of the trust anchor.
    #
    # An ARN must be for a trust anchor in your account and Region.
    member trust_anchor_id : ::String, "trustAnchorId", ignore_serialize: true, required: true, http: {location: :label, wire: "trustAnchorId"}

    # The name of the trust anchor.
    member name : ::String, "name"

    # The trust anchor type and its related certificate data.
    member source : AWS::RolesAnywhere::Source, "source"

    # Specifies whether the trust anchor checks certificate revocation
    # status against CRL distribution points.
    member crl_dp_revocation_enabled : ::Bool, "crlDpRevocationEnabled"

    # The alias for the trust anchor.
    #
    # You can use this parameter in the following ways:
    #
    # - To set or change the alias, specify the new alias name. After the
    #   change, the previous alias ARN no longer identifies the resource.
    #   You can then assign the previous alias to another resource of the
    #   same type. A change can take a short time to take effect for
    #   requests that use an alias ARN.
    # - To remove the alias, specify an empty string.
    # - To keep the current alias, omit this parameter.
    #
    # An alias name contains 1 to 256 characters. It must begin with a
    # letter (A-Z or a-z). It can contain only letters (A-Z and a-z),
    # numbers (0-9), underscores (_), hyphens (-), and forward slashes (/).
    # A forward slash can appear only between two other characters, so an
    # alias name can't end with a forward slash or contain two in a row.
    # Alias names that begin with `aws/`, in any combination of uppercase
    # and lowercase letters, are reserved. Alias names are case sensitive.
    #
    # The alias name must be unique among resources of the same type in your
    # account and Region. If another resource of the same type already has
    # the alias, the request fails with a `ValidationException`. An invalid
    # or reserved alias name also causes a `ValidationException`.
    member alias_name : ::String, "aliasName"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Validation exception error.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
