require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Lightsail
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("Lightsail_20161128", "lightsail", "1.1", config, sdk_id: "Lightsail")
    end

    # Allocates a static IP address.
    json_operation allocate_static_ip, "AllocateStaticIp", ::AWS::Lightsail::AllocateStaticIpRequest, ::AWS::Lightsail::AllocateStaticIpResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Attaches an SSL/TLS certificate to your Amazon Lightsail content
    # delivery network (CDN) distribution.
    #
    # After the certificate is attached, your distribution accepts HTTPS
    # traffic for all of the domains that are associated with the
    # certificate.
    #
    # Use the `CreateCertificate` action to create a certificate that you
    # can attach to your distribution.
    #
    # **Important:**
    #
    # Only certificates created in the `us-east-1` Amazon Web Services
    # Region can be attached to Lightsail distributions. Lightsail
    # distributions are global resources that can reference an origin in any
    # Amazon Web Services Region, and distribute its content globally.
    # However, all distributions are located in the `us-east-1` Region.
    json_operation attach_certificate_to_distribution, "AttachCertificateToDistribution", ::AWS::Lightsail::AttachCertificateToDistributionRequest, ::AWS::Lightsail::AttachCertificateToDistributionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Attaches a block storage disk to a running or stopped Lightsail
    # instance and exposes it to the instance with the specified disk name.
    #
    # The `attach disk` operation supports tag-based access control via
    # resource tags applied to the resource identified by `disk name`. For
    # more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation attach_disk, "AttachDisk", ::AWS::Lightsail::AttachDiskRequest, ::AWS::Lightsail::AttachDiskResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Attaches one or more Lightsail instances to a load balancer.
    #
    # After some time, the instances are attached to the load balancer and
    # the health check status is available.
    #
    # The `attach instances to load balancer` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # `load balancer name`. For more information, see the [Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation attach_instances_to_load_balancer, "AttachInstancesToLoadBalancer", ::AWS::Lightsail::AttachInstancesToLoadBalancerRequest, ::AWS::Lightsail::AttachInstancesToLoadBalancerResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Attaches a Transport Layer Security (TLS) certificate to your load
    # balancer. TLS is just an updated, more secure version of Secure Socket
    # Layer (SSL).
    #
    # Once you create and validate your certificate, you can attach it to
    # your load balancer. You can also use this API to rotate the
    # certificates on your account. Use the
    # `AttachLoadBalancerTlsCertificate` action with the non-attached
    # certificate, and it will replace the existing one and become the
    # attached certificate.
    #
    # The `AttachLoadBalancerTlsCertificate` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # `load balancer name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation attach_load_balancer_tls_certificate, "AttachLoadBalancerTlsCertificate", ::AWS::Lightsail::AttachLoadBalancerTlsCertificateRequest, ::AWS::Lightsail::AttachLoadBalancerTlsCertificateResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Attaches a static IP address to a specific Amazon Lightsail instance.
    json_operation attach_static_ip, "AttachStaticIp", ::AWS::Lightsail::AttachStaticIpRequest, ::AWS::Lightsail::AttachStaticIpResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Checks whether a Lightsail subdomain is available to create.
    # Optionally, reserves the subdomain for your account for 15 minutes.
    #
    # If you don't reserve the subdomain, another account can create it
    # before you do.
    json_operation check_subdomain_availability, "CheckSubdomainAvailability", ::AWS::Lightsail::CheckSubdomainAvailabilityRequest, ::AWS::Lightsail::CheckSubdomainAvailabilityResponse,
      errors: [AccessDeniedException, InvalidInputException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Closes ports for a specific Amazon Lightsail instance.
    #
    # The `CloseInstancePublicPorts` action supports tag-based access
    # control via resource tags applied to the resource identified by
    # `instanceName`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation close_instance_public_ports, "CloseInstancePublicPorts", ::AWS::Lightsail::CloseInstancePublicPortsRequest, ::AWS::Lightsail::CloseInstancePublicPortsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Copies a manual snapshot of an instance or disk as another manual
    # snapshot, or copies an automatic snapshot of an instance or disk as a
    # manual snapshot. This operation can also be used to copy a manual or
    # automatic snapshot of an instance or a disk from one Amazon Web
    # Services Region to another in Amazon Lightsail.
    #
    # When copying a *manual snapshot*, be sure to define the `source
    # region`, `source snapshot name`, and `target snapshot name`
    # parameters.
    #
    # When copying an *automatic snapshot*, be sure to define the `source
    # region`, `source resource name`, `target snapshot name`, and either
    # the `restore date` or the `use latest restorable auto snapshot`
    # parameters.
    json_operation copy_snapshot, "CopySnapshot", ::AWS::Lightsail::CopySnapshotRequest, ::AWS::Lightsail::CopySnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an Amazon Lightsail bucket.
    #
    # A bucket is a cloud storage resource available in the Lightsail object
    # storage service. Use buckets to store objects such as data and its
    # descriptive metadata. For more information about buckets, see [Buckets
    # in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/buckets-in-amazon-lightsail)
    # in the *Amazon Lightsail Developer Guide*.
    json_operation create_bucket, "CreateBucket", ::AWS::Lightsail::CreateBucketRequest, ::AWS::Lightsail::CreateBucketResponse,
      errors: [AccessDeniedException, InvalidInputException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a new access key for the specified Amazon Lightsail bucket.
    # Access keys consist of an access key ID and corresponding secret
    # access key.
    #
    # Access keys grant full programmatic access to the specified bucket and
    # its objects. You can have a maximum of two access keys per bucket. Use
    # the
    # [GetBucketAccessKeys](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketAccessKeys.html)
    # action to get a list of current access keys for a specific bucket. For
    # more information about access keys, see [Creating access keys for a
    # bucket in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-creating-bucket-access-keys)
    # in the *Amazon Lightsail Developer Guide*.
    #
    # **Important:**
    #
    # The `secretAccessKey` value is returned only in response to the
    # `CreateBucketAccessKey` action. You can get a secret access key only
    # when you first create an access key; you cannot get the secret access
    # key later. If you lose the secret access key, you must create a new
    # access key.
    json_operation create_bucket_access_key, "CreateBucketAccessKey", ::AWS::Lightsail::CreateBucketAccessKeyRequest, ::AWS::Lightsail::CreateBucketAccessKeyResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Creates an SSL/TLS certificate for an Amazon Lightsail content
    # delivery network (CDN) distribution and a container service.
    #
    # After the certificate is valid, use the
    # `AttachCertificateToDistribution` action to use the certificate and
    # its domains with your distribution. Or use the
    # `UpdateContainerService` action to use the certificate and its domains
    # with your container service.
    #
    # **Important:**
    #
    # Only certificates created in the `us-east-1` Amazon Web Services
    # Region can be attached to Lightsail distributions. Lightsail
    # distributions are global resources that can reference an origin in any
    # Amazon Web Services Region, and distribute its content globally.
    # However, all distributions are located in the `us-east-1` Region.
    json_operation create_certificate, "CreateCertificate", ::AWS::Lightsail::CreateCertificateRequest, ::AWS::Lightsail::CreateCertificateResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an AWS CloudFormation stack, which creates a new Amazon EC2
    # instance from an exported Amazon Lightsail snapshot. This operation
    # results in a CloudFormation stack record that can be used to track the
    # AWS CloudFormation stack created. Use the `get cloud formation stack
    # records` operation to get a list of the CloudFormation stacks created.
    #
    # **Important:**
    #
    # Wait until after your new Amazon EC2 instance is created before
    # running the `create cloud formation stack` operation again with the
    # same export snapshot record.
    json_operation create_cloud_formation_stack, "CreateCloudFormationStack", ::AWS::Lightsail::CreateCloudFormationStackRequest, ::AWS::Lightsail::CreateCloudFormationStackResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an email or SMS text message contact method.
    #
    # A contact method is used to send you notifications about your Amazon
    # Lightsail resources. You can add one email address and one mobile
    # phone number contact method in each Amazon Web Services Region.
    # However, SMS text messaging is not supported in some Amazon Web
    # Services Regions, and SMS text messages cannot be sent to some
    # countries/regions. For more information, see [Notifications in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications).
    #
    # The `create contact method` operation supports tag-based access
    # control via request tags. For more information, see the [Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_contact_method, "CreateContactMethod", ::AWS::Lightsail::CreateContactMethodRequest, ::AWS::Lightsail::CreateContactMethodResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an Amazon Lightsail container service.
    #
    # A Lightsail container service is a compute resource to which you can
    # deploy containers. For more information, see [Container services in
    # Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-services)
    # in the *Lightsail Dev Guide*.
    json_operation create_container_service, "CreateContainerService", ::AWS::Lightsail::CreateContainerServiceRequest, ::AWS::Lightsail::CreateContainerServiceResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a deployment for your Amazon Lightsail container service.
    #
    # A deployment specifies the containers that will be launched on the
    # container service and their settings, such as the ports to open, the
    # environment variables to apply, and the launch command to run. It also
    # specifies the container that will serve as the public endpoint of the
    # deployment and its settings, such as the HTTP or HTTPS port to use,
    # and the health check configuration.
    #
    # You can deploy containers to your container service using container
    # images from a public registry such as Amazon ECR Public, or from your
    # local machine. For more information, see [Creating container images
    # for your Amazon Lightsail container
    # services](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-creating-container-images)
    # in the *Amazon Lightsail Developer Guide*.
    #
    # **Important:**
    #
    # Amazon Lightsail container services run on the `x86_64` architecture.
    # The container images you deploy must be built for the `linux/amd64`
    # platform. This matters most if you build on an `arm64` machine, such
    # as a Mac with Apple silicon or a Graviton instance. Add the
    # `--platform linux/amd64` option to your `docker build` command.
    # Containers built for another platform fail to start, and the
    # deployment fails.
    json_operation create_container_service_deployment, "CreateContainerServiceDeployment", ::AWS::Lightsail::CreateContainerServiceDeploymentRequest, ::AWS::Lightsail::CreateContainerServiceDeploymentResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a temporary set of log in credentials that you can use to log
    # in to the Docker process on your local machine. After you're logged
    # in, you can use the native Docker commands to push your local
    # container images to the container image registry of your Amazon
    # Lightsail account so that you can use them with your Lightsail
    # container service. The log in credentials expire 12 hours after they
    # are created, at which point you will need to create a new set of log
    # in credentials.
    #
    # **Note:**
    #
    # You can only push container images to the container service registry
    # of your Lightsail account. You cannot pull container images or perform
    # any other container image management actions on the container service
    # registry.
    #
    # After you push your container images to the container image registry
    # of your Lightsail account, use the `RegisterContainerImage` action to
    # register the pushed images to a specific Lightsail container service.
    #
    # **Note:**
    #
    # This action is not required if you install and use the Lightsail
    # Control (lightsailctl) plugin to push container images to your
    # Lightsail container service. For more information, see [Pushing and
    # managing container images on your Amazon Lightsail container
    # services](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-pushing-container-images)
    # in the *Amazon Lightsail Developer Guide*.
    json_operation create_container_service_registry_login, "CreateContainerServiceRegistryLogin", ::AWS::Lightsail::CreateContainerServiceRegistryLoginRequest, ::AWS::Lightsail::CreateContainerServiceRegistryLoginResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Creates a block storage disk that can be attached to an Amazon
    # Lightsail instance in the same Availability Zone (`us-east-2a`).
    #
    # The `create disk` operation supports tag-based access control via
    # request tags. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_disk, "CreateDisk", ::AWS::Lightsail::CreateDiskRequest, ::AWS::Lightsail::CreateDiskResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a block storage disk from a manual or automatic snapshot of a
    # disk. The resulting disk can be attached to an Amazon Lightsail
    # instance in the same Availability Zone (`us-east-2a`).
    #
    # The `create disk from snapshot` operation supports tag-based access
    # control via request tags and resource tags applied to the resource
    # identified by `disk snapshot name`. For more information, see the
    # [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_disk_from_snapshot, "CreateDiskFromSnapshot", ::AWS::Lightsail::CreateDiskFromSnapshotRequest, ::AWS::Lightsail::CreateDiskFromSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a snapshot of a block storage disk. You can use snapshots for
    # backups, to make copies of disks, and to save data before shutting
    # down a Lightsail instance.
    #
    # You can take a snapshot of an attached disk that is in use; however,
    # snapshots only capture data that has been written to your disk at the
    # time the snapshot command is issued. This may exclude any data that
    # has been cached by any applications or the operating system. If you
    # can pause any file systems on the disk long enough to take a snapshot,
    # your snapshot should be complete. Nevertheless, if you cannot pause
    # all file writes to the disk, you should unmount the disk from within
    # the Lightsail instance, issue the create disk snapshot command, and
    # then remount the disk to ensure a consistent and complete snapshot.
    # You may remount and use your disk while the snapshot status is
    # pending.
    #
    # You can also use this operation to create a snapshot of an instance's
    # system volume. You might want to do this, for example, to recover data
    # from the system volume of a botched instance or to create a backup of
    # the system volume like you would for a block storage disk. To create a
    # snapshot of a system volume, just define the `instance name` parameter
    # when issuing the snapshot command, and a snapshot of the defined
    # instance's system volume will be created. After the snapshot is
    # available, you can create a block storage disk from the snapshot and
    # attach it to a running instance to access the data on the disk.
    #
    # The `create disk snapshot` operation supports tag-based access control
    # via request tags. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_disk_snapshot, "CreateDiskSnapshot", ::AWS::Lightsail::CreateDiskSnapshotRequest, ::AWS::Lightsail::CreateDiskSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an Amazon Lightsail content delivery network (CDN)
    # distribution.
    #
    # A distribution is a globally distributed network of caching servers
    # that improve the performance of your website or web application hosted
    # on a Lightsail instance. For more information, see [Content delivery
    # networks in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-content-delivery-network-distributions).
    json_operation create_distribution, "CreateDistribution", ::AWS::Lightsail::CreateDistributionRequest, ::AWS::Lightsail::CreateDistributionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Creates a domain resource for the specified domain (example.com).
    #
    # The `create domain` operation supports tag-based access control via
    # request tags. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_domain, "CreateDomain", ::AWS::Lightsail::CreateDomainRequest, ::AWS::Lightsail::CreateDomainResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates one of the following domain name system (DNS) records in a
    # domain DNS zone: Address (A), canonical name (CNAME), mail exchanger
    # (MX), name server (NS), start of authority (SOA), service locator
    # (SRV), or text (TXT).
    #
    # The `create domain entry` operation supports tag-based access control
    # via resource tags applied to the resource identified by `domain name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_domain_entry, "CreateDomainEntry", ::AWS::Lightsail::CreateDomainEntryRequest, ::AWS::Lightsail::CreateDomainEntryResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates two URLs that are used to access a virtual computer’s
    # graphical user interface (GUI) session. The primary URL initiates a
    # web-based Amazon DCV session to the virtual computer's application.
    # The secondary URL initiates a web-based Amazon DCV session to the
    # virtual computer's operating session.
    #
    # Use `StartGUISession` to open the session.
    json_operation create_gui_session_access_details, "CreateGUISessionAccessDetails", ::AWS::Lightsail::CreateGUISessionAccessDetailsRequest, ::AWS::Lightsail::CreateGUISessionAccessDetailsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Creates one or more Amazon Lightsail instances.
    #
    # The `create instances` operation supports tag-based access control via
    # request tags. For more information, see the [Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_instances, "CreateInstances", ::AWS::Lightsail::CreateInstancesRequest, ::AWS::Lightsail::CreateInstancesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates one or more new instances from a manual or automatic snapshot
    # of an instance.
    #
    # The `create instances from snapshot` operation supports tag-based
    # access control via request tags and resource tags applied to the
    # resource identified by `instance snapshot name`. For more information,
    # see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_instances_from_snapshot, "CreateInstancesFromSnapshot", ::AWS::Lightsail::CreateInstancesFromSnapshotRequest, ::AWS::Lightsail::CreateInstancesFromSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a snapshot of a specific virtual private server, or
    # *instance*. You can use a snapshot to create a new instance that is
    # based on that snapshot.
    #
    # The `create instance snapshot` operation supports tag-based access
    # control via request tags. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_instance_snapshot, "CreateInstanceSnapshot", ::AWS::Lightsail::CreateInstanceSnapshotRequest, ::AWS::Lightsail::CreateInstanceSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a custom SSH key pair that you can use with an Amazon
    # Lightsail instance.
    #
    # **Note:**
    #
    # Use the
    # [DownloadDefaultKeyPair](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_DownloadDefaultKeyPair.html)
    # action to create a Lightsail default key pair in an Amazon Web
    # Services Region where a default key pair does not currently exist.
    #
    # The `create key pair` operation supports tag-based access control via
    # request tags. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_key_pair, "CreateKeyPair", ::AWS::Lightsail::CreateKeyPairRequest, ::AWS::Lightsail::CreateKeyPairResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Creates a Lightsail load balancer. To learn more about deciding
    # whether to load balance your application, see [Configure your
    # Lightsail instances for load
    # balancing](https://docs.aws.amazon.com/lightsail/latest/userguide/configure-lightsail-instances-for-load-balancing).
    # You can create up to 10 load balancers per AWS Region in your account.
    #
    # When you create a load balancer, you can specify a unique name and
    # port settings. To change additional load balancer settings, use the
    # `UpdateLoadBalancerAttribute` operation.
    #
    # The `create load balancer` operation supports tag-based access control
    # via request tags. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_load_balancer, "CreateLoadBalancer", ::AWS::Lightsail::CreateLoadBalancerRequest, ::AWS::Lightsail::CreateLoadBalancerResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an SSL/TLS certificate for an Amazon Lightsail load balancer.
    #
    # TLS is just an updated, more secure version of Secure Socket Layer
    # (SSL).
    #
    # The `CreateLoadBalancerTlsCertificate` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # `load balancer name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_load_balancer_tls_certificate, "CreateLoadBalancerTlsCertificate", ::AWS::Lightsail::CreateLoadBalancerTlsCertificateRequest, ::AWS::Lightsail::CreateLoadBalancerTlsCertificateResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a new database in Amazon Lightsail.
    #
    # The `create relational database` operation supports tag-based access
    # control via request tags. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_relational_database, "CreateRelationalDatabase", ::AWS::Lightsail::CreateRelationalDatabaseRequest, ::AWS::Lightsail::CreateRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a new database from an existing database snapshot in Amazon
    # Lightsail.
    #
    # You can create a new database from a snapshot in if something goes
    # wrong with your original database, or to change it to a different
    # plan, such as a high availability or standard plan.
    #
    # The `create relational database from snapshot` operation supports
    # tag-based access control via request tags and resource tags applied to
    # the resource identified by relationalDatabaseSnapshotName. For more
    # information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_relational_database_from_snapshot, "CreateRelationalDatabaseFromSnapshot", ::AWS::Lightsail::CreateRelationalDatabaseFromSnapshotRequest, ::AWS::Lightsail::CreateRelationalDatabaseFromSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a snapshot of your database in Amazon Lightsail. You can use
    # snapshots for backups, to make copies of a database, and to save data
    # before deleting a database.
    #
    # The `create relational database snapshot` operation supports tag-based
    # access control via request tags. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation create_relational_database_snapshot, "CreateRelationalDatabaseSnapshot", ::AWS::Lightsail::CreateRelationalDatabaseSnapshotRequest, ::AWS::Lightsail::CreateRelationalDatabaseSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates a Lightsail subdomain, such as `mysite`, with the web address
    # `mysite.amazonlightsail.com`. After the subdomain is created, use the
    # `UpdateSubdomainAssociation` action to associate it with a Lightsail
    # resource.
    #
    # When you create a nested subdomain, such as `blog.mysite`, and you
    # don't already have the top-level subdomain (`mysite`), Lightsail adds
    # the top-level subdomain to your account in the `IMPLICIT` state.
    #
    # You can have up to 30 subdomains in your account. Nested subdomains,
    # subdomains in the `CREATE_FAILED` state, and deleted subdomains that
    # other accounts can't create yet count toward this quota. Subdomains in
    # the `IMPLICIT` state don't count toward this quota.
    json_operation create_subdomain, "CreateSubdomain", ::AWS::Lightsail::CreateSubdomainRequest, ::AWS::Lightsail::CreateSubdomainResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Deletes an alarm.
    #
    # An alarm is used to monitor a single metric for one of your resources.
    # When a metric condition is met, the alarm can notify you by email, SMS
    # text message, and a banner displayed on the Amazon Lightsail console.
    # For more information, see [Alarms in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms).
    json_operation delete_alarm, "DeleteAlarm", ::AWS::Lightsail::DeleteAlarmRequest, ::AWS::Lightsail::DeleteAlarmResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes an automatic snapshot of an instance or disk. For more
    # information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    json_operation delete_auto_snapshot, "DeleteAutoSnapshot", ::AWS::Lightsail::DeleteAutoSnapshotRequest, ::AWS::Lightsail::DeleteAutoSnapshotResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a Amazon Lightsail bucket.
    #
    # **Note:**
    #
    # When you delete your bucket, the bucket name is released and can be
    # reused for a new bucket in your account or another Amazon Web Services
    # account.
    json_operation delete_bucket, "DeleteBucket", ::AWS::Lightsail::DeleteBucketRequest, ::AWS::Lightsail::DeleteBucketResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes an access key for the specified Amazon Lightsail bucket.
    #
    # We recommend that you delete an access key if the secret access key is
    # compromised.
    #
    # For more information about access keys, see [Creating access keys for
    # a bucket in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-creating-bucket-access-keys)
    # in the *Amazon Lightsail Developer Guide*.
    json_operation delete_bucket_access_key, "DeleteBucketAccessKey", ::AWS::Lightsail::DeleteBucketAccessKeyRequest, ::AWS::Lightsail::DeleteBucketAccessKeyResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes an SSL/TLS certificate for your Amazon Lightsail content
    # delivery network (CDN) distribution.
    #
    # Certificates that are currently attached to a distribution cannot be
    # deleted. Use the `DetachCertificateFromDistribution` action to detach
    # a certificate from a distribution.
    json_operation delete_certificate, "DeleteCertificate", ::AWS::Lightsail::DeleteCertificateRequest, ::AWS::Lightsail::DeleteCertificateResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a contact method.
    #
    # A contact method is used to send you notifications about your Amazon
    # Lightsail resources. You can add one email address and one mobile
    # phone number contact method in each Amazon Web Services Region.
    # However, SMS text messaging is not supported in some Amazon Web
    # Services Regions, and SMS text messages cannot be sent to some
    # countries/regions. For more information, see [Notifications in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications).
    json_operation delete_contact_method, "DeleteContactMethod", ::AWS::Lightsail::DeleteContactMethodRequest, ::AWS::Lightsail::DeleteContactMethodResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a container image that is registered to your Amazon Lightsail
    # container service.
    json_operation delete_container_image, "DeleteContainerImage", ::AWS::Lightsail::DeleteContainerImageRequest, ::AWS::Lightsail::DeleteContainerImageResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes your Amazon Lightsail container service.
    json_operation delete_container_service, "DeleteContainerService", ::AWS::Lightsail::DeleteContainerServiceRequest, ::AWS::Lightsail::DeleteContainerServiceResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes the specified block storage disk. The disk must be in the
    # `available` state (not attached to a Lightsail instance).
    #
    # **Note:**
    #
    # The disk may remain in the `deleting` state for several minutes.
    #
    # The `delete disk` operation supports tag-based access control via
    # resource tags applied to the resource identified by `disk name`. For
    # more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_disk, "DeleteDisk", ::AWS::Lightsail::DeleteDiskRequest, ::AWS::Lightsail::DeleteDiskResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes the specified disk snapshot.
    #
    # When you make periodic snapshots of a disk, the snapshots are
    # incremental, and only the blocks on the device that have changed since
    # your last snapshot are saved in the new snapshot. When you delete a
    # snapshot, only the data not needed for any other snapshot is removed.
    # So regardless of which prior snapshots have been deleted, all active
    # snapshots will have access to all the information needed to restore
    # the disk.
    #
    # The `delete disk snapshot` operation supports tag-based access control
    # via resource tags applied to the resource identified by `disk snapshot
    # name`. For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_disk_snapshot, "DeleteDiskSnapshot", ::AWS::Lightsail::DeleteDiskSnapshotRequest, ::AWS::Lightsail::DeleteDiskSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes your Amazon Lightsail content delivery network (CDN)
    # distribution.
    json_operation delete_distribution, "DeleteDistribution", ::AWS::Lightsail::DeleteDistributionRequest, ::AWS::Lightsail::DeleteDistributionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Deletes the specified domain recordset and all of its domain records.
    #
    # The `delete domain` operation supports tag-based access control via
    # resource tags applied to the resource identified by `domain name`. For
    # more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_domain, "DeleteDomain", ::AWS::Lightsail::DeleteDomainRequest, ::AWS::Lightsail::DeleteDomainResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a specific domain entry.
    #
    # The `delete domain entry` operation supports tag-based access control
    # via resource tags applied to the resource identified by `domain name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_domain_entry, "DeleteDomainEntry", ::AWS::Lightsail::DeleteDomainEntryRequest, ::AWS::Lightsail::DeleteDomainEntryResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes an Amazon Lightsail instance.
    #
    # The `delete instance` operation supports tag-based access control via
    # resource tags applied to the resource identified by `instance name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_instance, "DeleteInstance", ::AWS::Lightsail::DeleteInstanceRequest, ::AWS::Lightsail::DeleteInstanceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a specific snapshot of a virtual private server (or
    # *instance*).
    #
    # The `delete instance snapshot` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # `instance snapshot name`. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_instance_snapshot, "DeleteInstanceSnapshot", ::AWS::Lightsail::DeleteInstanceSnapshotRequest, ::AWS::Lightsail::DeleteInstanceSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes the specified key pair by removing the public key from Amazon
    # Lightsail.
    #
    # You can delete key pairs that were created using the
    # [ImportKeyPair](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_ImportKeyPair.html)
    # and
    # [CreateKeyPair](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateKeyPair.html)
    # actions, as well as the Lightsail default key pair. A new default key
    # pair will not be created unless you launch an instance without
    # specifying a custom key pair, or you call the
    # [DownloadDefaultKeyPair](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_DownloadDefaultKeyPair.html)
    # API.
    #
    # The `delete key pair` operation supports tag-based access control via
    # resource tags applied to the resource identified by `key pair name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_key_pair, "DeleteKeyPair", ::AWS::Lightsail::DeleteKeyPairRequest, ::AWS::Lightsail::DeleteKeyPairResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes the known host key or certificate used by the Amazon Lightsail
    # browser-based SSH or RDP clients to authenticate an instance. This
    # operation enables the Lightsail browser-based SSH or RDP clients to
    # connect to the instance after a host key mismatch.
    #
    # **Important:**
    #
    # Perform this operation only if you were expecting the host key or
    # certificate mismatch or if you are familiar with the new host key or
    # certificate on the instance. For more information, see
    # [Troubleshooting connection issues when using the Amazon Lightsail
    # browser-based SSH or RDP
    # client](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-troubleshooting-browser-based-ssh-rdp-client-connection).
    json_operation delete_known_host_keys, "DeleteKnownHostKeys", ::AWS::Lightsail::DeleteKnownHostKeysRequest, ::AWS::Lightsail::DeleteKnownHostKeysResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a Lightsail load balancer and all its associated SSL/TLS
    # certificates. Once the load balancer is deleted, you will need to
    # create a new load balancer, create a new certificate, and verify
    # domain ownership again.
    #
    # The `delete load balancer` operation supports tag-based access control
    # via resource tags applied to the resource identified by `load balancer
    # name`. For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_load_balancer, "DeleteLoadBalancer", ::AWS::Lightsail::DeleteLoadBalancerRequest, ::AWS::Lightsail::DeleteLoadBalancerResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes an SSL/TLS certificate associated with a Lightsail load
    # balancer.
    #
    # The `DeleteLoadBalancerTlsCertificate` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # `load balancer name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_load_balancer_tls_certificate, "DeleteLoadBalancerTlsCertificate", ::AWS::Lightsail::DeleteLoadBalancerTlsCertificateRequest, ::AWS::Lightsail::DeleteLoadBalancerTlsCertificateResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a database in Amazon Lightsail.
    #
    # The `delete relational database` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # relationalDatabaseName. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_relational_database, "DeleteRelationalDatabase", ::AWS::Lightsail::DeleteRelationalDatabaseRequest, ::AWS::Lightsail::DeleteRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a database snapshot in Amazon Lightsail.
    #
    # The `delete relational database snapshot` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # relationalDatabaseName. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation delete_relational_database_snapshot, "DeleteRelationalDatabaseSnapshot", ::AWS::Lightsail::DeleteRelationalDatabaseSnapshotRequest, ::AWS::Lightsail::DeleteRelationalDatabaseSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a Lightsail subdomain.
    #
    # The subdomain must be in the `UNATTACHED` or `CREATE_FAILED` state. To
    # delete a subdomain that's associated with a resource, first
    # disassociate it by using the `UpdateSubdomainAssociation` action.
    #
    # When you delete a top-level subdomain that has nested subdomains, the
    # nested subdomains continue to work, and the top-level subdomain
    # changes to the `IMPLICIT` state.
    #
    # **Note:**
    #
    # After you delete a subdomain that was associated with a resource, the
    # subdomain isn't available to other accounts for at least 30 days.
    json_operation delete_subdomain, "DeleteSubdomain", ::AWS::Lightsail::DeleteSubdomainRequest, ::AWS::Lightsail::DeleteSubdomainResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Detaches an SSL/TLS certificate from your Amazon Lightsail content
    # delivery network (CDN) distribution.
    #
    # After the certificate is detached, your distribution stops accepting
    # traffic for all of the domains that are associated with the
    # certificate.
    json_operation detach_certificate_from_distribution, "DetachCertificateFromDistribution", ::AWS::Lightsail::DetachCertificateFromDistributionRequest, ::AWS::Lightsail::DetachCertificateFromDistributionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Detaches a stopped block storage disk from a Lightsail instance. Make
    # sure to unmount any file systems on the device within your operating
    # system before stopping the instance and detaching the disk.
    #
    # The `detach disk` operation supports tag-based access control via
    # resource tags applied to the resource identified by `disk name`. For
    # more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation detach_disk, "DetachDisk", ::AWS::Lightsail::DetachDiskRequest, ::AWS::Lightsail::DetachDiskResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Detaches the specified instances from a Lightsail load balancer.
    #
    # This operation waits until the instances are no longer needed before
    # they are detached from the load balancer.
    #
    # The `detach instances from load balancer` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # `load balancer name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation detach_instances_from_load_balancer, "DetachInstancesFromLoadBalancer", ::AWS::Lightsail::DetachInstancesFromLoadBalancerRequest, ::AWS::Lightsail::DetachInstancesFromLoadBalancerResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Detaches a static IP from the Amazon Lightsail instance to which it is
    # attached.
    json_operation detach_static_ip, "DetachStaticIp", ::AWS::Lightsail::DetachStaticIpRequest, ::AWS::Lightsail::DetachStaticIpResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Disables an add-on for an Amazon Lightsail resource. For more
    # information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    json_operation disable_add_on, "DisableAddOn", ::AWS::Lightsail::DisableAddOnRequest, ::AWS::Lightsail::DisableAddOnResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Downloads the regional Amazon Lightsail default key pair.
    #
    # This action also creates a Lightsail default key pair if a default key
    # pair does not currently exist in the Amazon Web Services Region.
    json_operation download_default_key_pair, "DownloadDefaultKeyPair", ::AWS::Lightsail::DownloadDefaultKeyPairRequest, ::AWS::Lightsail::DownloadDefaultKeyPairResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Enables or modifies an add-on for an Amazon Lightsail resource. For
    # more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    json_operation enable_add_on, "EnableAddOn", ::AWS::Lightsail::EnableAddOnRequest, ::AWS::Lightsail::EnableAddOnResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Exports an Amazon Lightsail instance or block storage disk snapshot to
    # Amazon Elastic Compute Cloud (Amazon EC2). This operation results in
    # an export snapshot record that can be used with the `create cloud
    # formation stack` operation to create new Amazon EC2 instances.
    #
    # Exported instance snapshots appear in Amazon EC2 as Amazon Machine
    # Images (AMIs), and the instance system disk appears as an Amazon
    # Elastic Block Store (Amazon EBS) volume. Exported disk snapshots
    # appear in Amazon EC2 as Amazon EBS volumes. Snapshots are exported to
    # the same Amazon Web Services Region in Amazon EC2 as the source
    # Lightsail snapshot.
    #
    # The `export snapshot` operation supports tag-based access control via
    # resource tags applied to the resource identified by `source snapshot
    # name`. For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    #
    # **Note:**
    #
    # Use the `get instance snapshots` or `get disk snapshots` operations to
    # get a list of snapshots that you can export to Amazon EC2.
    json_operation export_snapshot, "ExportSnapshot", ::AWS::Lightsail::ExportSnapshotRequest, ::AWS::Lightsail::ExportSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the names of all active (not deleted) resources.
    json_operation get_active_names, "GetActiveNames", ::AWS::Lightsail::GetActiveNamesRequest, ::AWS::Lightsail::GetActiveNamesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about the configured alarms. Specify an alarm name
    # in your request to return information about a specific alarm, or
    # specify a monitored resource name to return information about all
    # alarms for a specific resource.
    #
    # An alarm is used to monitor a single metric for one of your resources.
    # When a metric condition is met, the alarm can notify you by email, SMS
    # text message, and a banner displayed on the Amazon Lightsail console.
    # For more information, see [Alarms in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms).
    json_operation get_alarms, "GetAlarms", ::AWS::Lightsail::GetAlarmsRequest, ::AWS::Lightsail::GetAlarmsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the available automatic snapshots for an instance or disk. For
    # more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    json_operation get_auto_snapshots, "GetAutoSnapshots", ::AWS::Lightsail::GetAutoSnapshotsRequest, ::AWS::Lightsail::GetAutoSnapshotsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the list of available instance images, or *blueprints*. You
    # can use a blueprint to create a new instance already running a
    # specific operating system, as well as a preinstalled app or
    # development stack. The software each instance is running depends on
    # the blueprint image you choose.
    #
    # **Note:**
    #
    # Use active blueprints when creating new instances. Inactive blueprints
    # are listed to support customers with existing instances and are not
    # necessarily available to create new instances. Blueprints are marked
    # inactive when they become outdated due to operating system updates or
    # new application releases.
    json_operation get_blueprints, "GetBlueprints", ::AWS::Lightsail::GetBlueprintsRequest, ::AWS::Lightsail::GetBlueprintsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the existing access key IDs for the specified Amazon Lightsail
    # bucket.
    #
    # **Important:**
    #
    # This action does not return the secret access key value of an access
    # key. You can get a secret access key only when you create it from the
    # response of the
    # [CreateBucketAccessKey](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html)
    # action. If you lose the secret access key, you must create a new
    # access key.
    json_operation get_bucket_access_keys, "GetBucketAccessKeys", ::AWS::Lightsail::GetBucketAccessKeysRequest, ::AWS::Lightsail::GetBucketAccessKeysResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Returns the bundles that you can apply to a Amazon Lightsail bucket.
    #
    # The bucket bundle specifies the monthly cost, storage quota, and data
    # transfer quota for a bucket.
    #
    # Use the
    # [UpdateBucketBundle](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html)
    # action to update the bundle for a bucket.
    json_operation get_bucket_bundles, "GetBucketBundles", ::AWS::Lightsail::GetBucketBundlesRequest, ::AWS::Lightsail::GetBucketBundlesResponse,
      errors: [AccessDeniedException, InvalidInputException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the data points of a specific metric for an Amazon Lightsail
    # bucket.
    #
    # Metrics report the utilization of a bucket. View and collect metric
    # data regularly to monitor the number of objects stored in a bucket
    # (including object versions) and the storage space used by those
    # objects.
    json_operation get_bucket_metric_data, "GetBucketMetricData", ::AWS::Lightsail::GetBucketMetricDataRequest, ::AWS::Lightsail::GetBucketMetricDataResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about one or more Amazon Lightsail buckets. The
    # information returned includes the synchronization status of the Amazon
    # Simple Storage Service (Amazon S3) account-level block public access
    # feature for your Lightsail buckets.
    #
    # For more information about buckets, see [Buckets in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/buckets-in-amazon-lightsail)
    # in the *Amazon Lightsail Developer Guide*.
    json_operation get_buckets, "GetBuckets", ::AWS::Lightsail::GetBucketsRequest, ::AWS::Lightsail::GetBucketsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the bundles that you can apply to an Amazon Lightsail instance
    # when you create it.
    #
    # A bundle describes the specifications of an instance, such as the
    # monthly cost, amount of memory, the number of vCPUs, amount of storage
    # space, and monthly network data transfer quota.
    #
    # **Note:**
    #
    # Bundles are referred to as *instance plans* in the Lightsail console.
    json_operation get_bundles, "GetBundles", ::AWS::Lightsail::GetBundlesRequest, ::AWS::Lightsail::GetBundlesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about one or more Amazon Lightsail SSL/TLS
    # certificates.
    #
    # **Note:**
    #
    # To get a summary of a certificate, omit `includeCertificateDetails`
    # from your request. The response will include only the certificate
    # Amazon Resource Name (ARN), certificate name, domain name, and tags.
    json_operation get_certificates, "GetCertificates", ::AWS::Lightsail::GetCertificatesRequest, ::AWS::Lightsail::GetCertificatesResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the CloudFormation stack record created as a result of the
    # `create cloud formation stack` operation.
    #
    # An AWS CloudFormation stack is used to create a new Amazon EC2
    # instance from an exported Lightsail snapshot.
    json_operation get_cloud_formation_stack_records, "GetCloudFormationStackRecords", ::AWS::Lightsail::GetCloudFormationStackRecordsRequest, ::AWS::Lightsail::GetCloudFormationStackRecordsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about the configured contact methods. Specify a
    # protocol in your request to return information about a specific
    # contact method.
    #
    # A contact method is used to send you notifications about your Amazon
    # Lightsail resources. You can add one email address and one mobile
    # phone number contact method in each Amazon Web Services Region.
    # However, SMS text messaging is not supported in some Amazon Web
    # Services Regions, and SMS text messages cannot be sent to some
    # countries/regions. For more information, see [Notifications in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications).
    json_operation get_contact_methods, "GetContactMethods", ::AWS::Lightsail::GetContactMethodsRequest, ::AWS::Lightsail::GetContactMethodsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about Amazon Lightsail containers, such as the
    # current version of the Lightsail Control (lightsailctl) plugin.
    json_operation get_container_api_metadata, "GetContainerAPIMetadata", ::AWS::Lightsail::GetContainerAPIMetadataRequest, ::AWS::Lightsail::GetContainerAPIMetadataResponse,
      errors: [AccessDeniedException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the container images that are registered to your Amazon
    # Lightsail container service.
    #
    # **Note:**
    #
    # If you created a deployment on your Lightsail container service that
    # uses container images from a public registry like Docker Hub, those
    # images are not returned as part of this action. Those images are not
    # registered to your Lightsail container service.
    json_operation get_container_images, "GetContainerImages", ::AWS::Lightsail::GetContainerImagesRequest, ::AWS::Lightsail::GetContainerImagesResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the log events of a container of your Amazon Lightsail
    # container service.
    #
    # If your container service has more than one node (i.e., a scale
    # greater than 1), then the log events that are returned for the
    # specified container are merged from all nodes on your container
    # service.
    #
    # **Note:**
    #
    # Container logs are retained for a certain amount of time. For more
    # information, see [Amazon Lightsail endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/lightsail.html)
    # in the *Amazon Web Services General Reference*.
    json_operation get_container_log, "GetContainerLog", ::AWS::Lightsail::GetContainerLogRequest, ::AWS::Lightsail::GetContainerLogResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the deployments for your Amazon Lightsail container service
    #
    # A deployment specifies the settings, such as the ports and launch
    # command, of containers that are deployed to your container service.
    #
    # The deployments are ordered by version in ascending order. The newest
    # version is listed at the top of the response.
    #
    # **Note:**
    #
    # A set number of deployments are kept before the oldest one is replaced
    # with the newest one. For more information, see [Amazon Lightsail
    # endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/lightsail.html)
    # in the *Amazon Web Services General Reference*.
    json_operation get_container_service_deployments, "GetContainerServiceDeployments", ::AWS::Lightsail::GetContainerServiceDeploymentsRequest, ::AWS::Lightsail::GetContainerServiceDeploymentsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the data points of a specific metric of your Amazon Lightsail
    # container service.
    #
    # Metrics report the utilization of your resources. Monitor and collect
    # metric data regularly to maintain the reliability, availability, and
    # performance of your resources.
    json_operation get_container_service_metric_data, "GetContainerServiceMetricData", ::AWS::Lightsail::GetContainerServiceMetricDataRequest, ::AWS::Lightsail::GetContainerServiceMetricDataResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the list of powers that can be specified for your Amazon
    # Lightsail container services.
    #
    # The power specifies the amount of memory, the number of vCPUs, and the
    # base price of the container service.
    json_operation get_container_service_powers, "GetContainerServicePowers", ::AWS::Lightsail::GetContainerServicePowersRequest, ::AWS::Lightsail::GetContainerServicePowersResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about one or more of your Amazon Lightsail
    # container services.
    json_operation get_container_services, "GetContainerServices", ::AWS::Lightsail::GetContainerServicesRequest, ::AWS::Lightsail::ContainerServicesListResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Retrieves information about the cost estimate for a specified
    # resource. A cost estimate will not generate for a resource that has
    # been deleted.
    json_operation get_cost_estimate, "GetCostEstimate", ::AWS::Lightsail::GetCostEstimateRequest, ::AWS::Lightsail::GetCostEstimateResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific block storage disk.
    json_operation get_disk, "GetDisk", ::AWS::Lightsail::GetDiskRequest, ::AWS::Lightsail::GetDiskResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all block storage disks in your AWS account
    # and region.
    json_operation get_disks, "GetDisks", ::AWS::Lightsail::GetDisksRequest, ::AWS::Lightsail::GetDisksResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific block storage disk snapshot.
    json_operation get_disk_snapshot, "GetDiskSnapshot", ::AWS::Lightsail::GetDiskSnapshotRequest, ::AWS::Lightsail::GetDiskSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all block storage disk snapshots in your AWS
    # account and region.
    json_operation get_disk_snapshots, "GetDiskSnapshots", ::AWS::Lightsail::GetDiskSnapshotsRequest, ::AWS::Lightsail::GetDiskSnapshotsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the bundles that can be applied to your Amazon Lightsail
    # content delivery network (CDN) distributions.
    #
    # A distribution bundle specifies the monthly network transfer quota and
    # monthly cost of your distribution.
    json_operation get_distribution_bundles, "GetDistributionBundles", ::AWS::Lightsail::GetDistributionBundlesRequest, ::AWS::Lightsail::GetDistributionBundlesResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Returns the timestamp and status of the last cache reset of a specific
    # Amazon Lightsail content delivery network (CDN) distribution.
    json_operation get_distribution_latest_cache_reset, "GetDistributionLatestCacheReset", ::AWS::Lightsail::GetDistributionLatestCacheResetRequest, ::AWS::Lightsail::GetDistributionLatestCacheResetResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Returns the data points of a specific metric for an Amazon Lightsail
    # content delivery network (CDN) distribution.
    #
    # Metrics report the utilization of your resources, and the error counts
    # generated by them. Monitor and collect metric data regularly to
    # maintain the reliability, availability, and performance of your
    # resources.
    json_operation get_distribution_metric_data, "GetDistributionMetricData", ::AWS::Lightsail::GetDistributionMetricDataRequest, ::AWS::Lightsail::GetDistributionMetricDataResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Returns information about one or more of your Amazon Lightsail content
    # delivery network (CDN) distributions.
    #
    # **Note:**
    #
    # The `defaultRootObject` and `customErrorResponses` values are returned
    # only when you specify `distributionName` to retrieve a single
    # distribution. When you call `GetDistributions` without a distribution
    # name to list all distributions, these two fields aren't included in
    # the response.
    json_operation get_distributions, "GetDistributions", ::AWS::Lightsail::GetDistributionsRequest, ::AWS::Lightsail::GetDistributionsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Returns information about a specific domain recordset.
    json_operation get_domain, "GetDomain", ::AWS::Lightsail::GetDomainRequest, ::AWS::Lightsail::GetDomainResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns a list of all domains in the user's account.
    json_operation get_domains, "GetDomains", ::AWS::Lightsail::GetDomainsRequest, ::AWS::Lightsail::GetDomainsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns all export snapshot records created as a result of the `export
    # snapshot` operation.
    #
    # An export snapshot record can be used to create a new Amazon EC2
    # instance and its related resources with the
    # [CreateCloudFormationStack](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateCloudFormationStack.html)
    # action.
    json_operation get_export_snapshot_records, "GetExportSnapshotRecords", ::AWS::Lightsail::GetExportSnapshotRecordsRequest, ::AWS::Lightsail::GetExportSnapshotRecordsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific Amazon Lightsail instance, which
    # is a virtual private server.
    json_operation get_instance, "GetInstance", ::AWS::Lightsail::GetInstanceRequest, ::AWS::Lightsail::GetInstanceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns temporary SSH keys you can use to connect to a specific
    # virtual private server, or *instance*.
    #
    # The `get instance access details` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # `instance name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation get_instance_access_details, "GetInstanceAccessDetails", ::AWS::Lightsail::GetInstanceAccessDetailsRequest, ::AWS::Lightsail::GetInstanceAccessDetailsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Returns the data points for the specified Amazon Lightsail instance
    # metric, given an instance name.
    #
    # Metrics report the utilization of your resources, and the error counts
    # generated by them. Monitor and collect metric data regularly to
    # maintain the reliability, availability, and performance of your
    # resources.
    json_operation get_instance_metric_data, "GetInstanceMetricData", ::AWS::Lightsail::GetInstanceMetricDataRequest, ::AWS::Lightsail::GetInstanceMetricDataResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the firewall port states for a specific Amazon Lightsail
    # instance, the IP addresses allowed to connect to the instance through
    # the ports, and the protocol.
    json_operation get_instance_port_states, "GetInstancePortStates", ::AWS::Lightsail::GetInstancePortStatesRequest, ::AWS::Lightsail::GetInstancePortStatesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all Amazon Lightsail virtual private
    # servers, or *instances*.
    json_operation get_instances, "GetInstances", ::AWS::Lightsail::GetInstancesRequest, ::AWS::Lightsail::GetInstancesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific instance snapshot.
    json_operation get_instance_snapshot, "GetInstanceSnapshot", ::AWS::Lightsail::GetInstanceSnapshotRequest, ::AWS::Lightsail::GetInstanceSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns all instance snapshots for the user's account.
    json_operation get_instance_snapshots, "GetInstanceSnapshots", ::AWS::Lightsail::GetInstanceSnapshotsRequest, ::AWS::Lightsail::GetInstanceSnapshotsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the state of a specific instance. Works on one instance at a
    # time.
    json_operation get_instance_state, "GetInstanceState", ::AWS::Lightsail::GetInstanceStateRequest, ::AWS::Lightsail::GetInstanceStateResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific key pair.
    json_operation get_key_pair, "GetKeyPair", ::AWS::Lightsail::GetKeyPairRequest, ::AWS::Lightsail::GetKeyPairResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all key pairs in the user's account.
    json_operation get_key_pairs, "GetKeyPairs", ::AWS::Lightsail::GetKeyPairsRequest, ::AWS::Lightsail::GetKeyPairsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about the specified Lightsail load balancer.
    json_operation get_load_balancer, "GetLoadBalancer", ::AWS::Lightsail::GetLoadBalancerRequest, ::AWS::Lightsail::GetLoadBalancerResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about health metrics for your Lightsail load
    # balancer.
    #
    # Metrics report the utilization of your resources, and the error counts
    # generated by them. Monitor and collect metric data regularly to
    # maintain the reliability, availability, and performance of your
    # resources.
    json_operation get_load_balancer_metric_data, "GetLoadBalancerMetricData", ::AWS::Lightsail::GetLoadBalancerMetricDataRequest, ::AWS::Lightsail::GetLoadBalancerMetricDataResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all load balancers in an account.
    json_operation get_load_balancers, "GetLoadBalancers", ::AWS::Lightsail::GetLoadBalancersRequest, ::AWS::Lightsail::GetLoadBalancersResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about the TLS certificates that are associated
    # with the specified Lightsail load balancer.
    #
    # TLS is just an updated, more secure version of Secure Socket Layer
    # (SSL).
    #
    # You can have a maximum of 2 certificates associated with a Lightsail
    # load balancer. One is active and the other is inactive.
    json_operation get_load_balancer_tls_certificates, "GetLoadBalancerTlsCertificates", ::AWS::Lightsail::GetLoadBalancerTlsCertificatesRequest, ::AWS::Lightsail::GetLoadBalancerTlsCertificatesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns a list of TLS security policies that you can apply to
    # Lightsail load balancers.
    #
    # For more information about load balancer TLS security policies, see
    # [Configuring TLS security policies on your Amazon Lightsail load
    # balancers](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configure-load-balancer-tls-security-policy)
    # in the *Amazon Lightsail Developer Guide*.
    json_operation get_load_balancer_tls_policies, "GetLoadBalancerTlsPolicies", ::AWS::Lightsail::GetLoadBalancerTlsPoliciesRequest, ::AWS::Lightsail::GetLoadBalancerTlsPoliciesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific operation. Operations include
    # events such as when you create an instance, allocate a static IP,
    # attach a static IP, and so on.
    json_operation get_operation, "GetOperation", ::AWS::Lightsail::GetOperationRequest, ::AWS::Lightsail::GetOperationResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all operations.
    #
    # Results are returned from oldest to newest, up to a maximum of 200.
    # Results can be paged by making each subsequent call to `GetOperations`
    # use the maximum (last) `statusChangedAt` value from the previous
    # request.
    json_operation get_operations, "GetOperations", ::AWS::Lightsail::GetOperationsRequest, ::AWS::Lightsail::GetOperationsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Gets operations for a specific resource (an instance or a static IP).
    json_operation get_operations_for_resource, "GetOperationsForResource", ::AWS::Lightsail::GetOperationsForResourceRequest, ::AWS::Lightsail::GetOperationsForResourceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about the profile of the Amazon Lightsail account
    # that makes the request. The response includes the profile type and,
    # for accounts enrolled in the Lightsail partner program, the partner
    # membership details.
    json_operation get_profile, "GetProfile", ::AWS::Lightsail::GetProfileRequest, ::AWS::Lightsail::GetProfileResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, ServiceException, UnauthenticatedException]

    # Returns a list of all valid regions for Amazon Lightsail. Use the
    # `include availability zones` parameter to also return the Availability
    # Zones in a region.
    json_operation get_regions, "GetRegions", ::AWS::Lightsail::GetRegionsRequest, ::AWS::Lightsail::GetRegionsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about a specific database in Amazon Lightsail.
    json_operation get_relational_database, "GetRelationalDatabase", ::AWS::Lightsail::GetRelationalDatabaseRequest, ::AWS::Lightsail::GetRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Returns a list of available database blueprints in Amazon Lightsail. A
    # blueprint describes the major engine version of a database.
    #
    # You can use a blueprint ID to create a new database that runs a
    # specific database engine.
    json_operation get_relational_database_blueprints, "GetRelationalDatabaseBlueprints", ::AWS::Lightsail::GetRelationalDatabaseBlueprintsRequest, ::AWS::Lightsail::GetRelationalDatabaseBlueprintsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the list of bundles that are available in Amazon Lightsail. A
    # bundle describes the performance specifications for a database.
    #
    # You can use a bundle ID to create a new database with explicit
    # performance specifications.
    json_operation get_relational_database_bundles, "GetRelationalDatabaseBundles", ::AWS::Lightsail::GetRelationalDatabaseBundlesRequest, ::AWS::Lightsail::GetRelationalDatabaseBundlesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns a list of events for a specific database in Amazon Lightsail.
    json_operation get_relational_database_events, "GetRelationalDatabaseEvents", ::AWS::Lightsail::GetRelationalDatabaseEventsRequest, ::AWS::Lightsail::GetRelationalDatabaseEventsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns a list of log events for a database in Amazon Lightsail.
    json_operation get_relational_database_log_events, "GetRelationalDatabaseLogEvents", ::AWS::Lightsail::GetRelationalDatabaseLogEventsRequest, ::AWS::Lightsail::GetRelationalDatabaseLogEventsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns a list of available log streams for a specific database in
    # Amazon Lightsail.
    json_operation get_relational_database_log_streams, "GetRelationalDatabaseLogStreams", ::AWS::Lightsail::GetRelationalDatabaseLogStreamsRequest, ::AWS::Lightsail::GetRelationalDatabaseLogStreamsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns the current, previous, or pending versions of the master user
    # password for a Lightsail database.
    #
    # The `GetRelationalDatabaseMasterUserPassword` operation supports
    # tag-based access control via resource tags applied to the resource
    # identified by relationalDatabaseName.
    json_operation get_relational_database_master_user_password, "GetRelationalDatabaseMasterUserPassword", ::AWS::Lightsail::GetRelationalDatabaseMasterUserPasswordRequest, ::AWS::Lightsail::GetRelationalDatabaseMasterUserPasswordResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Returns the data points of the specified metric for a database in
    # Amazon Lightsail.
    #
    # Metrics report the utilization of your resources, and the error counts
    # generated by them. Monitor and collect metric data regularly to
    # maintain the reliability, availability, and performance of your
    # resources.
    json_operation get_relational_database_metric_data, "GetRelationalDatabaseMetricData", ::AWS::Lightsail::GetRelationalDatabaseMetricDataRequest, ::AWS::Lightsail::GetRelationalDatabaseMetricDataResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns all of the runtime parameters offered by the underlying
    # database software, or engine, for a specific database in Amazon
    # Lightsail.
    #
    # In addition to the parameter names and values, this operation returns
    # other information about each parameter. This information includes
    # whether changes require a reboot, whether the parameter is modifiable,
    # the allowed values, and the data types.
    json_operation get_relational_database_parameters, "GetRelationalDatabaseParameters", ::AWS::Lightsail::GetRelationalDatabaseParametersRequest, ::AWS::Lightsail::GetRelationalDatabaseParametersResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all of your databases in Amazon Lightsail.
    json_operation get_relational_databases, "GetRelationalDatabases", ::AWS::Lightsail::GetRelationalDatabasesRequest, ::AWS::Lightsail::GetRelationalDatabasesResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException],
      traits: {response_contains_sensitive: true}

    # Returns information about a specific database snapshot in Amazon
    # Lightsail.
    json_operation get_relational_database_snapshot, "GetRelationalDatabaseSnapshot", ::AWS::Lightsail::GetRelationalDatabaseSnapshotRequest, ::AWS::Lightsail::GetRelationalDatabaseSnapshotResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all of your database snapshots in Amazon
    # Lightsail.
    json_operation get_relational_database_snapshots, "GetRelationalDatabaseSnapshots", ::AWS::Lightsail::GetRelationalDatabaseSnapshotsRequest, ::AWS::Lightsail::GetRelationalDatabaseSnapshotsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns detailed information for five of the most recent
    # `SetupInstanceHttps` requests that were ran on the target instance.
    json_operation get_setup_history, "GetSetupHistory", ::AWS::Lightsail::GetSetupHistoryRequest, ::AWS::Lightsail::GetSetupHistoryResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about an Amazon Lightsail static IP.
    json_operation get_static_ip, "GetStaticIp", ::AWS::Lightsail::GetStaticIpRequest, ::AWS::Lightsail::GetStaticIpResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about all static IPs in the user's account.
    json_operation get_static_ips, "GetStaticIps", ::AWS::Lightsail::GetStaticIpsRequest, ::AWS::Lightsail::GetStaticIpsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns information about one or more of your Lightsail subdomains.
    #
    # When you don't specify a subdomain, the response lists your top-level
    # subdomains, and each top-level subdomain includes its nested
    # subdomains.
    #
    # The results are paginated. To get the next page of results, use the
    # `pageToken` parameter.
    json_operation get_subdomains, "GetSubdomains", ::AWS::Lightsail::GetSubdomainsRequest, ::AWS::Lightsail::GetSubdomainsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, ServiceException, UnauthenticatedException]

    # Imports a public SSH key from a specific key pair.
    json_operation import_key_pair, "ImportKeyPair", ::AWS::Lightsail::ImportKeyPairRequest, ::AWS::Lightsail::ImportKeyPairResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Returns a Boolean value indicating whether your Lightsail VPC is
    # peered.
    json_operation is_vpc_peered, "IsVpcPeered", ::AWS::Lightsail::IsVpcPeeredRequest, ::AWS::Lightsail::IsVpcPeeredResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Opens ports for a specific Amazon Lightsail instance, and specifies
    # the IP addresses allowed to connect to the instance through the ports,
    # and the protocol.
    #
    # The `OpenInstancePublicPorts` action supports tag-based access control
    # via resource tags applied to the resource identified by
    # `instanceName`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation open_instance_public_ports, "OpenInstancePublicPorts", ::AWS::Lightsail::OpenInstancePublicPortsRequest, ::AWS::Lightsail::OpenInstancePublicPortsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Peers the Lightsail VPC with the user's default VPC.
    json_operation peer_vpc, "PeerVpc", ::AWS::Lightsail::PeerVpcRequest, ::AWS::Lightsail::PeerVpcResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates or updates an alarm, and associates it with the specified
    # metric.
    #
    # An alarm is used to monitor a single metric for one of your resources.
    # When a metric condition is met, the alarm can notify you by email, SMS
    # text message, and a banner displayed on the Amazon Lightsail console.
    # For more information, see [Alarms in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms).
    #
    # When this action creates an alarm, the alarm state is immediately set
    # to `INSUFFICIENT_DATA`. The alarm is then evaluated and its state is
    # set appropriately. Any actions associated with the new state are then
    # executed.
    #
    # When you update an existing alarm, its state is left unchanged, but
    # the update completely overwrites the previous configuration of the
    # alarm. The alarm is then evaluated with the updated configuration.
    #
    # The `put alarm` operation supports tag-based access control via
    # request tags. For more information, see the [Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation put_alarm, "PutAlarm", ::AWS::Lightsail::PutAlarmRequest, ::AWS::Lightsail::PutAlarmResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Opens ports for a specific Amazon Lightsail instance, and specifies
    # the IP addresses allowed to connect to the instance through the ports,
    # and the protocol. This action also closes all currently open ports
    # that are not included in the request. Include all of the ports and the
    # protocols you want to open in your `PutInstancePublicPorts`request. Or
    # use the `OpenInstancePublicPorts` action to open ports without closing
    # currently open ports.
    #
    # The `PutInstancePublicPorts` action supports tag-based access control
    # via resource tags applied to the resource identified by
    # `instanceName`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation put_instance_public_ports, "PutInstancePublicPorts", ::AWS::Lightsail::PutInstancePublicPortsRequest, ::AWS::Lightsail::PutInstancePublicPortsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Restarts a specific instance.
    #
    # The `reboot instance` operation supports tag-based access control via
    # resource tags applied to the resource identified by `instance name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation reboot_instance, "RebootInstance", ::AWS::Lightsail::RebootInstanceRequest, ::AWS::Lightsail::RebootInstanceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Restarts a specific database in Amazon Lightsail.
    #
    # The `reboot relational database` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # relationalDatabaseName. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation reboot_relational_database, "RebootRelationalDatabase", ::AWS::Lightsail::RebootRelationalDatabaseRequest, ::AWS::Lightsail::RebootRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Registers a container image to your Amazon Lightsail container
    # service.
    #
    # **Note:**
    #
    # This action is not required if you install and use the Lightsail
    # Control (lightsailctl) plugin to push container images to your
    # Lightsail container service. For more information, see [Pushing and
    # managing container images on your Amazon Lightsail container
    # services](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-pushing-container-images)
    # in the *Amazon Lightsail Developer Guide*.
    #
    # **Important:**
    #
    # Amazon Lightsail container services run on the `x86_64` architecture.
    # You must build a `linux/amd64` image. This matters most if you build
    # on an `arm64` machine, such as a Mac with Apple silicon or a Graviton
    # instance. Add the `--platform linux/amd64` option to your `docker
    # build` command. Containers built for another platform fail to start,
    # and the deployment fails.
    json_operation register_container_image, "RegisterContainerImage", ::AWS::Lightsail::RegisterContainerImageRequest, ::AWS::Lightsail::RegisterContainerImageResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes a specific static IP from your account.
    json_operation release_static_ip, "ReleaseStaticIp", ::AWS::Lightsail::ReleaseStaticIpRequest, ::AWS::Lightsail::ReleaseStaticIpResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes currently cached content from your Amazon Lightsail content
    # delivery network (CDN) distribution.
    #
    # After resetting the cache, the next time a content request is made,
    # your distribution pulls, serves, and caches it from the origin.
    json_operation reset_distribution_cache, "ResetDistributionCache", ::AWS::Lightsail::ResetDistributionCacheRequest, ::AWS::Lightsail::ResetDistributionCacheResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Sends a verification request to an email contact method to ensure it's
    # owned by the requester. SMS contact methods don't need to be verified.
    #
    # A contact method is used to send you notifications about your Amazon
    # Lightsail resources. You can add one email address and one mobile
    # phone number contact method in each Amazon Web Services Region.
    # However, SMS text messaging is not supported in some Amazon Web
    # Services Regions, and SMS text messages cannot be sent to some
    # countries/regions. For more information, see [Notifications in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications).
    #
    # A verification request is sent to the contact method when you
    # initially create it. Use this action to send another verification
    # request if a previous verification request was deleted, or has
    # expired.
    #
    # **Important:**
    #
    # Notifications are not sent to an email contact method until after it
    # is verified, and confirmed as valid.
    json_operation send_contact_method_verification, "SendContactMethodVerification", ::AWS::Lightsail::SendContactMethodVerificationRequest, ::AWS::Lightsail::SendContactMethodVerificationResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Sets the IP address type for an Amazon Lightsail resource.
    #
    # Use this action to enable dual-stack for a resource, which enables
    # IPv4 and IPv6 for the specified resource. Alternately, you can use
    # this action to disable dual-stack, and enable IPv4 only.
    json_operation set_ip_address_type, "SetIpAddressType", ::AWS::Lightsail::SetIpAddressTypeRequest, ::AWS::Lightsail::SetIpAddressTypeResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Sets the Amazon Lightsail resources that can access the specified
    # Lightsail bucket.
    #
    # Lightsail buckets currently support setting access for Lightsail
    # instances in the same Amazon Web Services Region.
    json_operation set_resource_access_for_bucket, "SetResourceAccessForBucket", ::AWS::Lightsail::SetResourceAccessForBucketRequest, ::AWS::Lightsail::SetResourceAccessForBucketResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Creates an SSL/TLS certificate that secures traffic for your website.
    # After the certificate is created, it is installed on the specified
    # Lightsail instance.
    #
    # If you provide more than one domain name in the request, at least one
    # name must be less than or equal to 63 characters in length.
    json_operation setup_instance_https, "SetupInstanceHttps", ::AWS::Lightsail::SetupInstanceHttpsRequest, ::AWS::Lightsail::SetupInstanceHttpsResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Initiates a graphical user interface (GUI) session that’s used to
    # access a virtual computer’s operating system and application. The
    # session will be active for 1 hour. Use this action to resume the
    # session after it expires.
    json_operation start_gui_session, "StartGUISession", ::AWS::Lightsail::StartGUISessionRequest, ::AWS::Lightsail::StartGUISessionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Starts a specific Amazon Lightsail instance from a stopped state. To
    # restart an instance, use the `reboot instance` operation.
    #
    # **Note:**
    #
    # When you start a stopped instance, Lightsail assigns a new public IP
    # address to the instance. To use the same IP address after stopping and
    # starting an instance, create a static IP address and attach it to the
    # instance. For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/lightsail-create-static-ip).
    #
    # The `start instance` operation supports tag-based access control via
    # resource tags applied to the resource identified by `instance name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation start_instance, "StartInstance", ::AWS::Lightsail::StartInstanceRequest, ::AWS::Lightsail::StartInstanceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Starts a specific database from a stopped state in Amazon Lightsail.
    # To restart a database, use the `reboot relational database` operation.
    #
    # The `start relational database` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # relationalDatabaseName. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation start_relational_database, "StartRelationalDatabase", ::AWS::Lightsail::StartRelationalDatabaseRequest, ::AWS::Lightsail::StartRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Terminates a web-based Amazon DCV session that’s used to access a
    # virtual computer’s operating system or application. The session will
    # close and any unsaved data will be lost.
    json_operation stop_gui_session, "StopGUISession", ::AWS::Lightsail::StopGUISessionRequest, ::AWS::Lightsail::StopGUISessionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Stops a specific Amazon Lightsail instance that is currently running.
    #
    # **Note:**
    #
    # When you start a stopped instance, Lightsail assigns a new public IP
    # address to the instance. To use the same IP address after stopping and
    # starting an instance, create a static IP address and attach it to the
    # instance. For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/lightsail-create-static-ip).
    #
    # The `stop instance` operation supports tag-based access control via
    # resource tags applied to the resource identified by `instance name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation stop_instance, "StopInstance", ::AWS::Lightsail::StopInstanceRequest, ::AWS::Lightsail::StopInstanceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Stops a specific database that is currently running in Amazon
    # Lightsail.
    #
    # **Note:**
    #
    # If you don't manually start your database instance after it has been
    # stopped for seven consecutive days, Amazon Lightsail automatically
    # starts it for you. This action helps ensure that your database
    # instance doesn't fall behind on any required maintenance updates.
    #
    # The `stop relational database` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # relationalDatabaseName. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation stop_relational_database, "StopRelationalDatabase", ::AWS::Lightsail::StopRelationalDatabaseRequest, ::AWS::Lightsail::StopRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Adds one or more tags to the specified Amazon Lightsail resource. Each
    # resource can have a maximum of 50 tags. Each tag consists of a key and
    # an optional value. Tag keys must be unique per resource. For more
    # information about tags, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    #
    # The `tag resource` operation supports tag-based access control via
    # request tags and resource tags applied to the resource identified by
    # `resource name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation tag_resource, "TagResource", ::AWS::Lightsail::TagResourceRequest, ::AWS::Lightsail::TagResourceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Tests an alarm by displaying a banner on the Amazon Lightsail console.
    # If a notification trigger is configured for the specified alarm, the
    # test also sends a notification to the notification protocol (`Email`
    # and/or `SMS`) configured for the alarm.
    #
    # An alarm is used to monitor a single metric for one of your resources.
    # When a metric condition is met, the alarm can notify you by email, SMS
    # text message, and a banner displayed on the Amazon Lightsail console.
    # For more information, see [Alarms in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms).
    json_operation test_alarm, "TestAlarm", ::AWS::Lightsail::TestAlarmRequest, ::AWS::Lightsail::TestAlarmResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Unpeers the Lightsail VPC from the user's default VPC.
    json_operation unpeer_vpc, "UnpeerVpc", ::AWS::Lightsail::UnpeerVpcRequest, ::AWS::Lightsail::UnpeerVpcResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Deletes the specified set of tag keys and their values from the
    # specified Amazon Lightsail resource.
    #
    # The `untag resource` operation supports tag-based access control via
    # request tags and resource tags applied to the resource identified by
    # `resource name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation untag_resource, "UntagResource", ::AWS::Lightsail::UntagResourceRequest, ::AWS::Lightsail::UntagResourceResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Updates an existing Amazon Lightsail bucket.
    #
    # Use this action to update the configuration of an existing bucket,
    # such as versioning, public accessibility, and the Amazon Web Services
    # accounts that can access the bucket.
    json_operation update_bucket, "UpdateBucket", ::AWS::Lightsail::UpdateBucketRequest, ::AWS::Lightsail::UpdateBucketResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Updates the bundle, or storage plan, of an existing Amazon Lightsail
    # bucket.
    #
    # A bucket bundle specifies the monthly cost, storage space, and data
    # transfer quota for a bucket. You can update a bucket's bundle only one
    # time within a monthly Amazon Web Services billing cycle. To determine
    # if you can update a bucket's bundle, use the
    # [GetBuckets](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBuckets.html)
    # action. The `ableToUpdateBundle` parameter in the response will
    # indicate whether you can currently update a bucket's bundle.
    #
    # Update a bucket's bundle if it's consistently going over its storage
    # space or data transfer quota, or if a bucket's usage is consistently
    # in the lower range of its storage space or data transfer quota. Due to
    # the unpredictable usage fluctuations that a bucket might experience,
    # we strongly recommend that you update a bucket's bundle only as a
    # long-term strategy, instead of as a short-term, monthly cost-cutting
    # measure. Choose a bucket bundle that will provide the bucket with
    # ample storage space and data transfer for a long time to come.
    json_operation update_bucket_bundle, "UpdateBucketBundle", ::AWS::Lightsail::UpdateBucketBundleRequest, ::AWS::Lightsail::UpdateBucketBundleResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Updates the configuration of your Amazon Lightsail container service,
    # such as its power, scale, and public domain names.
    json_operation update_container_service, "UpdateContainerService", ::AWS::Lightsail::UpdateContainerServiceRequest, ::AWS::Lightsail::UpdateContainerServiceResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Updates an existing Amazon Lightsail content delivery network (CDN)
    # distribution.
    #
    # Use this action to update the configuration of your existing
    # distribution.
    json_operation update_distribution, "UpdateDistribution", ::AWS::Lightsail::UpdateDistributionRequest, ::AWS::Lightsail::UpdateDistributionResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Updates the bundle of your Amazon Lightsail content delivery network
    # (CDN) distribution.
    #
    # A distribution bundle specifies the monthly network transfer quota and
    # monthly cost of your distribution.
    #
    # Update your distribution's bundle if your distribution is going over
    # its monthly network transfer quota and is incurring an overage fee.
    #
    # You can update your distribution's bundle only one time within your
    # monthly Amazon Web Services billing cycle. To determine if you can
    # update your distribution's bundle, use the `GetDistributions` action.
    # The `ableToUpdateBundle` parameter in the result will indicate whether
    # you can currently update your distribution's bundle.
    json_operation update_distribution_bundle, "UpdateDistributionBundle", ::AWS::Lightsail::UpdateDistributionBundleRequest, ::AWS::Lightsail::UpdateDistributionBundleResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    # Updates a domain recordset after it is created.
    #
    # The `update domain entry` operation supports tag-based access control
    # via resource tags applied to the resource identified by `domain name`.
    # For more information, see the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation update_domain_entry, "UpdateDomainEntry", ::AWS::Lightsail::UpdateDomainEntryRequest, ::AWS::Lightsail::UpdateDomainEntryResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Modifies the Amazon Lightsail instance metadata parameters on a
    # running or stopped instance. When you modify the parameters on a
    # running instance, the `GetInstance` or `GetInstances` API operation
    # initially responds with a state of `pending`. After the parameter
    # modifications are successfully applied, the state changes to `applied`
    # in subsequent `GetInstance` or `GetInstances` API calls. For more
    # information, see [Use IMDSv2 with an Amazon Lightsail
    # instance](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-instance-metadata-service)
    # in the *Amazon Lightsail Developer Guide*.
    json_operation update_instance_metadata_options, "UpdateInstanceMetadataOptions", ::AWS::Lightsail::UpdateInstanceMetadataOptionsRequest, ::AWS::Lightsail::UpdateInstanceMetadataOptionsResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Updates the specified attribute for a load balancer. You can only
    # update one attribute at a time.
    #
    # The `update load balancer attribute` operation supports tag-based
    # access control via resource tags applied to the resource identified by
    # `load balancer name`. For more information, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation update_load_balancer_attribute, "UpdateLoadBalancerAttribute", ::AWS::Lightsail::UpdateLoadBalancerAttributeRequest, ::AWS::Lightsail::UpdateLoadBalancerAttributeResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Allows the update of one or more attributes of a database in Amazon
    # Lightsail.
    #
    # Updates are applied immediately, or in cases where the updates could
    # result in an outage, are applied during the database's predefined
    # maintenance window.
    #
    # The `update relational database` operation supports tag-based access
    # control via resource tags applied to the resource identified by
    # relationalDatabaseName. For more information, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation update_relational_database, "UpdateRelationalDatabase", ::AWS::Lightsail::UpdateRelationalDatabaseRequest, ::AWS::Lightsail::UpdateRelationalDatabaseResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Allows the update of one or more parameters of a database in Amazon
    # Lightsail.
    #
    # Parameter updates don't cause outages; therefore, their application is
    # not subject to the preferred maintenance window. However, there are
    # two ways in which parameter updates are applied: `dynamic` or
    # `pending-reboot`. Parameters marked with a `dynamic` apply type are
    # applied immediately. Parameters marked with a `pending-reboot` apply
    # type are applied only after the database is rebooted using the `reboot
    # relational database` operation.
    #
    # The `update relational database parameters` operation supports
    # tag-based access control via resource tags applied to the resource
    # identified by relationalDatabaseName. For more information, see the
    # [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-controlling-access-using-tags).
    json_operation update_relational_database_parameters, "UpdateRelationalDatabaseParameters", ::AWS::Lightsail::UpdateRelationalDatabaseParametersRequest, ::AWS::Lightsail::UpdateRelationalDatabaseParametersResponse,
      errors: [AccessDeniedException, AccountSetupInProgressException, InvalidInputException, NotFoundException, OperationFailureException, RegionSetupInProgressException, ServiceException, UnauthenticatedException]

    # Associates a Lightsail subdomain with a resource, disassociates it
    # from a resource, or moves it from one resource to another resource.
    #
    # Currently, you can associate a subdomain only with a Lightsail content
    # delivery network (CDN) distribution. A resource can be associated with
    # only one subdomain at a time.
    #
    # When you associate a subdomain with a distribution, Lightsail attaches
    # the subdomain's certificate to the distribution. You can't associate a
    # subdomain with a distribution that uses a custom domain, which is a
    # distribution that has a Lightsail certificate attached.
    #
    # You can transfer each subdomain to another resource only once in a
    # 24-hour period.
    #
    # The update is asynchronous. The response returns the subdomain in the
    # `ATTACHING`, `DETACHING`, or `TRANSFERRING` state, and an operation.
    # To check when the update is complete, use the `GetSubdomains` action.
    json_operation update_subdomain_association, "UpdateSubdomainAssociation", ::AWS::Lightsail::UpdateSubdomainAssociationRequest, ::AWS::Lightsail::UpdateSubdomainAssociationResponse,
      errors: [AccessDeniedException, InvalidInputException, NotFoundException, OperationFailureException, ServiceException, UnauthenticatedException]

    OPERATIONS = {
      {name: :allocate_static_ip, input: AllocateStaticIpRequest, output: AllocateStaticIpResponse, kind: :request},
      {name: :attach_certificate_to_distribution, input: AttachCertificateToDistributionRequest, output: AttachCertificateToDistributionResponse, kind: :request},
      {name: :attach_disk, input: AttachDiskRequest, output: AttachDiskResponse, kind: :request},
      {name: :attach_instances_to_load_balancer, input: AttachInstancesToLoadBalancerRequest, output: AttachInstancesToLoadBalancerResponse, kind: :request},
      {name: :attach_load_balancer_tls_certificate, input: AttachLoadBalancerTlsCertificateRequest, output: AttachLoadBalancerTlsCertificateResponse, kind: :request},
      {name: :attach_static_ip, input: AttachStaticIpRequest, output: AttachStaticIpResponse, kind: :request},
      {name: :check_subdomain_availability, input: CheckSubdomainAvailabilityRequest, output: CheckSubdomainAvailabilityResponse, kind: :request},
      {name: :close_instance_public_ports, input: CloseInstancePublicPortsRequest, output: CloseInstancePublicPortsResponse, kind: :request},
      {name: :copy_snapshot, input: CopySnapshotRequest, output: CopySnapshotResponse, kind: :request},
      {name: :create_bucket, input: CreateBucketRequest, output: CreateBucketResponse, kind: :request},
      {name: :create_bucket_access_key, input: CreateBucketAccessKeyRequest, output: CreateBucketAccessKeyResponse, kind: :request},
      {name: :create_certificate, input: CreateCertificateRequest, output: CreateCertificateResponse, kind: :request},
      {name: :create_cloud_formation_stack, input: CreateCloudFormationStackRequest, output: CreateCloudFormationStackResponse, kind: :request},
      {name: :create_contact_method, input: CreateContactMethodRequest, output: CreateContactMethodResponse, kind: :request},
      {name: :create_container_service, input: CreateContainerServiceRequest, output: CreateContainerServiceResponse, kind: :request},
      {name: :create_container_service_deployment, input: CreateContainerServiceDeploymentRequest, output: CreateContainerServiceDeploymentResponse, kind: :request},
      {name: :create_container_service_registry_login, input: CreateContainerServiceRegistryLoginRequest, output: CreateContainerServiceRegistryLoginResponse, kind: :request},
      {name: :create_disk, input: CreateDiskRequest, output: CreateDiskResponse, kind: :request},
      {name: :create_disk_from_snapshot, input: CreateDiskFromSnapshotRequest, output: CreateDiskFromSnapshotResponse, kind: :request},
      {name: :create_disk_snapshot, input: CreateDiskSnapshotRequest, output: CreateDiskSnapshotResponse, kind: :request},
      {name: :create_distribution, input: CreateDistributionRequest, output: CreateDistributionResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_domain_entry, input: CreateDomainEntryRequest, output: CreateDomainEntryResponse, kind: :request},
      {name: :create_gui_session_access_details, input: CreateGUISessionAccessDetailsRequest, output: CreateGUISessionAccessDetailsResponse, kind: :request},
      {name: :create_instances, input: CreateInstancesRequest, output: CreateInstancesResponse, kind: :request},
      {name: :create_instances_from_snapshot, input: CreateInstancesFromSnapshotRequest, output: CreateInstancesFromSnapshotResponse, kind: :request},
      {name: :create_instance_snapshot, input: CreateInstanceSnapshotRequest, output: CreateInstanceSnapshotResponse, kind: :request},
      {name: :create_key_pair, input: CreateKeyPairRequest, output: CreateKeyPairResponse, kind: :request},
      {name: :create_load_balancer, input: CreateLoadBalancerRequest, output: CreateLoadBalancerResponse, kind: :request},
      {name: :create_load_balancer_tls_certificate, input: CreateLoadBalancerTlsCertificateRequest, output: CreateLoadBalancerTlsCertificateResponse, kind: :request},
      {name: :create_relational_database, input: CreateRelationalDatabaseRequest, output: CreateRelationalDatabaseResponse, kind: :request},
      {name: :create_relational_database_from_snapshot, input: CreateRelationalDatabaseFromSnapshotRequest, output: CreateRelationalDatabaseFromSnapshotResponse, kind: :request},
      {name: :create_relational_database_snapshot, input: CreateRelationalDatabaseSnapshotRequest, output: CreateRelationalDatabaseSnapshotResponse, kind: :request},
      {name: :create_subdomain, input: CreateSubdomainRequest, output: CreateSubdomainResponse, kind: :request},
      {name: :delete_alarm, input: DeleteAlarmRequest, output: DeleteAlarmResponse, kind: :request},
      {name: :delete_auto_snapshot, input: DeleteAutoSnapshotRequest, output: DeleteAutoSnapshotResponse, kind: :request},
      {name: :delete_bucket, input: DeleteBucketRequest, output: DeleteBucketResponse, kind: :request},
      {name: :delete_bucket_access_key, input: DeleteBucketAccessKeyRequest, output: DeleteBucketAccessKeyResponse, kind: :request},
      {name: :delete_certificate, input: DeleteCertificateRequest, output: DeleteCertificateResponse, kind: :request},
      {name: :delete_contact_method, input: DeleteContactMethodRequest, output: DeleteContactMethodResponse, kind: :request},
      {name: :delete_container_image, input: DeleteContainerImageRequest, output: DeleteContainerImageResponse, kind: :request},
      {name: :delete_container_service, input: DeleteContainerServiceRequest, output: DeleteContainerServiceResponse, kind: :request},
      {name: :delete_disk, input: DeleteDiskRequest, output: DeleteDiskResponse, kind: :request},
      {name: :delete_disk_snapshot, input: DeleteDiskSnapshotRequest, output: DeleteDiskSnapshotResponse, kind: :request},
      {name: :delete_distribution, input: DeleteDistributionRequest, output: DeleteDistributionResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_domain_entry, input: DeleteDomainEntryRequest, output: DeleteDomainEntryResponse, kind: :request},
      {name: :delete_instance, input: DeleteInstanceRequest, output: DeleteInstanceResponse, kind: :request},
      {name: :delete_instance_snapshot, input: DeleteInstanceSnapshotRequest, output: DeleteInstanceSnapshotResponse, kind: :request},
      {name: :delete_key_pair, input: DeleteKeyPairRequest, output: DeleteKeyPairResponse, kind: :request},
      {name: :delete_known_host_keys, input: DeleteKnownHostKeysRequest, output: DeleteKnownHostKeysResponse, kind: :request},
      {name: :delete_load_balancer, input: DeleteLoadBalancerRequest, output: DeleteLoadBalancerResponse, kind: :request},
      {name: :delete_load_balancer_tls_certificate, input: DeleteLoadBalancerTlsCertificateRequest, output: DeleteLoadBalancerTlsCertificateResponse, kind: :request},
      {name: :delete_relational_database, input: DeleteRelationalDatabaseRequest, output: DeleteRelationalDatabaseResponse, kind: :request},
      {name: :delete_relational_database_snapshot, input: DeleteRelationalDatabaseSnapshotRequest, output: DeleteRelationalDatabaseSnapshotResponse, kind: :request},
      {name: :delete_subdomain, input: DeleteSubdomainRequest, output: DeleteSubdomainResponse, kind: :request},
      {name: :detach_certificate_from_distribution, input: DetachCertificateFromDistributionRequest, output: DetachCertificateFromDistributionResponse, kind: :request},
      {name: :detach_disk, input: DetachDiskRequest, output: DetachDiskResponse, kind: :request},
      {name: :detach_instances_from_load_balancer, input: DetachInstancesFromLoadBalancerRequest, output: DetachInstancesFromLoadBalancerResponse, kind: :request},
      {name: :detach_static_ip, input: DetachStaticIpRequest, output: DetachStaticIpResponse, kind: :request},
      {name: :disable_add_on, input: DisableAddOnRequest, output: DisableAddOnResponse, kind: :request},
      {name: :download_default_key_pair, input: DownloadDefaultKeyPairRequest, output: DownloadDefaultKeyPairResponse, kind: :request},
      {name: :enable_add_on, input: EnableAddOnRequest, output: EnableAddOnResponse, kind: :request},
      {name: :export_snapshot, input: ExportSnapshotRequest, output: ExportSnapshotResponse, kind: :request},
      {name: :get_active_names, input: GetActiveNamesRequest, output: GetActiveNamesResponse, kind: :request},
      {name: :get_alarms, input: GetAlarmsRequest, output: GetAlarmsResponse, kind: :request},
      {name: :get_auto_snapshots, input: GetAutoSnapshotsRequest, output: GetAutoSnapshotsResponse, kind: :request},
      {name: :get_blueprints, input: GetBlueprintsRequest, output: GetBlueprintsResponse, kind: :request},
      {name: :get_bucket_access_keys, input: GetBucketAccessKeysRequest, output: GetBucketAccessKeysResponse, kind: :request},
      {name: :get_bucket_bundles, input: GetBucketBundlesRequest, output: GetBucketBundlesResponse, kind: :request},
      {name: :get_bucket_metric_data, input: GetBucketMetricDataRequest, output: GetBucketMetricDataResponse, kind: :request},
      {name: :get_buckets, input: GetBucketsRequest, output: GetBucketsResponse, kind: :request},
      {name: :get_bundles, input: GetBundlesRequest, output: GetBundlesResponse, kind: :request},
      {name: :get_certificates, input: GetCertificatesRequest, output: GetCertificatesResponse, kind: :request},
      {name: :get_cloud_formation_stack_records, input: GetCloudFormationStackRecordsRequest, output: GetCloudFormationStackRecordsResponse, kind: :request},
      {name: :get_contact_methods, input: GetContactMethodsRequest, output: GetContactMethodsResponse, kind: :request},
      {name: :get_container_api_metadata, input: GetContainerAPIMetadataRequest, output: GetContainerAPIMetadataResponse, kind: :request},
      {name: :get_container_images, input: GetContainerImagesRequest, output: GetContainerImagesResponse, kind: :request},
      {name: :get_container_log, input: GetContainerLogRequest, output: GetContainerLogResponse, kind: :request},
      {name: :get_container_service_deployments, input: GetContainerServiceDeploymentsRequest, output: GetContainerServiceDeploymentsResponse, kind: :request},
      {name: :get_container_service_metric_data, input: GetContainerServiceMetricDataRequest, output: GetContainerServiceMetricDataResponse, kind: :request},
      {name: :get_container_service_powers, input: GetContainerServicePowersRequest, output: GetContainerServicePowersResponse, kind: :request},
      {name: :get_container_services, input: GetContainerServicesRequest, output: ContainerServicesListResponse, kind: :request},
      {name: :get_cost_estimate, input: GetCostEstimateRequest, output: GetCostEstimateResponse, kind: :request},
      {name: :get_disk, input: GetDiskRequest, output: GetDiskResponse, kind: :request},
      {name: :get_disks, input: GetDisksRequest, output: GetDisksResponse, kind: :request},
      {name: :get_disk_snapshot, input: GetDiskSnapshotRequest, output: GetDiskSnapshotResponse, kind: :request},
      {name: :get_disk_snapshots, input: GetDiskSnapshotsRequest, output: GetDiskSnapshotsResponse, kind: :request},
      {name: :get_distribution_bundles, input: GetDistributionBundlesRequest, output: GetDistributionBundlesResponse, kind: :request},
      {name: :get_distribution_latest_cache_reset, input: GetDistributionLatestCacheResetRequest, output: GetDistributionLatestCacheResetResponse, kind: :request},
      {name: :get_distribution_metric_data, input: GetDistributionMetricDataRequest, output: GetDistributionMetricDataResponse, kind: :request},
      {name: :get_distributions, input: GetDistributionsRequest, output: GetDistributionsResponse, kind: :request},
      {name: :get_domain, input: GetDomainRequest, output: GetDomainResponse, kind: :request},
      {name: :get_domains, input: GetDomainsRequest, output: GetDomainsResponse, kind: :request},
      {name: :get_export_snapshot_records, input: GetExportSnapshotRecordsRequest, output: GetExportSnapshotRecordsResponse, kind: :request},
      {name: :get_instance, input: GetInstanceRequest, output: GetInstanceResponse, kind: :request},
      {name: :get_instance_access_details, input: GetInstanceAccessDetailsRequest, output: GetInstanceAccessDetailsResponse, kind: :request},
      {name: :get_instance_metric_data, input: GetInstanceMetricDataRequest, output: GetInstanceMetricDataResponse, kind: :request},
      {name: :get_instance_port_states, input: GetInstancePortStatesRequest, output: GetInstancePortStatesResponse, kind: :request},
      {name: :get_instances, input: GetInstancesRequest, output: GetInstancesResponse, kind: :request},
      {name: :get_instance_snapshot, input: GetInstanceSnapshotRequest, output: GetInstanceSnapshotResponse, kind: :request},
      {name: :get_instance_snapshots, input: GetInstanceSnapshotsRequest, output: GetInstanceSnapshotsResponse, kind: :request},
      {name: :get_instance_state, input: GetInstanceStateRequest, output: GetInstanceStateResponse, kind: :request},
      {name: :get_key_pair, input: GetKeyPairRequest, output: GetKeyPairResponse, kind: :request},
      {name: :get_key_pairs, input: GetKeyPairsRequest, output: GetKeyPairsResponse, kind: :request},
      {name: :get_load_balancer, input: GetLoadBalancerRequest, output: GetLoadBalancerResponse, kind: :request},
      {name: :get_load_balancer_metric_data, input: GetLoadBalancerMetricDataRequest, output: GetLoadBalancerMetricDataResponse, kind: :request},
      {name: :get_load_balancers, input: GetLoadBalancersRequest, output: GetLoadBalancersResponse, kind: :request},
      {name: :get_load_balancer_tls_certificates, input: GetLoadBalancerTlsCertificatesRequest, output: GetLoadBalancerTlsCertificatesResponse, kind: :request},
      {name: :get_load_balancer_tls_policies, input: GetLoadBalancerTlsPoliciesRequest, output: GetLoadBalancerTlsPoliciesResponse, kind: :request},
      {name: :get_operation, input: GetOperationRequest, output: GetOperationResponse, kind: :request},
      {name: :get_operations, input: GetOperationsRequest, output: GetOperationsResponse, kind: :request},
      {name: :get_operations_for_resource, input: GetOperationsForResourceRequest, output: GetOperationsForResourceResponse, kind: :request},
      {name: :get_profile, input: GetProfileRequest, output: GetProfileResponse, kind: :request},
      {name: :get_regions, input: GetRegionsRequest, output: GetRegionsResponse, kind: :request},
      {name: :get_relational_database, input: GetRelationalDatabaseRequest, output: GetRelationalDatabaseResponse, kind: :request},
      {name: :get_relational_database_blueprints, input: GetRelationalDatabaseBlueprintsRequest, output: GetRelationalDatabaseBlueprintsResponse, kind: :request},
      {name: :get_relational_database_bundles, input: GetRelationalDatabaseBundlesRequest, output: GetRelationalDatabaseBundlesResponse, kind: :request},
      {name: :get_relational_database_events, input: GetRelationalDatabaseEventsRequest, output: GetRelationalDatabaseEventsResponse, kind: :request},
      {name: :get_relational_database_log_events, input: GetRelationalDatabaseLogEventsRequest, output: GetRelationalDatabaseLogEventsResponse, kind: :request},
      {name: :get_relational_database_log_streams, input: GetRelationalDatabaseLogStreamsRequest, output: GetRelationalDatabaseLogStreamsResponse, kind: :request},
      {name: :get_relational_database_master_user_password, input: GetRelationalDatabaseMasterUserPasswordRequest, output: GetRelationalDatabaseMasterUserPasswordResponse, kind: :request},
      {name: :get_relational_database_metric_data, input: GetRelationalDatabaseMetricDataRequest, output: GetRelationalDatabaseMetricDataResponse, kind: :request},
      {name: :get_relational_database_parameters, input: GetRelationalDatabaseParametersRequest, output: GetRelationalDatabaseParametersResponse, kind: :request},
      {name: :get_relational_databases, input: GetRelationalDatabasesRequest, output: GetRelationalDatabasesResponse, kind: :request},
      {name: :get_relational_database_snapshot, input: GetRelationalDatabaseSnapshotRequest, output: GetRelationalDatabaseSnapshotResponse, kind: :request},
      {name: :get_relational_database_snapshots, input: GetRelationalDatabaseSnapshotsRequest, output: GetRelationalDatabaseSnapshotsResponse, kind: :request},
      {name: :get_setup_history, input: GetSetupHistoryRequest, output: GetSetupHistoryResponse, kind: :request},
      {name: :get_static_ip, input: GetStaticIpRequest, output: GetStaticIpResponse, kind: :request},
      {name: :get_static_ips, input: GetStaticIpsRequest, output: GetStaticIpsResponse, kind: :request},
      {name: :get_subdomains, input: GetSubdomainsRequest, output: GetSubdomainsResponse, kind: :request},
      {name: :import_key_pair, input: ImportKeyPairRequest, output: ImportKeyPairResponse, kind: :request},
      {name: :is_vpc_peered, input: IsVpcPeeredRequest, output: IsVpcPeeredResponse, kind: :request},
      {name: :open_instance_public_ports, input: OpenInstancePublicPortsRequest, output: OpenInstancePublicPortsResponse, kind: :request},
      {name: :peer_vpc, input: PeerVpcRequest, output: PeerVpcResponse, kind: :request},
      {name: :put_alarm, input: PutAlarmRequest, output: PutAlarmResponse, kind: :request},
      {name: :put_instance_public_ports, input: PutInstancePublicPortsRequest, output: PutInstancePublicPortsResponse, kind: :request},
      {name: :reboot_instance, input: RebootInstanceRequest, output: RebootInstanceResponse, kind: :request},
      {name: :reboot_relational_database, input: RebootRelationalDatabaseRequest, output: RebootRelationalDatabaseResponse, kind: :request},
      {name: :register_container_image, input: RegisterContainerImageRequest, output: RegisterContainerImageResponse, kind: :request},
      {name: :release_static_ip, input: ReleaseStaticIpRequest, output: ReleaseStaticIpResponse, kind: :request},
      {name: :reset_distribution_cache, input: ResetDistributionCacheRequest, output: ResetDistributionCacheResponse, kind: :request},
      {name: :send_contact_method_verification, input: SendContactMethodVerificationRequest, output: SendContactMethodVerificationResponse, kind: :request},
      {name: :set_ip_address_type, input: SetIpAddressTypeRequest, output: SetIpAddressTypeResponse, kind: :request},
      {name: :set_resource_access_for_bucket, input: SetResourceAccessForBucketRequest, output: SetResourceAccessForBucketResponse, kind: :request},
      {name: :setup_instance_https, input: SetupInstanceHttpsRequest, output: SetupInstanceHttpsResponse, kind: :request},
      {name: :start_gui_session, input: StartGUISessionRequest, output: StartGUISessionResponse, kind: :request},
      {name: :start_instance, input: StartInstanceRequest, output: StartInstanceResponse, kind: :request},
      {name: :start_relational_database, input: StartRelationalDatabaseRequest, output: StartRelationalDatabaseResponse, kind: :request},
      {name: :stop_gui_session, input: StopGUISessionRequest, output: StopGUISessionResponse, kind: :request},
      {name: :stop_instance, input: StopInstanceRequest, output: StopInstanceResponse, kind: :request},
      {name: :stop_relational_database, input: StopRelationalDatabaseRequest, output: StopRelationalDatabaseResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_alarm, input: TestAlarmRequest, output: TestAlarmResponse, kind: :request},
      {name: :unpeer_vpc, input: UnpeerVpcRequest, output: UnpeerVpcResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_bucket, input: UpdateBucketRequest, output: UpdateBucketResponse, kind: :request},
      {name: :update_bucket_bundle, input: UpdateBucketBundleRequest, output: UpdateBucketBundleResponse, kind: :request},
      {name: :update_container_service, input: UpdateContainerServiceRequest, output: UpdateContainerServiceResponse, kind: :request},
      {name: :update_distribution, input: UpdateDistributionRequest, output: UpdateDistributionResponse, kind: :request},
      {name: :update_distribution_bundle, input: UpdateDistributionBundleRequest, output: UpdateDistributionBundleResponse, kind: :request},
      {name: :update_domain_entry, input: UpdateDomainEntryRequest, output: UpdateDomainEntryResponse, kind: :request},
      {name: :update_instance_metadata_options, input: UpdateInstanceMetadataOptionsRequest, output: UpdateInstanceMetadataOptionsResponse, kind: :request},
      {name: :update_load_balancer_attribute, input: UpdateLoadBalancerAttributeRequest, output: UpdateLoadBalancerAttributeResponse, kind: :request},
      {name: :update_relational_database, input: UpdateRelationalDatabaseRequest, output: UpdateRelationalDatabaseResponse, kind: :request},
      {name: :update_relational_database_parameters, input: UpdateRelationalDatabaseParametersRequest, output: UpdateRelationalDatabaseParametersResponse, kind: :request},
      {name: :update_subdomain_association, input: UpdateSubdomainAssociationRequest, output: UpdateSubdomainAssociationResponse, kind: :request},
    }
  end
end
