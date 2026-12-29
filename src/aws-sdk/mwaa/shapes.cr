require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MWAA
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access to the Apache Airflow Web UI or CLI has been denied due to
  # insufficient permissions. To learn more, see [Accessing an Amazon MWAA
  # environment](https://docs.aws.amazon.com/mwaa/latest/userguide/access-policies.html).
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class CreateCliTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class CreateCliTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Airflow CLI login token.
    member cli_token : ::String, "CliToken"

    # The Airflow web server hostname for the environment.
    member web_server_hostname : ::String, "WebServerHostname"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cli_token="
      io << "[REDACTED]"
      io << ", web_server_hostname="
      @web_server_hostname.inspect(io)
      io << ">"
    end
  end

  # This section contains the Amazon Managed Workflows for Apache Airflow
  # (Amazon MWAA) API reference documentation to create an environment. For
  # more information, refer to [Get started with Amazon Managed Workflows
  # for Apache
  # Airflow](https://docs.aws.amazon.com/mwaa/latest/userguide/get-started.html).
  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution role for your
    # environment. An execution role is an Amazon Web Services Identity and
    # Access Management (IAM) role that grants MWAA permission to access
    # Amazon Web Services services and resources used by your environment.
    # For example, `arn:aws:iam::123456789:role/my-execution-role`. For more
    # information, refer to [Amazon MWAA Execution
    # role](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-create-role.html).
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where your DAG
    # code and supporting files are stored. For example,
    # `arn:aws:s3:::my-airflow-bucket-unique-name`. For more information,
    # refer to [Create an Amazon S3 bucket for Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-s3-bucket.html).
    member source_bucket_arn : ::String, "SourceBucketArn", required: true

    # **Required.**
    # The relative path to the DAGs folder on your Amazon S3 bucket. For
    # example, `dags`. For more information, refer to [Adding or updating
    # DAGs](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-folder.html).
    member dag_s3_path : ::String, "DagS3Path", required: true

    # **Required.**
    # The VPC networking components used to secure and enable network
    # traffic between the Amazon Web Services resources for your
    # environment. For more information, refer to [About networking on
    # Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/networking-about.html).
    member network_configuration : AWS::MWAA::NetworkConfiguration, "NetworkConfiguration", required: true

    # The relative path to the `plugins.zip` file on your Amazon S3 bucket.
    # For example, `plugins.zip`. If specified, then the `plugins.zip`
    # version is required. For more information, refer to [Installing custom
    # plugins](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import-plugins.html).
    member plugins_s3_path : ::String, "PluginsS3Path"

    # The version of the plugins.zip file on your Amazon S3 bucket. You must
    # specify a version each time a plugins.zip file is updated. For more
    # information, refer to [How S3 Versioning
    # works](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html).
    member plugins_s3_object_version : ::String, "PluginsS3ObjectVersion"

    # The relative path to the `requirements.txt` file on your Amazon S3
    # bucket. For example, `requirements.txt`. If specified, then a version
    # is required. For more information, refer to [Installing Python
    # dependencies](https://docs.aws.amazon.com/mwaa/latest/userguide/working-dags-dependencies.html).
    member requirements_s3_path : ::String, "RequirementsS3Path"

    # The version of the `requirements.txt` file on your Amazon S3 bucket.
    # You must specify a version each time a requirements.txt file is
    # updated. For more information, refer to [How S3 Versioning
    # works](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html).
    member requirements_s3_object_version : ::String, "RequirementsS3ObjectVersion"

    # The relative path to the startup shell script in your Amazon S3
    # bucket. For example, `s3://mwaa-environment/startup.sh`.
    #
    # Amazon MWAA runs the script as your environment starts, and before
    # running the Apache Airflow process. You can use this script to install
    # dependencies, modify Apache Airflow configuration options, and set
    # environment variables. For more information, refer to [Using a startup
    # script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html).
    member startup_script_s3_path : ::String, "StartupScriptS3Path"

    # The version of the startup shell script in your Amazon S3 bucket. You
    # must specify the [version
    # ID](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html)
    # that Amazon S3 assigns to the file every time you update the script.
    #
    # Version IDs are Unicode, UTF-8 encoded, URL-ready, opaque strings that
    # are no more than 1,024 bytes long. The following is an example:
    #
    # `3sL4kqtJlcpXroDTDmJ+rmSpXd3dIbrHY+MTRCxf3vjVBH40Nr8X8gdRQBpUMLUo`
    #
    # For more information, refer to [Using a startup
    # script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html).
    member startup_script_s3_object_version : ::String, "StartupScriptS3ObjectVersion"

    # A list of key-value pairs containing the Apache Airflow configuration
    # options you want to attach to your environment. For more information,
    # refer to [Apache Airflow configuration
    # options](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-env-variables.html).
    member airflow_configuration_options : ::Hash(::String, ::String), "AirflowConfigurationOptions"

    # The environment class type. Valid values: `mw1.micro`, `mw1.small`,
    # `mw1.medium`, `mw1.large`, `mw1.xlarge`, and `mw1.2xlarge`. For more
    # information, refer to [Amazon MWAA environment
    # class](https://docs.aws.amazon.com/mwaa/latest/userguide/environment-class.html).
    member environment_class : ::String, "EnvironmentClass"

    # The maximum number of workers that you want to run in your
    # environment. MWAA scales the number of Apache Airflow workers up to
    # the number you specify in the `MaxWorkers` field. For example, `20`.
    # When there are no more tasks running, and no more in the queue, MWAA
    # disposes of the extra workers leaving the one worker that is included
    # with your environment, or the number you specify in `MinWorkers`.
    member max_workers : ::Int32, "MaxWorkers"

    # The Amazon Web Services Key Management Service (KMS) key to encrypt
    # the data in your environment. You can use an Amazon Web Services owned
    # CMK, or a Customer managed CMK (advanced). For more information, refer
    # to [Create an Amazon MWAA
    # environment](https://docs.aws.amazon.com/mwaa/latest/userguide/create-environment.html).
    member kms_key : ::String, "KmsKey"

    # The Apache Airflow version for your environment. If no value is
    # specified, it defaults to the latest version. For more information,
    # refer to [Apache Airflow versions on Amazon Managed Workflows for
    # Apache Airflow (Amazon
    # MWAA)](https://docs.aws.amazon.com/mwaa/latest/userguide/airflow-versions.html).
    #
    # Valid values: `2.7.2`, `2.8.1`, `2.9.2`, `2.10.1`, `2.10.3`, `2.11.0`,
    # and `3.0.6`.
    member airflow_version : ::String, "AirflowVersion"

    # Defines the Apache Airflow logs to send to CloudWatch Logs.
    member logging_configuration : AWS::MWAA::LoggingConfigurationInput, "LoggingConfiguration"

    # The day and time of the week in Coordinated Universal Time (UTC)
    # 24-hour standard time to start weekly maintenance updates of your
    # environment in the following format: `DAY:HH:MM`. For example:
    # `TUE:03:30`. You can specify a start time in 30 minute increments
    # only.
    member weekly_maintenance_window_start : ::String, "WeeklyMaintenanceWindowStart"

    # The key-value tag pairs you want to associate to your environment. For
    # example, `"Environment": "Staging"`. For more information, refer to
    # [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    member tags : ::Hash(::String, ::String), "Tags"

    # Defines the access mode for the Apache Airflow *web server*. For more
    # information, refer to [Apache Airflow access
    # modes](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-networking.html).
    #
    # If set to `PUBLIC_AND_PRIVATE`, creates both a public network load
    # balancer (NLB) for browser access and a private VPC endpoint (VPCE)
    # for worker-to-webserver communication. This mode is only available for
    # Apache Airflow version 3.2 and later.
    member webserver_access_mode : (AWS::MWAA::WebserverAccessMode | ::String), "WebserverAccessMode", converter: AWS::MWAA::Converters::WebserverAccessMode

    # The minimum number of workers that you want to run in your
    # environment. MWAA scales the number of Apache Airflow workers up to
    # the number you specify in the `MaxWorkers` field. When there are no
    # more tasks running, and no more in the queue, MWAA disposes of the
    # extra workers leaving the worker count you specify in the `MinWorkers`
    # field. For example, `2`.
    member min_workers : ::Int32, "MinWorkers"

    # The number of Apache Airflow schedulers to run in your environment.
    # Valid values:
    #
    # - v2 - For environments larger than mw1.micro, accepts values from `2`
    #   to `5`. Defaults to `2` for all environment sizes except mw1.micro,
    #   which defaults to `1`.
    # - v1 - Accepts `1`.
    member schedulers : ::Int32, "Schedulers"

    # Defines whether the VPC endpoints configured for the environment are
    # created, and managed, by the customer or by Amazon MWAA. If set to
    # `SERVICE`, Amazon MWAA will create and manage the required VPC
    # endpoints in your VPC. If set to `CUSTOMER`, you must create, and
    # manage, the VPC endpoints for your VPC. If you choose to create an
    # environment in a shared VPC, you must set this value to `CUSTOMER`. In
    # a shared VPC deployment, the environment will remain in `PENDING`
    # status until you create the VPC endpoints. If you do not take action
    # to create the endpoints within 72 hours, the status will change to
    # `CREATE_FAILED`. You can delete the failed environment and create a
    # new one.
    member endpoint_management : (AWS::MWAA::EndpointManagement | ::String), "EndpointManagement", converter: AWS::MWAA::Converters::EndpointManagement

    # The minimum number of web servers that you want to run in your
    # environment. Amazon MWAA scales the number of Apache Airflow web
    # servers up to the number you specify for `MaxWebservers` when you
    # interact with your Apache Airflow environment using Apache Airflow
    # REST API, or the Apache Airflow CLI. As the transaction-per-second
    # rate, and the network load, decrease, Amazon MWAA disposes of the
    # additional web servers, and scales down to the number set in
    # `MinxWebserers`.
    #
    # Valid values: For environments larger than mw1.micro, accepts values
    # from `2` to `5`. Defaults to `2` for all environment sizes except
    # mw1.micro, which defaults to `1`.
    member min_webservers : ::Int32, "MinWebservers"

    # The maximum number of web servers that you want to run in your
    # environment. Amazon MWAA scales the number of Apache Airflow web
    # servers up to the number you specify for `MaxWebservers` when you
    # interact with your Apache Airflow environment using Apache Airflow
    # REST API, or the Apache Airflow CLI. For example, in scenarios where
    # your workload requires network calls to the Apache Airflow REST API
    # with a high transaction-per-second (TPS) rate, Amazon MWAA will
    # increase the number of web servers up to the number set in
    # `MaxWebserers`. As TPS rates decrease Amazon MWAA disposes of the
    # additional web servers, and scales down to the number set in
    # `MinxWebserers`.
    #
    # Valid values: For environments larger than mw1.micro, accepts values
    # from `2` to `5`. Defaults to `2` for all environment sizes except
    # mw1.micro, which defaults to `1`.
    member max_webservers : ::Int32, "MaxWebservers"

    # The Amazon Web Services IAM Identity Center configuration used to
    # authenticate users to the Apache Airflow web UI for your environment.
    member identity_center_configuration : AWS::MWAA::IdentityCenterConfiguration, "IdentityCenterConfiguration"

    # A map of teams to configure for Apache Airflow multi-team support on
    # your Amazon MWAA environment. Each entry maps a team name to a object
    # that defines the Amazon S3 location of that team's DAG code. The team
    # name must match the display name of an Amazon Web Services IAM
    # Identity Center group that you associate with your environment, so you
    # must configure IAM Identity Center for the environment before you add
    # teams. You can configure between `1` and `20` teams. For more
    # information, refer to [Apache Airflow multi-team
    # environments](https://docs.aws.amazon.com/mwaa/latest/userguide/multi-team-environments.html).
    member teams : ::Hash(::String, AWS::MWAA::TeamConfig), "Teams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", source_bucket_arn="
      @source_bucket_arn.inspect(io)
      io << ", dag_s3_path="
      @dag_s3_path.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", plugins_s3_path="
      @plugins_s3_path.inspect(io)
      io << ", plugins_s3_object_version="
      @plugins_s3_object_version.inspect(io)
      io << ", requirements_s3_path="
      @requirements_s3_path.inspect(io)
      io << ", requirements_s3_object_version="
      @requirements_s3_object_version.inspect(io)
      io << ", startup_script_s3_path="
      @startup_script_s3_path.inspect(io)
      io << ", startup_script_s3_object_version="
      @startup_script_s3_object_version.inspect(io)
      io << ", airflow_configuration_options="
      io << "[REDACTED]"
      io << ", environment_class="
      @environment_class.inspect(io)
      io << ", max_workers="
      @max_workers.inspect(io)
      io << ", kms_key="
      @kms_key.inspect(io)
      io << ", airflow_version="
      @airflow_version.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", weekly_maintenance_window_start="
      @weekly_maintenance_window_start.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", webserver_access_mode="
      @webserver_access_mode.inspect(io)
      io << ", min_workers="
      @min_workers.inspect(io)
      io << ", schedulers="
      @schedulers.inspect(io)
      io << ", endpoint_management="
      @endpoint_management.inspect(io)
      io << ", min_webservers="
      @min_webservers.inspect(io)
      io << ", max_webservers="
      @max_webservers.inspect(io)
      io << ", identity_center_configuration="
      @identity_center_configuration.inspect(io)
      io << ", teams="
      @teams.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) returned in the response for the
    # environment.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class CreateWebLoginTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class CreateWebLoginTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Airflow web server login token.
    member web_token : ::String, "WebToken"

    # The Airflow web server hostname for the environment.
    member web_server_hostname : ::String, "WebServerHostname"

    # The name of the IAM identity creating the web login token. This might
    # be an IAM user, or an assumed or federated identity. For example,
    # `assumed-role/Admin/your-name`.
    member iam_identity : ::String, "IamIdentity"

    # The user name of the Apache Airflow identity creating the web login
    # token.
    member airflow_identity : ::String, "AirflowIdentity"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " web_token="
      io << "[REDACTED]"
      io << ", web_server_hostname="
      @web_server_hostname.inspect(io)
      io << ", iam_identity="
      @iam_identity.inspect(io)
      io << ", airflow_identity="
      @airflow_identity.inspect(io)
      io << ">"
    end
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Deprecated.** This type is for internal use and not meant for public
  # use. Data set for this type will be ignored.
  #
  # **Internal only**. Represents the dimensions of a metric. To learn more
  # about the metrics published to Amazon CloudWatch, see [Amazon MWAA
  # performance metrics in Amazon
  # CloudWatch](https://docs.aws.amazon.com/mwaa/latest/userguide/cw-metrics.html).
  class Dimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # **Internal only**. The name of the dimension.
    member name : ::String, "Name", required: true

    # **Required.**
    # **Internal only**. The value of the dimension.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::EndpointManagement, EndpointManagement,
    {Customer, "CUSTOMER", ""},
    {Service, "SERVICE", ""},
  )

  # Describes an Amazon Managed Workflows for Apache Airflow (MWAA)
  # environment.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name"

    # The status of the Amazon MWAA environment.
    #
    # Valid values:
    #
    # - `CREATING` - The request to create the environment is in progress.
    # - `CREATING_SNAPSHOT` - The request to update environment details, or
    #   upgrade the environment version, is in progress and Amazon MWAA is
    #   creating a storage volume snapshot of the Amazon RDS database
    #   cluster associated with the environment. A database snapshot is a
    #   backup created at a specific point in time. Amazon MWAA uses
    #   snapshots to recover environment metadata if the process to update
    #   or upgrade an environment fails.
    # - `CREATE_FAILED` - The request to create the environment failed and
    #   the environment was not created.
    # - `AVAILABLE` - The request was successful and the environment is
    #   ready to use.
    # - `PENDING` - The request was successful, but the process to create
    #   the environment is paused until you create the required VPC
    #   endpoints in your VPC. After you create the VPC endpoints, the
    #   process resumes.
    # - `UPDATING` - The request to update the environment is in progress.
    # - `ROLLING_BACK` - The request to update environment details or
    #   upgrade the environment version failed and Amazon MWAA is restoring
    #   the environment using the latest storage volume snapshot.
    # - `DELETING` - The request to delete the environment is in progress.
    # - `DELETED` - The request to delete the environment is complete, and
    #   the environment has been deleted.
    # - `UNAVAILABLE` - The request failed, but the environment did not
    #   return to its previous state and is not stable.
    # - `UPDATE_FAILED` - The request to update the environment failed and
    #   the environment was restored to its previous state successfully and
    #   is ready to use.
    # - `MAINTENANCE` - The environment is undergoing maintenance. Depending
    #   on the type of work Amazon MWAA is performing, your environment
    #   might be unavailable during this process. Note that as part of the
    #   maintenance work, Amazon MWAA performs with a `GRACEFUL`
    #   [`workerReplacementStrategy`](https://docs.aws.amazon.com/mwaa/latest/API/API_UpdateEnvironment.html#mwaa-UpdateEnvironment-request-WorkerReplacementStrategy).
    #
    # You can review our troubleshooting guide for a list of common errors
    # and their solutions. For more information, refer to [Amazon MWAA
    # troubleshooting](https://docs.aws.amazon.com/mwaa/latest/userguide/troubleshooting.html).
    member status : (AWS::MWAA::EnvironmentStatus | ::String), "Status", converter: AWS::MWAA::Converters::EnvironmentStatus

    # The Amazon Resource Name (ARN) of the Amazon MWAA environment.
    member arn : ::String, "Arn"

    # The day and time the environment was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Apache Airflow *web server* host name for the Amazon MWAA
    # environment. For more information, refer to [Accessing the Apache
    # Airflow
    # UI](https://docs.aws.amazon.com/mwaa/latest/userguide/access-airflow-ui.html).
    member webserver_url : ::String, "WebserverUrl"

    # The Amazon Resource Name (ARN) of the execution role in IAM that
    # allows MWAA to access Amazon Web Services resources in your
    # environment. For example,
    # `arn:aws:iam::123456789:role/my-execution-role`. For more information,
    # refer to [Amazon MWAA Execution
    # role](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-create-role.html).
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The Amazon Resource Name (ARN) for the service-linked role of the
    # environment. For more information, refer to [Amazon MWAA
    # Service-linked
    # role](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-slr.html).
    member service_role_arn : ::String, "ServiceRoleArn"

    # The KMS encryption key used to encrypt the data in your environment.
    member kms_key : ::String, "KmsKey"

    # The Apache Airflow version on your environment.
    #
    # Valid values: `2.7.2`, `2.8.1`, `2.9.2`, `2.10.1`, `2.10.3`, `2.11.0`,
    # and `3.0.6`.
    member airflow_version : ::String, "AirflowVersion"

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where your DAG
    # code and supporting files are stored. For example,
    # `arn:aws:s3:::my-airflow-bucket-unique-name`. For more information,
    # refer to [Create an Amazon S3 bucket for Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-s3-bucket.html).
    member source_bucket_arn : ::String, "SourceBucketArn"

    # The relative path to the DAGs folder in your Amazon S3 bucket. For
    # example, `s3://mwaa-environment/dags`. For more information, refer to
    # [Adding or updating
    # DAGs](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-folder.html).
    member dag_s3_path : ::String, "DagS3Path"

    # The relative path to the file in your Amazon S3 bucket. For example,
    # `s3://mwaa-environment/plugins.zip`. For more information, refer to
    # [Installing custom
    # plugins](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import-plugins.html).
    member plugins_s3_path : ::String, "PluginsS3Path"

    # The version of the `plugins.zip` file in your Amazon S3 bucket. You
    # must specify the [version
    # ID](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html)
    # that Amazon S3 assigns to the file.
    #
    # Version IDs are Unicode, UTF-8 encoded, URL-ready, opaque strings that
    # are no more than 1,024 bytes long. The following is an example:
    #
    # `3sL4kqtJlcpXroDTDmJ+rmSpXd3dIbrHY+MTRCxf3vjVBH40Nr8X8gdRQBpUMLUo`
    #
    # For more information, refer to [Installing custom
    # plugins](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import-plugins.html).
    member plugins_s3_object_version : ::String, "PluginsS3ObjectVersion"

    # The relative path to the `requirements.txt` file in your Amazon S3
    # bucket. For example, `s3://mwaa-environment/requirements.txt`. For
    # more information, refer to [Installing Python
    # dependencies](https://docs.aws.amazon.com/mwaa/latest/userguide/working-dags-dependencies.html).
    member requirements_s3_path : ::String, "RequirementsS3Path"

    # The version of the `requirements.txt` file on your Amazon S3 bucket.
    # You must specify the [version
    # ID](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html)
    # that Amazon S3 assigns to the file.
    #
    # Version IDs are Unicode, UTF-8 encoded, URL-ready, opaque strings that
    # are no more than 1,024 bytes long. The following is an example:
    #
    # `3sL4kqtJlcpXroDTDmJ+rmSpXd3dIbrHY+MTRCxf3vjVBH40Nr8X8gdRQBpUMLUo`
    #
    # For more information, refer to [Installing Python
    # dependencies](https://docs.aws.amazon.com/mwaa/latest/userguide/working-dags-dependencies.html).
    member requirements_s3_object_version : ::String, "RequirementsS3ObjectVersion"

    # The relative path to the startup shell script in your Amazon S3
    # bucket. For example, `s3://mwaa-environment/startup.sh`.
    #
    # Amazon MWAA runs the script as your environment starts, and before
    # running the Apache Airflow process. You can use this script to install
    # dependencies, modify Apache Airflow configuration options, and set
    # environment variables. For more information, refer to [Using a startup
    # script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html).
    member startup_script_s3_path : ::String, "StartupScriptS3Path"

    # The version of the startup shell script in your Amazon S3 bucket. You
    # must specify the [version
    # ID](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html)
    # that Amazon S3 assigns to the file.
    #
    # Version IDs are Unicode, UTF-8 encoded, URL-ready, opaque strings that
    # are no more than 1,024 bytes long. The following is an example:
    #
    # `3sL4kqtJlcpXroDTDmJ+rmSpXd3dIbrHY+MTRCxf3vjVBH40Nr8X8gdRQBpUMLUo`
    #
    # For more information, refer to [Using a startup
    # script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html).
    member startup_script_s3_object_version : ::String, "StartupScriptS3ObjectVersion"

    # A list of key-value pairs containing the Apache Airflow configuration
    # options attached to your environment. For more information, refer to
    # [Apache Airflow configuration
    # options](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-env-variables.html).
    member airflow_configuration_options : ::Hash(::String, ::String), "AirflowConfigurationOptions"

    # The environment class type. Valid values: `mw1.micro`, `mw1.small`,
    # `mw1.medium`, `mw1.large`, `mw1.xlarge`, and `mw1.2xlarge`. For more
    # information, refer to [Amazon MWAA environment
    # class](https://docs.aws.amazon.com/mwaa/latest/userguide/environment-class.html).
    member environment_class : ::String, "EnvironmentClass"

    # The maximum number of workers that run in your environment. For
    # example, `20`.
    member max_workers : ::Int32, "MaxWorkers"

    # Describes the VPC networking components used to secure and enable
    # network traffic between the Amazon Web Services resources for your
    # environment. For more information, refer to [About networking on
    # Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/networking-about.html).
    member network_configuration : AWS::MWAA::NetworkConfiguration, "NetworkConfiguration"

    # The Apache Airflow logs published to CloudWatch Logs.
    member logging_configuration : AWS::MWAA::LoggingConfiguration, "LoggingConfiguration"

    # The status of the last update on the environment.
    member last_update : AWS::MWAA::LastUpdate, "LastUpdate"

    # The day and time of the week in Coordinated Universal Time (UTC)
    # 24-hour standard time that weekly maintenance updates are scheduled.
    # For example: `TUE:03:30`.
    member weekly_maintenance_window_start : ::String, "WeeklyMaintenanceWindowStart"

    # The key-value tag pairs associated to your environment. For example,
    # `"Environment": "Staging"`. For more information, refer to [Tagging
    # Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    member tags : ::Hash(::String, ::String), "Tags"

    # The Apache Airflow *web server* access mode. For more information,
    # refer to [Apache Airflow access
    # modes](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-networking.html).
    #
    # If set to `PUBLIC_AND_PRIVATE`, creates both a public network load
    # balancer (NLB) for browser access and a private VPC endpoint (VPCE)
    # for worker-to-webserver communication. This mode is only available for
    # Apache Airflow version 3.2 and later.
    member webserver_access_mode : (AWS::MWAA::WebserverAccessMode | ::String), "WebserverAccessMode", converter: AWS::MWAA::Converters::WebserverAccessMode

    # The minimum number of workers that run in your environment. For
    # example, `2`.
    member min_workers : ::Int32, "MinWorkers"

    # The number of Apache Airflow schedulers that run in your Amazon MWAA
    # environment.
    member schedulers : ::Int32, "Schedulers"

    # The VPC endpoint for the environment's web server.
    member webserver_vpc_endpoint_service : ::String, "WebserverVpcEndpointService"

    # The VPC endpoint for the environment's Amazon RDS database.
    member database_vpc_endpoint_service : ::String, "DatabaseVpcEndpointService"

    # The queue ARN for the environment's [Celery
    # Executor](https://airflow.apache.org/docs/apache-airflow/stable/core-concepts/executor/celery.html).
    # Amazon MWAA uses a Celery Executor to distribute tasks across multiple
    # workers. When you create an environment in a shared VPC, you must
    # provide access to the Celery Executor queue from your VPC.
    member celery_executor_queue : ::String, "CeleryExecutorQueue"

    # Defines whether the VPC endpoints configured for the environment are
    # created, and managed, by the customer or by Amazon MWAA. If set to
    # `SERVICE`, Amazon MWAA will create and manage the required VPC
    # endpoints in your VPC. If set to `CUSTOMER`, you must create, and
    # manage, the VPC endpoints in your VPC.
    member endpoint_management : (AWS::MWAA::EndpointManagement | ::String), "EndpointManagement", converter: AWS::MWAA::Converters::EndpointManagement

    # The minimum number of web servers that you want to run in your
    # environment. Amazon MWAA scales the number of Apache Airflow web
    # servers up to the number you specify for `MaxWebservers` when you
    # interact with your Apache Airflow environment using Apache Airflow
    # REST API, or the Apache Airflow CLI. As the transaction-per-second
    # rate, and the network load, decrease, Amazon MWAA disposes of the
    # additional web servers, and scales down to the number set in
    # `MinxWebserers`.
    #
    # Valid values: For environments larger than mw1.micro, accepts values
    # from `2` to `5`. Defaults to `2` for all environment sizes except
    # mw1.micro, which defaults to `1`.
    member min_webservers : ::Int32, "MinWebservers"

    # The maximum number of web servers that you want to run in your
    # environment. Amazon MWAA scales the number of Apache Airflow web
    # servers up to the number you specify for `MaxWebservers` when you
    # interact with your Apache Airflow environment using Apache Airflow
    # REST API, or the Apache Airflow CLI. For example, in scenarios where
    # your workload requires network calls to the Apache Airflow REST API
    # with a high transaction-per-second (TPS) rate, Amazon MWAA will
    # increase the number of web servers up to the number set in
    # `MaxWebserers`. As TPS rates decrease Amazon MWAA disposes of the
    # additional web servers, and scales down to the number set in
    # `MinxWebserers`.
    #
    # Valid values: For environments larger than mw1.micro, accepts values
    # from `2` to `5`. Defaults to `2` for all environment sizes except
    # mw1.micro, which defaults to `1`.
    member max_webservers : ::Int32, "MaxWebservers"

    # The Amazon Web Services IAM Identity Center configuration used to
    # authenticate users to the Apache Airflow web UI for your environment.
    member identity_center_configuration : AWS::MWAA::IdentityCenterConfiguration, "IdentityCenterConfiguration"

    # The teams configured for Apache Airflow multi-team support on your
    # Amazon MWAA environment. Each entry maps a team name to its settings,
    # which define the Amazon S3 location of that team's DAG code. Each team
    # name matches the display name of the Amazon Web Services IAM Identity
    # Center group associated with the team. For more information, refer to
    # [Apache Airflow multi-team
    # environments](https://docs.aws.amazon.com/mwaa/latest/userguide/multi-team-environments.html).
    member teams : ::Hash(::String, AWS::MWAA::TeamConfig), "Teams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", webserver_url="
      @webserver_url.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", kms_key="
      @kms_key.inspect(io)
      io << ", airflow_version="
      @airflow_version.inspect(io)
      io << ", source_bucket_arn="
      @source_bucket_arn.inspect(io)
      io << ", dag_s3_path="
      @dag_s3_path.inspect(io)
      io << ", plugins_s3_path="
      @plugins_s3_path.inspect(io)
      io << ", plugins_s3_object_version="
      @plugins_s3_object_version.inspect(io)
      io << ", requirements_s3_path="
      @requirements_s3_path.inspect(io)
      io << ", requirements_s3_object_version="
      @requirements_s3_object_version.inspect(io)
      io << ", startup_script_s3_path="
      @startup_script_s3_path.inspect(io)
      io << ", startup_script_s3_object_version="
      @startup_script_s3_object_version.inspect(io)
      io << ", airflow_configuration_options="
      io << "[REDACTED]"
      io << ", environment_class="
      @environment_class.inspect(io)
      io << ", max_workers="
      @max_workers.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", last_update="
      @last_update.inspect(io)
      io << ", weekly_maintenance_window_start="
      @weekly_maintenance_window_start.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", webserver_access_mode="
      @webserver_access_mode.inspect(io)
      io << ", min_workers="
      @min_workers.inspect(io)
      io << ", schedulers="
      @schedulers.inspect(io)
      io << ", webserver_vpc_endpoint_service="
      @webserver_vpc_endpoint_service.inspect(io)
      io << ", database_vpc_endpoint_service="
      @database_vpc_endpoint_service.inspect(io)
      io << ", celery_executor_queue="
      @celery_executor_queue.inspect(io)
      io << ", endpoint_management="
      @endpoint_management.inspect(io)
      io << ", min_webservers="
      @min_webservers.inspect(io)
      io << ", max_webservers="
      @max_webservers.inspect(io)
      io << ", identity_center_configuration="
      @identity_center_configuration.inspect(io)
      io << ", teams="
      @teams.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::EnvironmentStatus, EnvironmentStatus,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Unavailable, "UNAVAILABLE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {RollingBack, "ROLLING_BACK", ""},
    {CreatingSnapshot, "CREATING_SNAPSHOT", ""},
    {Pending, "PENDING", ""},
    {Maintenance, "MAINTENANCE", ""},
  )

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing all available details about the environment.
    member environment : AWS::MWAA::Environment, "Environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the Amazon Web Services IAM Identity Center configuration used
  # to authenticate users to the Apache Airflow web UI for your Amazon MWAA
  # environment.
  class IdentityCenterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services access portal URL of the IAM Identity Center
    # instance associated with your environment. For example,
    # `https://my-portal.awsapps.com/start`.
    member start_url : ::String, "StartUrl"

    # The identifier of the identity store associated with the IAM Identity
    # Center instance for your environment. For example, `d-1234567890`.
    member identity_store_id : ::String, "IdentityStoreId"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # InternalServerException: An internal error has occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class InvokeRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The Apache Airflow REST API endpoint path to be called. For example,
    # `/dags/123456/clearTaskInstances`. For more information, see [Apache
    # Airflow
    # API](https://airflow.apache.org/docs/apache-airflow/stable/stable-rest-api-ref.html)
    member path : ::String, "Path", required: true

    # **Required.**
    # The HTTP method used for making Airflow REST API calls. For example,
    # `POST`.
    member method : (AWS::MWAA::RestApiMethod | ::String), "Method", converter: AWS::MWAA::Converters::RestApiMethod, required: true

    # Query parameters to be included in the Apache Airflow REST API call,
    # provided as a JSON object.
    member query_parameters : ::AWS::Document, "QueryParameters"

    # The request body for the Apache Airflow REST API call, provided as a
    # JSON object.
    member body : ::AWS::Document, "Body"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", path="
      @path.inspect(io)
      io << ", method="
      @method.inspect(io)
      io << ", query_parameters="
      @query_parameters.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeRestApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status code returned by the Apache Airflow REST API call.
    member rest_api_status_code : ::Int32, "RestApiStatusCode"

    # The response data from the Apache Airflow REST API call, provided as a
    # JSON object.
    member rest_api_response : ::AWS::Document, "RestApiResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rest_api_status_code="
      @rest_api_status_code.inspect(io)
      io << ", rest_api_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the status of the last update on the environment, and any
  # errors that were encountered.
  class LastUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the last update on the environment.
    member status : (AWS::MWAA::UpdateStatus | ::String), "Status", converter: AWS::MWAA::Converters::UpdateStatus

    # The day and time of the last update on the environment.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error that was encountered during the last update of the
    # environment.
    member error : AWS::MWAA::UpdateError, "Error"

    # The source of the last update to the environment. Includes internal
    # processes by Amazon MWAA, such as an environment maintenance update.
    member source : ::String, "Source"

    # The worker replacement strategy used in the last update of the
    # environment.
    member worker_replacement_strategy : (AWS::MWAA::WorkerReplacementStrategy | ::String), "WorkerReplacementStrategy", converter: AWS::MWAA::Converters::WorkerReplacementStrategy

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Retrieves the next page of the results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to retrieve per page. For example, `5`
    # environments per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of Amazon MWAA environments.
    member environments : ::Array(::String), "Environments", required: true

    # Retrieves the next page of the results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon MWAA environment. For
    # example,
    # `arn:aws:airflow:us-east-1:123456789012:environment/MyMWAAEnvironment`.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value tag pairs associated to your environment. For more
    # information, refer to [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Describes the Apache Airflow log types that are published to CloudWatch
  # Logs.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Airflow DAG processing logs published to CloudWatch Logs and the
    # log level.
    member dag_processing_logs : AWS::MWAA::ModuleLoggingConfiguration, "DagProcessingLogs"

    # The Airflow scheduler logs published to CloudWatch Logs and the log
    # level.
    member scheduler_logs : AWS::MWAA::ModuleLoggingConfiguration, "SchedulerLogs"

    # The Airflow web server logs published to CloudWatch Logs and the log
    # level.
    member webserver_logs : AWS::MWAA::ModuleLoggingConfiguration, "WebserverLogs"

    # The Airflow worker logs published to CloudWatch Logs and the log
    # level.
    member worker_logs : AWS::MWAA::ModuleLoggingConfiguration, "WorkerLogs"

    # The Airflow task logs published to CloudWatch Logs and the log level.
    member task_logs : AWS::MWAA::ModuleLoggingConfiguration, "TaskLogs"

    define_shape_methods
  end

  # Defines the Apache Airflow log types to send to CloudWatch Logs.
  class LoggingConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Publishes Airflow DAG processing logs to CloudWatch Logs.
    member dag_processing_logs : AWS::MWAA::ModuleLoggingConfigurationInput, "DagProcessingLogs"

    # Publishes Airflow scheduler logs to CloudWatch Logs.
    member scheduler_logs : AWS::MWAA::ModuleLoggingConfigurationInput, "SchedulerLogs"

    # Publishes Airflow web server logs to CloudWatch Logs.
    member webserver_logs : AWS::MWAA::ModuleLoggingConfigurationInput, "WebserverLogs"

    # Publishes Airflow worker logs to CloudWatch Logs.
    member worker_logs : AWS::MWAA::ModuleLoggingConfigurationInput, "WorkerLogs"

    # Publishes Airflow task logs to CloudWatch Logs.
    member task_logs : AWS::MWAA::ModuleLoggingConfigurationInput, "TaskLogs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::LoggingLevel, LoggingLevel,
    {Critical, "CRITICAL", ""},
    {Error, "ERROR", ""},
    {Warning, "WARNING", ""},
    {Info, "INFO", ""},
    {Debug, "DEBUG", ""},
  )

  # **Deprecated.** This type is for internal use and not meant for public
  # use. Data set for this type will be ignored.
  #
  # **Internal only**. Collects Apache Airflow metrics. To learn more about
  # the metrics published to Amazon CloudWatch, see [Amazon MWAA performance
  # metrics in Amazon
  # CloudWatch](https://docs.aws.amazon.com/mwaa/latest/userguide/cw-metrics.html).
  class MetricDatum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # **Internal only**. The name of the metric.
    member metric_name : ::String, "MetricName", required: true

    # **Required.**
    # **Internal only**. The time the metric data was received, expressed as
    # an ISO 8601 datetime string.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Internal only**. The dimensions associated with the metric.
    member dimensions : ::Array(AWS::MWAA::Dimension), "Dimensions"

    # **Internal only**. The value for the metric.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    # **Internal only**. The unit used to store the metric.
    member unit : (AWS::MWAA::Unit | ::String), "Unit", converter: AWS::MWAA::Converters::Unit

    # **Internal only**. The statistical values for the metric.
    member statistic_values : AWS::MWAA::StatisticSet, "StatisticValues"

    define_shape_methods
  end

  # Describes the Apache Airflow log details for the log type (e.g.
  # `DagProcessingLogs`).
  class ModuleLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the Apache Airflow log type (e.g.
    # `DagProcessingLogs`) is enabled.
    member enabled : ::Bool, "Enabled"

    # The Apache Airflow log level for the log type (e.g.
    # `DagProcessingLogs`).
    member log_level : (AWS::MWAA::LoggingLevel | ::String), "LogLevel", converter: AWS::MWAA::Converters::LoggingLevel

    # The Amazon Resource Name (ARN) for the CloudWatch Logs group where the
    # Apache Airflow log type (e.g. `DagProcessingLogs`) is published. For
    # example,
    # `arn:aws:logs:us-east-1:123456789012:log-group:airflow-MyMWAAEnvironment-MwaaEnvironment-DAGProcessing:*`.
    member cloud_watch_log_group_arn : ::String, "CloudWatchLogGroupArn"

    define_shape_methods
  end

  # Enables the Apache Airflow log type (e.g. `DagProcessingLogs`) and
  # defines the log level to send to CloudWatch Logs (e.g. `INFO`).
  class ModuleLoggingConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether to enable the Apache Airflow log type (e.g.
    # `DagProcessingLogs`).
    member enabled : ::Bool, "Enabled", required: true

    # **Required.**
    # Defines the Apache Airflow log level (e.g. `INFO`) to send to
    # CloudWatch Logs.
    member log_level : (AWS::MWAA::LoggingLevel | ::String), "LogLevel", converter: AWS::MWAA::Converters::LoggingLevel, required: true

    define_shape_methods
  end

  # Describes the VPC networking components used to secure and enable
  # network traffic between the Amazon Web Services resources for your
  # environment. For more information, refer to [About networking on Amazon
  # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/networking-about.html).
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of subnet IDs. For more information, refer to [About networking
    # on Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/networking-about.html).
    member subnet_ids : ::Array(::String), "SubnetIds"

    # A list of security group IDs. For more information, refer to [Security
    # in your VPC on Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/vpc-security.html).
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  # **Deprecated.** This type is for internal use and not meant for public
  # use. Data set for this type will be ignored.
  class PublishMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # **Internal only**. The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # **Internal only**. Publishes metrics to Amazon CloudWatch. To learn
    # more about the metrics published to Amazon CloudWatch, see [Amazon
    # MWAA performance metrics in Amazon
    # CloudWatch](https://docs.aws.amazon.com/mwaa/latest/userguide/cw-metrics.html).
    member metric_data : ::Array(AWS::MWAA::MetricDatum), "MetricData", required: true

    define_shape_methods
  end

  # **Deprecated.** This type is for internal use and not meant for public
  # use. Data set for this type will be ignored.
  class PublishMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # ResourceNotFoundException: The resource is not available.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct RestApiClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status code returned by the Apache Airflow REST API call.
    member rest_api_status_code : ::Int32, "RestApiStatusCode"

    # The error response data from the Apache Airflow REST API call,
    # provided as a JSON object.
    member rest_api_response : ::AWS::Document, "RestApiResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rest_api_status_code="
      @rest_api_status_code.inspect(io)
      io << ", rest_api_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An exception indicating that a client-side error occurred during the
  # Apache Airflow REST API call.
  class RestApiClientException < ServiceError
    json_error RestApiClientExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::RestApiMethod, RestApiMethod,
    {Get, "GET", ""},
    {Put, "PUT", ""},
    {Post, "POST", ""},
    {Patch, "PATCH", ""},
    {Delete, "DELETE", ""},
  )

  struct RestApiServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status code returned by the Apache Airflow REST API call.
    member rest_api_status_code : ::Int32, "RestApiStatusCode"

    # The error response data from the Apache Airflow REST API call,
    # provided as a JSON object.
    member rest_api_response : ::AWS::Document, "RestApiResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rest_api_status_code="
      @rest_api_status_code.inspect(io)
      io << ", rest_api_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An exception indicating that a server-side error occurred during the
  # Apache Airflow REST API call.
  class RestApiServerException < ServiceError
    json_error RestApiServerExceptionPayload
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # ServiceUnavailableException: The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # **Deprecated.** This type is for internal use and not meant for public
  # use. Data set for this type will be ignored.
  #
  # **Internal only**. Represents a set of statistics that describe a
  # specific metric. To learn more about the metrics published to Amazon
  # CloudWatch, see [Amazon MWAA performance metrics in Amazon
  # CloudWatch](https://docs.aws.amazon.com/mwaa/latest/userguide/cw-metrics.html).
  class StatisticSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Internal only**. The number of samples used for the statistic set.
    member sample_count : ::Int32, "SampleCount"

    # **Internal only**. The sum of values for the sample set.
    member sum : ::Float64, "Sum", converter: AWS::JSON::Float64Converter

    # **Internal only**. The minimum value of the sample set.
    member minimum : ::Float64, "Minimum", converter: AWS::JSON::Float64Converter

    # **Internal only**. The maximum value of the sample set.
    member maximum : ::Float64, "Maximum", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon MWAA environment. For
    # example,
    # `arn:aws:airflow:us-east-1:123456789012:environment/MyMWAAEnvironment`.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key-value tag pairs you want to associate to your environment. For
    # example, `"Environment": "Staging"`. For more information, refer to
    # [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes the configuration for a single team in Apache Airflow
  # multi-team support on your Amazon MWAA environment. A team configuration
  # defines the Amazon S3 location of the DAG code for the team. The team
  # name that maps to this configuration must match the display name of an
  # Amazon Web Services IAM Identity Center group associated with your
  # environment. For more information, refer to [Apache Airflow multi-team
  # environments](https://docs.aws.amazon.com/mwaa/latest/userguide/multi-team-environments.html).
  class TeamConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where the
    # team's DAG code and supporting files are stored. For example,
    # `arn:aws:s3:::my-airflow-bucket-unique-name`. For more information,
    # refer to [Create an Amazon S3 bucket for Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-s3-bucket.html).
    member source_bucket_arn : ::String, "SourceBucketArn", required: true

    # **Required.**
    # The relative path to the DAGs folder for the team in the team's Amazon
    # S3 bucket. For example, `dags/team-a`. For more information, refer to
    # [Adding or updating
    # DAGs](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-folder.html).
    #
    # DAG folders can't overlap. A team folder can't be inside the global
    # folder or another team's folder, and the global folder can't be inside
    # a team folder. Amazon Managed Workflows for Apache Airflow (Amazon
    # MWAA) compares folder paths as Amazon S3 prefixes, so the trailing
    # slash matters:
    #
    # - `s3://amzn-s3-demo-bucket/dags/` and
    #   `s3://amzn-s3-demo-bucket/dags/team-a/` overlap, because the first
    #   path is a prefix of the second.
    # - `s3://amzn-s3-demo-bucket/dags/` and
    #   `s3://amzn-s3-demo-bucket/dags-team-a/` don't overlap.
    # - `s3://amzn-s3-demo-bucket/teams/team-a/` and
    #   `s3://amzn-s3-demo-bucket/teams/team-b/` don't overlap.
    member dag_s3_path : ::String, "DagS3Path", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::Unit, Unit,
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {Count, "Count", ""},
    {BytesPerSecond, "Bytes/Second", ""},
    {KilobytesPerSecond, "Kilobytes/Second", ""},
    {MegabytesPerSecond, "Megabytes/Second", ""},
    {GigabytesPerSecond, "Gigabytes/Second", ""},
    {TerabytesPerSecond, "Terabytes/Second", ""},
    {BitsPerSecond, "Bits/Second", ""},
    {KilobitsPerSecond, "Kilobits/Second", ""},
    {MegabitsPerSecond, "Megabits/Second", ""},
    {GigabitsPerSecond, "Gigabits/Second", ""},
    {TerabitsPerSecond, "Terabits/Second", ""},
    {CountPerSecond, "Count/Second", ""},
    {None, "None", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon MWAA environment. For
    # example,
    # `arn:aws:airflow:us-east-1:123456789012:environment/MyMWAAEnvironment`.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key-value tag pair you want to remove. For example,
    # `"Environment": "Staging"`.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your Amazon MWAA environment. For example,
    # `MyMWAAEnvironment`.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The Amazon Resource Name (ARN) of the execution role in IAM that
    # allows MWAA to access Amazon Web Services resources in your
    # environment. For example,
    # `arn:aws:iam::123456789:role/my-execution-role`. For more information,
    # refer to [Amazon MWAA Execution
    # role](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-create-role.html).
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # A list of key-value pairs containing the Apache Airflow configuration
    # options you want to attach to your environment. For more information,
    # refer to [Apache Airflow configuration
    # options](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-env-variables.html).
    member airflow_configuration_options : ::Hash(::String, ::String), "AirflowConfigurationOptions"

    # The Apache Airflow version for your environment. To upgrade your
    # environment, specify a newer version of Apache Airflow supported by
    # Amazon MWAA. To downgrade your environment, specify an older version
    # of Apache Airflow supported by Amazon MWAA.
    #
    # Before you upgrade or downgrade an environment, make sure your
    # requirements, DAGs, plugins, and other resources used in your
    # workflows are compatible with the new Apache Airflow version. For more
    # information about updating your resources, see [Upgrading and
    # downgrading an Amazon MWAA
    # environment](https://docs.aws.amazon.com/mwaa/latest/userguide/upgrading-environment.html).
    #
    # Valid values: `2.7.2`, `2.8.1`, `2.9.2`, `2.10.1`, `2.10.3`, `2.11.0`,
    # and `3.0.6`.
    member airflow_version : ::String, "AirflowVersion"

    # The relative path to the DAGs folder on your Amazon S3 bucket. For
    # example, `dags`. For more information, refer to [Adding or updating
    # DAGs](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-folder.html).
    member dag_s3_path : ::String, "DagS3Path"

    # The environment class type. Valid values: `mw1.micro`, `mw1.small`,
    # `mw1.medium`, `mw1.large`, `mw1.xlarge`, and `mw1.2xlarge`. For more
    # information, refer to [Amazon MWAA environment
    # class](https://docs.aws.amazon.com/mwaa/latest/userguide/environment-class.html).
    member environment_class : ::String, "EnvironmentClass"

    # The Apache Airflow log types to send to CloudWatch Logs.
    member logging_configuration : AWS::MWAA::LoggingConfigurationInput, "LoggingConfiguration"

    # The maximum number of workers that you want to run in your
    # environment. MWAA scales the number of Apache Airflow workers up to
    # the number you specify in the `MaxWorkers` field. For example, `20`.
    # When there are no more tasks running, and no more in the queue, MWAA
    # disposes of the extra workers leaving the one worker that is included
    # with your environment, or the number you specify in `MinWorkers`.
    member max_workers : ::Int32, "MaxWorkers"

    # The minimum number of workers that you want to run in your
    # environment. MWAA scales the number of Apache Airflow workers up to
    # the number you specify in the `MaxWorkers` field. When there are no
    # more tasks running, and no more in the queue, MWAA disposes of the
    # extra workers leaving the worker count you specify in the `MinWorkers`
    # field. For example, `2`.
    member min_workers : ::Int32, "MinWorkers"

    # The maximum number of web servers that you want to run in your
    # environment. Amazon MWAA scales the number of Apache Airflow web
    # servers up to the number you specify for `MaxWebservers` when you
    # interact with your Apache Airflow environment using Apache Airflow
    # REST API, or the Apache Airflow CLI. For example, in scenarios where
    # your workload requires network calls to the Apache Airflow REST API
    # with a high transaction-per-second (TPS) rate, Amazon MWAA will
    # increase the number of web servers up to the number set in
    # `MaxWebserers`. As TPS rates decrease Amazon MWAA disposes of the
    # additional web servers, and scales down to the number set in
    # `MinxWebserers`.
    #
    # Valid values: For environments larger than mw1.micro, accepts values
    # from `2` to `5`. Defaults to `2` for all environment sizes except
    # mw1.micro, which defaults to `1`.
    member max_webservers : ::Int32, "MaxWebservers"

    # The minimum number of web servers that you want to run in your
    # environment. Amazon MWAA scales the number of Apache Airflow web
    # servers up to the number you specify for `MaxWebservers` when you
    # interact with your Apache Airflow environment using Apache Airflow
    # REST API, or the Apache Airflow CLI. As the transaction-per-second
    # rate, and the network load, decrease, Amazon MWAA disposes of the
    # additional web servers, and scales down to the number set in
    # `MinxWebserers`.
    #
    # Valid values: For environments larger than mw1.micro, accepts values
    # from `2` to `5`. Defaults to `2` for all environment sizes except
    # mw1.micro, which defaults to `1`.
    member min_webservers : ::Int32, "MinWebservers"

    # The worker replacement strategy to use when updating the environment.
    #
    # You can select one of the following strategies:
    #
    # - **Forced -** Stops and replaces Apache Airflow workers without
    #   waiting for tasks to complete before an update.
    # - **Graceful -** Allows Apache Airflow workers to complete running
    #   tasks for up to 12 hours during an update before they're stopped and
    #   replaced.
    member worker_replacement_strategy : (AWS::MWAA::WorkerReplacementStrategy | ::String), "WorkerReplacementStrategy", converter: AWS::MWAA::Converters::WorkerReplacementStrategy

    # The VPC networking components used to secure and enable network
    # traffic between the Amazon Web Services resources for your
    # environment. For more information, refer to [About networking on
    # Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/networking-about.html).
    member network_configuration : AWS::MWAA::UpdateNetworkConfigurationInput, "NetworkConfiguration"

    # The relative path to the `plugins.zip` file on your Amazon S3 bucket.
    # For example, `plugins.zip`. If specified, then the plugins.zip version
    # is required. For more information, refer to [Installing custom
    # plugins](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import-plugins.html).
    member plugins_s3_path : ::String, "PluginsS3Path"

    # The version of the plugins.zip file on your Amazon S3 bucket. You must
    # specify a version each time a `plugins.zip` file is updated. For more
    # information, refer to [How S3 Versioning
    # works](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html).
    member plugins_s3_object_version : ::String, "PluginsS3ObjectVersion"

    # The relative path to the `requirements.txt` file on your Amazon S3
    # bucket. For example, `requirements.txt`. If specified, then a file
    # version is required. For more information, refer to [Installing Python
    # dependencies](https://docs.aws.amazon.com/mwaa/latest/userguide/working-dags-dependencies.html).
    member requirements_s3_path : ::String, "RequirementsS3Path"

    # The version of the requirements.txt file on your Amazon S3 bucket. You
    # must specify a version each time a `requirements.txt` file is updated.
    # For more information, refer to [How S3 Versioning
    # works](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html).
    member requirements_s3_object_version : ::String, "RequirementsS3ObjectVersion"

    # The number of Apache Airflow schedulers to run in your Amazon MWAA
    # environment.
    member schedulers : ::Int32, "Schedulers"

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket where your DAG
    # code and supporting files are stored. For example,
    # `arn:aws:s3:::my-airflow-bucket-unique-name`. For more information,
    # refer to [Create an Amazon S3 bucket for Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-s3-bucket.html).
    member source_bucket_arn : ::String, "SourceBucketArn"

    # The relative path to the startup shell script in your Amazon S3
    # bucket. For example, `s3://mwaa-environment/startup.sh`.
    #
    # Amazon MWAA runs the script as your environment starts, and before
    # running the Apache Airflow process. You can use this script to install
    # dependencies, modify Apache Airflow configuration options, and set
    # environment variables. For more information, refer to [Using a startup
    # script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html).
    member startup_script_s3_path : ::String, "StartupScriptS3Path"

    # The version of the startup shell script in your Amazon S3 bucket. You
    # must specify the [version
    # ID](https://docs.aws.amazon.com/AmazonS3/latest/userguide/versioning-workflows.html)
    # that Amazon S3 assigns to the file every time you update the script.
    #
    # Version IDs are Unicode, UTF-8 encoded, URL-ready, opaque strings that
    # are no more than 1,024 bytes long. The following is an example:
    #
    # `3sL4kqtJlcpXroDTDmJ+rmSpXd3dIbrHY+MTRCxf3vjVBH40Nr8X8gdRQBpUMLUo`
    #
    # For more information, refer to [Using a startup
    # script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html).
    member startup_script_s3_object_version : ::String, "StartupScriptS3ObjectVersion"

    # The Apache Airflow *Web server* access mode. For more information,
    # refer to [Apache Airflow access
    # modes](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-networking.html).
    #
    # If set to `PUBLIC_AND_PRIVATE`, creates both a public network load
    # balancer (NLB) for browser access and a private VPC endpoint (VPCE)
    # for worker-to-webserver communication. This mode is only available for
    # Apache Airflow version 3.2 and later.
    member webserver_access_mode : (AWS::MWAA::WebserverAccessMode | ::String), "WebserverAccessMode", converter: AWS::MWAA::Converters::WebserverAccessMode

    # The day and time of the week in Coordinated Universal Time (UTC)
    # 24-hour standard time to start weekly maintenance updates of your
    # environment in the following format: `DAY:HH:MM`. For example:
    # `TUE:03:30`. You can specify a start time in 30 minute increments
    # only.
    member weekly_maintenance_window_start : ::String, "WeeklyMaintenanceWindowStart"

    # The Amazon Web Services IAM Identity Center configuration used to
    # authenticate users to the Apache Airflow web UI for your environment.
    member identity_center_configuration : AWS::MWAA::IdentityCenterConfiguration, "IdentityCenterConfiguration"

    # Updates the teams configured for Apache Airflow multi-team support on
    # your Amazon MWAA environment. Use `AddOrUpdate` to add new teams or
    # change the configuration of existing teams, and `Remove` to remove
    # teams by name. For more information, refer to [Apache Airflow
    # multi-team
    # environments](https://docs.aws.amazon.com/mwaa/latest/userguide/multi-team-environments.html).
    member teams : AWS::MWAA::UpdateTeamsInput, "Teams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", airflow_configuration_options="
      io << "[REDACTED]"
      io << ", airflow_version="
      @airflow_version.inspect(io)
      io << ", dag_s3_path="
      @dag_s3_path.inspect(io)
      io << ", environment_class="
      @environment_class.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", max_workers="
      @max_workers.inspect(io)
      io << ", min_workers="
      @min_workers.inspect(io)
      io << ", max_webservers="
      @max_webservers.inspect(io)
      io << ", min_webservers="
      @min_webservers.inspect(io)
      io << ", worker_replacement_strategy="
      @worker_replacement_strategy.inspect(io)
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", plugins_s3_path="
      @plugins_s3_path.inspect(io)
      io << ", plugins_s3_object_version="
      @plugins_s3_object_version.inspect(io)
      io << ", requirements_s3_path="
      @requirements_s3_path.inspect(io)
      io << ", requirements_s3_object_version="
      @requirements_s3_object_version.inspect(io)
      io << ", schedulers="
      @schedulers.inspect(io)
      io << ", source_bucket_arn="
      @source_bucket_arn.inspect(io)
      io << ", startup_script_s3_path="
      @startup_script_s3_path.inspect(io)
      io << ", startup_script_s3_object_version="
      @startup_script_s3_object_version.inspect(io)
      io << ", webserver_access_mode="
      @webserver_access_mode.inspect(io)
      io << ", weekly_maintenance_window_start="
      @weekly_maintenance_window_start.inspect(io)
      io << ", identity_center_configuration="
      @identity_center_configuration.inspect(io)
      io << ", teams="
      @teams.inspect(io)
      io << ">"
    end
  end

  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon MWAA environment. For
    # example,
    # `arn:aws:airflow:us-east-1:123456789012:environment/MyMWAAEnvironment`.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Describes the error(s) encountered with the last update of the
  # environment.
  class UpdateError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that corresponds to the error with the last update.
    member error_code : ::String, "ErrorCode"

    # The error message that corresponds to the error code.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Defines the VPC networking components used to secure and enable network
  # traffic between the Amazon Web Services resources for your environment.
  # For more information, refer to [About networking on Amazon
  # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/networking-about.html).
  class UpdateNetworkConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of security group IDs. A security group must be attached to the
    # same VPC as the subnets. For more information, refer to [Security in
    # your VPC on Amazon
    # MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/vpc-security.html).
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::UpdateStatus, UpdateStatus,
    {Success, "SUCCESS", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  # Defines the changes to the teams configured for Apache Airflow
  # multi-team support when you update your Amazon MWAA environment. Use
  # `AddOrUpdate` to add or modify teams, and `Remove` to remove teams by
  # name.
  class UpdateTeamsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of teams to add to your environment, or to update if they
    # already exist. Each entry maps a team name to its settings. Each team
    # name must match the display name of an Amazon Web Services IAM
    # Identity Center group associated with your environment. You can
    # configure between `1` and `20` teams.
    member add_or_update : ::Hash(::String, AWS::MWAA::TeamConfig), "AddOrUpdate"

    # A list of team names to remove from your environment. For example,
    # `team-a`. You can remove between `1` and `20` teams in a single
    # update. Removing a team does not delete the team's DAG code from
    # Amazon S3.
    member remove : ::Array(::String), "Remove"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # ValidationException: The provided input is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MWAA::WebserverAccessMode, WebserverAccessMode,
    {PrivateOnly, "PRIVATE_ONLY", ""},
    {PublicOnly, "PUBLIC_ONLY", ""},
    {PublicAndPrivate, "PUBLIC_AND_PRIVATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MWAA::WorkerReplacementStrategy, WorkerReplacementStrategy,
    {Forced, "FORCED", ""},
    {Graceful, "GRACEFUL", ""},
  )
end
