require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ELBProxy
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # The user does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  class AssociateCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member certificate_identifier : ::String, "certificateIdentifier", required: true

    define_shape_methods
  end

  class AssociateCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The certificate association.
    member certificate_association : AWS::ELBProxy::CertificateAssociation, "certificateAssociation", required: true

    define_shape_methods
  end

  # A key-value attribute for a proxy.
  class Attribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the attribute.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the attribute.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # A key-value attribute for a proxy, including its default value.
  class AttributeDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the attribute.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the attribute.
    member value : ::String, "value", required: true

    # The default value of the attribute.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  # An association between an ACM certificate and a proxy.
  class CertificateAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member certificate_arn : ::String, "certificateArn", required: true

    # **Required.**
    # The status of the association.
    member status : AWS::ELBProxy::CertificateAssociationStatus, "status", required: true

    # The date and time that the association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The status of a certificate association.
  class CertificateAssociationStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status code of the association.
    member code : (AWS::ELBProxy::CertificateAssociationStatusCode | ::String), "code", converter: AWS::ELBProxy::Converters::CertificateAssociationStatusCode, required: true

    # **Required.**
    # The reasons for the current status of the association.
    member reasons : ::Array(AWS::ELBProxy::CertificateAssociationStatusReason), "reasons", required: true

    define_shape_methods
  end

  # The status code of a certificate association.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::CertificateAssociationStatusCode, CertificateAssociationStatusCode,
    {AssociateInProgress, "associate-in-progress", "The certificate is being associated with the proxy."},
    {Active, "active", "The certificate is associated and available to the proxy."},
    {AssociateFailed, "associate-failed", "The certificate could not be associated with the proxy. To retry, call\nAssociateCertificate again."},
    {DisassociateInProgress, "disassociate-in-progress", "The certificate is being removed from the proxy."},
    {Disassociated, "disassociated", "The certificate is not associated with the proxy."},
  )

  # A reason for the current status of a certificate association.
  class CertificateAssociationStatusReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status reason code.
    member code : ::String, "code", required: true

    # The status reason message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration archive for a proxy. This is a bundle of the files
  # referenced by the configuration file.
  class ConfigurationArchive
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The contents of the configuration archive.
    member configuration_bytes : ::Bytes, "configurationBytes", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration_bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration file for a proxy.
  class ConfigurationFile
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The contents of the configuration file.
    member configuration_bytes : ::Bytes, "configurationBytes", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration_bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration metadata for a proxy.
  class ConfigurationMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The SHA-256 hash of the configuration file.
    member config_file_hash : ::String, "configFileHash"

    # The SHA-256 hash of the configuration archive. This value is absent
    # when the proxy does not have a configuration archive.
    member config_archive_hash : ::String, "configArchiveHash"

    # The date and time that the configuration file was last updated.
    member config_file_last_updated_at : ::Time, "configFileLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the configuration archive was last updated.
    member config_archive_last_updated_at : ::Time, "configArchiveLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateProxyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the proxy. The name must be unique within your account for
    # the Region. The valid characters are a-z, 0-9, and hyphens (-). You
    # can't use a hyphen as the first or last character.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType, required: true

    # **Required.**
    # The version of the proxy software, in `major.minor` format.
    member proxy_version : ::String, "proxyVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions to the code that your Envoy configuration runs on the
    # proxy, such as filters and extensions. These are the permissions that
    # this code needs when it calls AWS services.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The configuration for the proxy.
    member configuration : AWS::ELBProxy::ProxyConfiguration, "configuration", required: true

    # **Required.**
    # The network configuration for the proxy.
    member network_configuration : AWS::ELBProxy::ProxyNetworkUserConfiguration, "networkConfiguration", required: true

    # The attributes for the proxy. Attributes can be changed after
    # creation. Attributes that you don't specify are set to their default
    # values.
    member attributes : ::Array(AWS::ELBProxy::Attribute), "attributes"

    # The Amazon Resource Name (ARN) of the customer managed KMS key used to
    # encrypt the proxy's configuration content. If you don't specify a key,
    # the default service-owned key is used.
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    # The tags for the proxy.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", proxy_version="
      @proxy_version.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", attributes="
      @attributes.inspect(io)
      io << ", customer_kms_key_arn="
      @customer_kms_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Common Proxy details response mixin
  class CreateProxyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the proxy.
    member arn : ::String, "arn"

    # The name of the proxy.
    member name : ::String, "name"

    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType

    # The version of the proxy software.
    member proxy_version : ::String, "proxyVersion"

    # The DNS name of the proxy.
    member dns_name : ::String, "dnsName"

    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions to the code that your Envoy configuration runs on the
    # proxy, such as filters and extensions. These are the permissions that
    # this code needs when it calls AWS services.
    member role_arn : ::String, "roleArn"

    # The network configuration for the proxy.
    member network_configuration : AWS::ELBProxy::ProxyNetworkConfiguration, "networkConfiguration"

    # The status of the proxy.
    member status : AWS::ELBProxy::ProxyStatus, "status"

    # The configuration metadata for the proxy.
    member configuration_metadata : AWS::ELBProxy::ConfigurationMetadata, "configurationMetadata"

    # The date and time that the proxy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the customer managed KMS key used to
    # encrypt the proxy's configuration content. This value is absent when
    # the proxy uses the default service-owned key.
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    define_shape_methods
  end

  class DeleteProxyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    define_shape_methods
  end

  class DeleteProxyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the proxy.
    member name : ::String, "name", required: true

    # The status of the proxy.
    member status : AWS::ELBProxy::ProxyStatus, "status"

    define_shape_methods
  end

  class DisassociateCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member certificate_identifier : ::String, "certificateIdentifier", required: true

    define_shape_methods
  end

  class DisassociateCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The certificate association.
    member certificate_association : AWS::ELBProxy::CertificateAssociation, "certificateAssociation", required: true

    define_shape_methods
  end

  class GetProxyAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    define_shape_methods
  end

  class GetProxyAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attributes for the proxy.
    member attributes : ::Array(AWS::ELBProxy::AttributeDetails), "attributes"

    define_shape_methods
  end

  class GetProxyConfigurationContentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # Indicates whether to include the configuration file contents in the
    # response. The default is `false`.
    member include_config_file : ::Bool, "includeConfigFile"

    # Indicates whether to include the configuration archive contents in the
    # response. The default is `false`.
    member include_config_archive : ::Bool, "includeConfigArchive"

    define_shape_methods
  end

  class GetProxyConfigurationContentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration file contents. Populated only if `includeConfigFile`
    # was `true`.
    member configuration_file_contents : ::Bytes, "configurationFileContents", converter: AWS::JSON::Base64Converter

    # The configuration archive contents. Populated only if
    # `includeConfigArchive` was `true`.
    member configuration_archive_contents : ::Bytes, "configurationArchiveContents", converter: AWS::JSON::Base64Converter

    # The configuration metadata for the proxy.
    member configuration_metadata : AWS::ELBProxy::ConfigurationMetadata, "configurationMetadata"

    # CMK ARN used to encrypt the proxy's configuration content
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration_file_contents="
      io << "[REDACTED]"
      io << ", configuration_archive_contents="
      io << "[REDACTED]"
      io << ", configuration_metadata="
      @configuration_metadata.inspect(io)
      io << ", customer_kms_key_arn="
      @customer_kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class GetProxyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    define_shape_methods
  end

  # Common Proxy details response mixin
  class GetProxyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the proxy.
    member arn : ::String, "arn"

    # The name of the proxy.
    member name : ::String, "name"

    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType

    # The version of the proxy software.
    member proxy_version : ::String, "proxyVersion"

    # The DNS name of the proxy.
    member dns_name : ::String, "dnsName"

    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions to the code that your Envoy configuration runs on the
    # proxy, such as filters and extensions. These are the permissions that
    # this code needs when it calls AWS services.
    member role_arn : ::String, "roleArn"

    # The network configuration for the proxy.
    member network_configuration : AWS::ELBProxy::ProxyNetworkConfiguration, "networkConfiguration"

    # The status of the proxy.
    member status : AWS::ELBProxy::ProxyStatus, "status"

    # The configuration metadata for the proxy.
    member configuration_metadata : AWS::ELBProxy::ConfigurationMetadata, "configurationMetadata"

    # The date and time that the proxy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the customer managed KMS key used to
    # encrypt the proxy's configuration content. This value is absent when
    # the proxy uses the default service-owned key.
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    define_shape_methods
  end

  class GetProxyUpdateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # **Required.**
    # The ID of the update.
    member update_identifier : ::String, "updateIdentifier", required: true

    define_shape_methods
  end

  class GetProxyUpdateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_arn : ::String, "proxyArn", required: true

    # **Required.**
    # The ID of the update.
    member update_id : ::String, "updateId", required: true

    # **Required.**
    # The state of the update.
    member state : AWS::ELBProxy::ProxyUpdateState, "state", required: true

    # **Required.**
    # Details about the update.
    member details : AWS::ELBProxy::ProxyUpdateDetails::Type, "details", converter: AWS::ELBProxy::ProxyUpdateDetails, required: true

    # **Required.**
    # The date and time that the update was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time that the update was first successfully applied to a
    # proxy node. This value is absent until the update is valid.
    member validated_at : ::Time, "validatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the update's propagation status became
    # `complete`, `failed`, or `cancelled`. This value is absent while the
    # update is `in-progress` or `skipped`.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListCertificateAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCertificateAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the certificate associations.
    member items : ::Array(AWS::ELBProxy::CertificateAssociation), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProxiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProxiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the proxies.
    member items : ::Array(AWS::ELBProxy::ProxySummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProxyUpdatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProxyUpdatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the updates for the proxy.
    member items : ::Array(AWS::ELBProxy::ProxyUpdateSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProxyVersionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType, required: true

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProxyVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the proxy versions.
    member items : ::Array(AWS::ELBProxy::ProxyVersionSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct OperationNotPermittedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation is not permitted.
  class OperationNotPermittedException < ServiceError
    cbor_error OperationNotPermittedExceptionPayload, message: message
  end

  struct PriorRequestNotCompletedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because a prior request has not yet
  # completed.
  class PriorRequestNotCompletedException < ServiceError
    cbor_error PriorRequestNotCompletedExceptionPayload, message: message
  end

  # The configuration for a proxy.
  class ProxyConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration file for the proxy.
    member configuration_file : AWS::ELBProxy::ConfigurationFile, "configurationFile"

    # The configuration archive for the proxy. This is a bundle of the files
    # referenced by the configuration file.
    member configuration_archive : AWS::ELBProxy::ConfigurationArchive, "configurationArchive"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration_file="
      io << "[REDACTED]"
      io << ", configuration_archive="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about an update to a proxy's configuration.
  class ProxyConfigurationUpdateDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration metadata for the configuration that was submitted
    # with this update.
    member new_configuration_metadata : AWS::ELBProxy::ConfigurationMetadata, "newConfigurationMetadata"

    define_shape_methods
  end

  # The IP addressing configuration for a proxy.
  class ProxyIpAddressingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IPv4 addressability setting for the proxy.
    member ipv4_addressability : (AWS::ELBProxy::ProxyIpv4Addressability | ::String), "ipv4Addressability", converter: AWS::ELBProxy::Converters::ProxyIpv4Addressability, required: true

    # **Required.**
    # The IPv6 addressability setting for the proxy.
    member ipv6_addressability : (AWS::ELBProxy::ProxyIpv6Addressability | ::String), "ipv6Addressability", converter: AWS::ELBProxy::Converters::ProxyIpv6Addressability, required: true

    define_shape_methods
  end

  # The IP configuration for a proxy.
  class ProxyIpConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP addressing configuration for the proxy.
    member ip_addressing_configuration : AWS::ELBProxy::ProxyIpAddressingConfiguration, "ipAddressingConfiguration", required: true

    define_shape_methods
  end

  # The IPv4 addressability setting for a proxy.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyIpv4Addressability, ProxyIpv4Addressability,
    {Off, "off", "The proxy is not IPv4-addressable."},
    {InternetFacing, "internet-facing", "The proxy is IPv4-addressable for both internet-facing and internal\nclients."},
    {Internal, "internal", "The proxy is IPv4-addressable for internal clients only."},
  )

  # The IPv6 addressability setting for a proxy.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyIpv6Addressability, ProxyIpv6Addressability,
    {Off, "off", "The proxy is not IPv6-addressable."},
    {InternetFacing, "internet-facing", "The proxy is IPv6-addressable for both internet-facing and internal\nclients."},
    {Internal, "internal", "The proxy is IPv6-addressable for internal clients only."},
  )

  # The network configuration for a proxy.
  class ProxyNetworkConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP configuration for the proxy.
    member ip_configuration : AWS::ELBProxy::ProxyIpConfiguration, "ipConfiguration", required: true

    # **Required.**
    # The VPC configuration for the proxy.
    member vpc_configuration : AWS::ELBProxy::ProxyVpcConfiguration, "vpcConfiguration", required: true

    define_shape_methods
  end

  # The network configuration for a proxy, used by mutating operations.
  class ProxyNetworkUserConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP configuration for the proxy.
    member ip_configuration : AWS::ELBProxy::ProxyIpConfiguration, "ipConfiguration", required: true

    # **Required.**
    # The VPC configuration for the proxy.
    member vpc_configuration : AWS::ELBProxy::ProxyVpcUserConfiguration, "vpcConfiguration", required: true

    define_shape_methods
  end

  # The status of a proxy.
  class ProxyStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status code of the proxy.
    member code : (AWS::ELBProxy::ProxyStatusCode | ::String), "code", converter: AWS::ELBProxy::Converters::ProxyStatusCode, required: true

    # **Required.**
    # The reasons for the current status of the proxy.
    member reasons : ::Array(AWS::ELBProxy::ProxyStatusReason), "reasons", required: true

    define_shape_methods
  end

  # The status code of a proxy.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyStatusCode, ProxyStatusCode,
    {ActionRequired, "action-required", "The proxy may be impaired and requires action."},
    {Active, "active", "The proxy is active."},
    {CreateFailed, "create-failed", "The proxy failed to create."},
    {CreateInProgress, "create-in-progress", "The proxy is being created."},
    {Deleted, "deleted", "The proxy has been deleted."},
    {DeleteInProgress, "delete-in-progress", "The proxy is being deleted."},
    {UpdateInProgress, "update-in-progress", "The proxy is updating its version."},
    {CancelUpdateInProgress, "cancel-update-in-progress", "The proxy is cancelling a version update and reverting to its previous\nversion."},
  )

  # A reason for the current status of a proxy.
  class ProxyStatusReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status reason code.
    member code : ::String, "code", required: true

    # The target resource of the status reason.
    member target : ::String, "target"

    # The status reason message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Summary information about a proxy.
  class ProxySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the proxy.
    member arn : ::String, "arn"

    # The name of the proxy.
    member name : ::String, "name"

    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType

    # The DNS name of the proxy.
    member dns_name : ::String, "dnsName"

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    # The status of the proxy.
    member status : AWS::ELBProxy::ProxyStatus, "status"

    # The date and time that the proxy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The type of proxy.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyType, ProxyType,
    {Envoy, "envoy", ""},
  )

  # Details about a proxy update.
  module ProxyUpdateDetails
    module Readers
      define_variant_readers(
        {as_configuration, Variants::Configuration, AWS::ELBProxy::ProxyConfigurationUpdateDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Details about an update to the proxy's configuration.
      class Configuration
        getter value : AWS::ELBProxy::ProxyConfigurationUpdateDetails

        def initialize(@value : AWS::ELBProxy::ProxyConfigurationUpdateDetails)
        end

        include Readers
        override_variant_reader(as_configuration, AWS::ELBProxy::ProxyConfigurationUpdateDetails)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("configuration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Configuration | Unknown

    define_variant_factories(
      {configuration, Configuration, AWS::ELBProxy::ProxyConfigurationUpdateDetails},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "configuration" then Variants::Configuration.new(::AWS::Core::CBOR.read_value(decoder, AWS::ELBProxy::ProxyConfigurationUpdateDetails))
                 else                      (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ProxyUpdateDetails", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ProxyUpdateDetails", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Whether the configuration submitted with a proxy update was applied to
  # all proxy nodes.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyUpdatePropagationStatus, ProxyUpdatePropagationStatus,
    {InProgress, "in-progress", "The configuration is being applied to the proxy nodes."},
    {Complete, "complete", "The configuration was applied to all proxy nodes."},
    {Skipped, "skipped", "A newer update replaced this update before it was applied to all proxy\nnodes."},
    {Failed, "failed", "The update failed to apply."},
    {Cancelled, "cancelled", "The update was cancelled before it was applied to all proxy nodes."},
  )

  # The state of a proxy update.
  class ProxyUpdateState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Whether the configuration submitted with the update works. An update
    # is valid once it is successfully applied to at least one proxy node.
    member validation_status : (AWS::ELBProxy::ProxyUpdateValidationStatus | ::String), "validationStatus", converter: AWS::ELBProxy::Converters::ProxyUpdateValidationStatus, required: true

    # **Required.**
    # Whether the configuration submitted with the update was applied to all
    # proxy nodes.
    member propagation_status : (AWS::ELBProxy::ProxyUpdatePropagationStatus | ::String), "propagationStatus", converter: AWS::ELBProxy::Converters::ProxyUpdatePropagationStatus, required: true

    # The reasons for the current state of the update.
    member reasons : ::Array(::String), "reasons"

    define_shape_methods
  end

  # Summary information about a proxy update.
  class ProxyUpdateSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the update.
    member update_id : ::String, "updateId", required: true

    # **Required.**
    # The type of the update.
    member type_ : (AWS::ELBProxy::ProxyUpdateType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyUpdateType, required: true

    # **Required.**
    # Whether the configuration submitted with the update works.
    member validation_status : (AWS::ELBProxy::ProxyUpdateValidationStatus | ::String), "validationStatus", converter: AWS::ELBProxy::Converters::ProxyUpdateValidationStatus, required: true

    # **Required.**
    # Whether the configuration submitted with the update was applied to all
    # proxy nodes.
    member propagation_status : (AWS::ELBProxy::ProxyUpdatePropagationStatus | ::String), "propagationStatus", converter: AWS::ELBProxy::Converters::ProxyUpdatePropagationStatus, required: true

    # **Required.**
    # The date and time that the update was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time that the update was first successfully applied to a
    # proxy node. This value is absent until the update is valid.
    member validated_at : ::Time, "validatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the update's propagation status became
    # `complete`, `failed`, or `cancelled`. This value is absent while the
    # update is `in-progress` or `skipped`.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The type of a proxy update.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyUpdateType, ProxyUpdateType,
    {UpdateProxyConfiguration, "update-proxy-configuration", "An update to the proxy's configuration."},
  )

  # Whether the configuration submitted with a proxy update works.
  ::AWS::Core.define_aws_enum(::AWS::ELBProxy::ProxyUpdateValidationStatus, ProxyUpdateValidationStatus,
    {NotValidated, "not-validated", "No proxy node has applied or rejected the configuration."},
    {Valid, "valid", "The configuration was successfully applied to at least one proxy node."},
    {Invalid, "invalid", "Proxy nodes failed to apply the configuration."},
  )

  # Information about a proxy version.
  class ProxyVersionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType, required: true

    # **Required.**
    # The version of the proxy software, in `major.minor` format.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # The VPC configuration for a proxy.
  class ProxyVpcConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Availability Zones used by the proxy.
    member availability_zones : ::Array(AWS::ELBProxy::SubnetAndZone), "availabilityZones", required: true

    # **Required.**
    # The security groups used by the proxy.
    member security_groups : ::Array(AWS::ELBProxy::SecurityGroupDetails), "securityGroups", required: true

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    define_shape_methods
  end

  # The VPC configuration for a proxy, used by mutating operations.
  class ProxyVpcUserConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The subnets used by the proxy.
    member subnets : ::Array(AWS::ELBProxy::SubnetDetails), "subnets", required: true

    # **Required.**
    # The security groups used by the proxy.
    member security_groups : ::Array(AWS::ELBProxy::SecurityGroupDetails), "securityGroups", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # The request references a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # The details of a security group.
  class SecurityGroupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the security group.
    member security_group_id : ::String, "securityGroupId", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The ID of the resource that caused the service quota to be exceeded.
    member resource_id : ::String, "resourceId"

    # The type of the resource that caused the service quota to be exceeded.
    member resource_type : ::String, "resourceType"

    # The code of the service associated with the exceeded quota.
    member service_code : ::String, "serviceCode"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # A subnet and its associated Availability Zone.
  class SubnetAndZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the subnet.
    member subnet_id : ::String, "subnetId", required: true

    # **Required.**
    # The ID of the Availability Zone.
    member zone_id : ::String, "zoneId", required: true

    # The name of the Availability Zone (for example, `us-east-1a`).
    member zone_name : ::String, "zoneName"

    define_shape_methods
  end

  # The details of a subnet.
  class SubnetDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the subnet.
    member subnet_id : ::String, "subnetId", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the error
    member message : ::String, "message"

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateProxyAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # **Required.**
    # The attributes to update. Attributes that you don't specify are
    # unchanged.
    member attributes : ::Array(AWS::ELBProxy::Attribute), "attributes", required: true

    define_shape_methods
  end

  class UpdateProxyAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attributes for the proxy after the update.
    member attributes : ::Array(AWS::ELBProxy::AttributeDetails), "attributes", required: true

    define_shape_methods
  end

  class UpdateProxyConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # The updated configuration file for the proxy. If you don't specify a
    # value, the existing configuration file is unchanged.
    member configuration_file : AWS::ELBProxy::ConfigurationFile, "configurationFile"

    # The updated configuration archive for the proxy. If you don't specify
    # a value, the existing configuration archive is unchanged.
    member configuration_archive : AWS::ELBProxy::ConfigurationArchive, "configurationArchive"

    # Indicates whether to remove the configuration archive from the proxy.
    member reset_configuration_archive : ::Bool, "resetConfigurationArchive"

    # The Amazon Resource Name (ARN) of the customer managed KMS key used to
    # encrypt the proxy's configuration content. Specify a new ARN to set or
    # rotate the key. If you don't specify a value, the existing key is
    # unchanged.
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    # Indicates whether to remove the customer managed KMS key from the
    # proxy and use the default service-owned key.
    member reset_customer_kms_key_arn : ::Bool, "resetCustomerKmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy_identifier="
      @proxy_identifier.inspect(io)
      io << ", configuration_file="
      io << "[REDACTED]"
      io << ", configuration_archive="
      io << "[REDACTED]"
      io << ", reset_configuration_archive="
      @reset_configuration_archive.inspect(io)
      io << ", customer_kms_key_arn="
      @customer_kms_key_arn.inspect(io)
      io << ", reset_customer_kms_key_arn="
      @reset_customer_kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateProxyConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The configuration metadata for the proxy after the update.
    member configuration_metadata : AWS::ELBProxy::ConfigurationMetadata, "configurationMetadata", required: true

    # The ID of the update that was submitted.
    member update_id : ::String, "updateId"

    # The Amazon Resource Name (ARN) of the customer managed KMS key used to
    # encrypt the proxy's configuration content after the update. This value
    # is absent when the proxy uses the default service-owned key.
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    define_shape_methods
  end

  class UpdateProxyNetworkConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the proxy.
    member proxy_identifier : ::String, "proxyIdentifier", required: true

    # **Required.**
    # The updated VPC configuration for the proxy.
    member vpc_configuration : AWS::ELBProxy::UpdateProxyVpcConfiguration, "vpcConfiguration", required: true

    define_shape_methods
  end

  # Common Proxy details response mixin
  class UpdateProxyNetworkConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the proxy.
    member arn : ::String, "arn"

    # The name of the proxy.
    member name : ::String, "name"

    # The type of proxy.
    member type_ : (AWS::ELBProxy::ProxyType | ::String), "type", converter: AWS::ELBProxy::Converters::ProxyType

    # The version of the proxy software.
    member proxy_version : ::String, "proxyVersion"

    # The DNS name of the proxy.
    member dns_name : ::String, "dnsName"

    # The Amazon Resource Name (ARN) of the IAM role that provides
    # permissions to the code that your Envoy configuration runs on the
    # proxy, such as filters and extensions. These are the permissions that
    # this code needs when it calls AWS services.
    member role_arn : ::String, "roleArn"

    # The network configuration for the proxy.
    member network_configuration : AWS::ELBProxy::ProxyNetworkConfiguration, "networkConfiguration"

    # The status of the proxy.
    member status : AWS::ELBProxy::ProxyStatus, "status"

    # The configuration metadata for the proxy.
    member configuration_metadata : AWS::ELBProxy::ConfigurationMetadata, "configurationMetadata"

    # The date and time that the proxy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the customer managed KMS key used to
    # encrypt the proxy's configuration content. This value is absent when
    # the proxy uses the default service-owned key.
    member customer_kms_key_arn : ::String, "customerKmsKeyArn"

    define_shape_methods
  end

  # The updated VPC configuration for a proxy. You must provide at least one
  # of `subnets` or `securityGroups`.
  class UpdateProxyVpcConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated subnets for the proxy.
    member subnets : ::Array(AWS::ELBProxy::SubnetDetails), "subnets"

    # The updated security groups for the proxy.
    member security_groups : ::Array(AWS::ELBProxy::SecurityGroupDetails), "securityGroups"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end
end
