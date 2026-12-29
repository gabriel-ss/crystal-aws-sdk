require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53RecoveryReadiness
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Information about a cell.
  class CellOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the cell.
    member cell_arn : ::String, "cellArn", required: true

    # **Required.**
    # The name of the cell.
    member cell_name : ::String, "cellName", required: true

    # **Required.**
    # A list of cell ARNs.
    member cells : ::Array(::String), "cells", required: true

    # **Required.**
    # The readiness scope for the cell, which can be a cell Amazon Resource
    # Name (ARN) or a recovery group ARN. This is a list but currently can
    # have only one element.
    member parent_readiness_scopes : ::Array(::String), "parentReadinessScopes", required: true

    # Tags on the resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateCellRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cell to create.
    member cell_name : ::String, "cellName", required: true

    # A list of cell Amazon Resource Names (ARNs) contained within this
    # cell, for use in nested cells. For example, Availability Zones within
    # specific Amazon Web Services Regions.
    member cells : ::Array(::String), "cells"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCellResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the cell.
    member cell_arn : ::String, "cellArn"

    # The name of the cell.
    member cell_name : ::String, "cellName"

    # A list of cell ARNs.
    member cells : ::Array(::String), "cells"

    # The readiness scope for the cell, which can be a cell Amazon Resource
    # Name (ARN) or a recovery group ARN. This is a list but currently can
    # have only one element.
    member parent_readiness_scopes : ::Array(::String), "parentReadinessScopes"

    # Tags on the resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCrossAccountAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The cross-account authorization.
    member cross_account_authorization : ::String, "crossAccountAuthorization", required: true

    define_shape_methods
  end

  class CreateCrossAccountAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cross-account authorization.
    member cross_account_authorization : ::String, "crossAccountAuthorization"

    define_shape_methods
  end

  class CreateReadinessCheckRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the readiness check to create.
    member readiness_check_name : ::String, "readinessCheckName", required: true

    # **Required.**
    # The name of the resource set to check.
    member resource_set_name : ::String, "resourceSetName", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateReadinessCheckResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with a readiness check.
    member readiness_check_arn : ::String, "readinessCheckArn"

    # Name of a readiness check.
    member readiness_check_name : ::String, "readinessCheckName"

    # Name of the resource set to be checked.
    member resource_set : ::String, "resourceSet"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateRecoveryGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of the cell Amazon Resource Names (ARNs) in the recovery group.
    member cells : ::Array(::String), "cells"

    # **Required.**
    # The name of the recovery group to create.
    member recovery_group_name : ::String, "recoveryGroupName", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateRecoveryGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of a cell's Amazon Resource Names (ARNs).
    member cells : ::Array(::String), "cells"

    # The Amazon Resource Name (ARN) for the recovery group.
    member recovery_group_arn : ::String, "recoveryGroupArn"

    # The name of the recovery group.
    member recovery_group_name : ::String, "recoveryGroupName"

    # The tags associated with the recovery group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateResourceSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource set to create.
    member resource_set_name : ::String, "resourceSetName", required: true

    # **Required.**
    # The resource type of the resources in the resource set. Enter one of
    # the following values for resource type:
    #
    # AWS::ApiGateway::Stage, AWS::ApiGatewayV2::Stage,
    # AWS::AutoScaling::AutoScalingGroup, AWS::CloudWatch::Alarm,
    # AWS::EC2::CustomerGateway, AWS::DynamoDB::Table, AWS::EC2::Volume,
    # AWS::ElasticLoadBalancing::LoadBalancer,
    # AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Lambda::Function,
    # AWS::MSK::Cluster, AWS::RDS::DBCluster, AWS::Route53::HealthCheck,
    # AWS::SQS::Queue, AWS::SNS::Topic, AWS::SNS::Subscription,
    # AWS::EC2::VPC, AWS::EC2::VPNConnection, AWS::EC2::VPNGateway,
    # AWS::Route53RecoveryReadiness::DNSTargetResource
    member resource_set_type : ::String, "resourceSetType", required: true

    # **Required.**
    # A list of resource objects in the resource set.
    member resources : ::Array(AWS::Route53RecoveryReadiness::Resource), "resources", required: true

    # A tag to associate with the parameters for a resource set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateResourceSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the resource set.
    member resource_set_arn : ::String, "resourceSetArn"

    # The name of the resource set.
    member resource_set_name : ::String, "resourceSetName"

    # The resource type of the resources in the resource set. Enter one of
    # the following values for resource type:
    #
    # AWS::ApiGateway::Stage, AWS::ApiGatewayV2::Stage,
    # AWS::AutoScaling::AutoScalingGroup, AWS::CloudWatch::Alarm,
    # AWS::EC2::CustomerGateway, AWS::DynamoDB::Table, AWS::EC2::Volume,
    # AWS::ElasticLoadBalancing::LoadBalancer,
    # AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Lambda::Function,
    # AWS::MSK::Cluster, AWS::RDS::DBCluster, AWS::Route53::HealthCheck,
    # AWS::SQS::Queue, AWS::SNS::Topic, AWS::SNS::Subscription,
    # AWS::EC2::VPC, AWS::EC2::VPNConnection, AWS::EC2::VPNGateway,
    # AWS::Route53RecoveryReadiness::DNSTargetResource
    member resource_set_type : ::String, "resourceSetType"

    # A list of resource objects.
    member resources : ::Array(AWS::Route53RecoveryReadiness::Resource), "resources"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A component for DNS/routing control readiness checks and architecture
  # checks.
  class DNSTargetResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain name that acts as an ingress point to a portion of the
    # customer application.
    member domain_name : ::String, "domainName"

    # The hosted zone Amazon Resource Name (ARN) that contains the DNS
    # record with the provided name of the target resource.
    member hosted_zone_arn : ::String, "hostedZoneArn"

    # The Route 53 record set ID that uniquely identifies a DNS record,
    # given a name and a type.
    member record_set_id : ::String, "recordSetId"

    # The type of DNS record of the target resource.
    member record_type : ::String, "recordType"

    # The target resource of the DNS target resource.
    member target_resource : AWS::Route53RecoveryReadiness::TargetResource, "targetResource"

    define_shape_methods
  end

  class DeleteCellRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cell.
    member cell_name : ::String, "CellName", ignore_serialize: true, required: true, http: {location: :label, wire: "CellName"}

    define_shape_methods
  end

  class DeleteCrossAccountAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The cross-account authorization.
    member cross_account_authorization : ::String, "CrossAccountAuthorization", ignore_serialize: true, required: true, http: {location: :label, wire: "CrossAccountAuthorization"}

    define_shape_methods
  end

  class DeleteCrossAccountAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteReadinessCheckRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a readiness check.
    member readiness_check_name : ::String, "ReadinessCheckName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReadinessCheckName"}

    define_shape_methods
  end

  class DeleteRecoveryGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a recovery group.
    member recovery_group_name : ::String, "RecoveryGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryGroupName"}

    define_shape_methods
  end

  class DeleteResourceSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a resource set.
    member resource_set_name : ::String, "ResourceSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceSetName"}

    define_shape_methods
  end

  class GetArchitectureRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The name of a recovery group.
    member recovery_group_name : ::String, "RecoveryGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryGroupName"}

    define_shape_methods
  end

  class GetArchitectureRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that a recovery group was last assessed for recommendations,
    # in UTC ISO-8601 format.
    member last_audit_timestamp : ::Time, "lastAuditTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # A list of the recommendations for the customer's application.
    member recommendations : ::Array(AWS::Route53RecoveryReadiness::Recommendation), "recommendations"

    define_shape_methods
  end

  class GetCellReadinessSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cell.
    member cell_name : ::String, "CellName", ignore_serialize: true, required: true, http: {location: :label, wire: "CellName"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetCellReadinessSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # The readiness at a cell level.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness

    # Summaries for the readiness checks that make up the cell.
    member readiness_checks : ::Array(AWS::Route53RecoveryReadiness::ReadinessCheckSummary), "readinessChecks"

    define_shape_methods
  end

  class GetCellRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cell.
    member cell_name : ::String, "CellName", ignore_serialize: true, required: true, http: {location: :label, wire: "CellName"}

    define_shape_methods
  end

  class GetCellResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the cell.
    member cell_arn : ::String, "cellArn"

    # The name of the cell.
    member cell_name : ::String, "cellName"

    # A list of cell ARNs.
    member cells : ::Array(::String), "cells"

    # The readiness scope for the cell, which can be a cell Amazon Resource
    # Name (ARN) or a recovery group ARN. This is a list but currently can
    # have only one element.
    member parent_readiness_scopes : ::Array(::String), "parentReadinessScopes"

    # Tags on the resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetReadinessCheckRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a readiness check.
    member readiness_check_name : ::String, "ReadinessCheckName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReadinessCheckName"}

    define_shape_methods
  end

  class GetReadinessCheckResourceStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Name of a readiness check.
    member readiness_check_name : ::String, "ReadinessCheckName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReadinessCheckName"}

    # **Required.**
    # The resource identifier, which is the Amazon Resource Name (ARN) or
    # the identifier generated for the resource by Application Recovery
    # Controller (for example, for a DNS target resource).
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    define_shape_methods
  end

  class GetReadinessCheckResourceStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # The readiness at a rule level.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness

    # Details of the rule's results.
    member rules : ::Array(AWS::Route53RecoveryReadiness::RuleResult), "rules"

    define_shape_methods
  end

  class GetReadinessCheckResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with a readiness check.
    member readiness_check_arn : ::String, "readinessCheckArn"

    # Name of a readiness check.
    member readiness_check_name : ::String, "readinessCheckName"

    # Name of the resource set to be checked.
    member resource_set : ::String, "resourceSet"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetReadinessCheckStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Name of a readiness check.
    member readiness_check_name : ::String, "ReadinessCheckName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReadinessCheckName"}

    define_shape_methods
  end

  class GetReadinessCheckStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Top level messages for readiness check status
    member messages : ::Array(AWS::Route53RecoveryReadiness::Message), "messages"

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # The readiness at rule level.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness

    # Summary of the readiness of resources.
    member resources : ::Array(AWS::Route53RecoveryReadiness::ResourceResult), "resources"

    define_shape_methods
  end

  class GetRecoveryGroupReadinessSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The name of a recovery group.
    member recovery_group_name : ::String, "RecoveryGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryGroupName"}

    define_shape_methods
  end

  class GetRecoveryGroupReadinessSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # The readiness status at a recovery group level.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness

    # Summaries of the readiness checks for the recovery group.
    member readiness_checks : ::Array(AWS::Route53RecoveryReadiness::ReadinessCheckSummary), "readinessChecks"

    define_shape_methods
  end

  class GetRecoveryGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a recovery group.
    member recovery_group_name : ::String, "RecoveryGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryGroupName"}

    define_shape_methods
  end

  class GetRecoveryGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of a cell's Amazon Resource Names (ARNs).
    member cells : ::Array(::String), "cells"

    # The Amazon Resource Name (ARN) for the recovery group.
    member recovery_group_arn : ::String, "recoveryGroupArn"

    # The name of the recovery group.
    member recovery_group_name : ::String, "recoveryGroupName"

    # The tags associated with the recovery group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetResourceSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a resource set.
    member resource_set_name : ::String, "ResourceSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceSetName"}

    define_shape_methods
  end

  class GetResourceSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the resource set.
    member resource_set_arn : ::String, "resourceSetArn"

    # The name of the resource set.
    member resource_set_name : ::String, "resourceSetName"

    # The resource type of the resources in the resource set. Enter one of
    # the following values for resource type:
    #
    # AWS::ApiGateway::Stage, AWS::ApiGatewayV2::Stage,
    # AWS::AutoScaling::AutoScalingGroup, AWS::CloudWatch::Alarm,
    # AWS::EC2::CustomerGateway, AWS::DynamoDB::Table, AWS::EC2::Volume,
    # AWS::ElasticLoadBalancing::LoadBalancer,
    # AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Lambda::Function,
    # AWS::MSK::Cluster, AWS::RDS::DBCluster, AWS::Route53::HealthCheck,
    # AWS::SQS::Queue, AWS::SNS::Topic, AWS::SNS::Subscription,
    # AWS::EC2::VPC, AWS::EC2::VPNConnection, AWS::EC2::VPNGateway,
    # AWS::Route53RecoveryReadiness::DNSTargetResource
    member resource_set_type : ::String, "resourceSetType"

    # A list of resource objects.
    member resources : ::Array(AWS::Route53RecoveryReadiness::Resource), "resources"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListCellsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCellsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cells.
    member cells : ::Array(AWS::Route53RecoveryReadiness::CellOutput), "cells"

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCrossAccountAuthorizationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCrossAccountAuthorizationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cross-account authorizations.
    member cross_account_authorizations : ::Array(::String), "crossAccountAuthorizations"

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReadinessChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListReadinessChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # A list of readiness checks associated with the account.
    member readiness_checks : ::Array(AWS::Route53RecoveryReadiness::ReadinessCheckOutput), "readinessChecks"

    define_shape_methods
  end

  class ListRecoveryGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRecoveryGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # A list of recovery groups.
    member recovery_groups : ::Array(AWS::Route53RecoveryReadiness::RecoveryGroupOutput), "recoveryGroups"

    define_shape_methods
  end

  class ListResourceSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourceSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # A list of resource sets associated with the account.
    member resource_sets : ::Array(AWS::Route53RecoveryReadiness::ResourceSetOutput), "resourceSets"

    define_shape_methods
  end

  # Readiness rule information, including the resource type, rule ID, and
  # rule description.
  class ListRulesOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type that the readiness rule applies to.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The description of a readiness rule.
    member rule_description : ::String, "ruleDescription", required: true

    # **Required.**
    # The ID for the readiness rule.
    member rule_id : ::String, "ruleId", required: true

    define_shape_methods
  end

  class ListRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The resource type that a readiness rule applies to.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  class ListRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "nextToken"

    # A list of readiness rules for a specific resource type.
    member rules : ::Array(AWS::Route53RecoveryReadiness::ListRulesOutput), "rules"

    define_shape_methods
  end

  class ListTagsForResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Information relating to readiness check status.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text of a readiness check message.
    member message_text : ::String, "messageText"

    define_shape_methods
  end

  # The Network Load Balancer resource that a DNS target resource points to.
  class NLBResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Network Load Balancer resource Amazon Resource Name (ARN).
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The Route 53 resource that a DNS target resource record points to.
  class R53ResourceRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The DNS target domain name.
    member domain_name : ::String, "domainName"

    # The Route 53 Resource Record Set ID.
    member record_set_id : ::String, "recordSetId"

    define_shape_methods
  end

  # The readiness status.
  ::AWS::Core.define_aws_enum(::AWS::Route53RecoveryReadiness::Readiness, Readiness,
    {Ready, "READY", ""},
    {NotReady, "NOT_READY", ""},
    {Unknown, "UNKNOWN", ""},
    {NotAuthorized, "NOT_AUTHORIZED", ""},
  )

  # A readiness check.
  class ReadinessCheckOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with a readiness check.
    member readiness_check_arn : ::String, "readinessCheckArn", required: true

    # Name of a readiness check.
    member readiness_check_name : ::String, "readinessCheckName"

    # **Required.**
    # Name of the resource set to be checked.
    member resource_set : ::String, "resourceSet", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary of all readiness check statuses in a recovery group, paginated
  # in GetRecoveryGroupReadinessSummary and GetCellReadinessSummary.
  class ReadinessCheckSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The readiness status of this readiness check.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness

    # The name of a readiness check.
    member readiness_check_name : ::String, "readinessCheckName"

    define_shape_methods
  end

  # Recommendations that are provided to make an application more recovery
  # resilient.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text of the recommendations that are provided to make an application
    # more recovery resilient.
    member recommendation_text : ::String, "recommendationText", required: true

    define_shape_methods
  end

  # A representation of the application, typically containing multiple
  # cells.
  class RecoveryGroupOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of a cell's Amazon Resource Names (ARNs).
    member cells : ::Array(::String), "cells", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the recovery group.
    member recovery_group_arn : ::String, "recoveryGroupArn", required: true

    # **Required.**
    # The name of the recovery group.
    member recovery_group_name : ::String, "recoveryGroupName", required: true

    # The tags associated with the recovery group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The resource element of a resource set.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The component identifier of the resource, generated when DNS target
    # resource is used.
    member component_id : ::String, "componentId"

    # The DNS target resource.
    member dns_target_resource : AWS::Route53RecoveryReadiness::DNSTargetResource, "dnsTargetResource"

    # A list of recovery group Amazon Resource Names (ARNs) and cell ARNs
    # that this resource is contained within.
    member readiness_scopes : ::Array(::String), "readinessScopes"

    # The Amazon Resource Name (ARN) of the Amazon Web Services resource.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The result of a successful Resource request, with status for an
  # individual resource.
  class ResourceResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The component id of the resource.
    member component_id : ::String, "componentId"

    # **Required.**
    # The time (UTC) that the resource was last checked for readiness, in
    # ISO-8601 format.
    member last_checked_timestamp : ::Time, "lastCheckedTimestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The readiness of a resource.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness, required: true

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # A collection of resources of the same type.
  class ResourceSetOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource set.
    member resource_set_arn : ::String, "resourceSetArn", required: true

    # **Required.**
    # The name of the resource set.
    member resource_set_name : ::String, "resourceSetName", required: true

    # **Required.**
    # The resource type of the resources in the resource set. Enter one of
    # the following values for resource type:
    #
    # AWS::ApiGateway::Stage, AWS::ApiGatewayV2::Stage,
    # AWS::AutoScaling::AutoScalingGroup, AWS::CloudWatch::Alarm,
    # AWS::EC2::CustomerGateway, AWS::DynamoDB::Table, AWS::EC2::Volume,
    # AWS::ElasticLoadBalancing::LoadBalancer,
    # AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Lambda::Function,
    # AWS::MSK::Cluster, AWS::RDS::DBCluster, AWS::Route53::HealthCheck,
    # AWS::SQS::Queue, AWS::SNS::Topic, AWS::SNS::Subscription,
    # AWS::EC2::VPC, AWS::EC2::VPNConnection, AWS::EC2::VPNGateway,
    # AWS::Route53RecoveryReadiness::DNSTargetResource
    member resource_set_type : ::String, "resourceSetType", required: true

    # **Required.**
    # A list of resource objects.
    member resources : ::Array(AWS::Route53RecoveryReadiness::Resource), "resources", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The result of a successful Rule request, with status for an individual
  # rule.
  class RuleResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the resource was last checked for readiness, in ISO-8601
    # format, UTC.
    member last_checked_timestamp : ::Time, "lastCheckedTimestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Details about the resource's readiness.
    member messages : ::Array(AWS::Route53RecoveryReadiness::Message), "messages", required: true

    # **Required.**
    # The readiness at rule level.
    member readiness : (AWS::Route53RecoveryReadiness::Readiness | ::String), "readiness", converter: AWS::Route53RecoveryReadiness::Converters::Readiness, required: true

    # **Required.**
    # The identifier of the rule.
    member rule_id : ::String, "ruleId", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The target resource that the Route 53 record points to.
  class TargetResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Network Load Balancer Resource.
    member nlb_resource : AWS::Route53RecoveryReadiness::NLBResource, "nLBResource"

    # The Route 53 resource.
    member r53_resource : AWS::Route53RecoveryReadiness::R53ResourceRecord, "r53Resource"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The keys for tags you add to resources.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateCellRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cell.
    member cell_name : ::String, "CellName", ignore_serialize: true, required: true, http: {location: :label, wire: "CellName"}

    # **Required.**
    # A list of cell Amazon Resource Names (ARNs), which completely replaces
    # the previous list.
    member cells : ::Array(::String), "cells", required: true

    define_shape_methods
  end

  class UpdateCellResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the cell.
    member cell_arn : ::String, "cellArn"

    # The name of the cell.
    member cell_name : ::String, "cellName"

    # A list of cell ARNs.
    member cells : ::Array(::String), "cells"

    # The readiness scope for the cell, which can be a cell Amazon Resource
    # Name (ARN) or a recovery group ARN. This is a list but currently can
    # have only one element.
    member parent_readiness_scopes : ::Array(::String), "parentReadinessScopes"

    # Tags on the resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Name of a readiness check to describe.
  class UpdateReadinessCheckRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a readiness check.
    member readiness_check_name : ::String, "ReadinessCheckName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReadinessCheckName"}

    # **Required.**
    # The name of the resource set to be checked.
    member resource_set_name : ::String, "resourceSetName", required: true

    define_shape_methods
  end

  class UpdateReadinessCheckResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with a readiness check.
    member readiness_check_arn : ::String, "readinessCheckArn"

    # Name of a readiness check.
    member readiness_check_name : ::String, "readinessCheckName"

    # Name of the resource set to be checked.
    member resource_set : ::String, "resourceSet"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Name of a recovery group.
  class UpdateRecoveryGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of cell Amazon Resource Names (ARNs). This list completely
    # replaces the previous list.
    member cells : ::Array(::String), "cells", required: true

    # **Required.**
    # The name of a recovery group.
    member recovery_group_name : ::String, "RecoveryGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryGroupName"}

    define_shape_methods
  end

  class UpdateRecoveryGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of a cell's Amazon Resource Names (ARNs).
    member cells : ::Array(::String), "cells"

    # The Amazon Resource Name (ARN) for the recovery group.
    member recovery_group_arn : ::String, "recoveryGroupArn"

    # The name of the recovery group.
    member recovery_group_name : ::String, "recoveryGroupName"

    # The tags associated with the recovery group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Name of a resource set.
  class UpdateResourceSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a resource set.
    member resource_set_name : ::String, "ResourceSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceSetName"}

    # **Required.**
    # The resource type of the resources in the resource set. Enter one of
    # the following values for resource type:
    #
    # AWS::ApiGateway::Stage, AWS::ApiGatewayV2::Stage,
    # AWS::AutoScaling::AutoScalingGroup, AWS::CloudWatch::Alarm,
    # AWS::EC2::CustomerGateway, AWS::DynamoDB::Table, AWS::EC2::Volume,
    # AWS::ElasticLoadBalancing::LoadBalancer,
    # AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Lambda::Function,
    # AWS::MSK::Cluster, AWS::RDS::DBCluster, AWS::Route53::HealthCheck,
    # AWS::SQS::Queue, AWS::SNS::Topic, AWS::SNS::Subscription,
    # AWS::EC2::VPC, AWS::EC2::VPNConnection, AWS::EC2::VPNGateway,
    # AWS::Route53RecoveryReadiness::DNSTargetResource
    member resource_set_type : ::String, "resourceSetType", required: true

    # **Required.**
    # A list of resource objects.
    member resources : ::Array(AWS::Route53RecoveryReadiness::Resource), "resources", required: true

    define_shape_methods
  end

  class UpdateResourceSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the resource set.
    member resource_set_arn : ::String, "resourceSetArn"

    # The name of the resource set.
    member resource_set_name : ::String, "resourceSetName"

    # The resource type of the resources in the resource set. Enter one of
    # the following values for resource type:
    #
    # AWS::ApiGateway::Stage, AWS::ApiGatewayV2::Stage,
    # AWS::AutoScaling::AutoScalingGroup, AWS::CloudWatch::Alarm,
    # AWS::EC2::CustomerGateway, AWS::DynamoDB::Table, AWS::EC2::Volume,
    # AWS::ElasticLoadBalancing::LoadBalancer,
    # AWS::ElasticLoadBalancingV2::LoadBalancer, AWS::Lambda::Function,
    # AWS::MSK::Cluster, AWS::RDS::DBCluster, AWS::Route53::HealthCheck,
    # AWS::SQS::Queue, AWS::SNS::Topic, AWS::SNS::Subscription,
    # AWS::EC2::VPC, AWS::EC2::VPNConnection, AWS::EC2::VPNGateway,
    # AWS::Route53RecoveryReadiness::DNSTargetResource
    member resource_set_type : ::String, "resourceSetType"

    # A list of resource objects.
    member resources : ::Array(AWS::Route53RecoveryReadiness::Resource), "resources"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
