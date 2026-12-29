require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SagemakerEdge
  # Information about the checksum of a model deployed on a device.
  class Checksum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the checksum.
    member type_ : (AWS::SagemakerEdge::ChecksumType | ::String), "Type", converter: AWS::SagemakerEdge::Converters::ChecksumType

    # The checksum of the model.
    member sum : ::String, "Sum"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SagemakerEdge::ChecksumType, ChecksumType,
    {Sha1, "SHA1", ""},
  )

  class Definition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique model handle.
    member model_handle : ::String, "ModelHandle"

    # The absolute S3 location of the model.
    member s3_url : ::String, "S3Url"

    # The checksum information of the model.
    member checksum : AWS::SagemakerEdge::Checksum, "Checksum"

    # The desired state of the model.
    member state : (AWS::SagemakerEdge::ModelState | ::String), "State", converter: AWS::SagemakerEdge::Converters::ModelState

    define_shape_methods
  end

  class DeploymentModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique handle of the model.
    member model_handle : ::String, "ModelHandle"

    # The name of the model.
    member model_name : ::String, "ModelName"

    # The version of the model.
    member model_version : ::String, "ModelVersion"

    # The desired state of the model.
    member desired_state : (AWS::SagemakerEdge::ModelState | ::String), "DesiredState", converter: AWS::SagemakerEdge::Converters::ModelState

    # Returns the current state of the model.
    member state : (AWS::SagemakerEdge::ModelState | ::String), "State", converter: AWS::SagemakerEdge::Converters::ModelState

    # Returns the deployment status of the model.
    member status : (AWS::SagemakerEdge::DeploymentStatus | ::String), "Status", converter: AWS::SagemakerEdge::Converters::DeploymentStatus

    # Returns the error message for the deployment status result.
    member status_reason : ::String, "StatusReason"

    # Returns the error message if there is a rollback.
    member rollback_failure_reason : ::String, "RollbackFailureReason"

    define_shape_methods
  end

  # Information about the result of a deployment on an edge device that is
  # registered with SageMaker Edge Manager.
  class DeploymentResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name and unique ID of the deployment.
    member deployment_name : ::String, "DeploymentName"

    # Returns the bucket error code.
    member deployment_status : ::String, "DeploymentStatus"

    # Returns the detailed error message.
    member deployment_status_message : ::String, "DeploymentStatusMessage"

    # The timestamp of when the deployment was started on the agent.
    member deployment_start_time : ::Time, "DeploymentStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the deployment was ended, and the agent got the
    # deployment results.
    member deployment_end_time : ::Time, "DeploymentEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Returns a list of models deployed on the agent.
    member deployment_models : ::Array(AWS::SagemakerEdge::DeploymentModel), "DeploymentModels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SagemakerEdge::DeploymentStatus, DeploymentStatus,
    {Success, "SUCCESS", ""},
    {Fail, "FAIL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SagemakerEdge::DeploymentType, DeploymentType,
    {Model, "Model", ""},
  )

  # Information about a deployment on an edge device that is registered with
  # SageMaker Edge Manager.
  class EdgeDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name and unique ID of the deployment.
    member deployment_name : ::String, "DeploymentName"

    # The type of the deployment.
    member type_ : (AWS::SagemakerEdge::DeploymentType | ::String), "Type", converter: AWS::SagemakerEdge::Converters::DeploymentType

    # Determines whether to rollback to previous configuration if deployment
    # fails.
    member failure_handling_policy : (AWS::SagemakerEdge::FailureHandlingPolicy | ::String), "FailureHandlingPolicy", converter: AWS::SagemakerEdge::Converters::FailureHandlingPolicy

    # Returns a list of Definition objects.
    member definitions : ::Array(AWS::SagemakerEdge::Definition), "Definitions"

    define_shape_methods
  end

  # Information required for edge device metrics.
  class EdgeMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The dimension of metrics published.
    member dimension : ::String, "Dimension"

    # Returns the name of the metric.
    member metric_name : ::String, "MetricName"

    # Returns the value of the metric.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    # Timestamp of when the metric was requested.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SagemakerEdge::FailureHandlingPolicy, FailureHandlingPolicy,
    {RollbackOnFailure, "ROLLBACK_ON_FAILURE", ""},
    {DoNothing, "DO_NOTHING", ""},
  )

  class GetDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the device you want to get the configuration of
    # active deployments from.
    member device_name : ::String, "DeviceName", required: true

    # **Required.**
    # The name of the fleet that the device belongs to.
    member device_fleet_name : ::String, "DeviceFleetName", required: true

    define_shape_methods
  end

  class GetDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of the configurations of the active deployments on the
    # device.
    member deployments : ::Array(AWS::SagemakerEdge::EdgeDeployment), "Deployments"

    define_shape_methods
  end

  class GetDeviceRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the device you want to get the registration status
    # from.
    member device_name : ::String, "DeviceName", required: true

    # **Required.**
    # The name of the fleet that the device belongs to.
    member device_fleet_name : ::String, "DeviceFleetName", required: true

    define_shape_methods
  end

  class GetDeviceRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes if the device is currently registered with SageMaker Edge
    # Manager.
    member device_registration : ::String, "DeviceRegistration"

    # The amount of time, in seconds, that the registration status is stored
    # on the device’s cache before it is refreshed.
    member cache_ttl : ::String, "CacheTTL"

    define_shape_methods
  end

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal failure occurred. Try your request again. If the problem
  # persists, contact Amazon Web Services customer support.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a model deployed on an edge device that is registered
  # with SageMaker Edge Manager.
  class Model
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the model.
    member model_name : ::String, "ModelName"

    # The version of the model.
    member model_version : ::String, "ModelVersion"

    # The timestamp of the last data sample taken.
    member latest_sample_time : ::Time, "LatestSampleTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the last inference that was made.
    member latest_inference : ::Time, "LatestInference", converter: AWS::JSON::EpochSecondsConverter

    # Information required for model metrics.
    member model_metrics : ::Array(AWS::SagemakerEdge::EdgeMetric), "ModelMetrics"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SagemakerEdge::ModelState, ModelState,
    {Deploy, "DEPLOY", ""},
    {Undeploy, "UNDEPLOY", ""},
  )

  class SendHeartbeatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For internal use. Returns a list of SageMaker Edge Manager agent
    # operating metrics.
    member agent_metrics : ::Array(AWS::SagemakerEdge::EdgeMetric), "AgentMetrics"

    # Returns a list of models deployed on the the device.
    member models : ::Array(AWS::SagemakerEdge::Model), "Models"

    # **Required.**
    # Returns the version of the agent.
    member agent_version : ::String, "AgentVersion", required: true

    # **Required.**
    # The unique name of the device.
    member device_name : ::String, "DeviceName", required: true

    # **Required.**
    # The name of the fleet that the device belongs to.
    member device_fleet_name : ::String, "DeviceFleetName", required: true

    # Returns the result of a deployment on the device.
    member deployment_result : AWS::SagemakerEdge::DeploymentResult, "DeploymentResult"

    define_shape_methods
  end
end
