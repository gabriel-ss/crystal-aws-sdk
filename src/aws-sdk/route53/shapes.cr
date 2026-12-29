require "../core/macros/aws_enum"

module AWS::Route53
  # Specifies the location that an AZ-affinity resource record set answers
  # DNS queries from. For the location types, from most to least specific,
  # see `LocationType`. A query matches a location when Route 53 VPC
  # Resolver reports that the query came from an Availability Zone (AZ) in
  # that location. If Route 53 doesn't know which AZ a query came from, the
  # query matches only the record for the `Global` location type.
  # AZ-affinity routing chooses which record to return. It doesn't restrict
  # which clients can get a record. You must specify both `LocationType` and
  # `LocationId`.
  #
  # To have Route 53 fall back to a less specific location when a resource
  # is unhealthy, associate a health check with each record, or set
  # `EvaluateTargetHealth` to `true` for alias records. If every record that
  # matches a query is unhealthy, Route 53 responds with the most specific
  # one.
  class AZAffinity
    # The level of the location that `LocationId` identifies. Valid values,
    # from most to least specific:
    #
    # - `AvailabilityZone`: A single Availability Zone.
    # - `AvailabilityZoneGroup`: A Zone Group, which is a group of
    #   Availability Zones in an Amazon Web Services Region.
    # - `Region`: An entire Amazon Web Services Region.
    # - `Partition`: An entire Amazon Web Services partition.
    # - `Global`: All locations.
    #
    # We recommend that you create a record for the `Global` location type
    # so that every query gets an answer. Route 53 responds with it when a
    # query matches no more specific record, or when it's the only healthy
    # record that matches. Without a `Global` record, Route 53 returns a
    # "no answer" response to queries that don't match any other record.
    @location_type : (AWS::Route53::AZAffinityLocationType | ::String)? = nil
    define_field_accessors(location_type, (AWS::Route53::AZAffinityLocationType | ::String))

    # The ID of the location. You can specify only generally available
    # Availability Zones and Zone Groups. Zone Group, Region, and partition
    # IDs must belong to a partition that you can use. Specify the ID in
    # lowercase, in the format that corresponds to `LocationType`:
    #
    # - For `AvailabilityZone`, the Availability Zone ID (not the
    #   Availability Zone name or a Local Zone ID), such as `use1-az1`.
    # - For `AvailabilityZoneGroup`, the Zone Group that an Availability
    #   Zone belongs to (not a Local Zone group), such as `us-east-1-zg-1`.
    # - For `Region`, the Region code, such as `us-east-1`.
    # - For `Partition`, the partition name, such as `aws`.
    # - For `Global`, the value `global`.
    @location_id : ::String? = nil
    define_field_accessors(location_id, ::String)

    def initialize(
      @location_type : (AWS::Route53::AZAffinityLocationType | ::String)? = nil,
      @location_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "AZAffinity") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_location_type : (AWS::Route53::AZAffinityLocationType | ::String)? = nil
      __var_location_id : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "LocationType" then __var_location_type = (__enum_v = AWS::Core::XML.read_text(reader); AZAffinityLocationType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(AZAffinityLocationType, __enum_v))
        when "LocationId"   then __var_location_id = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_location_type,
        __var_location_id,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @location_type.try do |__value|
          builder.element("LocationType") { builder.text(__value.to_s) }
        end
        @location_id.try do |__value|
          builder.element("LocationId") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::AZAffinityLocationType, AZAffinityLocationType,
    {AvailabilityZone, "AvailabilityZone", ""},
    {AvailabilityZoneGroup, "AvailabilityZoneGroup", ""},
    {Region, "Region", ""},
    {Partition, "Partition", ""},
    {Global, "Global", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::AcceleratedRecoveryStatus, AcceleratedRecoveryStatus,
    {Enabling, "ENABLING", ""},
    {EnableFailed, "ENABLE_FAILED", ""},
    {EnablingHostedZoneLocked, "ENABLING_HOSTED_ZONE_LOCKED", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {DisableFailed, "DISABLE_FAILED", ""},
    {Disabled, "DISABLED", ""},
    {DisablingHostedZoneLocked, "DISABLING_HOSTED_ZONE_LOCKED", ""},
  )

  # A complex type that contains the type of limit that you specified in the
  # request and 			the current value for that limit.
  class AccountLimit
    # **Required.**
    # The limit that you requested. Valid values include the following:
    #
    # - **MAX_HEALTH_CHECKS_BY_OWNER**: The maximum number of health checks
    #   that you can create using the current account.
    # - **MAX_HEALTH_CHECK_SOURCES_BY_OWNER**: The maximum number of health
    #   check sources that you can create using the current account.
    # - **MAX_HOSTED_ZONES_BY_OWNER**: The maximum number of hosted zones
    #   that you can create using the current account.
    # - **MAX_REUSABLE_DELEGATION_SETS_BY_OWNER**: The maximum number of
    #   reusable delegation sets that you can create using the current
    #   account.
    # - **MAX_TRAFFIC_POLICIES_BY_OWNER**: The maximum number of traffic
    #   policies that you can create using the current account.
    # - **MAX_TRAFFIC_POLICY_INSTANCES_BY_OWNER**: The maximum number of
    #   traffic policy instances that you can create using the current
    #   account. (Traffic policy instances are referred to as traffic flow
    #   policy records in the Amazon Route 53 console.)
    @type_ : (AWS::Route53::AccountLimitType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::AccountLimitType | ::String))

    # **Required.**
    # The current value for the limit that is specified by
    # [Type](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AccountLimit.html#Route53-Type-AccountLimit-Type).
    @value : ::Int64? = nil
    define_field_accessors(value, ::Int64)

    def initialize(
      @type_ : (AWS::Route53::AccountLimitType | ::String)? = nil,
      @value : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @value = 0 if @value.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_type_ : (AWS::Route53::AccountLimitType | ::String)? = nil
      __var_value : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Type"  then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); AccountLimitType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(AccountLimitType, __enum_v))
        when "Value" then __var_value = AWS::Core::XML.read_i64(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_type_,
        __var_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @value.try do |__value|
          builder.element("Value") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::AccountLimitType, AccountLimitType,
    {MaxHealthChecksByOwner, "MAX_HEALTH_CHECKS_BY_OWNER", ""},
    {MaxHostedZonesByOwner, "MAX_HOSTED_ZONES_BY_OWNER", ""},
    {MaxTrafficPolicyInstancesByOwner, "MAX_TRAFFIC_POLICY_INSTANCES_BY_OWNER", ""},
    {MaxReusableDelegationSetsByOwner, "MAX_REUSABLE_DELEGATION_SETS_BY_OWNER", ""},
    {MaxTrafficPoliciesByOwner, "MAX_TRAFFIC_POLICIES_BY_OWNER", ""},
    {MaxHealthCheckSourcesByOwner, "MAX_HEALTH_CHECK_SOURCES_BY_OWNER", ""},
  )

  class ActivateKeySigningKeyRequest
    # **Required.**
    # A unique string used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A string used to identify a key-signing key (KSK). `Name` can include
    # 			numbers, letters, and underscores (_). `Name` must be unique for
    # each 			key-signing key in the same hosted zone.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ActivateKeySigningKeyRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("ActivateKeySigningKeyRequest", "name") if @name.nil?
    end

    def make_xml_body(root_name : ::String = "ActivateKeySigningKeyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ActivateKeySigningKeyResponse
    # **Required.**
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that identifies the CloudWatch alarm that you want Amazon
  # Route 53 			health checkers to use to determine whether the specified
  # health check is 			healthy.
  class AlarmIdentifier
    # **Required.**
    # For the CloudWatch alarm that you want Route 53 health checkers to use
    # to determine 			whether this health check is healthy, the region that
    # the alarm was created in.
    #
    # For the current list of CloudWatch regions, see [Amazon CloudWatch
    # endpoints and
    # 				quotas](https://docs.aws.amazon.com/general/latest/gr/cw_region.html)
    # in the *Amazon Web Services General 			Reference*.
    @region : (AWS::Route53::CloudWatchRegion | ::String)? = nil
    define_field_accessors(region, (AWS::Route53::CloudWatchRegion | ::String))

    # **Required.**
    # The name of the CloudWatch alarm that you want Amazon Route 53 health
    # checkers to use 			to determine whether this health check is healthy.
    #
    # **Note:**
    #
    # Route 53 supports CloudWatch alarms with the following features:
    #
    # - Standard-resolution metrics. High-resolution metrics aren't
    #   supported. For more information, see [High-Resolution
    #   Metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/publishingMetrics.html#high-resolution-metrics)
    #   in the *Amazon CloudWatch User Guide*.
    # - Statistics: Average, Minimum, Maximum, Sum, and SampleCount.
    #   Extended statistics aren't supported.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @region : (AWS::Route53::CloudWatchRegion | ::String)? = nil,
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("AlarmIdentifier", "region") if @region.nil?
      raise ::AWS::MissingRequiredFieldError.new("AlarmIdentifier", "name") if @name.nil?
    end

    def correct_required_defaults! : Nil
      @name = "" if @name.nil?
    end

    def make_xml_body(root_name : ::String = "AlarmIdentifier") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_region : (AWS::Route53::CloudWatchRegion | ::String)? = nil
      __var_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Region" then __var_region = (__enum_v = AWS::Core::XML.read_text(reader); CloudWatchRegion.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(CloudWatchRegion, __enum_v))
        when "Name"   then __var_name = AWS::Core::XML.read_text(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_region,
        __var_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @region.try do |__value|
          builder.element("Region") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # *Alias resource record sets only:* Information about the Amazon Web
  # Services resource, such as a CloudFront distribution or an Amazon S3
  # bucket, that 			you want to route traffic to.
  #
  # When creating resource record sets for a private hosted zone, note the
  # 			following:
  #
  # - For information about creating failover resource record sets in a
  #   private hosted zone, see [Configuring Failover in a Private Hosted
  #   Zone](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-private-hosted-zones.html).
  class AliasTarget
    # **Required.**
    # *Alias resource records sets only*: The value used depends on where
    # 			you want to route traffic:
    #
    # Amazon API Gateway custom regional APIs and edge-optimized APIs
    #
    # Specify the hosted zone ID for your API. You can get the applicable
    # value 						using the CLI command
    # [get-domain-names](https://docs.aws.amazon.com/cli/latest/reference/apigateway/get-domain-names.html):
    #
    # - For regional APIs, specify the value of `regionalHostedZoneId`.
    # - For edge-optimized APIs, specify the value of
    #   `distributionHostedZoneId`.
    #
    # Amazon Virtual Private Cloud interface VPC endpoint
    #
    # Specify the hosted zone ID for your interface endpoint. You can get
    # the 						value of `HostedZoneId` using the CLI command
    # 							[describe-vpc-endpoints](https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-vpc-endpoints.html).
    #
    # CloudFront distribution
    #
    # Specify `Z2FDTNDATAQYW2`.
    #
    # **Note:**
    #
    # Alias resource record sets for CloudFront can't be created in a
    # 							private zone.
    #
    # Elastic Beanstalk environment
    #
    # Specify the hosted zone ID for the region that you created the
    # environment in. The 						environment must have a regionalized
    # subdomain. For a list of regions and 						the corresponding hosted
    # zone IDs, see [Elastic Beanstalk 							endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/elasticbeanstalk.html)
    # in the *Amazon Web Services 							General Reference*.
    #
    # ELB load balancer
    #
    # Specify the value of the hosted zone ID for the load balancer. Use the
    # 						following methods to get the hosted zone ID:
    #
    # - [Elastic Load Balancing endpoints and
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/elb.html)
    #   topic in the *Amazon Web Services General Reference*: Use the value
    #   that corresponds with the region that you created your load balancer
    #   in. Note that there are separate columns for Application and Classic
    #   Load Balancers and for Network Load Balancers.
    # - **Amazon Web Services Management Console**: Go to the Amazon EC2
    #   page, choose **Load Balancers** in the navigation pane, select the
    #   load balancer, and get the value of the **Hosted zone** field on the
    #   **Description** tab.
    # - **Elastic Load Balancing API**: Use `DescribeLoadBalancers` to get
    #   the applicable value. For more information, see the applicable
    #   guide: Classic Load Balancers: Use
    #   [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/2012-06-01/APIReference/API_DescribeLoadBalancers.html)
    #   to get the value of `CanonicalHostedZoneNameId`.
    # - Application and Network Load Balancers: Use
    #   [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeLoadBalancers.html)
    #   to get the value of `CanonicalHostedZoneId`.
    #
    # **CLI**: Use 									`describe-load-balancers` to get the applicable
    # 								value. For more information, see the applicable guide:
    #
    # - Classic Load Balancers: Use
    #   [describe-load-balancers](http://docs.aws.amazon.com/cli/latest/reference/elb/describe-load-balancers.html)
    #   to get the value of `CanonicalHostedZoneNameId`.
    # - Application and Network Load Balancers: Use
    #   [describe-load-balancers](http://docs.aws.amazon.com/cli/latest/reference/elbv2/describe-load-balancers.html)
    #   to get the value of `CanonicalHostedZoneId`.
    #
    # Global Accelerator accelerator
    #
    # Specify `Z2BJ6XQ5FK7U4H`.
    #
    # An Amazon S3 bucket configured as a static website
    #
    # Specify the hosted zone ID for the region that you created the bucket
    # in. 						For more information about valid values, see the table
    # [Amazon S3 							Website
    # Endpoints](https://docs.aws.amazon.com/general/latest/gr/s3.html#s3_website_region_endpoints)
    # in the *Amazon Web Services General 							Reference*.
    #
    # Another Route 53 resource record set in your hosted zone
    #
    # Specify the hosted zone ID of your hosted zone. (An alias resource
    # record 						set can't reference a resource record set in a different
    # hosted 						zone.)
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # *Alias resource record sets only:* The value that you specify
    # 			depends on where you want to route queries:
    #
    # Amazon API Gateway custom regional APIs and edge-optimized APIs
    #
    # Specify the applicable domain name for your API. You can get the
    # 						applicable value using the CLI command
    # [get-domain-names](https://docs.aws.amazon.com/cli/latest/reference/apigateway/get-domain-names.html):
    #
    # - For regional APIs, specify the value of `regionalDomainName`.
    # - For edge-optimized APIs, specify the value of
    #   `distributionDomainName`. This is the name of the associated
    #   CloudFront distribution, such as `da1b2c3d4e5.cloudfront.net`.
    #
    # **Note:**
    #
    # The name of the record that you're creating must match a custom domain
    # 							name for your API, such as `api.example.com`.
    #
    # Amazon Virtual Private Cloud interface VPC endpoint
    #
    # Enter the API endpoint for the interface endpoint, such as
    # 							`vpce-123456789abcdef01-example-us-east-1a.elasticloadbalancing.us-east-1.vpce.amazonaws.com`.
    # 						For edge-optimized APIs, this is the domain name for the
    # corresponding 						CloudFront distribution. You can get the value of
    # `DnsName` using 						the CLI command
    # [describe-vpc-endpoints](https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-vpc-endpoints.html).
    #
    # CloudFront distribution
    #
    # Specify the domain name that CloudFront assigned when you created your
    # 						distribution.
    #
    # Your CloudFront distribution must include an alternate domain name
    # that 						matches the name of the resource record set. For example,
    # if the name of the 						resource record set is *acme.example.com*,
    # your 						CloudFront distribution must include *acme.example.com*
    # 						as one of the alternate domain names. For more information, see
    # [Using Alternate 							Domain Names
    # (CNAMEs)](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/CNAMEs.html)
    # in the *Amazon CloudFront 							Developer Guide*.
    #
    # You can't create a resource record set in a private hosted zone to
    # route 						traffic to a CloudFront distribution.
    #
    # **Note:**
    #
    # For failover alias records, you can't specify a CloudFront
    # 							distribution for both the primary and secondary records. A
    # distribution 							must include an alternate domain name that matches
    # the name of the 							record. However, the primary and secondary
    # records have the same name, 							and you can't include the same
    # alternate domain name in more than one 							distribution.
    #
    # Elastic Beanstalk environment
    #
    # If the domain name for your Elastic Beanstalk environment includes the
    # 						region that you deployed the environment in, you can create an
    # alias record 						that routes traffic to the environment. For
    # example, the domain name
    # 								`my-environment.us-west-2.elasticbeanstalk.com` 						is a
    # regionalized domain name.
    #
    # **Important:**
    #
    # For environments that were created before early 2016, the domain name
    # 							doesn't include the region. To route traffic to these
    # environments, you 							must create a CNAME record instead of an
    # alias record. Note that you 							can't create a CNAME record for the
    # root domain name. For example, if 							your domain name is
    # example.com, you can create a record that routes 							traffic for
    # acme.example.com to your Elastic Beanstalk environment, but 							you
    # can't create a record that routes traffic for example.com to your
    # 							Elastic Beanstalk environment.
    #
    # For Elastic Beanstalk environments that have regionalized subdomains,
    # 						specify the `CNAME` attribute for the environment. You can use
    # 						the following methods to get the value of the CNAME attribute:
    #
    # - *Amazon Web Services Management Console*: For information about how
    #   to get the value by using the console, see [Using Custom Domains
    #   with Elastic
    #   Beanstalk](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/customdomains.html)
    #   in the *Elastic Beanstalk Developer Guide*.
    # - *Elastic Beanstalk API*: Use the `DescribeEnvironments` action to
    #   get the value of the `CNAME` attribute. For more information, see
    #   [DescribeEnvironments](https://docs.aws.amazon.com/elasticbeanstalk/latest/api/API_DescribeEnvironments.html)
    #   in the *Elastic Beanstalk API Reference*.
    # - *CLI*: Use the `describe-environments` command to get the value of
    #   the `CNAME` attribute. For more information, see
    #   [describe-environments](https://docs.aws.amazon.com/cli/latest/reference/elasticbeanstalk/describe-environments.html)
    #   in the *CLI Command Reference*.
    #
    # ELB load balancer
    #
    # Specify the DNS name that is associated with the load balancer. Get
    # the 						DNS name by using the Amazon Web Services Management
    # Console, the ELB API, or the CLI.
    #
    # - **Amazon Web Services Management Console**: Go to the EC2 page,
    #   choose **Load Balancers** in the navigation pane, choose the load
    #   balancer, choose the **Description** tab, and get the value of the
    #   **DNS name** field. If you're routing traffic to a Classic Load
    #   Balancer, get the value that begins with **dualstack**. If you're
    #   routing traffic to another type of load balancer, get the value that
    #   applies to the record type, A or AAAA.
    # - **Elastic Load Balancing API**: Use `DescribeLoadBalancers` to get
    #   the value of `DNSName`. For more information, see the applicable
    #   guide: Classic Load Balancers:
    #   [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/2012-06-01/APIReference/API_DescribeLoadBalancers.html)
    # - Application and Network Load Balancers:
    #   [DescribeLoadBalancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_DescribeLoadBalancers.html)
    #
    # **CLI**: Use 									`describe-load-balancers` to get the value of
    # 									`DNSName`. For more information, see the applicable
    # 								guide:
    #
    # - Classic Load Balancers:
    #   [describe-load-balancers](http://docs.aws.amazon.com/cli/latest/reference/elb/describe-load-balancers.html)
    # - Application and Network Load Balancers:
    #   [describe-load-balancers](http://docs.aws.amazon.com/cli/latest/reference/elbv2/describe-load-balancers.html)
    #
    # Global Accelerator accelerator
    #
    # Specify the DNS name for your accelerator:
    #
    # - **Global Accelerator API:** To get the DNS name, use
    #   [DescribeAccelerator](https://docs.aws.amazon.com/global-accelerator/latest/api/API_DescribeAccelerator.html).
    # - **CLI:** To get the DNS name, use
    #   [describe-accelerator](https://docs.aws.amazon.com/cli/latest/reference/globalaccelerator/describe-accelerator.html).
    #
    # Amazon S3 bucket that is configured as a static website
    #
    # Specify the domain name of the Amazon S3 website endpoint that you
    # created 						the bucket in, for example,
    # `s3-website.us-east-2.amazonaws.com`. 						For more information about
    # valid values, see the table [Amazon S3 							Website
    # Endpoints](https://docs.aws.amazon.com/general/latest/gr/s3.html#s3_website_region_endpoints)
    # in the *Amazon Web Services General 							Reference*. For more
    # information about using S3 buckets for 						websites, see [Getting
    # Started 							with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/getting-started.html)
    # in the *Amazon Route 53 Developer 							Guide.*
    #
    # Another Route 53 resource record set
    #
    # Specify the value of the `Name` element for a resource record
    # 						set in the current hosted zone.
    #
    # **Note:**
    #
    # If you're creating an alias record that has the same name as the
    # 							hosted zone (known as the zone apex), you can't specify the
    # domain name 							for a record for which the value of `Type` is
    # 								`CNAME`. This is because the alias record must have the
    # 							same type as the record that you're routing traffic to, and
    # creating a 							CNAME record for the zone apex isn't supported even
    # for an alias 							record.
    @dns_name : ::String? = nil
    define_field_accessors(dns_name, ::String)

    # **Required.**
    # *Applies only to alias, az-affinity alias, failover alias, geolocation
    # 				alias, latency alias, and weighted alias resource record sets:*
    # When 				`EvaluateTargetHealth` is `true`, an alias resource record
    # set 			inherits the health of the referenced Amazon Web Services
    # resource, such as an ELB load 			balancer or another resource record
    # set in the hosted zone.
    #
    # Note the following:
    #
    # CloudFront distributions
    #
    # You can't set `EvaluateTargetHealth` to `true` when 						the alias
    # target is a CloudFront distribution.
    #
    # Elastic Beanstalk environments that have regionalized subdomains
    #
    # If you specify an Elastic Beanstalk environment in `DNSName` 						and
    # the environment contains an ELB load balancer, Elastic Load Balancing
    # 						routes queries only to the healthy Amazon EC2 instances that are
    # registered 						with the load balancer. (An environment automatically
    # contains an ELB load 						balancer if it includes more than one
    # Amazon EC2 instance.) If you set 							`EvaluateTargetHealth` to
    # `true` and either no 						Amazon EC2 instances are healthy or the
    # load balancer itself is unhealthy, 						Route 53 routes queries to
    # other available resources that are healthy, if 						any.
    #
    # If the environment contains a single Amazon EC2 instance, there are no
    # 						special requirements.
    #
    # ELB load balancers
    #
    # Health checking behavior depends on the type of load balancer:
    #
    # - **Classic Load Balancers**: If you specify an ELB Classic Load
    #   Balancer in `DNSName`, Elastic Load Balancing routes queries only to
    #   the healthy Amazon EC2 instances that are registered with the load
    #   balancer. If you set `EvaluateTargetHealth` to `true` and either no
    #   EC2 instances are healthy or the load balancer itself is unhealthy,
    #   Route 53 routes queries to other resources.
    # - **Application and Network Load Balancers**: If you specify an ELB
    #   Application or Network Load Balancer and you set
    #   `EvaluateTargetHealth` to `true`, Route 53 routes queries to the
    #   load balancer based on the health of the target groups that are
    #   associated with the load balancer: For an Application or Network
    #   Load Balancer to be considered healthy, every target group that
    #   contains targets must contain at least one healthy target. If any
    #   target group contains only unhealthy targets, the load balancer is
    #   considered unhealthy, and Route 53 routes queries to other
    #   resources.
    # - A target group that has no registered targets is considered
    #   unhealthy.
    #
    # **Note:**
    #
    # When you create a load balancer, you configure settings for Elastic
    # 							Load Balancing health checks; they're not Route 53 health
    # checks, but 							they perform a similar function. Do not create
    # Route 53 health checks 							for the EC2 instances that you register
    # with an ELB load balancer.
    #
    # API Gateway APIs
    #
    # There are no special requirements for setting
    # 							`EvaluateTargetHealth` to `true` when the alias 						target is
    # an API Gateway API. However, because API Gateway is highly
    # 						available by design, `EvaluateTargetHealth` provides no
    # 						operational benefit and [Route 53 health
    # 							checks](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # are recommended instead for failover scenarios.
    #
    # S3 buckets
    #
    # There are no special requirements for setting
    # 							`EvaluateTargetHealth` to `true` when the alias 						target is
    # an S3 bucket. However, because S3 buckets are highly available by
    # 						design, `EvaluateTargetHealth` provides no operational benefit
    # 						and [Route 53 health
    # 							checks](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # are recommended instead for failover scenarios.
    #
    # VPC interface endpoints
    #
    # There are no special requirements for setting
    # 							`EvaluateTargetHealth` to `true` when the alias 						target is
    # a VPC interface endpoint. However, because VPC interface endpoints
    # 						are highly available by design, `EvaluateTargetHealth` provides
    # 						no operational benefit and [Route 53 health
    # 							checks](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # are recommended instead for failover scenarios.
    #
    # Other records in the same hosted zone
    #
    # If the Amazon Web Services resource that you specify in
    # 							`DNSName` is a record or a group of records (for example, a
    # 						group of weighted records) but is not another alias record, we
    # recommend 						that you associate a health check with all of the
    # records in the alias 						target. For more information, see [What
    # Happens When You Omit Health
    # Checks?](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-complex-configs.html#dns-failover-complex-configs-hc-omitting)
    # in the 							*Amazon Route 53 Developer Guide*.
    #
    # **Note:**
    #
    # While `EvaluateTargetHealth` can be set to `true` for highly
    # 				available Amazon Web Services services (such as S3 buckets, VPC
    # interface endpoints, 				and API Gateway), these services are designed
    # for high availability and rarely 				experience outages that would be
    # detected by this feature. For failover scenarios 				with these
    # services, consider using [Route 53 health
    # 					checks](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # that monitor your application's ability to access the service
    # 				instead.
    #
    # For more information and examples, see [Amazon Route 53 Health Checks
    # 				and DNS
    # Failover](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # in the *Amazon Route 53 Developer 			Guide*.
    @evaluate_target_health : ::Bool? = false
    define_field_accessors(evaluate_target_health, ::Bool)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @dns_name : ::String? = nil,
      @evaluate_target_health : ::Bool? = false,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("AliasTarget", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("AliasTarget", "dns_name") if @dns_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("AliasTarget", "evaluate_target_health") if @evaluate_target_health.nil?
    end

    def correct_required_defaults! : Nil
      @hosted_zone_id = "" if @hosted_zone_id.nil?
      @dns_name = "" if @dns_name.nil?
      @evaluate_target_health = false if @evaluate_target_health.nil?
    end

    def make_xml_body(root_name : ::String = "AliasTarget") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone_id : ::String? = nil
      __var_dns_name : ::String? = nil
      __var_evaluate_target_health : ::Bool? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZoneId"         then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "DNSName"              then __var_dns_name = AWS::Core::XML.read_text(reader)
        when "EvaluateTargetHealth" then __var_evaluate_target_health = AWS::Core::XML.read_bool(reader)
        else                             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone_id,
        __var_dns_name,
        __var_evaluate_target_health.nil? ? (false) : __var_evaluate_target_health,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @dns_name.try do |__value|
          builder.element("DNSName") { builder.text(__value.to_s) }
        end
        @evaluate_target_health.try do |__value|
          builder.element("EvaluateTargetHealth") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the request to associate
  # a VPC with a 			private hosted zone.
  class AssociateVPCWithHostedZoneRequest
    # **Required.**
    # The ID of the private hosted zone that you want to associate an Amazon
    # VPC 			with.
    #
    # Note that you can't associate a VPC with a hosted zone that doesn't
    # have an existing 			VPC association.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A complex type that contains information about the VPC that you want
    # to associate with 			a private hosted zone.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    # *Optional:* A comment about the association request.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("AssociateVPCWithHostedZoneRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("AssociateVPCWithHostedZoneRequest", "vpc") if @vpc.nil?
      @vpc.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "AssociateVPCWithHostedZoneRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @vpc.try(&.to_xml(builder, "VPC"))
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response information for the
  # 				`AssociateVPCWithHostedZone` request.
  class AssociateVPCWithHostedZoneResponse
    # **Required.**
    # A complex type that describes the changes made to your hosted zone.
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # The information for each resource record set that you want to change.
  class Change
    # **Required.**
    # The action to perform:
    #
    # - `CREATE`: Creates a resource record set that has the specified
    #   values.
    # - `DELETE`: Deletes a existing resource record set. To delete the
    #   resource record set that is associated with a traffic policy
    #   instance, use
    #   [DeleteTrafficPolicyInstance](https://docs.aws.amazon.com/Route53/latest/APIReference/API_DeleteTrafficPolicyInstance.html).
    #   Amazon Route 53 will delete the resource record set automatically.
    #   If you delete the resource record set by using
    #   `ChangeResourceRecordSets`, Route 53 doesn't automatically delete
    #   the traffic policy instance, and you'll continue to be charged for
    #   it even though it's no longer in use.
    # - `UPSERT`: If a resource record set doesn't already exist, Route 53
    #   creates it. If a resource record set does exist, Route 53 updates it
    #   with the values in the request.
    @action : (AWS::Route53::ChangeAction | ::String)? = nil
    define_field_accessors(action, (AWS::Route53::ChangeAction | ::String))

    # **Required.**
    # Information about the resource record set to create, delete, or
    # update.
    @resource_record_set : AWS::Route53::ResourceRecordSet? = nil
    define_field_accessors(resource_record_set, AWS::Route53::ResourceRecordSet)

    def initialize(
      @action : (AWS::Route53::ChangeAction | ::String)? = nil,
      @resource_record_set : AWS::Route53::ResourceRecordSet? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("Change", "action") if @action.nil?
      raise ::AWS::MissingRequiredFieldError.new("Change", "resource_record_set") if @resource_record_set.nil?
      @resource_record_set.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "Change") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_action : (AWS::Route53::ChangeAction | ::String)? = nil
      __var_resource_record_set : AWS::Route53::ResourceRecordSet? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Action"            then __var_action = (__enum_v = AWS::Core::XML.read_text(reader); ChangeAction.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeAction, __enum_v))
        when "ResourceRecordSet" then __var_resource_record_set = ResourceRecordSet.from_xml(reader)
        else                          AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_action,
        __var_resource_record_set,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @action.try do |__value|
          builder.element("Action") { builder.text(__value.to_s) }
        end
        @resource_record_set.try(&.to_xml(builder, "ResourceRecordSet"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ChangeAction, ChangeAction,
    {Create, "CREATE", ""},
    {Delete, "DELETE", ""},
    {Upsert, "UPSERT", ""},
  )

  # The information for a change request.
  class ChangeBatch
    # **Required.**
    # Information about the changes to make to the record sets.
    @changes : ::Array(AWS::Route53::Change)? = nil
    define_field_accessors(changes, ::Array(AWS::Route53::Change))

    # *Optional:* Any comments you want to include about a change batch
    # 			request.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @changes : ::Array(AWS::Route53::Change)? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ChangeBatch", "changes") if @changes.nil?
      @changes.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def correct_required_defaults! : Nil
      @changes = ::Array(AWS::Route53::Change).new if @changes.nil?
    end

    def make_xml_body(root_name : ::String = "ChangeBatch") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_changes : ::Array(AWS::Route53::Change)? = nil
      __var_comment : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Changes" then __var_changes = (([] of Change).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << Change.from_xml(reader) } })
        when "Comment" then __var_comment = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_changes,
        __var_comment,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @changes.try do |__list|
          builder.element("Changes") do
            __list.each do |__item|
              __item.to_xml(builder, "Change")
            end
          end
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A summary of one change batch in the change history of a hosted zone.
  class ChangeBatchSummary
    # **Required.**
    # The ID of the change batch. This is the same ID that
    # `ChangeResourceRecordSets` returns in `ChangeInfo/Id` and that you
    # pass to `GetChange`.
    @change_id : ::String? = nil
    define_field_accessors(change_id, ::String)

    # **Required.**
    # The Route 53 API operation that submitted the change batch:
    # `ChangeResourceRecordSets` or `CreateHostedZone`. New values might be
    # added, so ignore values that your code doesn't recognize.
    @operation : (AWS::Route53::ChangeHistoryOperation | ::String)? = nil
    define_field_accessors(operation, (AWS::Route53::ChangeHistoryOperation | ::String))

    # **Required.**
    # The date and time, in UTC, when the change batch was submitted.
    @submitted_at : ::Time? = nil
    define_field_accessors(submitted_at, ::Time)

    # **Required.**
    # The number of changes in the change batch. For `CreateHostedZone`, the
    # value is 0.
    @change_count : ::Int64? = nil
    define_field_accessors(change_count, ::Int64)

    # The Amazon Resource Name of the principal that submitted the request,
    # for example,
    # `arn:aws:sts::111122223333:assumed-role/Admin/my-session`. This
    # element is absent when Route 53 has no principal to record for the
    # change.
    @submitted_by : ::String? = nil
    define_field_accessors(submitted_by, ::String)

    # The request ID of the call that submitted the change batch. CloudTrail
    # records the same value in `requestID`, so you can use it to find the
    # CloudTrail event for the change. This element is absent when there was
    # no request.
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    # The comment that was submitted with the change batch, if any.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @change_id : ::String? = nil,
      @operation : (AWS::Route53::ChangeHistoryOperation | ::String)? = nil,
      @submitted_at : ::Time? = nil,
      @change_count : ::Int64? = nil,
      @submitted_by : ::String? = nil,
      @request_id : ::String? = nil,
      @comment : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @change_id = "" if @change_id.nil?
      @submitted_at = ::Time.unix(0) if @submitted_at.nil?
      @change_count = 0 if @change_count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_id : ::String? = nil
      __var_operation : (AWS::Route53::ChangeHistoryOperation | ::String)? = nil
      __var_submitted_at : ::Time? = nil
      __var_change_count : ::Int64? = nil
      __var_submitted_by : ::String? = nil
      __var_request_id : ::String? = nil
      __var_comment : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeId"    then __var_change_id = AWS::Core::XML.read_text(reader)
        when "Operation"   then __var_operation = (__enum_v = AWS::Core::XML.read_text(reader); ChangeHistoryOperation.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeHistoryOperation, __enum_v))
        when "SubmittedAt" then __var_submitted_at = AWS::Core::XML.read_time(reader)
        when "ChangeCount" then __var_change_count = AWS::Core::XML.read_i64(reader)
        when "SubmittedBy" then __var_submitted_by = AWS::Core::XML.read_text(reader)
        when "RequestId"   then __var_request_id = AWS::Core::XML.read_text(reader)
        when "Comment"     then __var_comment = AWS::Core::XML.read_text(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_id,
        __var_operation,
        __var_submitted_at,
        __var_change_count,
        __var_submitted_by,
        __var_request_id,
        __var_comment,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_id.try do |__value|
          builder.element("ChangeId") { builder.text(__value.to_s) }
        end
        @operation.try do |__value|
          builder.element("Operation") { builder.text(__value.to_s) }
        end
        @submitted_at.try do |__value|
          builder.element("SubmittedAt") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @change_count.try do |__value|
          builder.element("ChangeCount") { builder.text(__value.to_s) }
        end
        @submitted_by.try do |__value|
          builder.element("SubmittedBy") { builder.text(__value.to_s) }
        end
        @request_id.try do |__value|
          builder.element("RequestId") { builder.text(__value.to_s) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ChangeCidrCollectionRequest
    # **Required.**
    # The UUID of the CIDR collection to update.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # A sequential counter that Amazon Route 53 sets to 1 when you create a
    # 			collection and increments it by 1 each time you update the
    # collection.
    #
    # We recommend that you use `ListCidrCollection` to get the current
    # value of 				`CollectionVersion` for the collection that you want to
    # update, and then 			include that value with the change request. This
    # prevents Route 53 from 			overwriting an intervening update:
    #
    # - If the value in the request matches the value of `CollectionVersion`
    #   in the collection, Route 53 updates the collection.
    # - If the value of `CollectionVersion` in the collection is greater
    #   than the value in the request, the collection was changed after you
    #   got the version number. Route 53 does not update the collection, and
    #   it returns a `CidrCollectionVersionMismatch` error.
    @collection_version : ::Int64? = nil
    define_field_accessors(collection_version, ::Int64)

    # **Required.**
    # Information about changes to a CIDR collection.
    @changes : ::Array(AWS::Route53::CidrCollectionChange)? = nil
    define_field_accessors(changes, ::Array(AWS::Route53::CidrCollectionChange))

    def initialize(
      @id : ::String? = nil,
      @collection_version : ::Int64? = nil,
      @changes : ::Array(AWS::Route53::CidrCollectionChange)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ChangeCidrCollectionRequest", "id") if @id.nil?
      raise ::AWS::MissingRequiredFieldError.new("ChangeCidrCollectionRequest", "changes") if @changes.nil?
      @changes.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "ChangeCidrCollectionRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @collection_version.try do |__value|
          builder.element("CollectionVersion") { builder.text(__value.to_s) }
        end
        @changes.try do |__list|
          builder.element("Changes") do
            __list.each do |__item|
              __item.to_xml(builder, "member")
            end
          end
        end
      end
    end
  end

  class ChangeCidrCollectionResponse
    # **Required.**
    # The ID that is returned by `ChangeCidrCollection`. You can use it as
    # input to 				`GetChange` to see if a CIDR collection change has
    # propagated or 			not.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id" then __var_id = AWS::Core::XML.read_text(reader)
        else           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A Change Guardrail and its status. A Change Guardrail checks each change
  # to the records in a hosted zone, and rejects the change if the check
  # fails.
  #
  # When you submit a `ChangeResourceRecordSets` request, Route 53 checks
  # each change against every guardrail that is turned on. If a check fails,
  # Route 53 rejects the whole request and returns an error that identifies
  # the guardrail. If every check passes, Route 53 applies the changes.
  #
  # For example, suppose that `ALIAS_TARGET_CHECK` is turned on, and an
  # alias record points to `www.example.com`. If you try to delete
  # `www.example.com`, Route 53 rejects the request. To delete the record,
  # first delete or change the alias record.
  class ChangeGuardrail
    # **Required.**
    # The name of the guardrail. Valid values are the following:
    #
    # NS_FORMAT_CHECK
    #
    # This guardrail rejects an NS record whose value looks like a Route 53
    # name server but isn't one.
    #
    # NS_DELEGATION_AUTHORITY_CHECK
    #
    # This guardrail rejects an NS record that delegates a subdomain to
    # Route 53 name servers that don't host it.
    #
    # This guardrail applies only to public hosted zones.
    #
    # NS_OCCLUSION_CHECK
    #
    # This guardrail rejects a change that leaves records under a delegated
    # subdomain, where resolvers never use them.
    #
    # ALIAS_TARGET_CHECK
    #
    # This guardrail rejects deleting a record that an alias record in the
    # same hosted zone points to.
    #
    # ACTIVE_RECORD_CHECK
    #
    # This guardrail rejects deleting a record that still receives DNS
    # queries, if no other record with the same name and type remains to
    # answer them.
    #
    # ACTIVE_DELEGATION_CHECK
    #
    # This guardrail rejects deleting the NS record for a subdomain while
    # resolvers are still referred to it.
    #
    # The tier of the hosted zone determines which guardrails it includes
    # and which ones you can turn on.
    @name : (AWS::Route53::ChangeGuardrailName | ::String)? = nil
    define_field_accessors(name, (AWS::Route53::ChangeGuardrailName | ::String))

    # **Required.**
    # The status of the guardrail. Valid values are the following:
    #
    # ENABLED
    #
    # `ENABLED` means that the guardrail is turned on.
    #
    # DISABLED
    #
    # `DISABLED` means that the guardrail is turned off.
    @status : (AWS::Route53::ChangeGuardrailStatus | ::String)? = nil
    define_field_accessors(status, (AWS::Route53::ChangeGuardrailStatus | ::String))

    def initialize(
      @name : (AWS::Route53::ChangeGuardrailName | ::String)? = nil,
      @status : (AWS::Route53::ChangeGuardrailStatus | ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ChangeGuardrail", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("ChangeGuardrail", "status") if @status.nil?
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "ChangeGuardrail") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : (AWS::Route53::ChangeGuardrailName | ::String)? = nil
      __var_status : (AWS::Route53::ChangeGuardrailStatus | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Name"   then __var_name = (__enum_v = AWS::Core::XML.read_text(reader); ChangeGuardrailName.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeGuardrailName, __enum_v))
        when "Status" then __var_status = (__enum_v = AWS::Core::XML.read_text(reader); ChangeGuardrailStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeGuardrailStatus, __enum_v))
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
        __var_status,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @status.try do |__value|
          builder.element("Status") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ChangeGuardrailName, ChangeGuardrailName,
    {NsFormatCheck, "NS_FORMAT_CHECK", ""},
    {NsDelegationAuthorityCheck, "NS_DELEGATION_AUTHORITY_CHECK", ""},
    {NsOcclusionCheck, "NS_OCCLUSION_CHECK", ""},
    {AliasTargetCheck, "ALIAS_TARGET_CHECK", ""},
    {ActiveRecordCheck, "ACTIVE_RECORD_CHECK", ""},
    {ActiveDelegationCheck, "ACTIVE_DELEGATION_CHECK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::ChangeGuardrailStatus, ChangeGuardrailStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The status of Change History for the hosted zone.
  class ChangeHistoryFeature
    # Indicates whether Change History is turned on for the hosted zone.
    # Valid values are the following:
    #
    # - `ENABLED`: Change History is turned on for the hosted zone.
    # - `DISABLED`: Change History is turned off for the hosted zone.
    #
    # Route 53 turns Change History on or off when the hosted zone moves to
    # or from a tier that includes it.
    @status : (AWS::Route53::FeatureEnablement | ::String)? = nil
    define_field_accessors(status, (AWS::Route53::FeatureEnablement | ::String))

    # The earliest date and time from which you can read the change history
    # of the hosted zone. Route 53 returns this value only when `Status` is
    # `ENABLED`.
    @retention_starts_at : ::Time? = nil
    define_field_accessors(retention_starts_at, ::Time)

    def initialize(
      @status : (AWS::Route53::FeatureEnablement | ::String)? = nil,
      @retention_starts_at : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_status : (AWS::Route53::FeatureEnablement | ::String)? = nil
      __var_retention_starts_at : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Status"            then __var_status = (__enum_v = AWS::Core::XML.read_text(reader); FeatureEnablement.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FeatureEnablement, __enum_v))
        when "RetentionStartsAt" then __var_retention_starts_at = AWS::Core::XML.read_time(reader)
        else                          AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_status,
        __var_retention_starts_at,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @status.try do |__value|
          builder.element("Status") { builder.text(__value.to_s) }
        end
        @retention_starts_at.try do |__value|
          builder.element("RetentionStartsAt") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ChangeHistoryOperation, ChangeHistoryOperation,
    {CreateHostedZone, "CreateHostedZone", ""},
    {DeleteHostedZone, "DeleteHostedZone", ""},
    {ChangeResourceRecordSets, "ChangeResourceRecordSets", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::ChangeHistorySortOrder, ChangeHistorySortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # A complex type that describes change information about changes made to
  # your hosted 			zone.
  class ChangeInfo
    # **Required.**
    # This element contains an ID that you use when performing a
    # [GetChange](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetChange.html)
    # action to get 			detailed information about the change.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The current state of the request. `PENDING` indicates that this
    # request has 			not yet been applied to all Amazon Route 53 DNS
    # servers.
    @status : (AWS::Route53::ChangeStatus | ::String)? = nil
    define_field_accessors(status, (AWS::Route53::ChangeStatus | ::String))

    # **Required.**
    # The date and time that the change request was submitted in [ISO 8601
    # format](https://en.wikipedia.org/wiki/ISO_8601) and Coordinated
    # 			Universal Time (UTC). For example, the value
    # `2017-03-27T17:48:16.751Z` 			represents March 27, 2017 at
    # 17:48:16.751 UTC.
    @submitted_at : ::Time? = nil
    define_field_accessors(submitted_at, ::Time)

    # A comment you can provide.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @id : ::String? = nil,
      @status : (AWS::Route53::ChangeStatus | ::String)? = nil,
      @submitted_at : ::Time? = nil,
      @comment : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @submitted_at = ::Time.unix(0) if @submitted_at.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_status : (AWS::Route53::ChangeStatus | ::String)? = nil
      __var_submitted_at : ::Time? = nil
      __var_comment : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"          then __var_id = AWS::Core::XML.read_text(reader)
        when "Status"      then __var_status = (__enum_v = AWS::Core::XML.read_text(reader); ChangeStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeStatus, __enum_v))
        when "SubmittedAt" then __var_submitted_at = AWS::Core::XML.read_time(reader)
        when "Comment"     then __var_comment = AWS::Core::XML.read_text(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_status,
        __var_submitted_at,
        __var_comment,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @status.try do |__value|
          builder.element("Status") { builder.text(__value.to_s) }
        end
        @submitted_at.try do |__value|
          builder.element("SubmittedAt") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains change information for the resource record
  # set.
  class ChangeResourceRecordSetsRequest
    # **Required.**
    # The ID of the hosted zone that contains the resource record sets that
    # you want to 			change.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A complex type that contains an optional comment and the `Changes`
    # 			element.
    @change_batch : AWS::Route53::ChangeBatch? = nil
    define_field_accessors(change_batch, AWS::Route53::ChangeBatch)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @change_batch : AWS::Route53::ChangeBatch? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ChangeResourceRecordSetsRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("ChangeResourceRecordSetsRequest", "change_batch") if @change_batch.nil?
      @change_batch.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "ChangeResourceRecordSetsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_batch.try(&.to_xml(builder, "ChangeBatch"))
      end
    end
  end

  # A complex type containing the response for the request.
  class ChangeResourceRecordSetsResponse
    # **Required.**
    # A complex type that contains information about changes made to your
    # hosted 			zone.
    #
    # This element contains an ID that you use when performing a
    # [GetChange](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetChange.html)
    # action to get 			detailed information about the change.
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ChangeStatus, ChangeStatus,
    {Pending, "PENDING", ""},
    {Insync, "INSYNC", ""},
  )

  # A complex type that contains information about the tags that you want to
  # add, edit, or 			delete.
  class ChangeTagsForResourceRequest
    # **Required.**
    # The type of the resource.
    #
    # - The resource type for health checks is `healthcheck`.
    # - The resource type for health check sources is `healthchecksource`.
    # - The resource type for hosted zones is `hostedzone`.
    @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil
    define_field_accessors(resource_type, (AWS::Route53::TagResourceType | ::String))

    # **Required.**
    # The ID of the resource for which you want to add, change, or delete
    # tags.
    @resource_id : ::String? = nil
    define_field_accessors(resource_id, ::String)

    # A complex type that contains a list of the tags that you want to add
    # to the specified 			health check, health check source, or hosted zone
    # and/or the tags that you want to edit `Value` 			for.
    #
    # You can add a maximum of 10 tags to a health check, a health check
    # source, or a hosted zone.
    @add_tags : ::Array(AWS::Route53::Tag)? = nil
    define_field_accessors(add_tags, ::Array(AWS::Route53::Tag))

    # A complex type that contains a list of the tags that you want to
    # delete from the 			specified health check or hosted zone. You can
    # specify up to 10 keys.
    @remove_tag_keys : ::Array(::String)? = nil
    define_field_accessors(remove_tag_keys, ::Array(::String))

    def initialize(
      @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil,
      @resource_id : ::String? = nil,
      @add_tags : ::Array(AWS::Route53::Tag)? = nil,
      @remove_tag_keys : ::Array(::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ChangeTagsForResourceRequest", "resource_type") if @resource_type.nil?
      raise ::AWS::MissingRequiredFieldError.new("ChangeTagsForResourceRequest", "resource_id") if @resource_id.nil?
      @add_tags.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "ChangeTagsForResourceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @add_tags.try do |__list|
          builder.element("AddTags") do
            __list.each do |__item|
              __item.to_xml(builder, "Tag")
            end
          end
        end
        @remove_tag_keys.try do |__list|
          builder.element("RemoveTagKeys") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("Key") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # Empty response for the request.
  class ChangeTagsForResourceResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class CidrBlockInUseExceptionPayload
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This CIDR block is already in use.
  class CidrBlockInUseException < ServiceError
    getter payload : CidrBlockInUseExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = CidrBlockInUseExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = CidrBlockInUseExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = CidrBlockInUseExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "CidrBlockInUseException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : CidrBlockInUseExceptionPayload = CidrBlockInUseExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that lists the CIDR blocks.
  class CidrBlockSummary
    # Value for the CIDR block.
    @cidr_block : ::String? = nil
    define_field_accessors(cidr_block, ::String)

    # The location name of the CIDR block.
    @location_name : ::String? = nil
    define_field_accessors(location_name, ::String)

    def initialize(
      @cidr_block : ::String? = nil,
      @location_name : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_cidr_block : ::String? = nil
      __var_location_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "CidrBlock"    then __var_cidr_block = AWS::Core::XML.read_text(reader)
        when "LocationName" then __var_location_name = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_cidr_block,
        __var_location_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @cidr_block.try do |__value|
          builder.element("CidrBlock") { builder.text(__value.to_s) }
        end
        @location_name.try do |__value|
          builder.element("LocationName") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex 			type that 			identifies a CIDR collection.
  class CidrCollection
    # The ARN of the collection. Can be used to reference the collection in
    # IAM policy or in 			another Amazon Web Services account.
    @arn : ::String? = nil
    define_field_accessors(arn, ::String)

    # The unique ID of the CIDR collection.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # The name of a CIDR collection.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # A sequential counter that Route 53 sets to 1 when you create a CIDR
    # 			collection and increments by 1 each time you update settings for
    # the CIDR 			collection.
    @version : ::Int64? = nil
    define_field_accessors(version, ::Int64)

    def initialize(
      @arn : ::String? = nil,
      @id : ::String? = nil,
      @name : ::String? = nil,
      @version : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_arn : ::String? = nil
      __var_id : ::String? = nil
      __var_name : ::String? = nil
      __var_version : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Arn"     then __var_arn = AWS::Core::XML.read_text(reader)
        when "Id"      then __var_id = AWS::Core::XML.read_text(reader)
        when "Name"    then __var_name = AWS::Core::XML.read_text(reader)
        when "Version" then __var_version = AWS::Core::XML.read_i64(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_arn,
        __var_id,
        __var_name,
        __var_version,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @arn.try do |__value|
          builder.element("Arn") { builder.text(__value.to_s) }
        end
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @version.try do |__value|
          builder.element("Version") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class CidrCollectionAlreadyExistsExceptionPayload
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A CIDR collection with this name and a different caller reference
  # already exists in this account.
  class CidrCollectionAlreadyExistsException < ServiceError
    getter payload : CidrCollectionAlreadyExistsExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = CidrCollectionAlreadyExistsExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = CidrCollectionAlreadyExistsExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = CidrCollectionAlreadyExistsExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "CidrCollectionAlreadyExistsException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : CidrCollectionAlreadyExistsExceptionPayload = CidrCollectionAlreadyExistsExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains information about the CIDR collection
  # change.
  class CidrCollectionChange
    # **Required.**
    # Name of the location that is associated with the CIDR collection.
    @location_name : ::String? = nil
    define_field_accessors(location_name, ::String)

    # **Required.**
    # CIDR collection change action.
    @action : (AWS::Route53::CidrCollectionChangeAction | ::String)? = nil
    define_field_accessors(action, (AWS::Route53::CidrCollectionChangeAction | ::String))

    # **Required.**
    # List of CIDR blocks.
    @cidr_list : ::Array(::String)? = nil
    define_field_accessors(cidr_list, ::Array(::String))

    def initialize(
      @location_name : ::String? = nil,
      @action : (AWS::Route53::CidrCollectionChangeAction | ::String)? = nil,
      @cidr_list : ::Array(::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CidrCollectionChange", "location_name") if @location_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("CidrCollectionChange", "action") if @action.nil?
      raise ::AWS::MissingRequiredFieldError.new("CidrCollectionChange", "cidr_list") if @cidr_list.nil?
    end

    def make_xml_body(root_name : ::String = "CidrCollectionChange") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @location_name.try do |__value|
          builder.element("LocationName") { builder.text(__value.to_s) }
        end
        @action.try do |__value|
          builder.element("Action") { builder.text(__value.to_s) }
        end
        @cidr_list.try do |__list|
          builder.element("CidrList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("Cidr") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::CidrCollectionChangeAction, CidrCollectionChangeAction,
    {Put, "PUT", ""},
    {DeleteIfExists, "DELETE_IF_EXISTS", ""},
  )

  class CidrCollectionInUseExceptionPayload
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This CIDR collection is in use, and isn't empty.
  class CidrCollectionInUseException < ServiceError
    getter payload : CidrCollectionInUseExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = CidrCollectionInUseExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = CidrCollectionInUseExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = CidrCollectionInUseExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "CidrCollectionInUseException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : CidrCollectionInUseExceptionPayload = CidrCollectionInUseExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class CidrCollectionVersionMismatchExceptionPayload
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The CIDR collection version you provided, doesn't match the one in the
  # 				`ListCidrCollections` operation.
  class CidrCollectionVersionMismatchException < ServiceError
    getter payload : CidrCollectionVersionMismatchExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = CidrCollectionVersionMismatchExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = CidrCollectionVersionMismatchExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = CidrCollectionVersionMismatchExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "CidrCollectionVersionMismatchException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : CidrCollectionVersionMismatchExceptionPayload = CidrCollectionVersionMismatchExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # The object that is specified in resource record set object when you are
  # linking a 			resource record set to a CIDR location.
  #
  # A `LocationName` with an asterisk “*” can be used to create a
  # default CIDR 			record. `CollectionId` is still required for default
  # record.
  class CidrRoutingConfig
    # **Required.**
    # The CIDR collection ID.
    @collection_id : ::String? = nil
    define_field_accessors(collection_id, ::String)

    # **Required.**
    # The CIDR collection location name.
    @location_name : ::String? = nil
    define_field_accessors(location_name, ::String)

    def initialize(
      @collection_id : ::String? = nil,
      @location_name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CidrRoutingConfig", "collection_id") if @collection_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CidrRoutingConfig", "location_name") if @location_name.nil?
    end

    def correct_required_defaults! : Nil
      @collection_id = "" if @collection_id.nil?
      @location_name = "" if @location_name.nil?
    end

    def make_xml_body(root_name : ::String = "CidrRoutingConfig") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_collection_id : ::String? = nil
      __var_location_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "CollectionId" then __var_collection_id = AWS::Core::XML.read_text(reader)
        when "LocationName" then __var_location_name = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_collection_id,
        __var_location_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @collection_id.try do |__value|
          builder.element("CollectionId") { builder.text(__value.to_s) }
        end
        @location_name.try do |__value|
          builder.element("LocationName") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the CloudWatch alarm that
  # Amazon Route 			53 is monitoring for this health check.
  class CloudWatchAlarmConfiguration
    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the
    # number of periods 			that the metric is compared to the threshold.
    @evaluation_periods : ::Int32? = nil
    define_field_accessors(evaluation_periods, ::Int32)

    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the value
    # the metric is 			compared with.
    @threshold : ::Float64? = nil
    define_field_accessors(threshold, ::Float64)

    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the
    # arithmetic operation 			that is used for the comparison.
    @comparison_operator : (AWS::Route53::ComparisonOperator | ::String)? = nil
    define_field_accessors(comparison_operator, (AWS::Route53::ComparisonOperator | ::String))

    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the
    # duration of one 			evaluation period in seconds.
    @period : ::Int32? = nil
    define_field_accessors(period, ::Int32)

    # **Required.**
    # The name of the CloudWatch metric that the alarm is associated with.
    @metric_name : ::String? = nil
    define_field_accessors(metric_name, ::String)

    # **Required.**
    # The namespace of the metric that the alarm is associated with. For
    # more information, 			see [Amazon 				CloudWatch Namespaces,
    # Dimensions, and Metrics
    # Reference](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/CW_Support_For_AWS.html)
    # in the 				*Amazon CloudWatch User Guide*.
    @namespace : ::String? = nil
    define_field_accessors(namespace, ::String)

    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the
    # statistic that is 			applied to the metric.
    @statistic : (AWS::Route53::Statistic | ::String)? = nil
    define_field_accessors(statistic, (AWS::Route53::Statistic | ::String))

    # For the metric that the CloudWatch alarm is associated with, a complex
    # type that 			contains information about the dimensions for the metric.
    # For information, see [Amazon 				CloudWatch Namespaces, Dimensions,
    # and Metrics
    # Reference](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/CW_Support_For_AWS.html)
    # in the 				*Amazon CloudWatch User Guide*.
    @dimensions : ::Array(AWS::Route53::Dimension)? = nil
    define_field_accessors(dimensions, ::Array(AWS::Route53::Dimension))

    def initialize(
      @evaluation_periods : ::Int32? = nil,
      @threshold : ::Float64? = nil,
      @comparison_operator : (AWS::Route53::ComparisonOperator | ::String)? = nil,
      @period : ::Int32? = nil,
      @metric_name : ::String? = nil,
      @namespace : ::String? = nil,
      @statistic : (AWS::Route53::Statistic | ::String)? = nil,
      @dimensions : ::Array(AWS::Route53::Dimension)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @evaluation_periods = 0 if @evaluation_periods.nil?
      @threshold = 0.0_f64 if @threshold.nil?
      @period = 0 if @period.nil?
      @metric_name = "" if @metric_name.nil?
      @namespace = "" if @namespace.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_evaluation_periods : ::Int32? = nil
      __var_threshold : ::Float64? = nil
      __var_comparison_operator : (AWS::Route53::ComparisonOperator | ::String)? = nil
      __var_period : ::Int32? = nil
      __var_metric_name : ::String? = nil
      __var_namespace : ::String? = nil
      __var_statistic : (AWS::Route53::Statistic | ::String)? = nil
      __var_dimensions : ::Array(AWS::Route53::Dimension)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "EvaluationPeriods"  then __var_evaluation_periods = AWS::Core::XML.read_i32(reader)
        when "Threshold"          then __var_threshold = AWS::Core::XML.read_f64(reader)
        when "ComparisonOperator" then __var_comparison_operator = (__enum_v = AWS::Core::XML.read_text(reader); ComparisonOperator.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ComparisonOperator, __enum_v))
        when "Period"             then __var_period = AWS::Core::XML.read_i32(reader)
        when "MetricName"         then __var_metric_name = AWS::Core::XML.read_text(reader)
        when "Namespace"          then __var_namespace = AWS::Core::XML.read_text(reader)
        when "Statistic"          then __var_statistic = (__enum_v = AWS::Core::XML.read_text(reader); Statistic.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(Statistic, __enum_v))
        when "Dimensions"         then __var_dimensions = (([] of Dimension).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << Dimension.from_xml(reader) } })
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_evaluation_periods,
        __var_threshold,
        __var_comparison_operator,
        __var_period,
        __var_metric_name,
        __var_namespace,
        __var_statistic,
        __var_dimensions,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @evaluation_periods.try do |__value|
          builder.element("EvaluationPeriods") { builder.text(__value.to_s) }
        end
        @threshold.try do |__value|
          builder.element("Threshold") { builder.text(__value.to_s) }
        end
        @comparison_operator.try do |__value|
          builder.element("ComparisonOperator") { builder.text(__value.to_s) }
        end
        @period.try do |__value|
          builder.element("Period") { builder.text(__value.to_s) }
        end
        @metric_name.try do |__value|
          builder.element("MetricName") { builder.text(__value.to_s) }
        end
        @namespace.try do |__value|
          builder.element("Namespace") { builder.text(__value.to_s) }
        end
        @statistic.try do |__value|
          builder.element("Statistic") { builder.text(__value.to_s) }
        end
        @dimensions.try do |__list|
          builder.element("Dimensions") do
            __list.each do |__item|
              __item.to_xml(builder, "Dimension")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::CloudWatchRegion, CloudWatchRegion,
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuCentral2, "eu-central-2", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {EuWest3, "eu-west-3", ""},
    {ApEast1, "ap-east-1", ""},
    {MeSouth1, "me-south-1", ""},
    {MeCentral1, "me-central-1", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApSouth2, "ap-south-2", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {EuNorth1, "eu-north-1", ""},
    {SaEast1, "sa-east-1", ""},
    {CnNorthwest1, "cn-northwest-1", ""},
    {CnNorth1, "cn-north-1", ""},
    {AfSouth1, "af-south-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {EuSouth2, "eu-south-2", ""},
    {UsGovWest1, "us-gov-west-1", ""},
    {UsGovEast1, "us-gov-east-1", ""},
    {UsIsoEast1, "us-iso-east-1", ""},
    {UsIsoWest1, "us-iso-west-1", ""},
    {UsIsobEast1, "us-isob-east-1", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {IlCentral1, "il-central-1", ""},
    {CaWest1, "ca-west-1", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {MxCentral1, "mx-central-1", ""},
    {UsIsofSouth1, "us-isof-south-1", ""},
    {UsIsofEast1, "us-isof-east-1", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {ApEast2, "ap-east-2", ""},
    {EuIsoeWest1, "eu-isoe-west-1", ""},
    {ApSoutheast6, "ap-southeast-6", ""},
    {UsIsobWest1, "us-isob-west-1", ""},
    {EuscDeEast1, "eusc-de-east-1", ""},
    {SaWest1, "sa-west-1", ""},
  )

  # A complex type that is an entry in an
  # [CidrCollection](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CidrCollection.html)
  # 			array.
  class CollectionSummary
    # The ARN of the collection summary. Can be used to reference the
    # collection in IAM 			policy or cross-account.
    @arn : ::String? = nil
    define_field_accessors(arn, ::String)

    # Unique ID for the CIDR collection.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # The name of a CIDR collection.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # A sequential counter that Route 53 sets to 1 when you create a CIDR
    # 			collection and increments by 1 each time you update settings for
    # the CIDR 			collection.
    @version : ::Int64? = nil
    define_field_accessors(version, ::Int64)

    def initialize(
      @arn : ::String? = nil,
      @id : ::String? = nil,
      @name : ::String? = nil,
      @version : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_arn : ::String? = nil
      __var_id : ::String? = nil
      __var_name : ::String? = nil
      __var_version : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Arn"     then __var_arn = AWS::Core::XML.read_text(reader)
        when "Id"      then __var_id = AWS::Core::XML.read_text(reader)
        when "Name"    then __var_name = AWS::Core::XML.read_text(reader)
        when "Version" then __var_version = AWS::Core::XML.read_i64(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_arn,
        __var_id,
        __var_name,
        __var_version,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @arn.try do |__value|
          builder.element("Arn") { builder.text(__value.to_s) }
        end
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @version.try do |__value|
          builder.element("Version") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ComparisonOperator, ComparisonOperator,
    {GreaterThanOrEqualToThreshold, "GreaterThanOrEqualToThreshold", ""},
    {GreaterThanThreshold, "GreaterThanThreshold", ""},
    {LessThanThreshold, "LessThanThreshold", ""},
    {LessThanOrEqualToThreshold, "LessThanOrEqualToThreshold", ""},
  )

  class ConcurrentModificationPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # Another user submitted a request to create, update, or delete the object
  # at the same 			time that you did. Retry the request.
  class ConcurrentModification < ServiceError
    getter payload : ConcurrentModificationPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ConcurrentModificationPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ConcurrentModificationPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ConcurrentModificationPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ConcurrentModification",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ConcurrentModificationPayload = ConcurrentModificationPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class ConflictingDomainExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The cause of this error depends on the operation that you're performing:
  #
  # - **Create a public hosted zone:** Two hosted zones that have the same
  #   name or that have a parent/child relationship (example.com and
  #   test.example.com) can't have any common name servers. You tried to
  #   create a hosted zone that has the same name as an existing hosted zone
  #   or that's the parent or child of an existing hosted zone, and you
  #   specified a delegation set that shares one or more name servers with
  #   the existing hosted zone. For more information, see
  #   [CreateReusableDelegationSet](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateReusableDelegationSet.html).
  # - **Create a private hosted zone:** A hosted zone with the specified
  #   name already exists and is already associated with the Amazon VPC that
  #   you specified.
  # - **Associate VPCs with a private hosted zone:** The VPC that you
  #   specified is already associated with another hosted zone that has the
  #   same name.
  class ConflictingDomainExists < ServiceError
    getter payload : ConflictingDomainExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ConflictingDomainExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ConflictingDomainExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ConflictingDomainExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ConflictingDomainExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ConflictingDomainExistsPayload = ConflictingDomainExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class ConflictingTypesPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You tried to update a traffic policy instance by using a traffic policy
  # version that 			has a different DNS type than the current type for the
  # instance. You specified the type 			in the JSON document in the
  # `CreateTrafficPolicy` or 				`CreateTrafficPolicyVersion`request.
  class ConflictingTypes < ServiceError
    getter payload : ConflictingTypesPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ConflictingTypesPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ConflictingTypesPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ConflictingTypesPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ConflictingTypes",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ConflictingTypesPayload = ConflictingTypesPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that lists the coordinates for a geoproximity resource
  # record.
  class Coordinates
    # **Required.**
    # Specifies a coordinate of the north–south position of a geographic
    # point on the surface of 			the Earth (-90 - 90).
    @latitude : ::String? = nil
    define_field_accessors(latitude, ::String)

    # **Required.**
    # Specifies a coordinate of the east–west position of a geographic
    # point on the surface of 			the Earth (-180 - 180).
    @longitude : ::String? = nil
    define_field_accessors(longitude, ::String)

    def initialize(
      @latitude : ::String? = nil,
      @longitude : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("Coordinates", "latitude") if @latitude.nil?
      raise ::AWS::MissingRequiredFieldError.new("Coordinates", "longitude") if @longitude.nil?
    end

    def correct_required_defaults! : Nil
      @latitude = "" if @latitude.nil?
      @longitude = "" if @longitude.nil?
    end

    def make_xml_body(root_name : ::String = "Coordinates") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_latitude : ::String? = nil
      __var_longitude : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Latitude"  then __var_latitude = AWS::Core::XML.read_text(reader)
        when "Longitude" then __var_longitude = AWS::Core::XML.read_text(reader)
        else                  AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_latitude,
        __var_longitude,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @latitude.try do |__value|
          builder.element("Latitude") { builder.text(__value.to_s) }
        end
        @longitude.try do |__value|
          builder.element("Longitude") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class CreateCidrCollectionRequest
    # **Required.**
    # A unique identifier for the account that can be used to reference the
    # collection from 			other API calls.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # A client-specific token that allows requests to be securely retried so
    # that the 			intended outcome will only occur once, retries receive a
    # similar response, and there are 			no additional edge cases to handle.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    def initialize(
      @name : ::String? = nil,
      @caller_reference : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateCidrCollectionRequest", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateCidrCollectionRequest", "caller_reference") if @caller_reference.nil?
    end

    def make_xml_body(root_name : ::String = "CreateCidrCollectionRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class CreateCidrCollectionResponse
    # A complex type that contains information about the CIDR collection.
    @collection : AWS::Route53::CidrCollection? = nil
    define_field_accessors(collection, AWS::Route53::CidrCollection)

    # A unique URL that represents the location for the CIDR collection.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @collection : AWS::Route53::CidrCollection? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_collection : AWS::Route53::CidrCollection? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Collection" then __var_collection = CidrCollection.from_xml(reader)
        when "Location"   then __var_location = AWS::Core::XML.read_text(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_collection,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @collection.try(&.to_xml(builder, "Collection"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # A complex type that contains the health check request information.
  class CreateHealthCheckRequest
    # **Required.**
    # A unique string that identifies the request and that allows you to
    # retry a failed 				`CreateHealthCheck` request without the risk of
    # creating two identical 			health checks:
    #
    # - If you send a `CreateHealthCheck` request with the same
    #   `CallerReference` and settings as a previous request, and if the
    #   health check doesn't exist, Amazon Route 53 creates the health
    #   check. If the health check does exist, Route 53 returns the health
    #   check configuration in the response.
    # - If you send a `CreateHealthCheck` request with the same
    #   `CallerReference` as a deleted health check, regardless of the
    #   settings, Route 53 returns a `HealthCheckAlreadyExists` error.
    # - If you send a `CreateHealthCheck` request with the same
    #   `CallerReference` as an existing health check but with different
    #   settings, Route 53 returns a `HealthCheckAlreadyExists` error.
    # - If you send a `CreateHealthCheck` request with a unique
    #   `CallerReference` but settings identical to an existing health
    #   check, Route 53 creates the health check.
    #
    # Route 53 does not store the `CallerReference` for a deleted health
    # check indefinitely. 			The `CallerReference` for a deleted health
    # check will be deleted after a number of days.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # **Required.**
    # A complex type that contains settings for a new health check.
    @health_check_config : AWS::Route53::HealthCheckConfig? = nil
    define_field_accessors(health_check_config, AWS::Route53::HealthCheckConfig)

    def initialize(
      @caller_reference : ::String? = nil,
      @health_check_config : AWS::Route53::HealthCheckConfig? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateHealthCheckRequest", "caller_reference") if @caller_reference.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateHealthCheckRequest", "health_check_config") if @health_check_config.nil?
      @health_check_config.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "CreateHealthCheckRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @health_check_config.try(&.to_xml(builder, "HealthCheckConfig"))
      end
    end
  end

  # A complex type containing the response information for the new health
  # check.
  class CreateHealthCheckResponse
    # **Required.**
    # A complex type that contains identifying information about the health
    # check.
    @health_check : AWS::Route53::HealthCheck? = nil
    define_field_accessors(health_check, AWS::Route53::HealthCheck)

    # **Required.**
    # The unique URL representing the new health check.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @health_check : AWS::Route53::HealthCheck? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check : AWS::Route53::HealthCheck? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheck" then __var_health_check = HealthCheck.from_xml(reader)
        when "Location"    then __var_location = AWS::Core::XML.read_text(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check.try(&.to_xml(builder, "HealthCheck"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # Contains the virtual private cloud (VPC), subnets, and security groups
  # that are required to create a health check source, and a caller
  # reference that identifies the request.
  class CreateHealthCheckSourceRequest
    # A unique, case-sensitive identifier that ensures that the operation
    # completes no more than one time. If you retry a
    # `CreateHealthCheckSource` request with the same `CallerReference` and
    # the same settings as a previous request, Route 53 returns the
    # existing health check source without creating a duplicate. If that
    # health check source has a status of `CREATE_FAILED`, Route 53 tries
    # to create it again. To create a new health check source after a
    # failure, specify a new value for `CallerReference`. If a health check
    # source with the same `CallerReference` already exists and the settings
    # differ, Route 53 returns a `HealthCheckSourceAlreadyExists` error.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # **Required.**
    # A complex type that contains the virtual private cloud (VPC), subnets,
    # and security groups for the health check source.
    @health_check_source_config : AWS::Route53::HealthCheckSourceConfig? = nil
    define_field_accessors(health_check_source_config, AWS::Route53::HealthCheckSourceConfig)

    # A complex type that contains a list of the tags that you want to apply
    # to the health check source when you create it.
    @tags : ::Array(AWS::Route53::Tag)? = nil
    define_field_accessors(tags, ::Array(AWS::Route53::Tag))

    def initialize(
      @caller_reference : ::String? = nil,
      @health_check_source_config : AWS::Route53::HealthCheckSourceConfig? = nil,
      @tags : ::Array(AWS::Route53::Tag)? = nil,
    )
    end

    def refresh_idempotency_tokens! : Nil
      @caller_reference ||= ::AWS::Core.idempotency_token_generator.call
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateHealthCheckSourceRequest", "health_check_source_config") if @health_check_source_config.nil?
      @health_check_source_config.try(&.validate!)
      @tags.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "CreateHealthCheckSourceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @health_check_source_config.try(&.to_xml(builder, "HealthCheckSourceConfig"))
        @tags.try do |__list|
          builder.element("Tags") do
            __list.each do |__item|
              __item.to_xml(builder, "Tag")
            end
          end
        end
      end
    end
  end

  # Returns the ID, status, and location URL of the new health check source.
  class CreateHealthCheckSourceResponse
    # **Required.**
    # The ID of the new health check source. Route 53 assigns this ID when
    # it creates the source.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    # **Required.**
    # The current status of the health check source. Immediately after you
    # create a health check source, the status is `CREATE_PENDING`. If the
    # request is a retry with the same `CallerReference`, the status is the
    # current status of the existing health check source.
    @health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil
    define_field_accessors(health_check_source_status, (AWS::Route53::HealthCheckSourceStatus | ::String))

    # **Required.**
    # The unique URL representing the new health check source.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @health_check_source_id : ::String? = nil,
      @health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_source_id = "" if @health_check_source_id.nil?
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_source_id : ::String? = nil
      __var_health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckSourceId"     then __var_health_check_source_id = AWS::Core::XML.read_text(reader)
        when "HealthCheckSourceStatus" then __var_health_check_source_status = (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckSourceStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckSourceStatus, __enum_v))
        when "Location"                then __var_location = AWS::Core::XML.read_text(reader)
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_source_id,
        __var_health_check_source_status,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_source_id.try do |__value|
          builder.element("HealthCheckSourceId") { builder.text(__value.to_s) }
        end
        @health_check_source_status.try do |__value|
          builder.element("HealthCheckSourceStatus") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # A complex type that contains information about the request to create a
  # public or 			private hosted zone.
  class CreateHostedZoneRequest
    # **Required.**
    # The name of the domain. Specify a fully qualified domain name, for
    # example, 				*www.example.com*. The trailing dot is optional; Amazon
    # Route 53 assumes that the domain name is fully qualified. This means
    # that 				Route 53 treats *www.example.com* (without a trailing
    # 			dot) and *www.example.com.* (with a trailing dot) as 			identical.
    #
    # If you're creating a public hosted zone, this is the name you have
    # registered with 			your DNS registrar. If your domain name is
    # registered with a registrar other than 				Route 53, change the name
    # servers for your domain to the set of 				`NameServers` that
    # `CreateHostedZone` returns in 				`DelegationSet`.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # (Private hosted zones only) A complex type that contains information
    # about the Amazon 			VPC that you're associating with this hosted zone.
    #
    # You can specify only one Amazon VPC when you create a private hosted
    # zone. If you are 			associating a VPC with a hosted zone with this
    # request, the paramaters 				`VPCId` and `VPCRegion` are also required.
    #
    # To associate additional Amazon VPCs with the hosted zone, use
    # [AssociateVPCWithHostedZone](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AssociateVPCWithHostedZone.html)
    # after you create a hosted zone.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    # **Required.**
    # A unique string that identifies the request and that allows failed
    # 				`CreateHostedZone` requests to be retried without the risk of
    # executing 			the operation twice. You must use a unique
    # `CallerReference` string every 			time you submit a `CreateHostedZone`
    # request. `CallerReference` 			can be any unique string, for example, a
    # date/time stamp.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # (Optional) A complex type that contains the following optional values:
    #
    # - For public and private hosted zones, an optional comment
    # - For private hosted zones, an optional `PrivateZone` element
    #
    # If you don't specify a comment or the `PrivateZone` element, omit
    # 				`HostedZoneConfig` and the other elements.
    @hosted_zone_config : AWS::Route53::HostedZoneConfig? = nil
    define_field_accessors(hosted_zone_config, AWS::Route53::HostedZoneConfig)

    # If you want to associate a reusable delegation set with this hosted
    # zone, the ID that 				Amazon Route 53 assigned to the reusable
    # delegation set when you created it. 			For more information about
    # reusable delegation sets, see
    # [CreateReusableDelegationSet](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateReusableDelegationSet.html).
    #
    # If you are using a reusable delegation set to create a public hosted
    # zone for a subdomain, 			make sure that the parent hosted zone doesn't
    # use one or more of the same name servers. 			If you have overlapping
    # nameservers, the operation will cause a 				`ConflictingDomainsExist`
    # error.
    @delegation_set_id : ::String? = nil
    define_field_accessors(delegation_set_id, ::String)

    # Specifies whether to enable public DNS fallback for the hosted zone.
    # When public DNS fallback is enabled and a query for a domain name in
    # the private hosted zone matches no existing name (`NXDOMAIN`), Route
    # 53 retries the query against public DNS instead of returning a
    # negative response. Fallback does not occur when the name exists but
    # has no record of the requested type.
    #
    # Set to `true` to enable public DNS fallback, or `false` to disable it.
    # The default is `false`.
    #
    # Public DNS fallback is supported only for private hosted zones. If you
    # specify `true` for a public hosted zone, the request fails with an
    # `InvalidInput` error.
    @enable_public_dns_fallback : ::Bool? = nil
    define_field_accessors(enable_public_dns_fallback, ::Bool)

    # Specify the optional Change Guardrails to turn on for the hosted zone.
    # Each entry specifies the name and status of a guardrail. For the
    # guardrail names and statuses, see `ChangeGuardrail`.
    #
    # Route 53 turns on the guardrails that the tier of the hosted zone
    # includes, so you don't need to specify them. If you turn on a
    # guardrail that the tier doesn't offer, Route 53 returns an
    # `InvalidInput` error.
    @change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil
    define_field_accessors(change_guardrails, ::Array(AWS::Route53::ChangeGuardrail))

    def initialize(
      @name : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
      @caller_reference : ::String? = nil,
      @hosted_zone_config : AWS::Route53::HostedZoneConfig? = nil,
      @delegation_set_id : ::String? = nil,
      @enable_public_dns_fallback : ::Bool? = nil,
      @change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateHostedZoneRequest", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateHostedZoneRequest", "caller_reference") if @caller_reference.nil?
      @vpc.try(&.validate!)
      @hosted_zone_config.try(&.validate!)
      @change_guardrails.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "CreateHostedZoneRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @vpc.try(&.to_xml(builder, "VPC"))
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @hosted_zone_config.try(&.to_xml(builder, "HostedZoneConfig"))
        @delegation_set_id.try do |__value|
          builder.element("DelegationSetId") { builder.text(__value.to_s) }
        end
        @enable_public_dns_fallback.try do |__value|
          builder.element("EnablePublicDNSFallback") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @change_guardrails.try do |__list|
          builder.element("ChangeGuardrails") do
            __list.each do |__item|
              __item.to_xml(builder, "ChangeGuardrail")
            end
          end
        end
      end
    end
  end

  # A complex type containing the response information for the hosted zone.
  class CreateHostedZoneResponse
    # **Required.**
    # A complex type that contains general information about the hosted
    # zone.
    @hosted_zone : AWS::Route53::HostedZone? = nil
    define_field_accessors(hosted_zone, AWS::Route53::HostedZone)

    # **Required.**
    # A complex type that contains information about the `CreateHostedZone`
    # 			request.
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    # **Required.**
    # A complex type that describes the name servers for this hosted zone.
    @delegation_set : AWS::Route53::DelegationSet? = nil
    define_field_accessors(delegation_set, AWS::Route53::DelegationSet)

    # **Required.**
    # The unique URL representing the new hosted zone.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    # A complex type that contains information about an Amazon VPC that you
    # associated with 			this hosted zone.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    def initialize(
      @hosted_zone : AWS::Route53::HostedZone? = nil,
      @change_info : AWS::Route53::ChangeInfo? = nil,
      @delegation_set : AWS::Route53::DelegationSet? = nil,
      @location : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone : AWS::Route53::HostedZone? = nil
      __var_change_info : AWS::Route53::ChangeInfo? = nil
      __var_delegation_set : AWS::Route53::DelegationSet? = nil
      __var_location : ::String? = nil
      __var_vpc : AWS::Route53::VPC? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZone"    then __var_hosted_zone = HostedZone.from_xml(reader)
        when "ChangeInfo"    then __var_change_info = ChangeInfo.from_xml(reader)
        when "DelegationSet" then __var_delegation_set = DelegationSet.from_xml(reader)
        when "Location"      then __var_location = AWS::Core::XML.read_text(reader)
        when "VPC"           then __var_vpc = VPC.from_xml(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone,
        __var_change_info,
        __var_delegation_set,
        __var_location,
        __var_vpc,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone.try(&.to_xml(builder, "HostedZone"))
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
        @delegation_set.try(&.to_xml(builder, "DelegationSet"))
        @vpc.try(&.to_xml(builder, "VPC"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  class CreateKeySigningKeyRequest
    # **Required.**
    # A unique string that identifies the request.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # **Required.**
    # The unique string (ID) used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The Amazon resource name (ARN) for a customer managed key in Key
    # Management Service 				(KMS). The `KeyManagementServiceArn` must be
    # unique for 			each key-signing key (KSK) in a single hosted zone. To
    # see an example of 				`KeyManagementServiceArn` that grants the
    # correct permissions for DNSSEC, 			scroll down to **Example**.
    #
    # You must configure the customer managed customer managed key as
    # follows:
    #
    # Status
    #
    # Enabled
    #
    # Key spec
    #
    # ECC_NIST_P256
    #
    # Key usage
    #
    # Sign and verify
    #
    # Key policy
    #
    # The key policy must give permission for the following actions:
    #
    # - DescribeKey
    # - GetPublicKey
    # - Sign
    #
    # The key policy must also include the Amazon Route 53 service in the
    # 						principal for your account. Specify the following:
    #
    # - `"Service": "dnssec-route53.amazonaws.com"`
    #
    # For more information about working with a customer managed key in KMS,
    # see [Key Management Service
    # concepts](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html).
    @key_management_service_arn : ::String? = nil
    define_field_accessors(key_management_service_arn, ::String)

    # **Required.**
    # A string used to identify a key-signing key (KSK). `Name` can include
    # 			numbers, letters, and underscores (_). `Name` must be unique for
    # each 			key-signing key in the same hosted zone.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # A string specifying the initial status of the key-signing key (KSK).
    # You can set the 			value to `ACTIVE` or `INACTIVE`.
    @status : ::String? = nil
    define_field_accessors(status, ::String)

    def initialize(
      @caller_reference : ::String? = nil,
      @hosted_zone_id : ::String? = nil,
      @key_management_service_arn : ::String? = nil,
      @name : ::String? = nil,
      @status : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateKeySigningKeyRequest", "caller_reference") if @caller_reference.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateKeySigningKeyRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateKeySigningKeyRequest", "key_management_service_arn") if @key_management_service_arn.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateKeySigningKeyRequest", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateKeySigningKeyRequest", "status") if @status.nil?
    end

    def make_xml_body(root_name : ::String = "CreateKeySigningKeyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @key_management_service_arn.try do |__value|
          builder.element("KeyManagementServiceArn") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @status.try do |__value|
          builder.element("Status") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class CreateKeySigningKeyResponse
    # **Required.**
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    # **Required.**
    # The key-signing key (KSK) that the request creates.
    @key_signing_key : AWS::Route53::KeySigningKey? = nil
    define_field_accessors(key_signing_key, AWS::Route53::KeySigningKey)

    # **Required.**
    # The unique URL representing the new key-signing key (KSK).
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
      @key_signing_key : AWS::Route53::KeySigningKey? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil
      __var_key_signing_key : AWS::Route53::KeySigningKey? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo"    then __var_change_info = ChangeInfo.from_xml(reader)
        when "KeySigningKey" then __var_key_signing_key = KeySigningKey.from_xml(reader)
        when "Location"      then __var_location = AWS::Core::XML.read_text(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
        __var_key_signing_key,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
        @key_signing_key.try(&.to_xml(builder, "KeySigningKey"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  class CreateQueryLoggingConfigRequest
    # **Required.**
    # The ID of the hosted zone that you want to log queries for. You can
    # log queries only 			for public hosted zones.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The Amazon Resource Name (ARN) for the log group that you want to
    # Amazon Route 53 to 			send query logs to. This is the format of the
    # ARN:
    #
    # arn:aws:logs:*region*:*account-id*:log-group:*log_group_name*
    #
    # To get the ARN for a log group, you can use the CloudWatch console,
    # the
    # [DescribeLogGroups](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_DescribeLogGroups.html)
    # API action, the
    # [describe-log-groups](https://docs.aws.amazon.com/cli/latest/reference/logs/describe-log-groups.html)
    # 			command, or the applicable command in one of the Amazon Web
    # Services SDKs.
    @cloud_watch_logs_log_group_arn : ::String? = nil
    define_field_accessors(cloud_watch_logs_log_group_arn, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @cloud_watch_logs_log_group_arn : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateQueryLoggingConfigRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateQueryLoggingConfigRequest", "cloud_watch_logs_log_group_arn") if @cloud_watch_logs_log_group_arn.nil?
    end

    def make_xml_body(root_name : ::String = "CreateQueryLoggingConfigRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @cloud_watch_logs_log_group_arn.try do |__value|
          builder.element("CloudWatchLogsLogGroupArn") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class CreateQueryLoggingConfigResponse
    # **Required.**
    # A complex type that contains the ID for a query logging configuration,
    # the ID of the 			hosted zone that you want to log queries for, and the
    # ARN for the log group that you 			want Amazon Route 53 to send query
    # logs to.
    @query_logging_config : AWS::Route53::QueryLoggingConfig? = nil
    define_field_accessors(query_logging_config, AWS::Route53::QueryLoggingConfig)

    # **Required.**
    # The unique URL representing the new query logging configuration.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @query_logging_config : AWS::Route53::QueryLoggingConfig? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_query_logging_config : AWS::Route53::QueryLoggingConfig? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "QueryLoggingConfig" then __var_query_logging_config = QueryLoggingConfig.from_xml(reader)
        when "Location"           then __var_location = AWS::Core::XML.read_text(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_query_logging_config,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @query_logging_config.try(&.to_xml(builder, "QueryLoggingConfig"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  class CreateResourceRecordSetProtectionsRequest
    # **Required.**
    # The ID of the hosted zone that contains the resource record sets that
    # you want to protect.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The protections to create. Each entry specifies a resource record set
    # name and type, and an optional comment. The list must contain at least
    # one entry and can contain up to 100 entries. Each name and type can
    # appear only once in the list.
    @protections : ::Array(AWS::Route53::ResourceRecordSetProtectionConfig)? = nil
    define_field_accessors(protections, ::Array(AWS::Route53::ResourceRecordSetProtectionConfig))

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @protections : ::Array(AWS::Route53::ResourceRecordSetProtectionConfig)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateResourceRecordSetProtectionsRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateResourceRecordSetProtectionsRequest", "protections") if @protections.nil?
      @protections.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "CreateResourceRecordSetProtectionsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @protections.try do |__list|
          builder.element("Protections") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceRecordSetProtectionConfig")
            end
          end
        end
      end
    end
  end

  class CreateResourceRecordSetProtectionsResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class CreateReusableDelegationSetRequest
    # **Required.**
    # A unique string that identifies the request, and that allows you to
    # retry failed 				`CreateReusableDelegationSet` requests without the
    # risk of executing the 			operation twice. You must use a unique
    # `CallerReference` string every time 			you submit a
    # `CreateReusableDelegationSet` request. 				`CallerReference` can be
    # any unique string, for example a date/time 			stamp.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # If you want to mark the delegation set for an existing hosted zone as
    # reusable, the ID 			for that hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    def initialize(
      @caller_reference : ::String? = nil,
      @hosted_zone_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateReusableDelegationSetRequest", "caller_reference") if @caller_reference.nil?
    end

    def make_xml_body(root_name : ::String = "CreateReusableDelegationSetRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class CreateReusableDelegationSetResponse
    # **Required.**
    # A complex type that contains name server information.
    @delegation_set : AWS::Route53::DelegationSet? = nil
    define_field_accessors(delegation_set, AWS::Route53::DelegationSet)

    # **Required.**
    # The unique URL representing the new reusable delegation set.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @delegation_set : AWS::Route53::DelegationSet? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_delegation_set : AWS::Route53::DelegationSet? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "DelegationSet" then __var_delegation_set = DelegationSet.from_xml(reader)
        when "Location"      then __var_location = AWS::Core::XML.read_text(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_delegation_set,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @delegation_set.try(&.to_xml(builder, "DelegationSet"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # A complex type that contains information about the resource record sets
  # that you want 			to create based on a specified traffic policy.
  class CreateTrafficPolicyInstanceRequest
    # **Required.**
    # The ID of the hosted zone that you want Amazon Route 53 to create
    # resource record sets 			in by using the configuration in a traffic
    # policy.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The domain name (such as example.com) or subdomain name (such as
    # www.example.com) for 			which Amazon Route 53 responds to DNS queries
    # by using the resource record sets that 			Route 53 creates for this
    # traffic policy instance.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # (Optional) The TTL that you want Amazon Route 53 to assign to all of
    # the resource 			record sets that it creates in the specified hosted
    # zone.
    @ttl : ::Int64? = nil
    define_field_accessors(ttl, ::Int64)

    # **Required.**
    # The ID of the traffic policy that you want to use to create resource
    # record sets in 			the specified hosted zone.
    @traffic_policy_id : ::String? = nil
    define_field_accessors(traffic_policy_id, ::String)

    # **Required.**
    # The version of the traffic policy that you want to use to create
    # resource record sets 			in the specified hosted zone.
    @traffic_policy_version : ::Int32? = nil
    define_field_accessors(traffic_policy_version, ::Int32)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @name : ::String? = nil,
      @ttl : ::Int64? = nil,
      @traffic_policy_id : ::String? = nil,
      @traffic_policy_version : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyInstanceRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyInstanceRequest", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyInstanceRequest", "ttl") if @ttl.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyInstanceRequest", "traffic_policy_id") if @traffic_policy_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyInstanceRequest", "traffic_policy_version") if @traffic_policy_version.nil?
    end

    def make_xml_body(root_name : ::String = "CreateTrafficPolicyInstanceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @ttl.try do |__value|
          builder.element("TTL") { builder.text(__value.to_s) }
        end
        @traffic_policy_id.try do |__value|
          builder.element("TrafficPolicyId") { builder.text(__value.to_s) }
        end
        @traffic_policy_version.try do |__value|
          builder.element("TrafficPolicyVersion") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response information for the
  # 				`CreateTrafficPolicyInstance` request.
  class CreateTrafficPolicyInstanceResponse
    # **Required.**
    # A complex type that contains settings for the new traffic policy
    # instance.
    @traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil
    define_field_accessors(traffic_policy_instance, AWS::Route53::TrafficPolicyInstance)

    # **Required.**
    # A unique URL that represents a new traffic policy instance.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstance" then __var_traffic_policy_instance = TrafficPolicyInstance.from_xml(reader)
        when "Location"              then __var_location = AWS::Core::XML.read_text(reader)
        else                              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instance,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instance.try(&.to_xml(builder, "TrafficPolicyInstance"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # A complex type that contains information about the traffic policy that
  # you want to 			create.
  class CreateTrafficPolicyRequest
    # **Required.**
    # The name of the traffic policy.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The definition of this traffic policy in JSON format. For more
    # information, see [Traffic Policy Document
    # Format](https://docs.aws.amazon.com/Route53/latest/APIReference/api-policies-traffic-policy-document-format.html).
    @document : ::String? = nil
    define_field_accessors(document, ::String)

    # (Optional) Any comments that you want to include about the traffic
    # policy.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @name : ::String? = nil,
      @document : ::String? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyRequest", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyRequest", "document") if @document.nil?
    end

    def make_xml_body(root_name : ::String = "CreateTrafficPolicyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @document.try do |__value|
          builder.element("Document") { builder.text(__value.to_s) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response information for the
  # 				`CreateTrafficPolicy` request.
  class CreateTrafficPolicyResponse
    # **Required.**
    # A complex type that contains settings for the new traffic policy.
    @traffic_policy : AWS::Route53::TrafficPolicy? = nil
    define_field_accessors(traffic_policy, AWS::Route53::TrafficPolicy)

    # **Required.**
    # A unique URL that represents a new traffic policy.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @traffic_policy : AWS::Route53::TrafficPolicy? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy : AWS::Route53::TrafficPolicy? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicy" then __var_traffic_policy = TrafficPolicy.from_xml(reader)
        when "Location"      then __var_location = AWS::Core::XML.read_text(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy.try(&.to_xml(builder, "TrafficPolicy"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # A complex type that contains information about the traffic policy that
  # you want to 			create a new version for.
  class CreateTrafficPolicyVersionRequest
    # **Required.**
    # The ID of the traffic policy for which you want to create a new
    # version.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The definition of this version of the traffic policy, in JSON format.
    # You specified 			the JSON in the `CreateTrafficPolicyVersion` request.
    # For more information 			about the JSON format, see
    # [CreateTrafficPolicy](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateTrafficPolicy.html).
    @document : ::String? = nil
    define_field_accessors(document, ::String)

    # The comment that you specified in the `CreateTrafficPolicyVersion`
    # request, 			if any.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @id : ::String? = nil,
      @document : ::String? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyVersionRequest", "id") if @id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateTrafficPolicyVersionRequest", "document") if @document.nil?
    end

    def make_xml_body(root_name : ::String = "CreateTrafficPolicyVersionRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @document.try do |__value|
          builder.element("Document") { builder.text(__value.to_s) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response information for the
  # 				`CreateTrafficPolicyVersion` request.
  class CreateTrafficPolicyVersionResponse
    # **Required.**
    # A complex type that contains settings for the new version of the
    # traffic 			policy.
    @traffic_policy : AWS::Route53::TrafficPolicy? = nil
    define_field_accessors(traffic_policy, AWS::Route53::TrafficPolicy)

    # **Required.**
    # A unique URL that represents a new traffic policy version.
    @location : ::String? = nil
    define_field_accessors(location, ::String)

    def initialize(
      @traffic_policy : AWS::Route53::TrafficPolicy? = nil,
      @location : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @location = "" if @location.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy : AWS::Route53::TrafficPolicy? = nil
      __var_location : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicy" then __var_traffic_policy = TrafficPolicy.from_xml(reader)
        when "Location"      then __var_location = AWS::Core::XML.read_text(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy,
        __var_location,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy.try(&.to_xml(builder, "TrafficPolicy"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.location = AWS::Core::HttpField.from_header(response.headers["Location"]?, ::String)
      result
    end
  end

  # A complex type that contains information about the request to authorize
  # associating a 			VPC with your private hosted zone. Authorization is
  # only required when a private hosted 			zone and a VPC were created by
  # using different accounts.
  class CreateVPCAssociationAuthorizationRequest
    # **Required.**
    # The ID of the private hosted zone that you want to authorize
    # associating a VPC 			with.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A complex type that contains the VPC ID and region for the VPC that
    # you want to 			authorize associating with your hosted zone.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("CreateVPCAssociationAuthorizationRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("CreateVPCAssociationAuthorizationRequest", "vpc") if @vpc.nil?
      @vpc.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "CreateVPCAssociationAuthorizationRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @vpc.try(&.to_xml(builder, "VPC"))
      end
    end
  end

  # A complex type that contains the response information from a
  # 				`CreateVPCAssociationAuthorization` request.
  class CreateVPCAssociationAuthorizationResponse
    # **Required.**
    # The ID of the hosted zone that you authorized associating a VPC with.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The VPC that you authorized associating with a hosted zone.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zone_id = "" if @hosted_zone_id.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone_id : ::String? = nil
      __var_vpc : AWS::Route53::VPC? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZoneId" then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "VPC"          then __var_vpc = VPC.from_xml(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone_id,
        __var_vpc,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @vpc.try(&.to_xml(builder, "VPC"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class DNSSECNotFoundPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The hosted zone doesn't have any DNSSEC resources.
  class DNSSECNotFound < ServiceError
    getter payload : DNSSECNotFoundPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = DNSSECNotFoundPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = DNSSECNotFoundPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = DNSSECNotFoundPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "DNSSECNotFound",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : DNSSECNotFoundPayload = DNSSECNotFoundPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A string representing the status of DNSSEC signing.
  class DNSSECStatus
    # A string that represents the current hosted zone signing status.
    #
    # Status can have one of the following values:
    #
    # SIGNING
    #
    # DNSSEC signing is enabled for the hosted zone.
    #
    # NOT_SIGNING
    #
    # DNSSEC signing is not enabled for the hosted zone.
    #
    # DELETING
    #
    # DNSSEC signing is in the process of being removed for the hosted
    # 						zone.
    #
    # ACTION_NEEDED
    #
    # There is a problem with signing in the hosted zone that requires you
    # to 						take action to resolve. For example, the customer managed key
    # might have 						been deleted, or the permissions for the customer
    # managed key might have 						been changed.
    #
    # INTERNAL_FAILURE
    #
    # There was an error during a request. Before you can continue to work
    # with 						DNSSEC signing, including with key-signing keys (KSKs), you
    # must correct the 						problem by enabling or disabling DNSSEC signing
    # for the hosted zone.
    @serve_signature : ::String? = nil
    define_field_accessors(serve_signature, ::String)

    # The status message provided for the following DNSSEC signing status:
    # 				`INTERNAL_FAILURE`. The status message includes information about
    # what 			the problem might be and steps that you can take to correct
    # the issue.
    @status_message : ::String? = nil
    define_field_accessors(status_message, ::String)

    def initialize(
      @serve_signature : ::String? = nil,
      @status_message : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_serve_signature : ::String? = nil
      __var_status_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ServeSignature" then __var_serve_signature = AWS::Core::XML.read_text(reader)
        when "StatusMessage"  then __var_status_message = AWS::Core::XML.read_text(reader)
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_serve_signature,
        __var_status_message,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @serve_signature.try do |__value|
          builder.element("ServeSignature") { builder.text(__value.to_s) }
        end
        @status_message.try do |__value|
          builder.element("StatusMessage") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class DeactivateKeySigningKeyRequest
    # **Required.**
    # A unique string used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A string used to identify a key-signing key (KSK).
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeactivateKeySigningKeyRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("DeactivateKeySigningKeyRequest", "name") if @name.nil?
    end

    def make_xml_body(root_name : ::String = "DeactivateKeySigningKeyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class DeactivateKeySigningKeyResponse
    # **Required.**
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that lists the name servers in a delegation set, as well
  # as the 				`CallerReference` and the `ID` for the delegation set.
  class DelegationSet
    # **Required.**
    # A complex type that contains a list of the authoritative name servers
    # for a hosted 			zone or for a reusable delegation set.
    @name_servers : ::Array(::String)? = nil
    define_field_accessors(name_servers, ::Array(::String))

    # The ID that Amazon Route 53 assigns to a reusable delegation set.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # The value that you specified for `CallerReference` when you created
    # the 			reusable delegation set.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    def initialize(
      @name_servers : ::Array(::String)? = nil,
      @id : ::String? = nil,
      @caller_reference : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @name_servers = ::Array(::String).new if @name_servers.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name_servers : ::Array(::String)? = nil
      __var_id : ::String? = nil
      __var_caller_reference : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "NameServers"     then __var_name_servers = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "Id"              then __var_id = AWS::Core::XML.read_text(reader)
        when "CallerReference" then __var_caller_reference = AWS::Core::XML.read_text(reader)
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name_servers,
        __var_id,
        __var_caller_reference,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name_servers.try do |__list|
          builder.element("NameServers") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("NameServer") { builder.text(__value_1.to_s) }
            end
          end
        end
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class DelegationSetAlreadyCreatedPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A delegation set with the same owner and caller reference combination
  # has already been 			created.
  class DelegationSetAlreadyCreated < ServiceError
    getter payload : DelegationSetAlreadyCreatedPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = DelegationSetAlreadyCreatedPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = DelegationSetAlreadyCreatedPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = DelegationSetAlreadyCreatedPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "DelegationSetAlreadyCreated",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : DelegationSetAlreadyCreatedPayload = DelegationSetAlreadyCreatedPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class DelegationSetAlreadyReusablePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified delegation set has already been marked as reusable.
  class DelegationSetAlreadyReusable < ServiceError
    getter payload : DelegationSetAlreadyReusablePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = DelegationSetAlreadyReusablePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = DelegationSetAlreadyReusablePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = DelegationSetAlreadyReusablePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "DelegationSetAlreadyReusable",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : DelegationSetAlreadyReusablePayload = DelegationSetAlreadyReusablePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class DelegationSetInUsePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified delegation contains associated hosted zones which must be
  # deleted before 			the reusable delegation set can be deleted.
  class DelegationSetInUse < ServiceError
    getter payload : DelegationSetInUsePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = DelegationSetInUsePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = DelegationSetInUsePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = DelegationSetInUsePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "DelegationSetInUse",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : DelegationSetInUsePayload = DelegationSetInUsePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class DelegationSetNotAvailablePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You can create a hosted zone that has the same name as an existing
  # hosted zone 			(example.com is common), but there is a limit to the
  # number of hosted zones that have 			the same name. If you get this
  # error, Amazon Route 53 has reached that limit. If you own 			the domain
  # name and Route 53 generates this error, contact Customer Support.
  class DelegationSetNotAvailable < ServiceError
    getter payload : DelegationSetNotAvailablePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = DelegationSetNotAvailablePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = DelegationSetNotAvailablePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = DelegationSetNotAvailablePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "DelegationSetNotAvailable",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : DelegationSetNotAvailablePayload = DelegationSetNotAvailablePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class DelegationSetNotReusablePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A reusable delegation set with the specified ID does not exist.
  class DelegationSetNotReusable < ServiceError
    getter payload : DelegationSetNotReusablePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = DelegationSetNotReusablePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = DelegationSetNotReusablePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = DelegationSetNotReusablePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "DelegationSetNotReusable",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : DelegationSetNotReusablePayload = DelegationSetNotReusablePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class DeleteCidrCollectionRequest
    # **Required.**
    # The UUID of the collection to delete.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteCidrCollectionRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteCidrCollectionRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class DeleteCidrCollectionResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # This action deletes a health check.
  class DeleteHealthCheckRequest
    # **Required.**
    # The ID of the health check that you want to delete.
    @health_check_id : ::String? = nil
    define_field_accessors(health_check_id, ::String)

    def initialize(
      @health_check_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteHealthCheckRequest", "health_check_id") if @health_check_id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteHealthCheckRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # An empty element.
  class DeleteHealthCheckResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # Contains the ID of the health check source that you want to delete.
  class DeleteHealthCheckSourceRequest
    # **Required.**
    # The ID of the health check source that you want to delete.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    def initialize(
      @health_check_source_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteHealthCheckSourceRequest", "health_check_source_id") if @health_check_source_id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteHealthCheckSourceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Contains the ID and status of the health check source that
  # `DeleteHealthCheckSource` deletes.
  class DeleteHealthCheckSourceResponse
    # **Required.**
    # The ID of the health check source that is being deleted.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    # **Required.**
    # The status of the health check source after Route 53 accepts the
    # delete request. The value is `DELETE_PENDING`, or the current status
    # if deletion of the health check source was already in progress.
    @health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil
    define_field_accessors(health_check_source_status, (AWS::Route53::HealthCheckSourceStatus | ::String))

    def initialize(
      @health_check_source_id : ::String? = nil,
      @health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_source_id = "" if @health_check_source_id.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_source_id : ::String? = nil
      __var_health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckSourceId"     then __var_health_check_source_id = AWS::Core::XML.read_text(reader)
        when "HealthCheckSourceStatus" then __var_health_check_source_status = (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckSourceStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckSourceStatus, __enum_v))
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_source_id,
        __var_health_check_source_status,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_source_id.try do |__value|
          builder.element("HealthCheckSourceId") { builder.text(__value.to_s) }
        end
        @health_check_source_status.try do |__value|
          builder.element("HealthCheckSourceStatus") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to delete a hosted zone.
  class DeleteHostedZoneRequest
    # **Required.**
    # The ID of the hosted zone you want to delete.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteHostedZoneRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteHostedZoneRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `DeleteHostedZone`
  # 			request.
  class DeleteHostedZoneResponse
    # **Required.**
    # A complex type that contains the ID, the status, and the date and time
    # of a request to 			delete a hosted zone.
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class DeleteKeySigningKeyRequest
    # **Required.**
    # A unique string used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A string used to identify a key-signing key (KSK).
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteKeySigningKeyRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("DeleteKeySigningKeyRequest", "name") if @name.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteKeySigningKeyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class DeleteKeySigningKeyResponse
    # **Required.**
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class DeleteQueryLoggingConfigRequest
    # **Required.**
    # The ID of the configuration that you want to delete.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteQueryLoggingConfigRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteQueryLoggingConfigRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class DeleteQueryLoggingConfigResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class DeleteResourceRecordSetProtectionsRequest
    # **Required.**
    # The ID of the hosted zone that contains the protections that you want
    # to delete.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The name and type of each protection to delete. The list must contain
    # at least one entry and can contain up to 100 entries. Each name and
    # type can appear only once in the list.
    @protections : ::Array(AWS::Route53::ResourceRecordSetProtectionKey)? = nil
    define_field_accessors(protections, ::Array(AWS::Route53::ResourceRecordSetProtectionKey))

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @protections : ::Array(AWS::Route53::ResourceRecordSetProtectionKey)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteResourceRecordSetProtectionsRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("DeleteResourceRecordSetProtectionsRequest", "protections") if @protections.nil?
      @protections.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "DeleteResourceRecordSetProtectionsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @protections.try do |__list|
          builder.element("Protections") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceRecordSetProtectionKey")
            end
          end
        end
      end
    end
  end

  class DeleteResourceRecordSetProtectionsResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # A request to delete a reusable delegation set.
  class DeleteReusableDelegationSetRequest
    # **Required.**
    # The ID of the reusable delegation set that you want to delete.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteReusableDelegationSetRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteReusableDelegationSetRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # An empty element.
  class DeleteReusableDelegationSetResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # A request to delete a specified traffic policy instance.
  class DeleteTrafficPolicyInstanceRequest
    # **Required.**
    # The ID of the traffic policy instance that you want to delete.
    #
    # **Important:**
    #
    # When you delete a traffic policy instance, Amazon Route 53 also
    # deletes all of the 				resource record sets that were created when you
    # created the traffic policy 				instance.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteTrafficPolicyInstanceRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteTrafficPolicyInstanceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # An empty element.
  class DeleteTrafficPolicyInstanceResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # A request to delete a specified traffic policy version.
  class DeleteTrafficPolicyRequest
    # **Required.**
    # The ID of the traffic policy that you want to delete.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The version number of the traffic policy that you want to delete.
    @version : ::Int32? = nil
    define_field_accessors(version, ::Int32)

    def initialize(
      @id : ::String? = nil,
      @version : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteTrafficPolicyRequest", "id") if @id.nil?
      raise ::AWS::MissingRequiredFieldError.new("DeleteTrafficPolicyRequest", "version") if @version.nil?
    end

    def make_xml_body(root_name : ::String = "DeleteTrafficPolicyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # An empty element.
  class DeleteTrafficPolicyResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # A complex type that contains information about the request to remove
  # authorization to 			associate a VPC that was created by one Amazon Web
  # Services account with a hosted zone 			that was created with a different
  # Amazon Web Services account.
  class DeleteVPCAssociationAuthorizationRequest
    # **Required.**
    # When removing authorization to associate a VPC that was created by one
    # Amazon Web Services account with a hosted zone that was created with a
    # different Amazon Web Services account, the ID of the hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # When removing authorization to associate a VPC that was created by one
    # Amazon Web Services account with a hosted zone that was created with a
    # different Amazon Web Services account, a complex type that includes
    # the ID and region of the 			VPC.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DeleteVPCAssociationAuthorizationRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("DeleteVPCAssociationAuthorizationRequest", "vpc") if @vpc.nil?
      @vpc.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "DeleteVPCAssociationAuthorizationRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @vpc.try(&.to_xml(builder, "VPC"))
      end
    end
  end

  # Empty response for the request.
  class DeleteVPCAssociationAuthorizationResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # For the metric that the CloudWatch alarm is associated with, a complex
  # type that 			contains information about one dimension.
  class Dimension
    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the name
    # of one 			dimension.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # For the metric that the CloudWatch alarm is associated with, the value
    # of one 			dimension.
    @value : ::String? = nil
    define_field_accessors(value, ::String)

    def initialize(
      @name : ::String? = nil,
      @value : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @name = "" if @name.nil?
      @value = "" if @value.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : ::String? = nil
      __var_value : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Name"  then __var_name = AWS::Core::XML.read_text(reader)
        when "Value" then __var_value = AWS::Core::XML.read_text(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
        __var_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @value.try do |__value|
          builder.element("Value") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class DisableHostedZoneDNSSECRequest
    # **Required.**
    # A unique string used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DisableHostedZoneDNSSECRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "DisableHostedZoneDNSSECRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class DisableHostedZoneDNSSECResponse
    # **Required.**
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the VPC that you want to
  # disassociate 			from a specified private hosted zone.
  class DisassociateVPCFromHostedZoneRequest
    # **Required.**
    # The ID of the private hosted zone that you want to disassociate a VPC
    # from.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # A complex type that contains information about the VPC that you're
    # disassociating from 			the specified hosted zone.
    @vpc : AWS::Route53::VPC? = nil
    define_field_accessors(vpc, AWS::Route53::VPC)

    # *Optional:* A comment about the disassociation request.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @vpc : AWS::Route53::VPC? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("DisassociateVPCFromHostedZoneRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("DisassociateVPCFromHostedZoneRequest", "vpc") if @vpc.nil?
      @vpc.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "DisassociateVPCFromHostedZoneRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @vpc.try(&.to_xml(builder, "VPC"))
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response information for the
  # disassociate 			request.
  class DisassociateVPCFromHostedZoneResponse
    # **Required.**
    # A complex type that describes the changes made to the specified
    # private hosted 			zone.
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class EnableHostedZoneDNSSECRequest
    # **Required.**
    # A unique string used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("EnableHostedZoneDNSSECRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "EnableHostedZoneDNSSECRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class EnableHostedZoneDNSSECResponse
    # **Required.**
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::EndpointType, EndpointType,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::FeatureEnablement, FeatureEnablement,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class FeatureNotEnabledPayload
    # A message that explains which feature isn't turned on.
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This error occurs when a feature that the operation requires isn't
  # turned on for the hosted zone. For example, the tier of the hosted zone
  # doesn't include Change History. To resolve this error, turn on the
  # feature, or move the hosted zone to a tier that includes it.
  class FeatureNotEnabled < ServiceError
    getter payload : FeatureNotEnabledPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = FeatureNotEnabledPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = FeatureNotEnabledPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = FeatureNotEnabledPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "FeatureNotEnabled",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : FeatureNotEnabledPayload = FeatureNotEnabledPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::FeatureStatus, FeatureStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabling, "DISABLING", ""},
  )

  # A complex type that contains information about a geographic location.
  class GeoLocation
    # The two-letter code for the continent.
    #
    # Amazon Route 53 supports the following continent codes:
    #
    # - **AF**: Africa
    # - **AN**: Antarctica
    # - **AS**: Asia
    # - **EU**: Europe
    # - **OC**: Oceania
    # - **NA**: North America
    # - **SA**: South America
    #
    # Constraint: Specifying `ContinentCode` with either `CountryCode` 			or
    # `SubdivisionCode` returns an `InvalidInput` error.
    @continent_code : ::String? = nil
    define_field_accessors(continent_code, ::String)

    # For geolocation resource record sets, the two-letter code for a
    # country.
    #
    # Amazon Route 53 uses the two-letter country codes that are specified
    # in [ISO standard 3166-1
    # 				alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2).
    #
    # Route 53 also supports the country code **UA** for 			Ukraine.
    @country_code : ::String? = nil
    define_field_accessors(country_code, ::String)

    # For geolocation resource record sets, the two-letter code for a state
    # of the United 			States. Route 53 doesn't support any other values for
    # `SubdivisionCode`. For 			a list of state abbreviations, see [Appendix
    # B: Two–Letter State and Possession
    # Abbreviations](https://pe.usps.com/text/pub28/28apb.htm) on the United
    # 			States Postal Service website.
    #
    # If you specify `subdivisioncode`, you must also specify `US` for
    # 				`CountryCode`.
    @subdivision_code : ::String? = nil
    define_field_accessors(subdivision_code, ::String)

    def initialize(
      @continent_code : ::String? = nil,
      @country_code : ::String? = nil,
      @subdivision_code : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "GeoLocation") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_continent_code : ::String? = nil
      __var_country_code : ::String? = nil
      __var_subdivision_code : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ContinentCode"   then __var_continent_code = AWS::Core::XML.read_text(reader)
        when "CountryCode"     then __var_country_code = AWS::Core::XML.read_text(reader)
        when "SubdivisionCode" then __var_subdivision_code = AWS::Core::XML.read_text(reader)
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_continent_code,
        __var_country_code,
        __var_subdivision_code,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @continent_code.try do |__value|
          builder.element("ContinentCode") { builder.text(__value.to_s) }
        end
        @country_code.try do |__value|
          builder.element("CountryCode") { builder.text(__value.to_s) }
        end
        @subdivision_code.try do |__value|
          builder.element("SubdivisionCode") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains the codes and full continent, country, and
  # subdivision 			names for the specified `geolocation` code.
  class GeoLocationDetails
    # The two-letter code for the continent.
    @continent_code : ::String? = nil
    define_field_accessors(continent_code, ::String)

    # The full name of the continent.
    @continent_name : ::String? = nil
    define_field_accessors(continent_name, ::String)

    # The two-letter code for the country.
    @country_code : ::String? = nil
    define_field_accessors(country_code, ::String)

    # The name of the country.
    @country_name : ::String? = nil
    define_field_accessors(country_name, ::String)

    # The code for the subdivision, such as a particular state within the
    # United States. For 			a list of US state abbreviations, see [Appendix
    # B: Two–Letter State and 				Possession
    # Abbreviations](https://pe.usps.com/text/pub28/28apb.htm) on the United
    # States Postal Service website. For a 			list of all supported
    # subdivision codes, use the
    # [ListGeoLocations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListGeoLocations.html)
    # 			API.
    @subdivision_code : ::String? = nil
    define_field_accessors(subdivision_code, ::String)

    # The full name of the subdivision. Route 53 currently supports only
    # states in the 			United States.
    @subdivision_name : ::String? = nil
    define_field_accessors(subdivision_name, ::String)

    def initialize(
      @continent_code : ::String? = nil,
      @continent_name : ::String? = nil,
      @country_code : ::String? = nil,
      @country_name : ::String? = nil,
      @subdivision_code : ::String? = nil,
      @subdivision_name : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_continent_code : ::String? = nil
      __var_continent_name : ::String? = nil
      __var_country_code : ::String? = nil
      __var_country_name : ::String? = nil
      __var_subdivision_code : ::String? = nil
      __var_subdivision_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ContinentCode"   then __var_continent_code = AWS::Core::XML.read_text(reader)
        when "ContinentName"   then __var_continent_name = AWS::Core::XML.read_text(reader)
        when "CountryCode"     then __var_country_code = AWS::Core::XML.read_text(reader)
        when "CountryName"     then __var_country_name = AWS::Core::XML.read_text(reader)
        when "SubdivisionCode" then __var_subdivision_code = AWS::Core::XML.read_text(reader)
        when "SubdivisionName" then __var_subdivision_name = AWS::Core::XML.read_text(reader)
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_continent_code,
        __var_continent_name,
        __var_country_code,
        __var_country_name,
        __var_subdivision_code,
        __var_subdivision_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @continent_code.try do |__value|
          builder.element("ContinentCode") { builder.text(__value.to_s) }
        end
        @continent_name.try do |__value|
          builder.element("ContinentName") { builder.text(__value.to_s) }
        end
        @country_code.try do |__value|
          builder.element("CountryCode") { builder.text(__value.to_s) }
        end
        @country_name.try do |__value|
          builder.element("CountryName") { builder.text(__value.to_s) }
        end
        @subdivision_code.try do |__value|
          builder.element("SubdivisionCode") { builder.text(__value.to_s) }
        end
        @subdivision_name.try do |__value|
          builder.element("SubdivisionName") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # (Resource record sets only): A complex type that lets you specify where
  # your resources are 			located. Only one of `LocalZoneGroup`,
  # `Coordinates`, or 					`Amazon Web ServicesRegion` is allowed per
  # request at a time.
  #
  # For more information about geoproximity routing, see [Geoproximity
  # routing](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy-geoproximity.html)
  # in the 					*Amazon Route 53 Developer Guide*.
  class GeoProximityLocation
    # The Amazon Web Services Region the resource you are directing DNS
    # traffic to, is in.
    @aws_region : ::String? = nil
    define_field_accessors(aws_region, ::String)

    # Specifies an Amazon Web Services Local Zone Group.
    #
    # A local Zone Group is usually the Local Zone code without the ending
    # character. For example, 			if the Local Zone is `us-east-1-bue-1a` the
    # Local Zone Group is `us-east-1-bue-1`.
    #
    # You can identify the Local Zones Group for a specific Local Zone by
    # using the
    # [describe-availability-zones](https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-availability-zones.html)
    # CLI command:
    #
    # This command returns: `"GroupName": "us-west-2-den-1"`, specifying
    # that the Local Zone `us-west-2-den-1a` 			belongs to the Local Zone
    # Group `us-west-2-den-1`.
    @local_zone_group : ::String? = nil
    define_field_accessors(local_zone_group, ::String)

    # Contains the longitude and latitude for a geographic region.
    @coordinates : AWS::Route53::Coordinates? = nil
    define_field_accessors(coordinates, AWS::Route53::Coordinates)

    # The bias increases or decreases the size of the geographic region from
    # which Route 53 routes traffic to a resource.
    #
    # To use `Bias` to change the size of the geographic region, specify the
    # 			applicable value for the bias:
    #
    # - To expand the size of the geographic region from which Route 53
    #   routes traffic to a resource, specify a positive integer from 1 to
    #   99 for the bias. Route 53 shrinks the size of adjacent regions.
    # - To shrink the size of the geographic region from which Route 53
    #   routes traffic to a resource, specify a negative bias of -1 to -99.
    #   Route 53 expands the size of adjacent regions.
    @bias : ::Int32? = nil
    define_field_accessors(bias, ::Int32)

    def initialize(
      @aws_region : ::String? = nil,
      @local_zone_group : ::String? = nil,
      @coordinates : AWS::Route53::Coordinates? = nil,
      @bias : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @coordinates.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "GeoProximityLocation") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_aws_region : ::String? = nil
      __var_local_zone_group : ::String? = nil
      __var_coordinates : AWS::Route53::Coordinates? = nil
      __var_bias : ::Int32? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "AWSRegion"      then __var_aws_region = AWS::Core::XML.read_text(reader)
        when "LocalZoneGroup" then __var_local_zone_group = AWS::Core::XML.read_text(reader)
        when "Coordinates"    then __var_coordinates = Coordinates.from_xml(reader)
        when "Bias"           then __var_bias = AWS::Core::XML.read_i32(reader)
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_aws_region,
        __var_local_zone_group,
        __var_coordinates,
        __var_bias,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @aws_region.try do |__value|
          builder.element("AWSRegion") { builder.text(__value.to_s) }
        end
        @local_zone_group.try do |__value|
          builder.element("LocalZoneGroup") { builder.text(__value.to_s) }
        end
        @coordinates.try(&.to_xml(builder, "Coordinates"))
        @bias.try do |__value|
          builder.element("Bias") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the request to create a
  # hosted 			zone.
  class GetAccountLimitRequest
    # **Required.**
    # The limit that you want to get. Valid values include the following:
    #
    # - **MAX_HEALTH_CHECKS_BY_OWNER**: The maximum number of health checks
    #   that you can create using the current account.
    # - **MAX_HEALTH_CHECK_SOURCES_BY_OWNER**: The maximum number of health
    #   check sources that you can create using the current account.
    # - **MAX_HOSTED_ZONES_BY_OWNER**: The maximum number of hosted zones
    #   that you can create using the current account.
    # - **MAX_REUSABLE_DELEGATION_SETS_BY_OWNER**: The maximum number of
    #   reusable delegation sets that you can create using the current
    #   account.
    # - **MAX_TRAFFIC_POLICIES_BY_OWNER**: The maximum number of traffic
    #   policies that you can create using the current account.
    # - **MAX_TRAFFIC_POLICY_INSTANCES_BY_OWNER**: The maximum number of
    #   traffic policy instances that you can create using the current
    #   account. (Traffic policy instances are referred to as traffic flow
    #   policy records in the Amazon Route 53 console.)
    @type_ : (AWS::Route53::AccountLimitType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::AccountLimitType | ::String))

    def initialize(
      @type_ : (AWS::Route53::AccountLimitType | ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetAccountLimitRequest", "type_") if @type_.nil?
    end

    def make_xml_body(root_name : ::String = "GetAccountLimitRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the requested limit.
  class GetAccountLimitResponse
    # **Required.**
    # The current setting for the specified limit. For example, if you
    # specified 				`MAX_HEALTH_CHECKS_BY_OWNER` for the value of `Type` in
    # the 			request, the value of `Limit` is the maximum number of health
    # checks that you 			can create using the current account.
    @limit : AWS::Route53::AccountLimit? = nil
    define_field_accessors(limit, AWS::Route53::AccountLimit)

    # **Required.**
    # The current number of entities that you have created of the specified
    # type. For 			example, if you specified `MAX_HEALTH_CHECKS_BY_OWNER`
    # for the value of 				`Type` in the request, the value of `Count` is
    # the current 			number of health checks that you have created using the
    # current account.
    @count : ::Int64? = 0_i64
    define_field_accessors(count, ::Int64)

    def initialize(
      @limit : AWS::Route53::AccountLimit? = nil,
      @count : ::Int64? = 0_i64,
    )
    end

    def correct_required_defaults! : Nil
      @count = 0 if @count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_limit : AWS::Route53::AccountLimit? = nil
      __var_count : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Limit" then __var_limit = AccountLimit.from_xml(reader)
        when "Count" then __var_count = AWS::Core::XML.read_i64(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_limit,
        __var_count.nil? ? (0_i64) : __var_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @limit.try(&.to_xml(builder, "Limit"))
        @count.try do |__value|
          builder.element("Count") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # The input for a GetChange request.
  class GetChangeRequest
    # **Required.**
    # The ID of the change batch request. The value that you specify here is
    # the value that 				`ChangeResourceRecordSets` returned in the `Id`
    # element when 			you submitted the request.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetChangeRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "GetChangeRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the `ChangeInfo` element.
  class GetChangeResponse
    # **Required.**
    # A complex type that contains information about the specified change
    # batch.
    @change_info : AWS::Route53::ChangeInfo? = nil
    define_field_accessors(change_info, AWS::Route53::ChangeInfo)

    def initialize(
      @change_info : AWS::Route53::ChangeInfo? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_info : AWS::Route53::ChangeInfo? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeInfo" then __var_change_info = ChangeInfo.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_info,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_info.try(&.to_xml(builder, "ChangeInfo"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Empty request.
  class GetCheckerIpRangesRequest
    def initialize
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "GetCheckerIpRangesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the `CheckerIpRanges` element.
  class GetCheckerIpRangesResponse
    # **Required.**
    # A complex type that contains sorted list of IP ranges in CIDR format
    # for Amazon Route 			53 health checkers.
    @checker_ip_ranges : ::Array(::String)? = nil
    define_field_accessors(checker_ip_ranges, ::Array(::String))

    def initialize(
      @checker_ip_ranges : ::Array(::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @checker_ip_ranges = ::Array(::String).new if @checker_ip_ranges.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_checker_ip_ranges : ::Array(::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "CheckerIpRanges" then __var_checker_ip_ranges = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_checker_ip_ranges,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @checker_ip_ranges.try do |__list|
          builder.element("CheckerIpRanges") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class GetDNSSECRequest
    # **Required.**
    # A unique string used to identify a hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetDNSSECRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetDNSSECRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class GetDNSSECResponse
    # **Required.**
    # A string representing the status of DNSSEC.
    @status : AWS::Route53::DNSSECStatus? = nil
    define_field_accessors(status, AWS::Route53::DNSSECStatus)

    # **Required.**
    # The key-signing keys (KSKs) in your account.
    @key_signing_keys : ::Array(AWS::Route53::KeySigningKey)? = nil
    define_field_accessors(key_signing_keys, ::Array(AWS::Route53::KeySigningKey))

    def initialize(
      @status : AWS::Route53::DNSSECStatus? = nil,
      @key_signing_keys : ::Array(AWS::Route53::KeySigningKey)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @key_signing_keys = ::Array(AWS::Route53::KeySigningKey).new if @key_signing_keys.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_status : AWS::Route53::DNSSECStatus? = nil
      __var_key_signing_keys : ::Array(AWS::Route53::KeySigningKey)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Status"         then __var_status = DNSSECStatus.from_xml(reader)
        when "KeySigningKeys" then __var_key_signing_keys = (([] of KeySigningKey).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << KeySigningKey.from_xml(reader) } })
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_status,
        __var_key_signing_keys,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @status.try(&.to_xml(builder, "Status"))
        @key_signing_keys.try do |__list|
          builder.element("KeySigningKeys") do
            __list.each do |__item|
              __item.to_xml(builder, "member")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request for information about whether a specified geographic location
  # is supported 			for Amazon Route 53 geolocation resource record sets.
  class GetGeoLocationRequest
    # For geolocation resource record sets, a two-letter abbreviation that
    # identifies a 			continent. Amazon Route 53 supports the following
    # continent codes:
    #
    # - **AF**: Africa
    # - **AN**: Antarctica
    # - **AS**: Asia
    # - **EU**: Europe
    # - **OC**: Oceania
    # - **NA**: North America
    # - **SA**: South America
    @continent_code : ::String? = nil
    define_field_accessors(continent_code, ::String)

    # Amazon Route 53 uses the two-letter country codes that are specified
    # in [ISO standard 3166-1
    # 				alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2).
    #
    # Route 53 also supports the country code **UA** for 			Ukraine.
    @country_code : ::String? = nil
    define_field_accessors(country_code, ::String)

    # The code for the subdivision, such as a particular state within the
    # United States. For 			a list of US state abbreviations, see [Appendix
    # B: Two–Letter State and 				Possession
    # Abbreviations](https://pe.usps.com/text/pub28/28apb.htm) on the United
    # States Postal Service website. For a 			list of all supported
    # subdivision codes, use the
    # [ListGeoLocations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListGeoLocations.html)
    # 			API.
    @subdivision_code : ::String? = nil
    define_field_accessors(subdivision_code, ::String)

    def initialize(
      @continent_code : ::String? = nil,
      @country_code : ::String? = nil,
      @subdivision_code : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __continent_code = @continent_code
      params.add("continentcode", AWS::Core::HttpField.to_query(__continent_code)) unless __continent_code.nil?
      __country_code = @country_code
      params.add("countrycode", AWS::Core::HttpField.to_query(__country_code)) unless __country_code.nil?
      __subdivision_code = @subdivision_code
      params.add("subdivisioncode", AWS::Core::HttpField.to_query(__subdivision_code)) unless __subdivision_code.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "GetGeoLocationRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the specified
  # geolocation 			code.
  class GetGeoLocationResponse
    # **Required.**
    # A complex type that contains the codes and full continent, country,
    # and subdivision 			names for the specified geolocation code.
    @geo_location_details : AWS::Route53::GeoLocationDetails? = nil
    define_field_accessors(geo_location_details, AWS::Route53::GeoLocationDetails)

    def initialize(
      @geo_location_details : AWS::Route53::GeoLocationDetails? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_geo_location_details : AWS::Route53::GeoLocationDetails? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "GeoLocationDetails" then __var_geo_location_details = GeoLocationDetails.from_xml(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_geo_location_details,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @geo_location_details.try(&.to_xml(builder, "GeoLocationDetails"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request for the number of health checks that are associated with the
  # current Amazon Web Services account.
  class GetHealthCheckCountRequest
    def initialize
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "GetHealthCheckCountRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `GetHealthCheckCount`
  # 			request.
  class GetHealthCheckCountResponse
    # **Required.**
    # The number of health checks associated with the current Amazon Web
    # Services account.
    @health_check_count : ::Int64? = nil
    define_field_accessors(health_check_count, ::Int64)

    def initialize(
      @health_check_count : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_count = 0 if @health_check_count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_count : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckCount" then __var_health_check_count = AWS::Core::XML.read_i64(reader)
        else                         AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_count.try do |__value|
          builder.element("HealthCheckCount") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request for the reason that a health check failed most recently.
  class GetHealthCheckLastFailureReasonRequest
    # **Required.**
    # The ID for the health check for which you want the last failure
    # reason. When you 			created the health check, `CreateHealthCheck`
    # returned the ID in the 			response, in the `HealthCheckId` element.
    #
    # **Note:**
    #
    # If you want to get the last failure reason for a calculated health
    # check, you must 				use the Amazon Route 53 console or the CloudWatch
    # console. You can't use 					`GetHealthCheckLastFailureReason` for a
    # calculated health 				check.
    @health_check_id : ::String? = nil
    define_field_accessors(health_check_id, ::String)

    def initialize(
      @health_check_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHealthCheckLastFailureReasonRequest", "health_check_id") if @health_check_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHealthCheckLastFailureReasonRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a
  # 				`GetHealthCheckLastFailureReason` request.
  class GetHealthCheckLastFailureReasonResponse
    # **Required.**
    # A list that contains one `Observation` element for each Amazon Route
    # 53 			health checker that is reporting a last failure reason.
    @health_check_observations : ::Array(AWS::Route53::HealthCheckObservation)? = nil
    define_field_accessors(health_check_observations, ::Array(AWS::Route53::HealthCheckObservation))

    def initialize(
      @health_check_observations : ::Array(AWS::Route53::HealthCheckObservation)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_observations = ::Array(AWS::Route53::HealthCheckObservation).new if @health_check_observations.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_observations : ::Array(AWS::Route53::HealthCheckObservation)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckObservations" then __var_health_check_observations = (([] of HealthCheckObservation).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HealthCheckObservation.from_xml(reader) } })
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_observations,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_observations.try do |__list|
          builder.element("HealthCheckObservations") do
            __list.each do |__item|
              __item.to_xml(builder, "HealthCheckObservation")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get information about a specified health check.
  class GetHealthCheckRequest
    # **Required.**
    # The identifier that Amazon Route 53 assigned to the health check when
    # you created it. 			When you add or update a resource record set, you
    # use this value to specify which health 			check to use. The value can
    # be up to 64 characters long.
    @health_check_id : ::String? = nil
    define_field_accessors(health_check_id, ::String)

    def initialize(
      @health_check_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHealthCheckRequest", "health_check_id") if @health_check_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHealthCheckRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `GetHealthCheck`
  # 			request.
  class GetHealthCheckResponse
    # **Required.**
    # A complex type that contains information about one health check that
    # is associated 			with the current Amazon Web Services account.
    @health_check : AWS::Route53::HealthCheck? = nil
    define_field_accessors(health_check, AWS::Route53::HealthCheck)

    def initialize(
      @health_check : AWS::Route53::HealthCheck? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check : AWS::Route53::HealthCheck? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheck" then __var_health_check = HealthCheck.from_xml(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check.try(&.to_xml(builder, "HealthCheck"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Contains the ID of the health check source that you want to get
  # information about.
  class GetHealthCheckSourceRequest
    # **Required.**
    # The ID of the health check source that you want to get information
    # about.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    def initialize(
      @health_check_source_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHealthCheckSourceRequest", "health_check_source_id") if @health_check_source_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHealthCheckSourceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Contains the health check source that `GetHealthCheckSource` returns.
  class GetHealthCheckSourceResponse
    # **Required.**
    # A complex type that contains information about the specified health
    # check source.
    @health_check_source : AWS::Route53::HealthCheckSource? = nil
    define_field_accessors(health_check_source, AWS::Route53::HealthCheckSource)

    def initialize(
      @health_check_source : AWS::Route53::HealthCheckSource? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_source : AWS::Route53::HealthCheckSource? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckSource" then __var_health_check_source = HealthCheckSource.from_xml(reader)
        else                          AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_source,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_source.try(&.to_xml(builder, "HealthCheckSource"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get the status for a health check.
  class GetHealthCheckStatusRequest
    # **Required.**
    # The ID for the health check that you want the current status for. When
    # you created the 			health check, `CreateHealthCheck` returned the ID
    # in the response, in the 				`HealthCheckId` element.
    #
    # **Note:**
    #
    # If you want to check the status of a calculated health check, you must
    # use the 				Amazon Route 53 console or the CloudWatch console. You
    # can't use 					`GetHealthCheckStatus` to get the status of a
    # calculated health 				check.
    @health_check_id : ::String? = nil
    define_field_accessors(health_check_id, ::String)

    def initialize(
      @health_check_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHealthCheckStatusRequest", "health_check_id") if @health_check_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHealthCheckStatusRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `GetHealthCheck`
  # 			request.
  class GetHealthCheckStatusResponse
    # **Required.**
    # A list that contains one `HealthCheckObservation` element for each
    # Amazon 			Route 53 health checker that is reporting a status about the
    # health check 			endpoint.
    @health_check_observations : ::Array(AWS::Route53::HealthCheckObservation)? = nil
    define_field_accessors(health_check_observations, ::Array(AWS::Route53::HealthCheckObservation))

    def initialize(
      @health_check_observations : ::Array(AWS::Route53::HealthCheckObservation)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_observations = ::Array(AWS::Route53::HealthCheckObservation).new if @health_check_observations.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_observations : ::Array(AWS::Route53::HealthCheckObservation)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckObservations" then __var_health_check_observations = (([] of HealthCheckObservation).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HealthCheckObservation.from_xml(reader) } })
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_observations,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_observations.try do |__list|
          builder.element("HealthCheckObservations") do
            __list.each do |__item|
              __item.to_xml(builder, "HealthCheckObservation")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class GetHostedZoneChangeBatchRequest
    # **Required.**
    # The ID of the hosted zone that contains the change batch.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The ID of the change batch that you want to get. This is the ID that
    # `ChangeResourceRecordSets` returns in `ChangeInfo/Id`. You can specify
    # the ID with or without the `/change/` prefix.
    @change_id : ::String? = nil
    define_field_accessors(change_id, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @change_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHostedZoneChangeBatchRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("GetHostedZoneChangeBatchRequest", "change_id") if @change_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHostedZoneChangeBatchRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class GetHostedZoneChangeBatchResponse
    # **Required.**
    # A summary of the change batch, including who submitted it and when.
    @change_batch_summary : AWS::Route53::ChangeBatchSummary? = nil
    define_field_accessors(change_batch_summary, AWS::Route53::ChangeBatchSummary)

    # **Required.**
    # The changes in the change batch. Each resource record set is in the
    # same form that `ListResourceRecordSets` returns. For example, the name
    # is in lowercase and ends with a dot.
    @change_batch : AWS::Route53::ChangeBatch? = nil
    define_field_accessors(change_batch, AWS::Route53::ChangeBatch)

    def initialize(
      @change_batch_summary : AWS::Route53::ChangeBatchSummary? = nil,
      @change_batch : AWS::Route53::ChangeBatch? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_batch_summary : AWS::Route53::ChangeBatchSummary? = nil
      __var_change_batch : AWS::Route53::ChangeBatch? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeBatchSummary" then __var_change_batch_summary = ChangeBatchSummary.from_xml(reader)
        when "ChangeBatch"        then __var_change_batch = ChangeBatch.from_xml(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_batch_summary,
        __var_change_batch,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_batch_summary.try(&.to_xml(builder, "ChangeBatchSummary"))
        @change_batch.try(&.to_xml(builder, "ChangeBatch"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to retrieve a count of all the hosted zones that are
  # associated with the 			current Amazon Web Services account.
  class GetHostedZoneCountRequest
    def initialize
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "GetHostedZoneCountRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `GetHostedZoneCount`
  # 			request.
  class GetHostedZoneCountResponse
    # **Required.**
    # The total number of public and private hosted zones that are
    # associated with the 			current Amazon Web Services account.
    @hosted_zone_count : ::Int64? = nil
    define_field_accessors(hosted_zone_count, ::Int64)

    def initialize(
      @hosted_zone_count : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zone_count = 0 if @hosted_zone_count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone_count : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZoneCount" then __var_hosted_zone_count = AWS::Core::XML.read_i64(reader)
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_count.try do |__value|
          builder.element("HostedZoneCount") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the request to create a
  # hosted 			zone.
  class GetHostedZoneLimitRequest
    # **Required.**
    # The limit that you want to get. Valid values include the following:
    #
    # - **MAX_RRSETS_BY_ZONE**: The maximum number of records that you can
    #   create in the specified hosted zone.
    # - **MAX_VPCS_ASSOCIATED_BY_ZONE**: The maximum number of Amazon VPCs
    #   that you can associate with the specified private hosted zone.
    @type_ : (AWS::Route53::HostedZoneLimitType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::HostedZoneLimitType | ::String))

    # **Required.**
    # The ID of the hosted zone that you want to get a limit for.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    def initialize(
      @type_ : (AWS::Route53::HostedZoneLimitType | ::String)? = nil,
      @hosted_zone_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHostedZoneLimitRequest", "type_") if @type_.nil?
      raise ::AWS::MissingRequiredFieldError.new("GetHostedZoneLimitRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHostedZoneLimitRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the requested limit.
  class GetHostedZoneLimitResponse
    # **Required.**
    # The current setting for the specified limit. For example, if you
    # specified 				`MAX_RRSETS_BY_ZONE` for the value of `Type` in the
    # request, 			the value of `Limit` is the maximum number of records that
    # you can create in 			the specified hosted zone.
    @limit : AWS::Route53::HostedZoneLimit? = nil
    define_field_accessors(limit, AWS::Route53::HostedZoneLimit)

    # **Required.**
    # The current number of entities that you have created of the specified
    # type. For 			example, if you specified `MAX_RRSETS_BY_ZONE` for the
    # value of 				`Type` in the request, the value of `Count` is the
    # current 			number of records that you have created in the specified
    # hosted zone.
    @count : ::Int64? = 0_i64
    define_field_accessors(count, ::Int64)

    def initialize(
      @limit : AWS::Route53::HostedZoneLimit? = nil,
      @count : ::Int64? = 0_i64,
    )
    end

    def correct_required_defaults! : Nil
      @count = 0 if @count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_limit : AWS::Route53::HostedZoneLimit? = nil
      __var_count : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Limit" then __var_limit = HostedZoneLimit.from_xml(reader)
        when "Count" then __var_count = AWS::Core::XML.read_i64(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_limit,
        __var_count.nil? ? (0_i64) : __var_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @limit.try(&.to_xml(builder, "Limit"))
        @count.try do |__value|
          builder.element("Count") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get information about a specified hosted zone.
  class GetHostedZoneRequest
    # **Required.**
    # The ID of the hosted zone that you want to get information about.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetHostedZoneRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "GetHostedZoneRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contain the response to a `GetHostedZone`
  # 			request.
  class GetHostedZoneResponse
    # **Required.**
    # A complex type that contains general information about the specified
    # hosted 			zone.
    @hosted_zone : AWS::Route53::HostedZone? = nil
    define_field_accessors(hosted_zone, AWS::Route53::HostedZone)

    # A complex type that lists the Amazon Route 53 name servers for the
    # specified hosted 			zone.
    @delegation_set : AWS::Route53::DelegationSet? = nil
    define_field_accessors(delegation_set, AWS::Route53::DelegationSet)

    # A complex type that contains information about the VPCs that are
    # associated with the 			specified hosted zone.
    @vp_cs : ::Array(AWS::Route53::VPC)? = nil
    define_field_accessors(vp_cs, ::Array(AWS::Route53::VPC))

    def initialize(
      @hosted_zone : AWS::Route53::HostedZone? = nil,
      @delegation_set : AWS::Route53::DelegationSet? = nil,
      @vp_cs : ::Array(AWS::Route53::VPC)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone : AWS::Route53::HostedZone? = nil
      __var_delegation_set : AWS::Route53::DelegationSet? = nil
      __var_vp_cs : ::Array(AWS::Route53::VPC)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZone"    then __var_hosted_zone = HostedZone.from_xml(reader)
        when "DelegationSet" then __var_delegation_set = DelegationSet.from_xml(reader)
        when "VPCs"          then __var_vp_cs = (([] of VPC).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << VPC.from_xml(reader) } })
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone,
        __var_delegation_set,
        __var_vp_cs,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone.try(&.to_xml(builder, "HostedZone"))
        @delegation_set.try(&.to_xml(builder, "DelegationSet"))
        @vp_cs.try do |__list|
          builder.element("VPCs") do
            __list.each do |__item|
              __item.to_xml(builder, "VPC")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class GetQueryLoggingConfigRequest
    # **Required.**
    # The ID of the configuration for DNS query logging that you want to get
    # information 			about.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetQueryLoggingConfigRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "GetQueryLoggingConfigRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class GetQueryLoggingConfigResponse
    # **Required.**
    # A complex type that contains information about the query logging
    # configuration that 			you specified in a
    # [GetQueryLoggingConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetQueryLoggingConfig.html)
    # request.
    @query_logging_config : AWS::Route53::QueryLoggingConfig? = nil
    define_field_accessors(query_logging_config, AWS::Route53::QueryLoggingConfig)

    def initialize(
      @query_logging_config : AWS::Route53::QueryLoggingConfig? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_query_logging_config : AWS::Route53::QueryLoggingConfig? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "QueryLoggingConfig" then __var_query_logging_config = QueryLoggingConfig.from_xml(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_query_logging_config,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @query_logging_config.try(&.to_xml(builder, "QueryLoggingConfig"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the request to create a
  # hosted 			zone.
  class GetReusableDelegationSetLimitRequest
    # **Required.**
    # Specify `MAX_ZONES_BY_REUSABLE_DELEGATION_SET` to get the maximum
    # number of 			hosted zones that you can associate with the specified
    # reusable delegation set.
    @type_ : (AWS::Route53::ReusableDelegationSetLimitType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::ReusableDelegationSetLimitType | ::String))

    # **Required.**
    # The ID of the delegation set that you want to get the limit for.
    @delegation_set_id : ::String? = nil
    define_field_accessors(delegation_set_id, ::String)

    def initialize(
      @type_ : (AWS::Route53::ReusableDelegationSetLimitType | ::String)? = nil,
      @delegation_set_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetReusableDelegationSetLimitRequest", "type_") if @type_.nil?
      raise ::AWS::MissingRequiredFieldError.new("GetReusableDelegationSetLimitRequest", "delegation_set_id") if @delegation_set_id.nil?
    end

    def make_xml_body(root_name : ::String = "GetReusableDelegationSetLimitRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the requested limit.
  class GetReusableDelegationSetLimitResponse
    # **Required.**
    # The current setting for the limit on hosted zones that you can
    # associate with the 			specified reusable delegation set.
    @limit : AWS::Route53::ReusableDelegationSetLimit? = nil
    define_field_accessors(limit, AWS::Route53::ReusableDelegationSetLimit)

    # **Required.**
    # The current number of hosted zones that you can associate with the
    # specified reusable 			delegation set.
    @count : ::Int64? = 0_i64
    define_field_accessors(count, ::Int64)

    def initialize(
      @limit : AWS::Route53::ReusableDelegationSetLimit? = nil,
      @count : ::Int64? = 0_i64,
    )
    end

    def correct_required_defaults! : Nil
      @count = 0 if @count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_limit : AWS::Route53::ReusableDelegationSetLimit? = nil
      __var_count : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Limit" then __var_limit = ReusableDelegationSetLimit.from_xml(reader)
        when "Count" then __var_count = AWS::Core::XML.read_i64(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_limit,
        __var_count.nil? ? (0_i64) : __var_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @limit.try(&.to_xml(builder, "Limit"))
        @count.try do |__value|
          builder.element("Count") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get information about a specified reusable delegation set.
  class GetReusableDelegationSetRequest
    # **Required.**
    # The ID of the reusable delegation set that you want to get a list of
    # name servers 			for.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetReusableDelegationSetRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "GetReusableDelegationSetRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to the
  # `GetReusableDelegationSet` 			request.
  class GetReusableDelegationSetResponse
    # **Required.**
    # A complex type that contains information about the reusable delegation
    # set.
    @delegation_set : AWS::Route53::DelegationSet? = nil
    define_field_accessors(delegation_set, AWS::Route53::DelegationSet)

    def initialize(
      @delegation_set : AWS::Route53::DelegationSet? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_delegation_set : AWS::Route53::DelegationSet? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "DelegationSet" then __var_delegation_set = DelegationSet.from_xml(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_delegation_set,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @delegation_set.try(&.to_xml(builder, "DelegationSet"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Request to get the number of traffic policy instances that are
  # associated with the 			current Amazon Web Services account.
  class GetTrafficPolicyInstanceCountRequest
    def initialize
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "GetTrafficPolicyInstanceCountRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains information about the resource record sets
  # that Amazon 			Route 53 created based on a specified traffic policy.
  class GetTrafficPolicyInstanceCountResponse
    # **Required.**
    # The number of traffic policy instances that are associated with the
    # current Amazon Web Services account.
    @traffic_policy_instance_count : ::Int32? = nil
    define_field_accessors(traffic_policy_instance_count, ::Int32)

    def initialize(
      @traffic_policy_instance_count : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @traffic_policy_instance_count = 0 if @traffic_policy_instance_count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instance_count : ::Int32? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstanceCount" then __var_traffic_policy_instance_count = AWS::Core::XML.read_i32(reader)
        else                                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instance_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instance_count.try do |__value|
          builder.element("TrafficPolicyInstanceCount") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Gets information about a specified traffic policy instance.
  class GetTrafficPolicyInstanceRequest
    # **Required.**
    # The ID of the traffic policy instance that you want to get information
    # about.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetTrafficPolicyInstanceRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "GetTrafficPolicyInstanceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains information about the resource record sets
  # that Amazon 			Route 53 created based on a specified traffic policy.
  class GetTrafficPolicyInstanceResponse
    # **Required.**
    # A complex type that contains settings for the traffic policy instance.
    @traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil
    define_field_accessors(traffic_policy_instance, AWS::Route53::TrafficPolicyInstance)

    def initialize(
      @traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstance" then __var_traffic_policy_instance = TrafficPolicyInstance.from_xml(reader)
        else                              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instance,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instance.try(&.to_xml(builder, "TrafficPolicyInstance"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Gets information about a specific traffic policy version.
  class GetTrafficPolicyRequest
    # **Required.**
    # The ID of the traffic policy that you want to get information about.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The version number of the traffic policy that you want to get
    # information 			about.
    @version : ::Int32? = nil
    define_field_accessors(version, ::Int32)

    def initialize(
      @id : ::String? = nil,
      @version : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("GetTrafficPolicyRequest", "id") if @id.nil?
      raise ::AWS::MissingRequiredFieldError.new("GetTrafficPolicyRequest", "version") if @version.nil?
    end

    def make_xml_body(root_name : ::String = "GetTrafficPolicyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class GetTrafficPolicyResponse
    # **Required.**
    # A complex type that contains settings for the specified traffic
    # policy.
    @traffic_policy : AWS::Route53::TrafficPolicy? = nil
    define_field_accessors(traffic_policy, AWS::Route53::TrafficPolicy)

    def initialize(
      @traffic_policy : AWS::Route53::TrafficPolicy? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy : AWS::Route53::TrafficPolicy? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicy" then __var_traffic_policy = TrafficPolicy.from_xml(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy.try(&.to_xml(builder, "TrafficPolicy"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about one health check that is
  # associated 			with the current Amazon Web Services account.
  class HealthCheck
    # **Required.**
    # The identifier that Amazon Route 53 assigned to the health check when
    # you created it. 			When you add or update a resource record set, you
    # use this value to specify which health 			check to use. The value can
    # be up to 64 characters long.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # A unique string that you specified when you created the health check.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # **Required.**
    # A complex type that contains detailed information about one health
    # check.
    @health_check_config : AWS::Route53::HealthCheckConfig? = nil
    define_field_accessors(health_check_config, AWS::Route53::HealthCheckConfig)

    # **Required.**
    # The version of the health check. You can optionally pass this value in
    # a call to 				`UpdateHealthCheck` to prevent overwriting another
    # change to the health 			check.
    @health_check_version : ::Int64? = nil
    define_field_accessors(health_check_version, ::Int64)

    # If the health check was created by another service, the service that
    # created the 			health check. When a health check is created by another
    # service, you can't edit or 			delete it using Amazon Route 53.
    @linked_service : AWS::Route53::LinkedService? = nil
    define_field_accessors(linked_service, AWS::Route53::LinkedService)

    # A complex type that contains information about the CloudWatch alarm
    # that Amazon Route 			53 is monitoring for this health check.
    @cloud_watch_alarm_configuration : AWS::Route53::CloudWatchAlarmConfiguration? = nil
    define_field_accessors(cloud_watch_alarm_configuration, AWS::Route53::CloudWatchAlarmConfiguration)

    def initialize(
      @id : ::String? = nil,
      @caller_reference : ::String? = nil,
      @health_check_config : AWS::Route53::HealthCheckConfig? = nil,
      @health_check_version : ::Int64? = nil,
      @linked_service : AWS::Route53::LinkedService? = nil,
      @cloud_watch_alarm_configuration : AWS::Route53::CloudWatchAlarmConfiguration? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @caller_reference = "" if @caller_reference.nil?
      @health_check_version = 0 if @health_check_version.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_caller_reference : ::String? = nil
      __var_health_check_config : AWS::Route53::HealthCheckConfig? = nil
      __var_health_check_version : ::Int64? = nil
      __var_linked_service : AWS::Route53::LinkedService? = nil
      __var_cloud_watch_alarm_configuration : AWS::Route53::CloudWatchAlarmConfiguration? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"                           then __var_id = AWS::Core::XML.read_text(reader)
        when "CallerReference"              then __var_caller_reference = AWS::Core::XML.read_text(reader)
        when "HealthCheckConfig"            then __var_health_check_config = HealthCheckConfig.from_xml(reader)
        when "HealthCheckVersion"           then __var_health_check_version = AWS::Core::XML.read_i64(reader)
        when "LinkedService"                then __var_linked_service = LinkedService.from_xml(reader)
        when "CloudWatchAlarmConfiguration" then __var_cloud_watch_alarm_configuration = CloudWatchAlarmConfiguration.from_xml(reader)
        else                                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_caller_reference,
        __var_health_check_config,
        __var_health_check_version,
        __var_linked_service,
        __var_cloud_watch_alarm_configuration,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @health_check_config.try(&.to_xml(builder, "HealthCheckConfig"))
        @health_check_version.try do |__value|
          builder.element("HealthCheckVersion") { builder.text(__value.to_s) }
        end
        @linked_service.try(&.to_xml(builder, "LinkedService"))
        @cloud_watch_alarm_configuration.try(&.to_xml(builder, "CloudWatchAlarmConfiguration"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class HealthCheckAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The health check you're attempting to create already exists. Amazon
  # Route 53 returns 			this error when you submit a request that has the
  # following values:
  #
  # - The same value for `CallerReference` as an existing health check, and
  #   one or more values that differ from the existing health check that has
  #   the same caller reference.
  # - The same value for `CallerReference` as a health check that you
  #   created and later deleted, regardless of the other settings in the
  #   request.
  class HealthCheckAlreadyExists < ServiceError
    getter payload : HealthCheckAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HealthCheckAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HealthCheckAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HealthCheckAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HealthCheckAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HealthCheckAlreadyExistsPayload = HealthCheckAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains information about the health check.
  class HealthCheckConfig
    # **Required.**
    # The type of health check that you want to create, which indicates how
    # Amazon Route 53 			determines whether an endpoint is healthy.
    #
    # **Important:**
    #
    # You can't change the value of `Type` after you create a health
    # 				check.
    #
    # You can create the following types of health checks:
    #
    # - **HTTP**: Route 53 tries to establish a TCP connection. If
    #   successful, Route 53 submits an HTTP request and waits for an HTTP
    #   status code of 200 or greater and less than 400.
    # - **HTTPS**: Route 53 tries to establish a TCP connection. If
    #   successful, Route 53 submits an HTTPS request and waits for an HTTP
    #   status code of 200 or greater and less than 400. If you specify
    #   `HTTPS` for the value of `Type`, the endpoint must support TLS v1.0,
    #   v1.1, or v1.2.
    # - **HTTP_STR_MATCH**: Route 53 tries to establish a TCP connection. If
    #   successful, Route 53 submits an HTTP request and searches the first
    #   5,120 bytes of the response body for the string that you specify in
    #   `SearchString`.
    # - **HTTPS_STR_MATCH**: Route 53 tries to establish a TCP connection.
    #   If successful, Route 53 submits an `HTTPS` request and searches the
    #   first 5,120 bytes of the response body for the string that you
    #   specify in `SearchString`.
    # - **TCP**: Route 53 tries to establish a TCP connection.
    # - **CLOUDWATCH_METRIC**: The health check is associated with a
    #   CloudWatch alarm. If the state of the alarm is `OK`, the health
    #   check is considered healthy. If the state is `ALARM`, the health
    #   check is considered unhealthy. If CloudWatch doesn't have sufficient
    #   data to determine whether the state is `OK` or `ALARM`, the health
    #   check status depends on the setting for
    #   `InsufficientDataHealthStatus`: `Healthy`, `Unhealthy`, or
    #   `LastKnownStatus`.
    # - **CALCULATED**: For health checks that monitor the status of other
    #   health checks, Route 53 adds up the number of health checks that
    #   Route 53 health checkers consider to be healthy and compares that
    #   number with the value of `HealthThreshold`.
    # - **RECOVERY_CONTROL**: The health check is associated with a Route53
    #   Application Recovery Controller routing control. If the routing
    #   control state is `ON`, the health check is considered healthy. If
    #   the state is `OFF`, the health check is considered unhealthy.
    #
    # For more information, see [How Route 53 Determines Whether an Endpoint
    # Is
    # Healthy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-determining-health-of-endpoints.html)
    # in the 				*Amazon Route 53 Developer Guide*.
    @type_ : (AWS::Route53::HealthCheckType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::HealthCheckType | ::String))

    # The IPv4 or IPv6 IP address of the endpoint that you want Amazon Route
    # 53 to perform 			health checks on. If you don't specify a value for
    # `IPAddress`, Route 53 			sends a DNS request to resolve the domain
    # name that you specify in 				`FullyQualifiedDomainName` at the
    # interval that you specify in 				`RequestInterval`. Using an IP
    # address returned by DNS, Route 53 then 			checks the health of the
    # endpoint.
    #
    # Use one of the following formats for the value of `IPAddress`:
    #
    # - **IPv4 address**: four values between 0 and 255, separated by
    #   periods (.), for example, `192.0.2.44`.
    # - **IPv6 address**: eight groups of four hexadecimal values, separated
    #   by colons (:), for example,
    #   `2001:0db8:85a3:0000:0000:abcd:0001:2345`. You can also shorten IPv6
    #   addresses as described in RFC 5952, for example,
    #   `2001:db8:85a3::abcd:1:2345`.
    #
    # For a public health check, if the endpoint is an EC2 instance, we
    # recommend that you create an Elastic IP 			address, associate it with
    # your EC2 instance, and specify the Elastic IP address for
    # 				`IPAddress`. This ensures that the IP address of your instance
    # will never 			change.
    #
    # For more information, see
    # [FullyQualifiedDomainName](https://docs.aws.amazon.com/Route53/latest/APIReference/API_UpdateHealthCheck.html#Route53-UpdateHealthCheck-request-FullyQualifiedDomainName).
    #
    # Constraints: For a public health check (`EndpointType` of `PUBLIC`,
    # the 			default), Route 53 can't check the health of endpoints for
    # which the IP address is 			in local, private, non-routable, or
    # multicast ranges. For more information about IP 			addresses for which
    # you can't create public health checks, see the following documents:
    #
    # - [RFC 5735, Special Use IPv4
    #   Addresses](https://tools.ietf.org/html/rfc5735)
    # - [RFC 6598, IANA-Reserved IPv4 Prefix for Shared Address
    #   Space](https://tools.ietf.org/html/rfc6598)
    # - [RFC 5156, Special-Use IPv6
    #   Addresses](https://tools.ietf.org/html/rfc5156)
    #
    # For a private endpoint health check (`EndpointType` of `PRIVATE`),
    # 			if you specify `IPAddress`, it must be a private IPv4 or IPv6
    # address. Route 53 sends health checks to it from 			the health check
    # source that you specify in `HealthCheckSourceId`.
    #
    # When the value of `Type` is `CALCULATED` or 				`CLOUDWATCH_METRIC`,
    # omit `IPAddress`.
    @ip_address : ::String? = nil
    define_field_accessors(ip_address, ::String)

    # The port on the endpoint that you want Amazon Route 53 to perform
    # health checks 			on.
    #
    # **Note:**
    #
    # Don't specify a value for `Port` when you specify a value for
    # 					`Type` of `CLOUDWATCH_METRIC` or 				`CALCULATED`.
    @port : ::Int32? = nil
    define_field_accessors(port, ::Int32)

    # The path, if any, that you want Amazon Route 53 to request when
    # performing health 			checks. The path can be any value for which your
    # endpoint will return an HTTP status 			code of 2xx or 3xx when the
    # endpoint is healthy, for example, the file
    # 			/docs/route53-health-check.html. You can also include query string
    # parameters, for 			example, `/welcome.html?language=jp&login=y`.
    @resource_path : ::String? = nil
    define_field_accessors(resource_path, ::String)

    # Amazon Route 53 behavior depends on whether you specify a value for
    # 				`IPAddress`.
    #
    # **If you specify a value for** `IPAddress`:
    #
    # Amazon Route 53 sends health check requests to the specified IPv4 or
    # IPv6 address and 			passes the value of `FullyQualifiedDomainName` in
    # the `Host` 			header for all health checks except TCP health checks.
    # This is typically the fully 			qualified DNS name of the endpoint on
    # which you want Route 53 to perform health 			checks.
    #
    # When Route 53 checks the health of an endpoint, here is how it
    # constructs the 				`Host` header:
    #
    # - If you specify a value of `80` for `Port` and `HTTP` or
    #   `HTTP_STR_MATCH` for `Type`, Route 53 passes the value of
    #   `FullyQualifiedDomainName` to the endpoint in the Host header.
    # - If you specify a value of `443` for `Port` and `HTTPS` or
    #   `HTTPS_STR_MATCH` for `Type`, Route 53 passes the value of
    #   `FullyQualifiedDomainName` to the endpoint in the `Host` header.
    # - If you specify another value for `Port` and any value except `TCP`
    #   for `Type`, Route 53 passes `FullyQualifiedDomainName:Port` to the
    #   endpoint in the `Host` header.
    #
    # If you don't specify a value for `FullyQualifiedDomainName`, Route 53
    # 			substitutes the value of `IPAddress` in the `Host` header in each
    # 			of the preceding cases.
    #
    # **If you don't specify a value for** `IPAddress`:
    #
    # Route 53 sends a DNS request to the domain that you specify for
    # 				`FullyQualifiedDomainName` at the interval that you specify for
    # 				`RequestInterval`. Using an IPv4 address that DNS returns, Route
    # 53 then 			checks the health of the endpoint.
    #
    # **Note:**
    #
    # If you don't specify a value for `IPAddress`, Route 53 uses only IPv4
    # 				to send health checks to the endpoint. If there's no resource
    # record set with a type 				of A for the name that you specify for
    # `FullyQualifiedDomainName`, the 				health check fails with a "DNS
    # resolution failed" error.
    #
    # If you want to check the health of weighted, latency, or failover
    # resource record sets 			and you choose to specify the endpoint only by
    # `FullyQualifiedDomainName`, we 			recommend that you create a separate
    # health check for each endpoint. For example, create 			a health check
    # for each HTTP server that is serving content for www.example.com. For
    # the 			value of `FullyQualifiedDomainName`, specify the domain name of
    # the server 			(such as us-east-2-www.example.com), not the name of the
    # resource record sets 			(www.example.com).
    #
    # **Important:**
    #
    # In this configuration, if you create a health check for which the
    # value of 					`FullyQualifiedDomainName` matches the name of the
    # resource record 				sets and you then associate the health check with
    # those resource record sets, health 				check results will be
    # unpredictable.
    #
    # In addition, if the value that you specify for `Type` is `HTTP`,
    # 				`HTTPS`, `HTTP_STR_MATCH`, or `HTTPS_STR_MATCH`, 			Route 53
    # passes the value of `FullyQualifiedDomainName` in the 				`Host`
    # header, as it does when you specify a value for 				`IPAddress`. If
    # the value of `Type` is `TCP`, Route 			53 doesn't pass a `Host`
    # header.
    @fully_qualified_domain_name : ::String? = nil
    define_field_accessors(fully_qualified_domain_name, ::String)

    # If the value of Type is `HTTP_STR_MATCH` or `HTTPS_STR_MATCH`, 			the
    # string that you want Amazon Route 53 to search for in the response
    # body from the 			specified resource. If the string appears in the
    # response body, Route 53 considers the 			resource healthy.
    #
    # Route 53 considers case when searching for `SearchString` in the
    # response 			body.
    @search_string : ::String? = nil
    define_field_accessors(search_string, ::String)

    # The number of seconds between the time that Amazon Route 53 gets a
    # response from your 			endpoint and the time that it sends the next
    # health check request. Each Route 53 health 			checker makes requests
    # at this interval.
    #
    # `RequestInterval` is not supported when you specify a value for
    # 			`Type` of `RECOVERY_CONTROL`.
    #
    # **Important:**
    #
    # You can't change the value of `RequestInterval` after you create a
    # 				health check.
    #
    # If you don't specify a value for `RequestInterval`, the default value
    # is 				`30` seconds.
    @request_interval : ::Int32? = nil
    define_field_accessors(request_interval, ::Int32)

    # The number of consecutive health checks that an endpoint must pass or
    # fail for Amazon 			Route 53 to change the current status of the
    # endpoint from unhealthy to healthy or vice 			versa. For more
    # information, see [How Amazon Route 53 Determines Whether an Endpoint
    # Is
    # Healthy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-determining-health-of-endpoints.html)
    # in the 				*Amazon Route 53 Developer Guide*.
    #
    # `FailureThreshold` is not supported when you specify a value for
    # 			`Type` of `RECOVERY_CONTROL`.
    #
    # Otherwise, if you don't specify a value for `FailureThreshold`, the
    # default value is 			three health checks.
    @failure_threshold : ::Int32? = nil
    define_field_accessors(failure_threshold, ::Int32)

    # Specify whether you want Amazon Route 53 to measure the latency
    # between health 			checkers in multiple Amazon Web Services regions and
    # your endpoint, and to display 			CloudWatch latency graphs on the
    # **Health Checks** page in 			the Route 53 console.
    #
    # `MeasureLatency` is not supported when you specify a value for
    # 			`Type` of `RECOVERY_CONTROL`.
    #
    # **Important:**
    #
    # You can't change the value of `MeasureLatency` after you create a
    # 				health check.
    @measure_latency : ::Bool? = nil
    define_field_accessors(measure_latency, ::Bool)

    # Specify whether you want Amazon Route 53 to invert the status of a
    # health check, for 			example, to consider a health check unhealthy
    # when it otherwise would be considered 			healthy.
    @inverted : ::Bool? = nil
    define_field_accessors(inverted, ::Bool)

    # Stops Route 53 from performing health checks. When you disable a
    # health check, here's 			what happens:
    #
    # - **Health checks that check the health of endpoints:** Route 53 stops
    #   submitting requests to your application, server, or other resource.
    # - **Calculated health checks:** Route 53 stops aggregating the status
    #   of the referenced health checks.
    # - **Health checks that monitor CloudWatch alarms:** Route 53 stops
    #   monitoring the corresponding CloudWatch metrics.
    #
    # After you disable a health check, Route 53 considers the status of the
    # health check to 			always be healthy. If you configured DNS failover,
    # Route 53 continues to route traffic 			to the corresponding resources.
    # If you want to stop routing traffic to a resource, 			change the value
    # of
    # [Inverted](https://docs.aws.amazon.com/Route53/latest/APIReference/API_UpdateHealthCheck.html#Route53-UpdateHealthCheck-request-Inverted).
    #
    # Charges for a health check still apply when the health check is
    # disabled. For more 			information, see [Amazon Route 53
    # 				Pricing](http://aws.amazon.com/route53/pricing/).
    @disabled : ::Bool? = nil
    define_field_accessors(disabled, ::Bool)

    # The number of child health checks that are associated with a
    # `CALCULATED` 			health check that Amazon Route 53 must consider
    # healthy for the `CALCULATED` 			health check to be considered healthy.
    # To specify the child health checks that you want 			to associate with
    # a `CALCULATED` health check, use the
    # [ChildHealthChecks](https://docs.aws.amazon.com/Route53/latest/APIReference/API_UpdateHealthCheck.html#Route53-UpdateHealthCheck-request-ChildHealthChecks)
    # element.
    #
    # Note the following:
    #
    # - If you specify a number greater than the number of child health
    #   checks, Route 53 always considers this health check to be unhealthy.
    # - If you specify `0`, Route 53 always considers this health check to
    #   be healthy.
    @health_threshold : ::Int32? = nil
    define_field_accessors(health_threshold, ::Int32)

    # (CALCULATED Health Checks Only) A complex type that contains one
    # 				`ChildHealthCheck` element for each health check that you want to
    # 			associate with a `CALCULATED` health check.
    @child_health_checks : ::Array(::String)? = nil
    define_field_accessors(child_health_checks, ::Array(::String))

    # Specify whether you want Amazon Route 53 to send the value of
    # 				`FullyQualifiedDomainName` to the endpoint in the
    # 				`client_hello` message during TLS negotiation. This allows the
    # endpoint 			to respond to `HTTPS` health check requests with the
    # applicable SSL/TLS 			certificate.
    #
    # Some endpoints require that `HTTPS` requests include the host name in
    # the 				`client_hello` message. If you don't enable SNI, the status of
    # the health 			check will be `SSL alert handshake_failure`. A health
    # check can also have 			that status for other reasons. If SNI is
    # enabled and you're still getting the error, 			check the SSL/TLS
    # configuration on your endpoint and confirm that your certificate is
    # 			valid.
    #
    # The SSL/TLS certificate on your endpoint includes a domain name in the
    # `Common 				Name` field and possibly several more in the `Subject
    # Alternative 				Names` field. One of the domain names in the
    # certificate should match the 			value that you specify for
    # `FullyQualifiedDomainName`. If the endpoint 			responds to the
    # `client_hello` message with a certificate that does not 			include the
    # domain name that you specified in `FullyQualifiedDomainName`, a
    # 			health checker will retry the handshake. In the second attempt, the
    # health checker will 			omit `FullyQualifiedDomainName` from the
    # `client_hello` 			message.
    @enable_sni : ::Bool? = nil
    define_field_accessors(enable_sni, ::Bool)

    # A complex type that contains one `Region` element for each region from
    # 			which you want Amazon Route 53 health checkers to check the
    # specified endpoint.
    #
    # If you don't specify any regions, Route 53 health checkers
    # automatically performs 			checks from all of the regions that are
    # listed under **Valid 				Values**.
    #
    # If you update a health check to remove a region that has been
    # performing health 			checks, Route 53 will briefly continue to perform
    # checks from that region to ensure that 			some health checkers are
    # always checking the endpoint (for example, if you replace three
    # 			regions with four different regions).
    @regions : ::Array((AWS::Route53::HealthCheckRegion | ::String))? = nil
    define_field_accessors(regions, ::Array((AWS::Route53::HealthCheckRegion | ::String)))

    # A complex type that identifies the CloudWatch alarm that you want
    # Amazon Route 53 			health checkers to use to determine whether the
    # specified health check is 			healthy.
    @alarm_identifier : AWS::Route53::AlarmIdentifier? = nil
    define_field_accessors(alarm_identifier, AWS::Route53::AlarmIdentifier)

    # When CloudWatch has insufficient data about the metric to determine
    # the alarm state, 			the status that you want Amazon Route 53 to assign
    # to the health check:
    #
    # - `Healthy`: Route 53 considers the health check to be healthy.
    # - `Unhealthy`: Route 53 considers the health check to be unhealthy.
    # - `LastKnownStatus`: Route 53 uses the status of the health check from
    #   the last time that CloudWatch had sufficient data to determine the
    #   alarm state. For new health checks that have no last known status,
    #   the default status for the health check is healthy.
    @insufficient_data_health_status : (AWS::Route53::InsufficientDataHealthStatus | ::String)? = nil
    define_field_accessors(insufficient_data_health_status, (AWS::Route53::InsufficientDataHealthStatus | ::String))

    # The Amazon Resource Name (ARN) for the Route 53 Application Recovery
    # Controller 			routing control.
    #
    # For more information about Route 53 Application Recovery Controller,
    # see [Route 53 Application Recovery Controller Developer
    # Guide.](https://docs.aws.amazon.com/r53recovery/latest/dg/what-is-route-53-recovery.html).
    @routing_control_arn : ::String? = nil
    define_field_accessors(routing_control_arn, ::String)

    # Specifies whether the health check targets a public endpoint or a
    # private endpoint in a 			virtual private cloud (VPC). Valid values:
    #
    # - `PUBLIC`: The health check targets an endpoint that is reachable
    #   over the internet. This is the default.
    # - `PRIVATE`: The health check targets a private endpoint in your
    #   virtual private cloud. You must also specify `HealthCheckSourceId`.
    #   `PRIVATE` isn't supported for health checks with a `Type` of
    #   `CALCULATED`, `CLOUDWATCH_METRIC`, or `RECOVERY_CONTROL`.
    #
    # **Important:**
    #
    # You can't change the value of `EndpointType` after you create a health
    # 				check.
    @endpoint_type : (AWS::Route53::EndpointType | ::String)? = nil
    define_field_accessors(endpoint_type, (AWS::Route53::EndpointType | ::String))

    # The ID of the health check source that Route 53 uses to send health
    # checks to a private 			endpoint. Required when `EndpointType` is
    # `PRIVATE`.
    #
    # You can change `HealthCheckSourceId` on an existing private health
    # check. You can't add it to a public 			health check.
    #
    # Each health check source supports a limited number of active health
    # checks. If you reach that limit, specify a different health check
    # source.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    def initialize(
      @type_ : (AWS::Route53::HealthCheckType | ::String)? = nil,
      @ip_address : ::String? = nil,
      @port : ::Int32? = nil,
      @resource_path : ::String? = nil,
      @fully_qualified_domain_name : ::String? = nil,
      @search_string : ::String? = nil,
      @request_interval : ::Int32? = nil,
      @failure_threshold : ::Int32? = nil,
      @measure_latency : ::Bool? = nil,
      @inverted : ::Bool? = nil,
      @disabled : ::Bool? = nil,
      @health_threshold : ::Int32? = nil,
      @child_health_checks : ::Array(::String)? = nil,
      @enable_sni : ::Bool? = nil,
      @regions : ::Array((AWS::Route53::HealthCheckRegion | ::String))? = nil,
      @alarm_identifier : AWS::Route53::AlarmIdentifier? = nil,
      @insufficient_data_health_status : (AWS::Route53::InsufficientDataHealthStatus | ::String)? = nil,
      @routing_control_arn : ::String? = nil,
      @endpoint_type : (AWS::Route53::EndpointType | ::String)? = nil,
      @health_check_source_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HealthCheckConfig", "type_") if @type_.nil?
      @alarm_identifier.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HealthCheckConfig") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_type_ : (AWS::Route53::HealthCheckType | ::String)? = nil
      __var_ip_address : ::String? = nil
      __var_port : ::Int32? = nil
      __var_resource_path : ::String? = nil
      __var_fully_qualified_domain_name : ::String? = nil
      __var_search_string : ::String? = nil
      __var_request_interval : ::Int32? = nil
      __var_failure_threshold : ::Int32? = nil
      __var_measure_latency : ::Bool? = nil
      __var_inverted : ::Bool? = nil
      __var_disabled : ::Bool? = nil
      __var_health_threshold : ::Int32? = nil
      __var_child_health_checks : ::Array(::String)? = nil
      __var_enable_sni : ::Bool? = nil
      __var_regions : ::Array((AWS::Route53::HealthCheckRegion | ::String))? = nil
      __var_alarm_identifier : AWS::Route53::AlarmIdentifier? = nil
      __var_insufficient_data_health_status : (AWS::Route53::InsufficientDataHealthStatus | ::String)? = nil
      __var_routing_control_arn : ::String? = nil
      __var_endpoint_type : (AWS::Route53::EndpointType | ::String)? = nil
      __var_health_check_source_id : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Type"                         then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckType, __enum_v))
        when "IPAddress"                    then __var_ip_address = AWS::Core::XML.read_text(reader)
        when "Port"                         then __var_port = AWS::Core::XML.read_i32(reader)
        when "ResourcePath"                 then __var_resource_path = AWS::Core::XML.read_text(reader)
        when "FullyQualifiedDomainName"     then __var_fully_qualified_domain_name = AWS::Core::XML.read_text(reader)
        when "SearchString"                 then __var_search_string = AWS::Core::XML.read_text(reader)
        when "RequestInterval"              then __var_request_interval = AWS::Core::XML.read_i32(reader)
        when "FailureThreshold"             then __var_failure_threshold = AWS::Core::XML.read_i32(reader)
        when "MeasureLatency"               then __var_measure_latency = AWS::Core::XML.read_bool(reader)
        when "Inverted"                     then __var_inverted = AWS::Core::XML.read_bool(reader)
        when "Disabled"                     then __var_disabled = AWS::Core::XML.read_bool(reader)
        when "HealthThreshold"              then __var_health_threshold = AWS::Core::XML.read_i32(reader)
        when "ChildHealthChecks"            then __var_child_health_checks = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "EnableSNI"                    then __var_enable_sni = AWS::Core::XML.read_bool(reader)
        when "Regions"                      then __var_regions = (([] of (HealthCheckRegion | ::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckRegion.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckRegion, __enum_v)) } })
        when "AlarmIdentifier"              then __var_alarm_identifier = AlarmIdentifier.from_xml(reader)
        when "InsufficientDataHealthStatus" then __var_insufficient_data_health_status = (__enum_v = AWS::Core::XML.read_text(reader); InsufficientDataHealthStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(InsufficientDataHealthStatus, __enum_v))
        when "RoutingControlArn"            then __var_routing_control_arn = AWS::Core::XML.read_text(reader)
        when "EndpointType"                 then __var_endpoint_type = (__enum_v = AWS::Core::XML.read_text(reader); EndpointType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(EndpointType, __enum_v))
        when "HealthCheckSourceId"          then __var_health_check_source_id = AWS::Core::XML.read_text(reader)
        else                                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_type_,
        __var_ip_address,
        __var_port,
        __var_resource_path,
        __var_fully_qualified_domain_name,
        __var_search_string,
        __var_request_interval,
        __var_failure_threshold,
        __var_measure_latency,
        __var_inverted,
        __var_disabled,
        __var_health_threshold,
        __var_child_health_checks,
        __var_enable_sni,
        __var_regions,
        __var_alarm_identifier,
        __var_insufficient_data_health_status,
        __var_routing_control_arn,
        __var_endpoint_type,
        __var_health_check_source_id,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @ip_address.try do |__value|
          builder.element("IPAddress") { builder.text(__value.to_s) }
        end
        @port.try do |__value|
          builder.element("Port") { builder.text(__value.to_s) }
        end
        @resource_path.try do |__value|
          builder.element("ResourcePath") { builder.text(__value.to_s) }
        end
        @fully_qualified_domain_name.try do |__value|
          builder.element("FullyQualifiedDomainName") { builder.text(__value.to_s) }
        end
        @search_string.try do |__value|
          builder.element("SearchString") { builder.text(__value.to_s) }
        end
        @request_interval.try do |__value|
          builder.element("RequestInterval") { builder.text(__value.to_s) }
        end
        @failure_threshold.try do |__value|
          builder.element("FailureThreshold") { builder.text(__value.to_s) }
        end
        @measure_latency.try do |__value|
          builder.element("MeasureLatency") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @inverted.try do |__value|
          builder.element("Inverted") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @disabled.try do |__value|
          builder.element("Disabled") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @health_threshold.try do |__value|
          builder.element("HealthThreshold") { builder.text(__value.to_s) }
        end
        @child_health_checks.try do |__list|
          builder.element("ChildHealthChecks") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("ChildHealthCheck") { builder.text(__value_1.to_s) }
            end
          end
        end
        @enable_sni.try do |__value|
          builder.element("EnableSNI") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @regions.try do |__list|
          builder.element("Regions") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("Region") { builder.text(__value_1.to_s) }
            end
          end
        end
        @alarm_identifier.try(&.to_xml(builder, "AlarmIdentifier"))
        @insufficient_data_health_status.try do |__value|
          builder.element("InsufficientDataHealthStatus") { builder.text(__value.to_s) }
        end
        @routing_control_arn.try do |__value|
          builder.element("RoutingControlArn") { builder.text(__value.to_s) }
        end
        @endpoint_type.try do |__value|
          builder.element("EndpointType") { builder.text(__value.to_s) }
        end
        @health_check_source_id.try do |__value|
          builder.element("HealthCheckSourceId") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class HealthCheckInUsePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # **Deprecated.**
  #
  # This error code is not in use.
  class HealthCheckInUse < ServiceError
    getter payload : HealthCheckInUsePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HealthCheckInUsePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HealthCheckInUsePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HealthCheckInUsePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HealthCheckInUse",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HealthCheckInUsePayload = HealthCheckInUsePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains the last failure reason as reported by one
  # Amazon Route 			53 health checker.
  class HealthCheckObservation
    # The region of the Amazon Route 53 health checker that provided the
    # status in 				`StatusReport`.
    @region : (AWS::Route53::HealthCheckRegion | ::String)? = nil
    define_field_accessors(region, (AWS::Route53::HealthCheckRegion | ::String))

    # The IP address of the Amazon Route 53 health checker that provided the
    # failure reason 			in `StatusReport`.
    @ip_address : ::String? = nil
    define_field_accessors(ip_address, ::String)

    # A complex type that contains the last failure reason as reported by
    # one Amazon Route 			53 health checker and the time of the failed
    # health check.
    @status_report : AWS::Route53::StatusReport? = nil
    define_field_accessors(status_report, AWS::Route53::StatusReport)

    def initialize(
      @region : (AWS::Route53::HealthCheckRegion | ::String)? = nil,
      @ip_address : ::String? = nil,
      @status_report : AWS::Route53::StatusReport? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_region : (AWS::Route53::HealthCheckRegion | ::String)? = nil
      __var_ip_address : ::String? = nil
      __var_status_report : AWS::Route53::StatusReport? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Region"       then __var_region = (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckRegion.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckRegion, __enum_v))
        when "IPAddress"    then __var_ip_address = AWS::Core::XML.read_text(reader)
        when "StatusReport" then __var_status_report = StatusReport.from_xml(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_region,
        __var_ip_address,
        __var_status_report,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @region.try do |__value|
          builder.element("Region") { builder.text(__value.to_s) }
        end
        @ip_address.try do |__value|
          builder.element("IPAddress") { builder.text(__value.to_s) }
        end
        @status_report.try(&.to_xml(builder, "StatusReport"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::HealthCheckRegion, HealthCheckRegion,
    {UsEast1, "us-east-1", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {EuWest1, "eu-west-1", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {SaEast1, "sa-east-1", ""},
  )

  # A complex type that contains information about a health check source:
  # its ID, its status, and the virtual private cloud (VPC), subnets, and
  # security groups from which Route 53 sends health check requests to
  # private endpoints.
  class HealthCheckSource
    # **Required.**
    # The ID of the health check source. Route 53 assigns this ID when it
    # creates the source.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    # **Required.**
    # The current status of the health check source. The health check source
    # status can have one of the following values:
    #
    # - `CREATE_PENDING` - Route 53 accepted the request to create the
    #   source and hasn't started creating it. You can't use the source in a
    #   health check until its status is `CREATE_COMPLETED`.
    # - `CREATE_IN_PROGRESS` - Route 53 is creating the source. You can't
    #   use the source in a health check until its status is
    #   `CREATE_COMPLETED`.
    # - `CREATE_COMPLETED` - The source is ready to use.
    # - `CREATE_FAILED` - Route 53 couldn't create the source.
    #   `StatusReasonCode` and `StatusReason` explain why.
    # - `DELETE_PENDING` - Route 53 accepted the request to delete the
    #   source and hasn't started deleting it.
    # - `DELETE_IN_PROGRESS` - Route 53 is deleting the source.
    # - `DELETE_COMPLETED` - Route 53 has deleted the source. You can't
    #   retrieve a health check source in this status:
    #   `GetHealthCheckSource` returns `NoSuchHealthCheckSource`.
    # - `DELETE_FAILED` - Route 53 couldn't delete the source.
    #   `StatusReasonCode` and `StatusReason` explain why.
    #
    # If the status is `CREATE_FAILED`, fix the cause that
    # `StatusReasonCode` indicates, and then either retry
    # `CreateHealthCheckSource` with the same `CallerReference` and
    # settings, or delete the source and create a new one. If the status is
    # `DELETE_FAILED`, retry the `DeleteHealthCheckSource` request.
    @health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil
    define_field_accessors(health_check_source_status, (AWS::Route53::HealthCheckSourceStatus | ::String))

    # **Required.**
    # The virtual private cloud (VPC), subnets, and security groups for the
    # health check source.
    @health_check_source_config : AWS::Route53::HealthCheckSourceConfig? = nil
    define_field_accessors(health_check_source_config, AWS::Route53::HealthCheckSourceConfig)

    # A code that indicates why the health check source has a status of
    # `CREATE_FAILED` or `DELETE_FAILED`. Route 53 returns this member only
    # when the status is one of those values. The code can have one of the
    # following values:
    #
    # - `INSUFFICIENT_SUBNET_IPS` - One of the specified subnets doesn't
    #   have enough free private IP addresses. Check the available IP
    #   addresses in each subnet, and delete network interfaces that you
    #   don't need.
    # - `EC2_LIMIT_EXCEEDED` - Your account reached an Amazon virtual
    #   private cloud (VPC) quota for network interfaces or security groups.
    #   Delete network interfaces that you don't need, specify fewer
    #   security groups, or request a quota increase.
    # - `INVALID_SUBNET` - One of the specified subnets doesn't exist or
    #   isn't valid, or an `AvailabilityZoneId` doesn't match the
    #   Availability Zone of its subnet. Check that each subnet ID is
    #   correct, that the subnet exists, and that each `AvailabilityZoneId`
    #   matches its subnet.
    # - `INVALID_SECURITY_GROUP` - One of the specified security groups
    #   doesn't exist or isn't valid. Check that each security group ID is
    #   correct and that the security group exists.
    # - `INVALID_CONFIGURATION` - The combination of VPC, subnets, and
    #   security groups isn't valid. Check that `VpcId` is correct and
    #   exists, that each subnet is in that VPC, and that the security
    #   groups for each subnet are in the same VPC as that subnet.
    # - `SLR_MISSING_OR_NOT_ASSUMABLE` - Route 53 couldn't assume its
    #   service-linked role in your account. In IAM, check that the
    #   service-linked role for Route 53 private endpoint health checks
    #   exists and that no deletion task for it is in progress.
    # - `INTERNAL_ERROR` - Route 53 encountered an internal error. Contact
    #   Amazon Web Services Support and provide the health check source ID.
    @status_reason_code : (AWS::Route53::HealthCheckSourceStatusReasonCode | ::String)? = nil
    define_field_accessors(status_reason_code, (AWS::Route53::HealthCheckSourceStatusReasonCode | ::String))

    # A description of why the health check source has a status of
    # `CREATE_FAILED` or `DELETE_FAILED`, and what you can do about it. The
    # text corresponds to the value of `StatusReasonCode`. Route 53 returns
    # this member only when `StatusReasonCode` is present.
    @status_reason : ::String? = nil
    define_field_accessors(status_reason, ::String)

    def initialize(
      @health_check_source_id : ::String? = nil,
      @health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil,
      @health_check_source_config : AWS::Route53::HealthCheckSourceConfig? = nil,
      @status_reason_code : (AWS::Route53::HealthCheckSourceStatusReasonCode | ::String)? = nil,
      @status_reason : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_source_id = "" if @health_check_source_id.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_source_id : ::String? = nil
      __var_health_check_source_status : (AWS::Route53::HealthCheckSourceStatus | ::String)? = nil
      __var_health_check_source_config : AWS::Route53::HealthCheckSourceConfig? = nil
      __var_status_reason_code : (AWS::Route53::HealthCheckSourceStatusReasonCode | ::String)? = nil
      __var_status_reason : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckSourceId"     then __var_health_check_source_id = AWS::Core::XML.read_text(reader)
        when "HealthCheckSourceStatus" then __var_health_check_source_status = (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckSourceStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckSourceStatus, __enum_v))
        when "HealthCheckSourceConfig" then __var_health_check_source_config = HealthCheckSourceConfig.from_xml(reader)
        when "StatusReasonCode"        then __var_status_reason_code = (__enum_v = AWS::Core::XML.read_text(reader); HealthCheckSourceStatusReasonCode.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HealthCheckSourceStatusReasonCode, __enum_v))
        when "StatusReason"            then __var_status_reason = AWS::Core::XML.read_text(reader)
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_source_id,
        __var_health_check_source_status,
        __var_health_check_source_config,
        __var_status_reason_code,
        __var_status_reason,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_source_id.try do |__value|
          builder.element("HealthCheckSourceId") { builder.text(__value.to_s) }
        end
        @health_check_source_status.try do |__value|
          builder.element("HealthCheckSourceStatus") { builder.text(__value.to_s) }
        end
        @health_check_source_config.try(&.to_xml(builder, "HealthCheckSourceConfig"))
        @status_reason_code.try do |__value|
          builder.element("StatusReasonCode") { builder.text(__value.to_s) }
        end
        @status_reason.try do |__value|
          builder.element("StatusReason") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class HealthCheckSourceAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The health check source that you're attempting to create already exists.
  # Route 53 returns this error when you submit a request that has the same
  # value for `CallerReference` as an existing health check source and one
  # or more values that differ from the existing health check source. To
  # create another health check source, specify a new value for
  # `CallerReference`. To find the existing health check source, call
  # `ListHealthCheckSources`.
  class HealthCheckSourceAlreadyExists < ServiceError
    getter payload : HealthCheckSourceAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HealthCheckSourceAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HealthCheckSourceAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HealthCheckSourceAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HealthCheckSourceAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HealthCheckSourceAlreadyExistsPayload = HealthCheckSourceAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains the virtual private cloud (VPC), subnets,
  # and security groups for a health check source. You can't change these
  # values after you create the source.
  class HealthCheckSourceConfig
    # **Required.**
    # The ID of the virtual private cloud (VPC) that contains the subnets
    # for the health check source. All subnets in `SubnetConfigurationList`
    # must belong to this VPC.
    @vpc_id : ::String? = nil
    define_field_accessors(vpc_id, ::String)

    # **Required.**
    # A complex type that contains two or three `SubnetConfiguration`
    # elements, one in each Availability Zone that Route 53 uses for
    # private endpoint health checks in the Amazon Web Services Region. The
    # Availability Zones must be distinct. Route 53 creates network
    # interfaces in each subnet and sends health check requests from all of
    # them.
    @subnet_configuration_list : ::Array(AWS::Route53::SubnetConfiguration)? = nil
    define_field_accessors(subnet_configuration_list, ::Array(AWS::Route53::SubnetConfiguration))

    def initialize(
      @vpc_id : ::String? = nil,
      @subnet_configuration_list : ::Array(AWS::Route53::SubnetConfiguration)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HealthCheckSourceConfig", "vpc_id") if @vpc_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("HealthCheckSourceConfig", "subnet_configuration_list") if @subnet_configuration_list.nil?
      @subnet_configuration_list.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def correct_required_defaults! : Nil
      @vpc_id = "" if @vpc_id.nil?
      @subnet_configuration_list = ::Array(AWS::Route53::SubnetConfiguration).new if @subnet_configuration_list.nil?
    end

    def make_xml_body(root_name : ::String = "HealthCheckSourceConfig") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_vpc_id : ::String? = nil
      __var_subnet_configuration_list : ::Array(AWS::Route53::SubnetConfiguration)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "VpcId"                   then __var_vpc_id = AWS::Core::XML.read_text(reader)
        when "SubnetConfigurationList" then __var_subnet_configuration_list = (([] of SubnetConfiguration).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << SubnetConfiguration.from_xml(reader) } })
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_vpc_id,
        __var_subnet_configuration_list,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @vpc_id.try do |__value|
          builder.element("VpcId") { builder.text(__value.to_s) }
        end
        @subnet_configuration_list.try do |__list|
          builder.element("SubnetConfigurationList") do
            __list.each do |__item|
              __item.to_xml(builder, "SubnetConfiguration")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::HealthCheckSourceStatus, HealthCheckSourceStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateCompleted, "CREATE_COMPLETED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteCompleted, "DELETE_COMPLETED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::HealthCheckSourceStatusReasonCode, HealthCheckSourceStatusReasonCode,
    {InsufficientSubnetIps, "INSUFFICIENT_SUBNET_IPS", ""},
    {Ec2LimitExceeded, "EC2_LIMIT_EXCEEDED", ""},
    {InvalidSubnet, "INVALID_SUBNET", ""},
    {InvalidSecurityGroup, "INVALID_SECURITY_GROUP", ""},
    {InvalidConfiguration, "INVALID_CONFIGURATION", ""},
    {SlrMissingOrNotAssumable, "SLR_MISSING_OR_NOT_ASSUMABLE", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::HealthCheckType, HealthCheckType,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
    {HttpStrMatch, "HTTP_STR_MATCH", ""},
    {HttpsStrMatch, "HTTPS_STR_MATCH", ""},
    {Tcp, "TCP", ""},
    {Calculated, "CALCULATED", ""},
    {CloudwatchMetric, "CLOUDWATCH_METRIC", ""},
    {RecoveryControl, "RECOVERY_CONTROL", ""},
  )

  class HealthCheckVersionMismatchPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The value of `HealthCheckVersion` in the request doesn't match the value
  # of 				`HealthCheckVersion` in the health check.
  class HealthCheckVersionMismatch < ServiceError
    getter payload : HealthCheckVersionMismatchPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HealthCheckVersionMismatchPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HealthCheckVersionMismatchPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HealthCheckVersionMismatchPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HealthCheckVersionMismatch",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HealthCheckVersionMismatchPayload = HealthCheckVersionMismatchPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains general information about the hosted zone.
  class HostedZone
    # **Required.**
    # The ID that Amazon Route 53 assigned to the hosted zone when you
    # created it.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The name of the domain. For public hosted zones, this is the name that
    # you have 			registered with your DNS registrar.
    #
    # For information about how to specify characters other than `a-z`,
    # 				`0-9`, and `-` (hyphen) and how to specify internationalized
    # 			domain names, see
    # [CreateHostedZone](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateHostedZone.html).
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The value that you specified for `CallerReference` when you created
    # the 			hosted zone.
    @caller_reference : ::String? = nil
    define_field_accessors(caller_reference, ::String)

    # A complex type that includes the `Comment` and `PrivateZone`
    # 			elements. If you omitted the `HostedZoneConfig` and `Comment`
    # 			elements from the request, the `Config` and `Comment` elements
    # 			don't appear in the response.
    @config : AWS::Route53::HostedZoneConfig? = nil
    define_field_accessors(config, AWS::Route53::HostedZoneConfig)

    # The number of resource record sets in the hosted zone.
    @resource_record_set_count : ::Int64? = nil
    define_field_accessors(resource_record_set_count, ::Int64)

    # If the hosted zone was created by another service, the service that
    # created the hosted 			zone. When a hosted zone is created by another
    # service, you can't edit or delete it 			using Route 53.
    @linked_service : AWS::Route53::LinkedService? = nil
    define_field_accessors(linked_service, AWS::Route53::LinkedService)

    # The features configuration for the hosted zone, including accelerated
    # recovery settings and status information.
    @features : AWS::Route53::HostedZoneFeatures? = nil
    define_field_accessors(features, AWS::Route53::HostedZoneFeatures)

    def initialize(
      @id : ::String? = nil,
      @name : ::String? = nil,
      @caller_reference : ::String? = nil,
      @config : AWS::Route53::HostedZoneConfig? = nil,
      @resource_record_set_count : ::Int64? = nil,
      @linked_service : AWS::Route53::LinkedService? = nil,
      @features : AWS::Route53::HostedZoneFeatures? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @name = "" if @name.nil?
      @caller_reference = "" if @caller_reference.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_name : ::String? = nil
      __var_caller_reference : ::String? = nil
      __var_config : AWS::Route53::HostedZoneConfig? = nil
      __var_resource_record_set_count : ::Int64? = nil
      __var_linked_service : AWS::Route53::LinkedService? = nil
      __var_features : AWS::Route53::HostedZoneFeatures? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"                     then __var_id = AWS::Core::XML.read_text(reader)
        when "Name"                   then __var_name = AWS::Core::XML.read_text(reader)
        when "CallerReference"        then __var_caller_reference = AWS::Core::XML.read_text(reader)
        when "Config"                 then __var_config = HostedZoneConfig.from_xml(reader)
        when "ResourceRecordSetCount" then __var_resource_record_set_count = AWS::Core::XML.read_i64(reader)
        when "LinkedService"          then __var_linked_service = LinkedService.from_xml(reader)
        when "Features"               then __var_features = HostedZoneFeatures.from_xml(reader)
        else                               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_name,
        __var_caller_reference,
        __var_config,
        __var_resource_record_set_count,
        __var_linked_service,
        __var_features,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @caller_reference.try do |__value|
          builder.element("CallerReference") { builder.text(__value.to_s) }
        end
        @config.try(&.to_xml(builder, "Config"))
        @resource_record_set_count.try do |__value|
          builder.element("ResourceRecordSetCount") { builder.text(__value.to_s) }
        end
        @linked_service.try(&.to_xml(builder, "LinkedService"))
        @features.try(&.to_xml(builder, "Features"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class HostedZoneAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The hosted zone you're trying to create already exists. Amazon Route 53
  # returns this 			error when a hosted zone has already been created with
  # the specified 				`CallerReference`.
  class HostedZoneAlreadyExists < ServiceError
    getter payload : HostedZoneAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HostedZoneAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HostedZoneAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HostedZoneAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HostedZoneAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HostedZoneAlreadyExistsPayload = HostedZoneAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains an optional comment about your hosted zone.
  # If you don't 			want to specify a comment, omit both the
  # `HostedZoneConfig` and 				`Comment` elements.
  class HostedZoneConfig
    # Any comments that you want to include about the hosted zone.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    # A value that indicates whether this is a private hosted zone.
    @private_zone : ::Bool? = false
    define_field_accessors(private_zone, ::Bool)

    # The tier of the hosted zone. The tier controls which features you get
    # and which optional features you can turn on. Valid values are the
    # following:
    #
    # STANDARD
    #
    # `STANDARD` is the default tier for new hosted zones.
    #
    # ADVANCED
    #
    # `ADVANCED` is a tier that includes Change History and offers more
    # optional features.
    #
    # If you don't specify a tier when you create a hosted zone, Route 53
    # uses `STANDARD`. Route 53 always returns this value. For pricing
    # information, see Amazon Route 53 pricing on the [AWS
    # website](https://aws.amazon.com/route53/pricing/).
    @hosted_zone_tier : (AWS::Route53::HostedZoneTier | ::String)? = nil
    define_field_accessors(hosted_zone_tier, (AWS::Route53::HostedZoneTier | ::String))

    def initialize(
      @comment : ::String? = nil,
      @private_zone : ::Bool? = false,
      @hosted_zone_tier : (AWS::Route53::HostedZoneTier | ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HostedZoneConfig") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_comment : ::String? = nil
      __var_private_zone : ::Bool? = nil
      __var_hosted_zone_tier : (AWS::Route53::HostedZoneTier | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Comment"        then __var_comment = AWS::Core::XML.read_text(reader)
        when "PrivateZone"    then __var_private_zone = AWS::Core::XML.read_bool(reader)
        when "HostedZoneTier" then __var_hosted_zone_tier = (__enum_v = AWS::Core::XML.read_text(reader); HostedZoneTier.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HostedZoneTier, __enum_v))
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_comment,
        __var_private_zone.nil? ? (false) : __var_private_zone,
        __var_hosted_zone_tier,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
        @private_zone.try do |__value|
          builder.element("PrivateZone") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @hosted_zone_tier.try do |__value|
          builder.element("HostedZoneTier") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Contains information about why certain features failed to be enabled or
  # configured for the hosted zone.
  class HostedZoneFailureReasons
    # The reason why accelerated recovery failed to be enabled or disabled
    # for the hosted zone, if applicable.
    @accelerated_recovery : ::String? = nil
    define_field_accessors(accelerated_recovery, ::String)

    def initialize(
      @accelerated_recovery : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_accelerated_recovery : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "AcceleratedRecovery" then __var_accelerated_recovery = AWS::Core::XML.read_text(reader)
        else                            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_accelerated_recovery,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @accelerated_recovery.try do |__value|
          builder.element("AcceleratedRecovery") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Represents the features configuration for a hosted zone, including the
  # status of various features and any associated failure reasons.
  class HostedZoneFeatures
    # The current status of accelerated recovery for the hosted zone.
    @accelerated_recovery_status : (AWS::Route53::AcceleratedRecoveryStatus | ::String)? = nil
    define_field_accessors(accelerated_recovery_status, (AWS::Route53::AcceleratedRecoveryStatus | ::String))

    # The current status of public DNS fallback for the hosted zone. Valid
    # values:
    #
    # - `ENABLED`: Public DNS fallback is enabled.
    # - `DISABLED`: Public DNS fallback is disabled.
    # - `ENABLING`: A request to enable public DNS fallback is still
    #   propagating.
    # - `DISABLING`: A request to disable public DNS fallback is still
    #   propagating.
    @public_dns_fallback_status : (AWS::Route53::FeatureStatus | ::String)? = nil
    define_field_accessors(public_dns_fallback_status, (AWS::Route53::FeatureStatus | ::String))

    # The status of Change History for the hosted zone, and the earliest
    # time from which you can read its change history.
    @change_history : AWS::Route53::ChangeHistoryFeature? = nil
    define_field_accessors(change_history, AWS::Route53::ChangeHistoryFeature)

    # Information about any failures that occurred when attempting to enable
    # or configure features for the hosted zone.
    @failure_reasons : AWS::Route53::HostedZoneFailureReasons? = nil
    define_field_accessors(failure_reasons, AWS::Route53::HostedZoneFailureReasons)

    # The name and status of each Change Guardrail for the hosted zone. For
    # the guardrail names and statuses, see `ChangeGuardrail`.
    @change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil
    define_field_accessors(change_guardrails, ::Array(AWS::Route53::ChangeGuardrail))

    def initialize(
      @accelerated_recovery_status : (AWS::Route53::AcceleratedRecoveryStatus | ::String)? = nil,
      @public_dns_fallback_status : (AWS::Route53::FeatureStatus | ::String)? = nil,
      @change_history : AWS::Route53::ChangeHistoryFeature? = nil,
      @failure_reasons : AWS::Route53::HostedZoneFailureReasons? = nil,
      @change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_accelerated_recovery_status : (AWS::Route53::AcceleratedRecoveryStatus | ::String)? = nil
      __var_public_dns_fallback_status : (AWS::Route53::FeatureStatus | ::String)? = nil
      __var_change_history : AWS::Route53::ChangeHistoryFeature? = nil
      __var_failure_reasons : AWS::Route53::HostedZoneFailureReasons? = nil
      __var_change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "AcceleratedRecoveryStatus" then __var_accelerated_recovery_status = (__enum_v = AWS::Core::XML.read_text(reader); AcceleratedRecoveryStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(AcceleratedRecoveryStatus, __enum_v))
        when "PublicDNSFallbackStatus"   then __var_public_dns_fallback_status = (__enum_v = AWS::Core::XML.read_text(reader); FeatureStatus.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FeatureStatus, __enum_v))
        when "ChangeHistory"             then __var_change_history = ChangeHistoryFeature.from_xml(reader)
        when "FailureReasons"            then __var_failure_reasons = HostedZoneFailureReasons.from_xml(reader)
        when "ChangeGuardrails"          then __var_change_guardrails = (([] of ChangeGuardrail).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ChangeGuardrail.from_xml(reader) } })
        else                                  AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_accelerated_recovery_status,
        __var_public_dns_fallback_status,
        __var_change_history,
        __var_failure_reasons,
        __var_change_guardrails,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @accelerated_recovery_status.try do |__value|
          builder.element("AcceleratedRecoveryStatus") { builder.text(__value.to_s) }
        end
        @public_dns_fallback_status.try do |__value|
          builder.element("PublicDNSFallbackStatus") { builder.text(__value.to_s) }
        end
        @change_history.try(&.to_xml(builder, "ChangeHistory"))
        @failure_reasons.try(&.to_xml(builder, "FailureReasons"))
        @change_guardrails.try do |__list|
          builder.element("ChangeGuardrails") do
            __list.each do |__item|
              __item.to_xml(builder, "ChangeGuardrail")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains the type of limit that you specified in the
  # request and 			the current value for that limit.
  class HostedZoneLimit
    # **Required.**
    # The limit that you requested. Valid values include the following:
    #
    # - **MAX_RRSETS_BY_ZONE**: The maximum number of records that you can
    #   create in the specified hosted zone.
    # - **MAX_VPCS_ASSOCIATED_BY_ZONE**: The maximum number of Amazon VPCs
    #   that you can associate with the specified private hosted zone.
    @type_ : (AWS::Route53::HostedZoneLimitType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::HostedZoneLimitType | ::String))

    # **Required.**
    # The current value for the limit that is specified by `Type`.
    @value : ::Int64? = nil
    define_field_accessors(value, ::Int64)

    def initialize(
      @type_ : (AWS::Route53::HostedZoneLimitType | ::String)? = nil,
      @value : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @value = 0 if @value.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_type_ : (AWS::Route53::HostedZoneLimitType | ::String)? = nil
      __var_value : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Type"  then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); HostedZoneLimitType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(HostedZoneLimitType, __enum_v))
        when "Value" then __var_value = AWS::Core::XML.read_i64(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_type_,
        __var_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @value.try do |__value|
          builder.element("Value") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::HostedZoneLimitType, HostedZoneLimitType,
    {MaxRrsetsByZone, "MAX_RRSETS_BY_ZONE", ""},
    {MaxVpcsAssociatedByZone, "MAX_VPCS_ASSOCIATED_BY_ZONE", ""},
  )

  class HostedZoneNotEmptyPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The hosted zone contains resource records that are not SOA or NS
  # records.
  class HostedZoneNotEmpty < ServiceError
    getter payload : HostedZoneNotEmptyPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HostedZoneNotEmptyPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HostedZoneNotEmptyPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HostedZoneNotEmptyPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HostedZoneNotEmpty",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HostedZoneNotEmptyPayload = HostedZoneNotEmptyPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class HostedZoneNotFoundPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified HostedZone can't be found.
  class HostedZoneNotFound < ServiceError
    getter payload : HostedZoneNotFoundPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HostedZoneNotFoundPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HostedZoneNotFoundPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HostedZoneNotFoundPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HostedZoneNotFound",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HostedZoneNotFoundPayload = HostedZoneNotFoundPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class HostedZoneNotPrivatePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified hosted zone is a public hosted zone, not a private hosted
  # zone.
  class HostedZoneNotPrivate < ServiceError
    getter payload : HostedZoneNotPrivatePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HostedZoneNotPrivatePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HostedZoneNotPrivatePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HostedZoneNotPrivatePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HostedZoneNotPrivate",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HostedZoneNotPrivatePayload = HostedZoneNotPrivatePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that identifies a hosted zone that a specified Amazon VPC
  # is associated 			with and the owner of the hosted zone. If there is a
  # value for 				`OwningAccount`, there is no value for `OwningService`,
  # and 			vice versa.
  class HostedZoneOwner
    # If the hosted zone was created by an Amazon Web Services account, or
    # was created by an 				Amazon Web Services service that creates hosted
    # zones using the current account, 				`OwningAccount` contains the
    # account ID of that account. For example, 			when you use Cloud Map to
    # create a hosted zone, Cloud Map creates the hosted 			zone using the
    # current Amazon Web Services account.
    @owning_account : ::String? = nil
    define_field_accessors(owning_account, ::String)

    # If an Amazon Web Services service uses its own account to create a
    # hosted zone and 			associate the specified VPC with that hosted zone,
    # `OwningService` contains 			an abbreviation that identifies the
    # service. For example, if Amazon Elastic File System 			(Amazon EFS)
    # created a hosted zone and associated a VPC with the hosted zone, the
    # value 			of `OwningService` is `efs.amazonaws.com`.
    @owning_service : ::String? = nil
    define_field_accessors(owning_service, ::String)

    def initialize(
      @owning_account : ::String? = nil,
      @owning_service : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_owning_account : ::String? = nil
      __var_owning_service : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "OwningAccount" then __var_owning_account = AWS::Core::XML.read_text(reader)
        when "OwningService" then __var_owning_service = AWS::Core::XML.read_text(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_owning_account,
        __var_owning_service,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @owning_account.try do |__value|
          builder.element("OwningAccount") { builder.text(__value.to_s) }
        end
        @owning_service.try do |__value|
          builder.element("OwningService") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class HostedZonePartiallyDelegatedPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The hosted zone nameservers don't match the parent nameservers. The
  # hosted zone and 			parent must have the same nameservers.
  class HostedZonePartiallyDelegated < ServiceError
    getter payload : HostedZonePartiallyDelegatedPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = HostedZonePartiallyDelegatedPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = HostedZonePartiallyDelegatedPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = HostedZonePartiallyDelegatedPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "HostedZonePartiallyDelegated",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : HostedZonePartiallyDelegatedPayload = HostedZonePartiallyDelegatedPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # In the response to a `ListHostedZonesByVPC` request, the
  # 				`HostedZoneSummaries` element contains one `HostedZoneSummary`
  # 			element for each hosted zone that the specified Amazon VPC is
  # associated with. Each 				`HostedZoneSummary` element contains the
  # hosted zone name and ID, and 			information about who owns the hosted
  # zone.
  class HostedZoneSummary
    # **Required.**
    # The Route 53 hosted zone ID of a private hosted zone that the
    # specified VPC is 			associated with.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The name of the private hosted zone, such as `example.com`.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The owner of a private hosted zone that the specified VPC is
    # associated with. The 			owner can be either an Amazon Web Services
    # account or an Amazon Web Services 			service.
    @owner : AWS::Route53::HostedZoneOwner? = nil
    define_field_accessors(owner, AWS::Route53::HostedZoneOwner)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @name : ::String? = nil,
      @owner : AWS::Route53::HostedZoneOwner? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zone_id = "" if @hosted_zone_id.nil?
      @name = "" if @name.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone_id : ::String? = nil
      __var_name : ::String? = nil
      __var_owner : AWS::Route53::HostedZoneOwner? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZoneId" then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "Name"         then __var_name = AWS::Core::XML.read_text(reader)
        when "Owner"        then __var_owner = HostedZoneOwner.from_xml(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone_id,
        __var_name,
        __var_owner,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @owner.try(&.to_xml(builder, "Owner"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::HostedZoneTier, HostedZoneTier,
    {Standard, "STANDARD", ""},
    {Advanced, "ADVANCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::HostedZoneType, HostedZoneType,
    {PrivateHostedZone, "PrivateHostedZone", ""},
  )

  class IncompatibleVersionPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The resource you're trying to access is unsupported on this Amazon Route
  # 53 			endpoint.
  class IncompatibleVersion < ServiceError
    getter payload : IncompatibleVersionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = IncompatibleVersionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = IncompatibleVersionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = IncompatibleVersionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "IncompatibleVersion",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : IncompatibleVersionPayload = IncompatibleVersionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InsufficientCloudWatchLogsResourcePolicyPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # Amazon Route 53 doesn't have the permissions required to create log
  # streams and send 			query logs to log streams. Possible causes include
  # the following:
  #
  # - There is no resource policy that specifies the log group ARN in the
  #   value for `Resource`.
  # - The resource policy that includes the log group ARN in the value for
  #   `Resource` doesn't have the necessary permissions.
  # - The resource policy hasn't finished propagating yet.
  # - The Key management service (KMS) key you specified doesn’t exist or
  #   it can’t be used with the log group associated with query log.
  #   Update or provide a resource policy to grant permissions for the KMS
  #   key.
  # - The Key management service (KMS) key you specified is marked as
  #   disabled for the log group associated with query log. Update or
  #   provide a resource policy to grant permissions for the KMS key.
  class InsufficientCloudWatchLogsResourcePolicy < ServiceError
    getter payload : InsufficientCloudWatchLogsResourcePolicyPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InsufficientCloudWatchLogsResourcePolicyPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InsufficientCloudWatchLogsResourcePolicyPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InsufficientCloudWatchLogsResourcePolicyPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InsufficientCloudWatchLogsResourcePolicy",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InsufficientCloudWatchLogsResourcePolicyPayload = InsufficientCloudWatchLogsResourcePolicyPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::InsufficientDataHealthStatus, InsufficientDataHealthStatus,
    {Healthy, "Healthy", ""},
    {Unhealthy, "Unhealthy", ""},
    {LastKnownStatus, "LastKnownStatus", ""},
  )

  class InvalidArgumentPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # Parameter name is not valid.
  class InvalidArgument < ServiceError
    getter payload : InvalidArgumentPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidArgumentPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidArgumentPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidArgumentPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidArgument",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidArgumentPayload = InvalidArgumentPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidChangeBatchPayload
    @[::JSON::Field(key: "messages")]
    @messages : ::Array(::String)? = nil
    define_field_accessors(messages, ::Array(::String))

    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @messages : ::Array(::String)? = nil,
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_messages : ::Array(::String)? = nil
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "messages" then __var_messages = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "message"  then __var_message = AWS::Core::XML.read_text(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        messages: __var_messages,
        message: __var_message,
      )
    end
  end

  # This exception contains a list of messages that might contain one or
  # more error 			messages. Each error message indicates one error in the
  # change batch.
  #
  # Route 53 also returns this error when the change batch creates, updates,
  # or deletes a 			resource record set whose name and type have a resource
  # record set protection. To make 			the change, first delete the
  # protection by using 				`DeleteResourceRecordSetProtections`.
  class InvalidChangeBatch < ServiceError
    getter payload : InvalidChangeBatchPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidChangeBatchPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidChangeBatchPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidChangeBatchPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidChangeBatch",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidChangeBatchPayload = InvalidChangeBatchPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidDomainNamePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified domain name is not valid.
  class InvalidDomainName < ServiceError
    getter payload : InvalidDomainNamePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidDomainNamePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidDomainNamePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidDomainNamePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidDomainName",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidDomainNamePayload = InvalidDomainNamePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidInputPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The input is not valid.
  class InvalidInput < ServiceError
    getter payload : InvalidInputPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidInputPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidInputPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidInputPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidInput",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidInputPayload = InvalidInputPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidKMSArnPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The KeyManagementServiceArn that you specified isn't valid to use with
  # DNSSEC 			signing.
  class InvalidKMSArn < ServiceError
    getter payload : InvalidKMSArnPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidKMSArnPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidKMSArnPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidKMSArnPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidKMSArn",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidKMSArnPayload = InvalidKMSArnPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidKeySigningKeyNamePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The key-signing key (KSK) name that you specified isn't a valid name.
  class InvalidKeySigningKeyName < ServiceError
    getter payload : InvalidKeySigningKeyNamePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidKeySigningKeyNamePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidKeySigningKeyNamePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidKeySigningKeyNamePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidKeySigningKeyName",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidKeySigningKeyNamePayload = InvalidKeySigningKeyNamePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidKeySigningKeyStatusPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The key-signing key (KSK) status isn't valid or another KSK has the
  # status 				`INTERNAL_FAILURE`.
  class InvalidKeySigningKeyStatus < ServiceError
    getter payload : InvalidKeySigningKeyStatusPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidKeySigningKeyStatusPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidKeySigningKeyStatusPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidKeySigningKeyStatusPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidKeySigningKeyStatus",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidKeySigningKeyStatusPayload = InvalidKeySigningKeyStatusPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidPaginationTokenPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The value that you specified to get the second or subsequent page of
  # results is 			invalid.
  class InvalidPaginationToken < ServiceError
    getter payload : InvalidPaginationTokenPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidPaginationTokenPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidPaginationTokenPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidPaginationTokenPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidPaginationToken",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidPaginationTokenPayload = InvalidPaginationTokenPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidResourceRecordSetProtectionBatchPayload
    # **Required.**
    # The entries that failed, with the reason that each one failed.
    @[::JSON::Field(key: "Errors")]
    @errors : ::Array(AWS::Route53::ProtectionError)? = nil
    define_field_accessors(errors, ::Array(AWS::Route53::ProtectionError))

    # A message that explains why Route 53 couldn't process the
    # `CreateResourceRecordSetProtections` or
    # `DeleteResourceRecordSetProtections` request.
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @errors : ::Array(AWS::Route53::ProtectionError)? = nil,
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_errors : ::Array(AWS::Route53::ProtectionError)? = nil
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Errors"  then __var_errors = (([] of ProtectionError).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ProtectionError.from_xml(reader) } })
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        errors: __var_errors,
        message: __var_message,
      )
    end
  end

  # One or more entries in the request couldn't be processed, so Route 53
  # didn't create or delete any of the protections in the request. The
  # `Errors` element lists the failing entries and the reason that each one
  # failed.
  class InvalidResourceRecordSetProtectionBatch < ServiceError
    getter payload : InvalidResourceRecordSetProtectionBatchPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidResourceRecordSetProtectionBatchPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidResourceRecordSetProtectionBatchPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidResourceRecordSetProtectionBatchPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidResourceRecordSetProtectionBatch",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidResourceRecordSetProtectionBatchPayload = InvalidResourceRecordSetProtectionBatchPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidSigningStatusPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # Your hosted zone status isn't valid for this operation. In the hosted
  # zone, change the 			status to enable `DNSSEC` or disable `DNSSEC`.
  class InvalidSigningStatus < ServiceError
    getter payload : InvalidSigningStatusPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidSigningStatusPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidSigningStatusPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidSigningStatusPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidSigningStatus",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidSigningStatusPayload = InvalidSigningStatusPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidTrafficPolicyDocumentPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The format of the traffic policy document that you specified in the
  # 				`Document` element is not valid.
  class InvalidTrafficPolicyDocument < ServiceError
    getter payload : InvalidTrafficPolicyDocumentPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidTrafficPolicyDocumentPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidTrafficPolicyDocumentPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidTrafficPolicyDocumentPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidTrafficPolicyDocument",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidTrafficPolicyDocumentPayload = InvalidTrafficPolicyDocumentPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class InvalidVPCIdPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The VPC ID that you specified either isn't a valid ID or the current
  # account is not 			authorized to access this VPC.
  class InvalidVPCId < ServiceError
    getter payload : InvalidVPCIdPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidVPCIdPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidVPCIdPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidVPCIdPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidVPCId",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidVPCIdPayload = InvalidVPCIdPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A key-signing key (KSK) is a complex type that represents a
  # public/private key pair. 			The private key is used to generate a
  # digital signature for the zone signing key (ZSK). 			The public key is
  # stored in the DNS and is used to authenticate the ZSK. A KSK is always
  # 			associated with a hosted zone; it cannot exist by itself.
  class KeySigningKey
    # A string used to identify a key-signing key (KSK). `Name` can include
    # 			numbers, letters, and underscores (_). `Name` must be unique for
    # each 			key-signing key in the same hosted zone.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # The Amazon resource name (ARN) used to identify the customer managed
    # key in Key Management Service (KMS). The `KmsArn` must be unique for
    # each 			key-signing key (KSK) in a single hosted zone.
    #
    # You must configure the customer managed key as follows:
    #
    # Status
    #
    # Enabled
    #
    # Key spec
    #
    # ECC_NIST_P256
    #
    # Key usage
    #
    # Sign and verify
    #
    # Key policy
    #
    # The key policy must give permission for the following actions:
    #
    # - DescribeKey
    # - GetPublicKey
    # - Sign
    #
    # The key policy must also include the Amazon Route 53 service in the
    # 						principal for your account. Specify the following:
    #
    # - `"Service": "dnssec-route53.amazonaws.com"`
    #
    # For more information about working with the customer managed key in
    # KMS, see [Key Management Service
    # 				concepts](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html).
    @kms_arn : ::String? = nil
    define_field_accessors(kms_arn, ::String)

    # An integer that specifies how the key is used. For key-signing key
    # (KSK), this value 			is always 257.
    @flag : ::Int32? = 0
    define_field_accessors(flag, ::Int32)

    # A string used to represent the signing algorithm. This value must
    # follow the 			guidelines provided by [RFC-8624 Section
    # 3.1](https://tools.ietf.org/html/rfc8624#section-3.1).
    @signing_algorithm_mnemonic : ::String? = nil
    define_field_accessors(signing_algorithm_mnemonic, ::String)

    # An integer used to represent the signing algorithm. This value must
    # follow the 			guidelines provided by [RFC-8624 Section
    # 3.1](https://tools.ietf.org/html/rfc8624#section-3.1).
    @signing_algorithm_type : ::Int32? = 0
    define_field_accessors(signing_algorithm_type, ::Int32)

    # A string used to represent the delegation signer digest algorithm.
    # This value must 			follow the guidelines provided by [RFC-8624 Section
    # 3.3](https://tools.ietf.org/html/rfc8624#section-3.3).
    @digest_algorithm_mnemonic : ::String? = nil
    define_field_accessors(digest_algorithm_mnemonic, ::String)

    # An integer used to represent the delegation signer digest algorithm.
    # This value must 			follow the guidelines provided by [RFC-8624 Section
    # 			3.3](https://tools.ietf.org/html/rfc8624#section-3.3).
    @digest_algorithm_type : ::Int32? = 0
    define_field_accessors(digest_algorithm_type, ::Int32)

    # An integer used to identify the DNSSEC record for the domain name. The
    # process used to 			calculate the value is described in [RFC-4034
    # Appendix B](https://tools.ietf.org/rfc/rfc4034.txt).
    @key_tag : ::Int32? = 0
    define_field_accessors(key_tag, ::Int32)

    # A cryptographic digest of a DNSKEY resource record (RR). DNSKEY
    # records are used to 			publish the public key that resolvers can use
    # to verify DNSSEC signatures that are used 			to secure certain kinds
    # of information provided by the DNS system.
    @digest_value : ::String? = nil
    define_field_accessors(digest_value, ::String)

    # The public key, represented as a Base64 encoding, as required by
    # [RFC-4034 Page 5](https://tools.ietf.org/rfc/rfc4034.txt).
    @public_key : ::String? = nil
    define_field_accessors(public_key, ::String)

    # A string that represents a delegation signer (DS) record.
    @ds_record : ::String? = nil
    define_field_accessors(ds_record, ::String)

    # A string that represents a DNSKEY record.
    @dnskey_record : ::String? = nil
    define_field_accessors(dnskey_record, ::String)

    # A string that represents the current key-signing key (KSK) status.
    #
    # Status can have one of the following values:
    #
    # ACTIVE
    #
    # The KSK is being used for signing.
    #
    # INACTIVE
    #
    # The KSK is not being used for signing.
    #
    # DELETING
    #
    # The KSK is in the process of being deleted.
    #
    # ACTION_NEEDED
    #
    # There is a problem with the KSK that requires you to take action to
    # 						resolve. For example, the customer managed key might have been
    # deleted, 						or the permissions for the customer managed key might
    # have been 						changed.
    #
    # INTERNAL_FAILURE
    #
    # There was an error during a request. Before you can continue to work
    # with 						DNSSEC signing, including actions that involve this KSK,
    # you must correct 						the problem. For example, you may need to
    # activate or deactivate the 						KSK.
    @status : ::String? = nil
    define_field_accessors(status, ::String)

    # The status message provided for the following key-signing key (KSK)
    # statuses: 				`ACTION_NEEDED` or `INTERNAL_FAILURE`. The status
    # message 			includes information about what the problem might be and
    # steps that you can take to 			correct the issue.
    @status_message : ::String? = nil
    define_field_accessors(status_message, ::String)

    # The date when the key-signing key (KSK) was created.
    @created_date : ::Time? = nil
    define_field_accessors(created_date, ::Time)

    # The last time that the key-signing key (KSK) was changed.
    @last_modified_date : ::Time? = nil
    define_field_accessors(last_modified_date, ::Time)

    def initialize(
      @name : ::String? = nil,
      @kms_arn : ::String? = nil,
      @flag : ::Int32? = 0,
      @signing_algorithm_mnemonic : ::String? = nil,
      @signing_algorithm_type : ::Int32? = 0,
      @digest_algorithm_mnemonic : ::String? = nil,
      @digest_algorithm_type : ::Int32? = 0,
      @key_tag : ::Int32? = 0,
      @digest_value : ::String? = nil,
      @public_key : ::String? = nil,
      @ds_record : ::String? = nil,
      @dnskey_record : ::String? = nil,
      @status : ::String? = nil,
      @status_message : ::String? = nil,
      @created_date : ::Time? = nil,
      @last_modified_date : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : ::String? = nil
      __var_kms_arn : ::String? = nil
      __var_flag : ::Int32? = nil
      __var_signing_algorithm_mnemonic : ::String? = nil
      __var_signing_algorithm_type : ::Int32? = nil
      __var_digest_algorithm_mnemonic : ::String? = nil
      __var_digest_algorithm_type : ::Int32? = nil
      __var_key_tag : ::Int32? = nil
      __var_digest_value : ::String? = nil
      __var_public_key : ::String? = nil
      __var_ds_record : ::String? = nil
      __var_dnskey_record : ::String? = nil
      __var_status : ::String? = nil
      __var_status_message : ::String? = nil
      __var_created_date : ::Time? = nil
      __var_last_modified_date : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Name"                     then __var_name = AWS::Core::XML.read_text(reader)
        when "KmsArn"                   then __var_kms_arn = AWS::Core::XML.read_text(reader)
        when "Flag"                     then __var_flag = AWS::Core::XML.read_i32(reader)
        when "SigningAlgorithmMnemonic" then __var_signing_algorithm_mnemonic = AWS::Core::XML.read_text(reader)
        when "SigningAlgorithmType"     then __var_signing_algorithm_type = AWS::Core::XML.read_i32(reader)
        when "DigestAlgorithmMnemonic"  then __var_digest_algorithm_mnemonic = AWS::Core::XML.read_text(reader)
        when "DigestAlgorithmType"      then __var_digest_algorithm_type = AWS::Core::XML.read_i32(reader)
        when "KeyTag"                   then __var_key_tag = AWS::Core::XML.read_i32(reader)
        when "DigestValue"              then __var_digest_value = AWS::Core::XML.read_text(reader)
        when "PublicKey"                then __var_public_key = AWS::Core::XML.read_text(reader)
        when "DSRecord"                 then __var_ds_record = AWS::Core::XML.read_text(reader)
        when "DNSKEYRecord"             then __var_dnskey_record = AWS::Core::XML.read_text(reader)
        when "Status"                   then __var_status = AWS::Core::XML.read_text(reader)
        when "StatusMessage"            then __var_status_message = AWS::Core::XML.read_text(reader)
        when "CreatedDate"              then __var_created_date = AWS::Core::XML.read_time(reader)
        when "LastModifiedDate"         then __var_last_modified_date = AWS::Core::XML.read_time(reader)
        else                                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
        __var_kms_arn,
        __var_flag.nil? ? (0) : __var_flag,
        __var_signing_algorithm_mnemonic,
        __var_signing_algorithm_type.nil? ? (0) : __var_signing_algorithm_type,
        __var_digest_algorithm_mnemonic,
        __var_digest_algorithm_type.nil? ? (0) : __var_digest_algorithm_type,
        __var_key_tag.nil? ? (0) : __var_key_tag,
        __var_digest_value,
        __var_public_key,
        __var_ds_record,
        __var_dnskey_record,
        __var_status,
        __var_status_message,
        __var_created_date,
        __var_last_modified_date,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @kms_arn.try do |__value|
          builder.element("KmsArn") { builder.text(__value.to_s) }
        end
        @flag.try do |__value|
          builder.element("Flag") { builder.text(__value.to_s) }
        end
        @signing_algorithm_mnemonic.try do |__value|
          builder.element("SigningAlgorithmMnemonic") { builder.text(__value.to_s) }
        end
        @signing_algorithm_type.try do |__value|
          builder.element("SigningAlgorithmType") { builder.text(__value.to_s) }
        end
        @digest_algorithm_mnemonic.try do |__value|
          builder.element("DigestAlgorithmMnemonic") { builder.text(__value.to_s) }
        end
        @digest_algorithm_type.try do |__value|
          builder.element("DigestAlgorithmType") { builder.text(__value.to_s) }
        end
        @key_tag.try do |__value|
          builder.element("KeyTag") { builder.text(__value.to_s) }
        end
        @digest_value.try do |__value|
          builder.element("DigestValue") { builder.text(__value.to_s) }
        end
        @public_key.try do |__value|
          builder.element("PublicKey") { builder.text(__value.to_s) }
        end
        @ds_record.try do |__value|
          builder.element("DSRecord") { builder.text(__value.to_s) }
        end
        @dnskey_record.try do |__value|
          builder.element("DNSKEYRecord") { builder.text(__value.to_s) }
        end
        @status.try do |__value|
          builder.element("Status") { builder.text(__value.to_s) }
        end
        @status_message.try do |__value|
          builder.element("StatusMessage") { builder.text(__value.to_s) }
        end
        @created_date.try do |__value|
          builder.element("CreatedDate") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @last_modified_date.try do |__value|
          builder.element("LastModifiedDate") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class KeySigningKeyAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You've already created a key-signing key (KSK) with this name or with
  # the same customer managed key ARN.
  class KeySigningKeyAlreadyExists < ServiceError
    getter payload : KeySigningKeyAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = KeySigningKeyAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = KeySigningKeyAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = KeySigningKeyAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "KeySigningKeyAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : KeySigningKeyAlreadyExistsPayload = KeySigningKeyAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class KeySigningKeyInParentDSRecordPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The key-signing key (KSK) is specified in a parent DS record.
  class KeySigningKeyInParentDSRecord < ServiceError
    getter payload : KeySigningKeyInParentDSRecordPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = KeySigningKeyInParentDSRecordPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = KeySigningKeyInParentDSRecordPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = KeySigningKeyInParentDSRecordPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "KeySigningKeyInParentDSRecord",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : KeySigningKeyInParentDSRecordPayload = KeySigningKeyInParentDSRecordPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class KeySigningKeyInUsePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The key-signing key (KSK) that you specified can't be deactivated
  # because it's the 			only KSK for a currently-enabled DNSSEC. Disable
  # DNSSEC signing, or add or enable 			another KSK.
  class KeySigningKeyInUse < ServiceError
    getter payload : KeySigningKeyInUsePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = KeySigningKeyInUsePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = KeySigningKeyInUsePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = KeySigningKeyInUsePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "KeySigningKeyInUse",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : KeySigningKeyInUsePayload = KeySigningKeyInUsePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class KeySigningKeyWithActiveStatusNotFoundPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A key-signing key (KSK) with `ACTIVE` status wasn't found.
  class KeySigningKeyWithActiveStatusNotFound < ServiceError
    getter payload : KeySigningKeyWithActiveStatusNotFoundPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = KeySigningKeyWithActiveStatusNotFoundPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = KeySigningKeyWithActiveStatusNotFoundPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = KeySigningKeyWithActiveStatusNotFoundPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "KeySigningKeyWithActiveStatusNotFound",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : KeySigningKeyWithActiveStatusNotFoundPayload = KeySigningKeyWithActiveStatusNotFoundPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class LastVPCAssociationPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The VPC that you're trying to disassociate from the private hosted zone
  # is the last 			VPC that is associated with the hosted zone. Amazon Route
  # 53 doesn't support 			disassociating the last VPC from a hosted zone.
  class LastVPCAssociation < ServiceError
    getter payload : LastVPCAssociationPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = LastVPCAssociationPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = LastVPCAssociationPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = LastVPCAssociationPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "LastVPCAssociation",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : LastVPCAssociationPayload = LastVPCAssociationPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class LimitsExceededPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This operation can't be completed because the current account has
  # reached the 			limit on the resource you are trying to create. To
  # request a higher limit, [create a
  # case](http://aws.amazon.com/route53-request) with the Amazon Web
  # Services Support 			Center.
  class LimitsExceeded < ServiceError
    getter payload : LimitsExceededPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = LimitsExceededPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = LimitsExceededPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = LimitsExceededPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "LimitsExceeded",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : LimitsExceededPayload = LimitsExceededPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # If a health check or hosted zone was created by another service,
  # 				`LinkedService` is a complex type that describes the service that
  # created 			the resource. When a resource is created by another service,
  # you can't edit or delete it 			using Amazon Route 53.
  class LinkedService
    # If the health check or hosted zone was created by another service, the
    # service that 			created the resource. When a resource is created by
    # another service, you can't edit or 			delete it using Amazon Route 53.
    @service_principal : ::String? = nil
    define_field_accessors(service_principal, ::String)

    # If the health check or hosted zone was created by another service, an
    # optional 			description that can be provided by the other service.
    # When a resource is created by 			another service, you can't edit or
    # delete it using Amazon Route 53.
    @description : ::String? = nil
    define_field_accessors(description, ::String)

    def initialize(
      @service_principal : ::String? = nil,
      @description : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_service_principal : ::String? = nil
      __var_description : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ServicePrincipal" then __var_service_principal = AWS::Core::XML.read_text(reader)
        when "Description"      then __var_description = AWS::Core::XML.read_text(reader)
        else                         AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_service_principal,
        __var_description,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @service_principal.try do |__value|
          builder.element("ServicePrincipal") { builder.text(__value.to_s) }
        end
        @description.try do |__value|
          builder.element("Description") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListCidrBlocksRequest
    # **Required.**
    # The UUID of the CIDR collection.
    @collection_id : ::String? = nil
    define_field_accessors(collection_id, ::String)

    # The name of the CIDR collection location.
    @location_name : ::String? = nil
    define_field_accessors(location_name, ::String)

    # An opaque pagination token to indicate where the service is to begin
    # enumerating 			results.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # Maximum number of results you want returned.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    def initialize(
      @collection_id : ::String? = nil,
      @location_name : ::String? = nil,
      @next_token : ::String? = nil,
      @max_results : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __location_name = @location_name
      params.add("location", AWS::Core::HttpField.to_query(__location_name)) unless __location_name.nil?
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListCidrBlocksRequest", "collection_id") if @collection_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListCidrBlocksRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListCidrBlocksResponse
    # An opaque pagination token to indicate where the service is to begin
    # enumerating 			results.
    #
    # If no value is provided, the listing of results starts from the
    # beginning.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # A complex type that contains information about the CIDR blocks.
    @cidr_blocks : ::Array(AWS::Route53::CidrBlockSummary)? = nil
    define_field_accessors(cidr_blocks, ::Array(AWS::Route53::CidrBlockSummary))

    def initialize(
      @next_token : ::String? = nil,
      @cidr_blocks : ::Array(AWS::Route53::CidrBlockSummary)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_next_token : ::String? = nil
      __var_cidr_blocks : ::Array(AWS::Route53::CidrBlockSummary)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "NextToken"  then __var_next_token = AWS::Core::XML.read_text(reader)
        when "CidrBlocks" then __var_cidr_blocks = (([] of CidrBlockSummary).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << CidrBlockSummary.from_xml(reader) } })
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_next_token,
        __var_cidr_blocks,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
        @cidr_blocks.try do |__list|
          builder.element("CidrBlocks") do
            __list.each do |__item|
              __item.to_xml(builder, "member")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListCidrCollectionsRequest
    # An opaque pagination token to indicate where the service is to begin
    # enumerating 			results.
    #
    # If no value is provided, the listing of results starts from the
    # beginning.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # The maximum number of CIDR collections to return in the response.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    def initialize(
      @next_token : ::String? = nil,
      @max_results : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListCidrCollectionsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListCidrCollectionsResponse
    # An opaque pagination token to indicate where the service is to begin
    # enumerating 			results.
    #
    # If no value is provided, the listing of results starts from the
    # beginning.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # A complex type with information about the CIDR collection.
    @cidr_collections : ::Array(AWS::Route53::CollectionSummary)? = nil
    define_field_accessors(cidr_collections, ::Array(AWS::Route53::CollectionSummary))

    def initialize(
      @next_token : ::String? = nil,
      @cidr_collections : ::Array(AWS::Route53::CollectionSummary)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_next_token : ::String? = nil
      __var_cidr_collections : ::Array(AWS::Route53::CollectionSummary)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "NextToken"       then __var_next_token = AWS::Core::XML.read_text(reader)
        when "CidrCollections" then __var_cidr_collections = (([] of CollectionSummary).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << CollectionSummary.from_xml(reader) } })
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_next_token,
        __var_cidr_collections,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
        @cidr_collections.try do |__list|
          builder.element("CidrCollections") do
            __list.each do |__item|
              __item.to_xml(builder, "member")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListCidrLocationsRequest
    # **Required.**
    # The CIDR collection ID.
    @collection_id : ::String? = nil
    define_field_accessors(collection_id, ::String)

    # An opaque pagination token to indicate where the service is to begin
    # enumerating 			results.
    #
    # If no value is provided, the listing of results starts from the
    # beginning.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # The maximum number of CIDR collection locations to return in the
    # response.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    def initialize(
      @collection_id : ::String? = nil,
      @next_token : ::String? = nil,
      @max_results : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListCidrLocationsRequest", "collection_id") if @collection_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListCidrLocationsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListCidrLocationsResponse
    # An opaque pagination token to indicate where the service is to begin
    # enumerating 			results.
    #
    # If no value is provided, the listing of results starts from the
    # beginning.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # A complex type that contains information about the list of CIDR
    # locations.
    @cidr_locations : ::Array(AWS::Route53::LocationSummary)? = nil
    define_field_accessors(cidr_locations, ::Array(AWS::Route53::LocationSummary))

    def initialize(
      @next_token : ::String? = nil,
      @cidr_locations : ::Array(AWS::Route53::LocationSummary)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_next_token : ::String? = nil
      __var_cidr_locations : ::Array(AWS::Route53::LocationSummary)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "NextToken"     then __var_next_token = AWS::Core::XML.read_text(reader)
        when "CidrLocations" then __var_cidr_locations = (([] of LocationSummary).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << LocationSummary.from_xml(reader) } })
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_next_token,
        __var_cidr_locations,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
        @cidr_locations.try do |__list|
          builder.element("CidrLocations") do
            __list.each do |__item|
              __item.to_xml(builder, "member")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get a list of geographic locations that Amazon Route 53
  # supports for 			geolocation resource record sets.
  class ListGeoLocationsRequest
    # The code for the continent with which you want to start listing
    # locations that Amazon 			Route 53 supports for geolocation. If Route
    # 53 has already returned a page or more of 			results, if `IsTruncated`
    # is true, and if `NextContinentCode` from 			the previous response has
    # a value, enter that value in `startcontinentcode` 			to return the
    # next page of results.
    #
    # Include `startcontinentcode` only if you want to list continents.
    # Don't 			include `startcontinentcode` when you're listing countries or
    # countries with 			their subdivisions.
    @start_continent_code : ::String? = nil
    define_field_accessors(start_continent_code, ::String)

    # The code for the country with which you want to start listing
    # locations that Amazon 			Route 53 supports for geolocation. If Route
    # 53 has already returned a page or more of 			results, if `IsTruncated`
    # is `true`, and if 				`NextCountryCode` from the previous response has
    # a value, enter that 			value in `startcountrycode` to return the next
    # page of results.
    @start_country_code : ::String? = nil
    define_field_accessors(start_country_code, ::String)

    # The code for the state of the United States with which you want to
    # start listing 			locations that Amazon Route 53 supports for
    # geolocation. If Route 53 has already 			returned a page or more of
    # results, if `IsTruncated` is `true`, 			and if `NextSubdivisionCode`
    # from the previous response has a value, enter 			that value in
    # `startsubdivisioncode` to return the next page of 			results.
    #
    # To list subdivisions (U.S. states), you must include both
    # 				`startcountrycode` and `startsubdivisioncode`.
    @start_subdivision_code : ::String? = nil
    define_field_accessors(start_subdivision_code, ::String)

    # (Optional) The maximum number of geolocations to be included in the
    # response body for this 			request. If more than `maxitems`
    # geolocations remain to be listed, then the 			value of the
    # `IsTruncated` element in the response is 			`true`.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @start_continent_code : ::String? = nil,
      @start_country_code : ::String? = nil,
      @start_subdivision_code : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __start_continent_code = @start_continent_code
      params.add("startcontinentcode", AWS::Core::HttpField.to_query(__start_continent_code)) unless __start_continent_code.nil?
      __start_country_code = @start_country_code
      params.add("startcountrycode", AWS::Core::HttpField.to_query(__start_country_code)) unless __start_country_code.nil?
      __start_subdivision_code = @start_subdivision_code
      params.add("startsubdivisioncode", AWS::Core::HttpField.to_query(__start_subdivision_code)) unless __start_subdivision_code.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListGeoLocationsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type containing the response information for the request.
  class ListGeoLocationsResponse
    # **Required.**
    # A complex type that contains one `GeoLocationDetails` element for each
    # 			location that Amazon Route 53 supports for geolocation.
    @geo_location_details_list : ::Array(AWS::Route53::GeoLocationDetails)? = nil
    define_field_accessors(geo_location_details_list, ::Array(AWS::Route53::GeoLocationDetails))

    # **Required.**
    # A value that indicates whether more locations remain to be listed
    # after the last 			location in this response. If so, the value of
    # `IsTruncated` is 				`true`. To get more values, submit another
    # request and include the values 			of `NextContinentCode`,
    # `NextCountryCode`, and 				`NextSubdivisionCode` in the
    # `startcontinentcode`, 				`startcountrycode`, and
    # `startsubdivisioncode`, as 			applicable.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for `MaxItems` in the request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, you can make a follow-up request to
    # 			display more locations. Enter the value of `NextContinentCode` in
    # the 				`startcontinentcode` parameter in another `ListGeoLocations`
    # 			request.
    @next_continent_code : ::String? = nil
    define_field_accessors(next_continent_code, ::String)

    # If `IsTruncated` is `true`, you can make a follow-up request to
    # 			display more locations. Enter the value of `NextCountryCode` in the
    # 				`startcountrycode` parameter in another `ListGeoLocations`
    # 			request.
    @next_country_code : ::String? = nil
    define_field_accessors(next_country_code, ::String)

    # If `IsTruncated` is `true`, you can make a follow-up request to
    # 			display more locations. Enter the value of `NextSubdivisionCode` in
    # the 				`startsubdivisioncode` parameter in another `ListGeoLocations`
    # 			request.
    @next_subdivision_code : ::String? = nil
    define_field_accessors(next_subdivision_code, ::String)

    def initialize(
      @geo_location_details_list : ::Array(AWS::Route53::GeoLocationDetails)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @next_continent_code : ::String? = nil,
      @next_country_code : ::String? = nil,
      @next_subdivision_code : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @geo_location_details_list = ::Array(AWS::Route53::GeoLocationDetails).new if @geo_location_details_list.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_geo_location_details_list : ::Array(AWS::Route53::GeoLocationDetails)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_next_continent_code : ::String? = nil
      __var_next_country_code : ::String? = nil
      __var_next_subdivision_code : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "GeoLocationDetailsList" then __var_geo_location_details_list = (([] of GeoLocationDetails).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << GeoLocationDetails.from_xml(reader) } })
        when "IsTruncated"            then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"               then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "NextContinentCode"      then __var_next_continent_code = AWS::Core::XML.read_text(reader)
        when "NextCountryCode"        then __var_next_country_code = AWS::Core::XML.read_text(reader)
        when "NextSubdivisionCode"    then __var_next_subdivision_code = AWS::Core::XML.read_text(reader)
        else                               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_geo_location_details_list,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_next_continent_code,
        __var_next_country_code,
        __var_next_subdivision_code,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @geo_location_details_list.try do |__list|
          builder.element("GeoLocationDetailsList") do
            __list.each do |__item|
              __item.to_xml(builder, "GeoLocationDetails")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @next_continent_code.try do |__value|
          builder.element("NextContinentCode") { builder.text(__value.to_s) }
        end
        @next_country_code.try do |__value|
          builder.element("NextCountryCode") { builder.text(__value.to_s) }
        end
        @next_subdivision_code.try do |__value|
          builder.element("NextSubdivisionCode") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Contains the parameters for retrieving a list of the health check
  # sources that are associated with the current Amazon Web Services
  # account.
  class ListHealthCheckSourcesRequest
    # The `NextToken` value from the previous response, if it included one.
    # Specify it to get the next group of health check sources.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # The maximum number of health check sources that you want
    # `ListHealthCheckSources` to return. Route 53 returns a maximum of 100
    # health check sources. If you specify a value greater than 100,
    # Route 53 returns only the first 100.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    def initialize(
      @next_token : ::String? = nil,
      @max_results : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListHealthCheckSourcesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Contains the health check sources and pagination information that
  # `ListHealthCheckSources` returns.
  class ListHealthCheckSourcesResponse
    # **Required.**
    # A complex type that contains one `HealthCheckSource` element for each
    # health check source that is associated with the current Amazon Web
    # Services account.
    @health_check_sources : ::Array(AWS::Route53::HealthCheckSource)? = nil
    define_field_accessors(health_check_sources, ::Array(AWS::Route53::HealthCheckSource))

    # A pagination token. If there are more health check sources to list,
    # specify this value for `NextToken` in the next request.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @health_check_sources : ::Array(AWS::Route53::HealthCheckSource)? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_check_sources = ::Array(AWS::Route53::HealthCheckSource).new if @health_check_sources.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check_sources : ::Array(AWS::Route53::HealthCheckSource)? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheckSources" then __var_health_check_sources = (([] of HealthCheckSource).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HealthCheckSource.from_xml(reader) } })
        when "NextToken"          then __var_next_token = AWS::Core::XML.read_text(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check_sources,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_sources.try do |__list|
          builder.element("HealthCheckSources") do
            __list.each do |__item|
              __item.to_xml(builder, "HealthCheckSource")
            end
          end
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Contains the parameters for retrieving a list of the health checks that
  # use a specified health check source.
  class ListHealthChecksBySourceRequest
    # **Required.**
    # The ID of the health check source whose health checks you want to
    # list.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    # The `NextMarker` value from the previous response, if the value of
    # `IsTruncated` was `true`. Specify it to get the next group of health
    # checks. If `IsTruncated` was `false`, there are no more health checks
    # to get.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # The maximum number of health checks that you want
    # `ListHealthChecksBySource` to return. Route 53 returns a maximum of
    # 1000 health checks. If you specify a value greater than 1000,
    # Route 53 returns only the first 1000.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @health_check_source_id : ::String? = nil,
      @marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __marker = @marker
      params.add("marker", AWS::Core::HttpField.to_query(__marker)) unless __marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListHealthChecksBySourceRequest", "health_check_source_id") if @health_check_source_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListHealthChecksBySourceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Contains the health checks and pagination information that
  # `ListHealthChecksBySource` returns.
  class ListHealthChecksBySourceResponse
    # **Required.**
    # A complex type that contains one `HealthCheck` element for each health
    # check that uses the specified health check source.
    @health_checks : ::Array(AWS::Route53::HealthCheck)? = nil
    define_field_accessors(health_checks, ::Array(AWS::Route53::HealthCheck))

    # **Required.**
    # Specifies whether there are more health checks to list. If the value
    # is `true`, specify the `NextMarker` value for `marker` to get the next
    # group of health checks.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `maxitems` parameter in the call
    # to `ListHealthChecksBySource` that produced the current response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # The value that you specified for the `marker` parameter in the call to
    # `ListHealthChecksBySource` that produced the current response. This
    # value is present for the second and subsequent calls to
    # `ListHealthChecksBySource`.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # The identifier of the first health check in the next group of health
    # checks. If `IsTruncated` is `true`, specify this value in the `marker`
    # parameter of another `ListHealthChecksBySource` request.
    @next_marker : ::String? = nil
    define_field_accessors(next_marker, ::String)

    def initialize(
      @health_checks : ::Array(AWS::Route53::HealthCheck)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @marker : ::String? = nil,
      @next_marker : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_checks = ::Array(AWS::Route53::HealthCheck).new if @health_checks.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_checks : ::Array(AWS::Route53::HealthCheck)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_marker : ::String? = nil
      __var_next_marker : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthChecks" then __var_health_checks = (([] of HealthCheck).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HealthCheck.from_xml(reader) } })
        when "IsTruncated"  then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"     then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "Marker"       then __var_marker = AWS::Core::XML.read_text(reader)
        when "NextMarker"   then __var_next_marker = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_checks,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_marker,
        __var_next_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_checks.try do |__list|
          builder.element("HealthChecks") do
            __list.each do |__item|
              __item.to_xml(builder, "HealthCheck")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @marker.try do |__value|
          builder.element("Marker") { builder.text(__value.to_s) }
        end
        @next_marker.try do |__value|
          builder.element("NextMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to retrieve a list of the health checks that are associated
  # with the current 				Amazon Web Services account.
  class ListHealthChecksRequest
    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more health checks. To get another group, submit another
    # 				`ListHealthChecks` request.
    #
    # For the value of `marker`, specify the value of `NextMarker` 			from
    # the previous response, which is the ID of the first health check that
    # Amazon Route 			53 will return if you submit another request.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more health checks to get.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # The maximum number of health checks that you want `ListHealthChecks`
    # to 			return in response to the current request. Amazon Route 53
    # returns a maximum of 1000 			items. If you set `MaxItems` to a value
    # greater than 1000, Route 53 returns 			only the first 1000 health
    # checks.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __marker = @marker
      params.add("marker", AWS::Core::HttpField.to_query(__marker)) unless __marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListHealthChecksRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `ListHealthChecks`
  # 			request.
  class ListHealthChecksResponse
    # **Required.**
    # A complex type that contains one `HealthCheck` element for each health
    # 			check that is associated with the current Amazon Web Services
    # account.
    @health_checks : ::Array(AWS::Route53::HealthCheck)? = nil
    define_field_accessors(health_checks, ::Array(AWS::Route53::HealthCheck))

    # **Required.**
    # For the second and subsequent calls to `ListHealthChecks`,
    # 				`Marker` is the value that you specified for the `marker`
    # 			parameter in the previous request.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # **Required.**
    # A flag that indicates whether there are more health checks to be
    # listed. If the 			response was truncated, you can get the next group
    # of health checks by submitting 			another `ListHealthChecks` request
    # and specifying the value of 				`NextMarker` in the `marker`
    # parameter.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `maxitems` parameter in the call
    # to 				`ListHealthChecks` that produced the current response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, the value of `NextMarker` 			identifies
    # the first health check that Amazon Route 53 returns if you submit
    # another 				`ListHealthChecks` request and specify the value of
    # 				`NextMarker` in the `marker` parameter.
    @next_marker : ::String? = nil
    define_field_accessors(next_marker, ::String)

    def initialize(
      @health_checks : ::Array(AWS::Route53::HealthCheck)? = nil,
      @marker : ::String? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @next_marker : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @health_checks = ::Array(AWS::Route53::HealthCheck).new if @health_checks.nil?
      @marker = "" if @marker.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_checks : ::Array(AWS::Route53::HealthCheck)? = nil
      __var_marker : ::String? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_next_marker : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthChecks" then __var_health_checks = (([] of HealthCheck).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HealthCheck.from_xml(reader) } })
        when "Marker"       then __var_marker = AWS::Core::XML.read_text(reader)
        when "IsTruncated"  then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"     then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "NextMarker"   then __var_next_marker = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_checks,
        __var_marker,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_next_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_checks.try do |__list|
          builder.element("HealthChecks") do
            __list.each do |__item|
              __item.to_xml(builder, "HealthCheck")
            end
          end
        end
        @marker.try do |__value|
          builder.element("Marker") { builder.text(__value.to_s) }
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @next_marker.try do |__value|
          builder.element("NextMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListHostedZoneChangeBatchesRequest
    # **Required.**
    # The ID of the hosted zone that you want to list change batches for.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # The start of the time range, in ISO 8601 format with a UTC offset, for
    # example `2026-12-01T00:00:00Z` or `2026-12-01T05:30:00.123+05:30`. You
    # can specify up to nine fractional digits. Route 53 rounds a value with
    # more than millisecond precision up to the next millisecond. The range
    # includes `SubmittedAfter`.
    #
    # If you don't specify a value, the range starts at `RetentionStartsAt`.
    # If you specify a value that's earlier than `RetentionStartsAt`, Route
    # 53 returns an `InvalidInput` error that includes the earliest time
    # that you can specify.
    #
    # Because submit times can be slightly out of order, a returned
    # `SubmittedAt` can fall just outside the range that you requested.
    @submitted_after : ::String? = nil
    define_field_accessors(submitted_after, ::String)

    # The end of the time range, in ISO 8601 format with a UTC offset, for
    # example `2026-12-02T00:00:00Z` or `2026-12-02T05:30:00.123+05:30`. You
    # can specify up to nine fractional digits. Route 53 rounds a value with
    # more than millisecond precision up to the next millisecond. The range
    # excludes `SubmittedBefore`. The value must be at least one millisecond
    # later than `SubmittedAfter`, or later than `RetentionStartsAt` if you
    # omit `SubmittedAfter`.
    #
    # If the range ends within a few seconds of the current time, a later
    # request for the same range might return more change batches.
    @submitted_before : ::String? = nil
    define_field_accessors(submitted_before, ::String)

    # Returns the change batches after the specified change batch, not
    # including it. Use this to read new change batches since the last
    # change batch that you processed.
    #
    # If you specify `StartAfterChangeId`, you must also specify `SortOrder`
    # `ASCENDING`, and you can't specify `SubmittedAfter` or
    # `SubmittedBefore`. If the change batch has expired, is from before
    # `RetentionStartsAt`, or isn't in the hosted zone, Route 53 returns an
    # `InvalidInput` error.
    @start_after_change_id : ::String? = nil
    define_field_accessors(start_after_change_id, ::String)

    # The order in which you want Route 53 to return change batches. Valid
    # values:
    #
    # - `DESCENDING` – Newest first. This is the default.
    # - `ASCENDING` – Oldest first.
    @sort_order : (AWS::Route53::ChangeHistorySortOrder | ::String)? = nil
    define_field_accessors(sort_order, (AWS::Route53::ChangeHistorySortOrder | ::String))

    # The maximum number of change batches that you want Route 53 to return
    # in this response. Specify a value from 1 to 1,000. If you don't
    # specify a value, Route 53 returns up to 100 change batches.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    # If the response to a previous `ListHostedZoneChangeBatches` request
    # included a `NextToken` element, specify that value here to get the
    # next page of results. If the previous request included any of the
    # following parameters, include them with exactly the same values:
    # `SubmittedAfter`, `SubmittedBefore`, `SortOrder`, and
    # `StartAfterChangeId`. If you don't, Route 53 returns an `InvalidInput`
    # error. If you don't specify `NextToken`, Route 53 returns the first
    # page of results.
    #
    # A `NextToken` expires 24 hours after Route 53 returns it, and you can
    # use it only with the hosted zone that it was returned for.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @submitted_after : ::String? = nil,
      @submitted_before : ::String? = nil,
      @start_after_change_id : ::String? = nil,
      @sort_order : (AWS::Route53::ChangeHistorySortOrder | ::String)? = nil,
      @max_results : ::Int32? = nil,
      @next_token : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __submitted_after = @submitted_after
      params.add("submittedafter", AWS::Core::HttpField.to_query(__submitted_after)) unless __submitted_after.nil?
      __submitted_before = @submitted_before
      params.add("submittedbefore", AWS::Core::HttpField.to_query(__submitted_before)) unless __submitted_before.nil?
      __start_after_change_id = @start_after_change_id
      params.add("startafterchangeid", AWS::Core::HttpField.to_query(__start_after_change_id)) unless __start_after_change_id.nil?
      __sort_order = @sort_order
      params.add("sortorder", AWS::Core::HttpField.to_query(__sort_order)) unless __sort_order.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListHostedZoneChangeBatchesRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListHostedZoneChangeBatchesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListHostedZoneChangeBatchesResponse
    # **Required.**
    # A summary of each change batch on this page of results. The list is
    # empty if there are no change batches in the range that you specified.
    @change_batch_summaries : ::Array(AWS::Route53::ChangeBatchSummary)? = nil
    define_field_accessors(change_batch_summaries, ::Array(AWS::Route53::ChangeBatchSummary))

    # If there might be more change batches to list, a token that you can
    # specify in the `NextToken` parameter of another request to get the
    # next page of results. If there are no more change batches to list, the
    # response doesn't include `NextToken`.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @change_batch_summaries : ::Array(AWS::Route53::ChangeBatchSummary)? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @change_batch_summaries = ::Array(AWS::Route53::ChangeBatchSummary).new if @change_batch_summaries.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_batch_summaries : ::Array(AWS::Route53::ChangeBatchSummary)? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeBatchSummaries" then __var_change_batch_summaries = (([] of ChangeBatchSummary).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ChangeBatchSummary.from_xml(reader) } })
        when "NextToken"            then __var_next_token = AWS::Core::XML.read_text(reader)
        else                             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_batch_summaries,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_batch_summaries.try do |__list|
          builder.element("ChangeBatchSummaries") do
            __list.each do |__item|
              __item.to_xml(builder, "ChangeBatchSummary")
            end
          end
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Retrieves a list of the public and private hosted zones that are
  # associated with the 			current Amazon Web Services account in ASCII
  # order by domain name.
  class ListHostedZonesByNameRequest
    # (Optional) For your first request to `ListHostedZonesByName`, include
    # the 				`dnsname` parameter only if you want to specify the name of
    # the first 			hosted zone in the response. If you don't include the
    # `dnsname` parameter, 			Amazon Route 53 returns all of the hosted
    # zones that were created by the current Amazon Web Services account, in
    # ASCII order. For subsequent requests, include both 				`dnsname` and
    # `hostedzoneid` parameters. For 				`dnsname`, specify the value of
    # `NextDNSName` from the 			previous response.
    @dns_name : ::String? = nil
    define_field_accessors(dns_name, ::String)

    # (Optional) For your first request to `ListHostedZonesByName`, do not
    # 			include the `hostedzoneid` parameter.
    #
    # If you have more hosted zones than the value of `maxitems`,
    # 				`ListHostedZonesByName` returns only the first `maxitems`
    # 			hosted zones. To get the next group of `maxitems` hosted zones,
    # submit 			another request to `ListHostedZonesByName` and include both
    # 				`dnsname` and `hostedzoneid` parameters. For the value of
    # 				`hostedzoneid`, specify the value of the `NextHostedZoneId`
    # 			element from the previous response.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # The maximum number of hosted zones to be included in the response body
    # for this 			request. If you have more than `maxitems` hosted zones,
    # then the value of the 				`IsTruncated` element in the response is
    # true, and the values of 				`NextDNSName` and `NextHostedZoneId`
    # specify the first hosted 			zone in the next group of `maxitems`
    # hosted zones.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @dns_name : ::String? = nil,
      @hosted_zone_id : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __dns_name = @dns_name
      params.add("dnsname", AWS::Core::HttpField.to_query(__dns_name)) unless __dns_name.nil?
      __hosted_zone_id = @hosted_zone_id
      params.add("hostedzoneid", AWS::Core::HttpField.to_query(__hosted_zone_id)) unless __hosted_zone_id.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListHostedZonesByNameRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListHostedZonesByNameResponse
    # **Required.**
    # A complex type that contains general information about the hosted
    # zone.
    @hosted_zones : ::Array(AWS::Route53::HostedZone)? = nil
    define_field_accessors(hosted_zones, ::Array(AWS::Route53::HostedZone))

    # **Required.**
    # A flag that indicates whether there are more hosted zones to be
    # listed. If the 			response was truncated, you can get the next group
    # of `maxitems` hosted zones 			by calling `ListHostedZonesByName` again
    # and specifying the values of 				`NextDNSName` and `NextHostedZoneId`
    # elements in the 				`dnsname` and `hostedzoneid` parameters.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `maxitems` parameter in the call
    # to 				`ListHostedZonesByName` that produced the current response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # For the second and subsequent calls to `ListHostedZonesByName`,
    # 				`DNSName` is the value that you specified for the `dnsname`
    # 			parameter in the request that produced the current response.
    @dns_name : ::String? = nil
    define_field_accessors(dns_name, ::String)

    # The ID that Amazon Route 53 assigned to the hosted zone when you
    # created it.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # If `IsTruncated` is true, the value of `NextDNSName` is the name 			of
    # the first hosted zone in the next group of `maxitems` hosted zones.
    # Call 				`ListHostedZonesByName` again and specify the value of
    # 				`NextDNSName` and `NextHostedZoneId` in the 				`dnsname` and
    # `hostedzoneid` parameters, respectively.
    #
    # This element is present only if `IsTruncated` is `true`.
    @next_dns_name : ::String? = nil
    define_field_accessors(next_dns_name, ::String)

    # If `IsTruncated` is `true`, the value of 				`NextHostedZoneId`
    # identifies the first hosted zone in the next group of 				`maxitems`
    # hosted zones. Call `ListHostedZonesByName` again 			and specify the
    # value of `NextDNSName` and `NextHostedZoneId` in 			the `dnsname` and
    # `hostedzoneid` parameters, respectively.
    #
    # This element is present only if `IsTruncated` is `true`.
    @next_hosted_zone_id : ::String? = nil
    define_field_accessors(next_hosted_zone_id, ::String)

    def initialize(
      @hosted_zones : ::Array(AWS::Route53::HostedZone)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @dns_name : ::String? = nil,
      @hosted_zone_id : ::String? = nil,
      @next_dns_name : ::String? = nil,
      @next_hosted_zone_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zones = ::Array(AWS::Route53::HostedZone).new if @hosted_zones.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zones : ::Array(AWS::Route53::HostedZone)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_dns_name : ::String? = nil
      __var_hosted_zone_id : ::String? = nil
      __var_next_dns_name : ::String? = nil
      __var_next_hosted_zone_id : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZones"      then __var_hosted_zones = (([] of HostedZone).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HostedZone.from_xml(reader) } })
        when "IsTruncated"      then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"         then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "DNSName"          then __var_dns_name = AWS::Core::XML.read_text(reader)
        when "HostedZoneId"     then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "NextDNSName"      then __var_next_dns_name = AWS::Core::XML.read_text(reader)
        when "NextHostedZoneId" then __var_next_hosted_zone_id = AWS::Core::XML.read_text(reader)
        else                         AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zones,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_dns_name,
        __var_hosted_zone_id,
        __var_next_dns_name,
        __var_next_hosted_zone_id,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zones.try do |__list|
          builder.element("HostedZones") do
            __list.each do |__item|
              __item.to_xml(builder, "HostedZone")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @dns_name.try do |__value|
          builder.element("DNSName") { builder.text(__value.to_s) }
        end
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @next_dns_name.try do |__value|
          builder.element("NextDNSName") { builder.text(__value.to_s) }
        end
        @next_hosted_zone_id.try do |__value|
          builder.element("NextHostedZoneId") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Lists all the private hosted zones that a specified VPC is associated
  # with, regardless 			of which Amazon Web Services account created the
  # hosted zones.
  class ListHostedZonesByVPCRequest
    # **Required.**
    # The ID of the Amazon VPC that you want to list hosted zones for.
    @vpc_id : ::String? = nil
    define_field_accessors(vpc_id, ::String)

    # **Required.**
    # For the Amazon VPC that you specified for `VPCId`, the Amazon Web
    # Services 			Region that you created the VPC in.
    @vpc_region : (AWS::Route53::VPCRegion | ::String)? = nil
    define_field_accessors(vpc_region, (AWS::Route53::VPCRegion | ::String))

    # (Optional) The maximum number of hosted zones that you want Amazon
    # Route 53 to return. 			If the specified VPC is associated with more
    # than `MaxItems` hosted zones, 			the response includes a `NextToken`
    # element. `NextToken` contains 			an encrypted token that identifies
    # the first hosted zone that Route 53 will return if 			you submit
    # another request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If the previous response included a `NextToken` element, the specified
    # VPC 			is associated with more hosted zones. To get more hosted zones,
    # submit another 				`ListHostedZonesByVPC` request.
    #
    # For the value of `NextToken`, specify the value of `NextToken` 			from
    # the previous response.
    #
    # If the previous response didn't include a `NextToken` element, there
    # are no 			more hosted zones to get.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @vpc_id : ::String? = nil,
      @vpc_region : (AWS::Route53::VPCRegion | ::String)? = nil,
      @max_items : ::Int32? = nil,
      @next_token : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __vpc_id = @vpc_id
      params.add("vpcid", AWS::Core::HttpField.to_query(__vpc_id)) unless __vpc_id.nil?
      __vpc_region = @vpc_region
      params.add("vpcregion", AWS::Core::HttpField.to_query(__vpc_region)) unless __vpc_region.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListHostedZonesByVPCRequest", "vpc_id") if @vpc_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("ListHostedZonesByVPCRequest", "vpc_region") if @vpc_region.nil?
    end

    def make_xml_body(root_name : ::String = "ListHostedZonesByVPCRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListHostedZonesByVPCResponse
    # **Required.**
    # A list that contains one `HostedZoneSummary` element for each hosted
    # zone 			that the specified Amazon VPC is associated with. Each
    # `HostedZoneSummary` 			element contains the hosted zone name and ID,
    # and information about who owns the hosted 			zone.
    @hosted_zone_summaries : ::Array(AWS::Route53::HostedZoneSummary)? = nil
    define_field_accessors(hosted_zone_summaries, ::Array(AWS::Route53::HostedZoneSummary))

    # **Required.**
    # The value that you specified for `MaxItems` in the most recent
    # 				`ListHostedZonesByVPC` request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # The value that you will use for `NextToken` in the next
    # 				`ListHostedZonesByVPC` request.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @hosted_zone_summaries : ::Array(AWS::Route53::HostedZoneSummary)? = nil,
      @max_items : ::Int32? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zone_summaries = ::Array(AWS::Route53::HostedZoneSummary).new if @hosted_zone_summaries.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone_summaries : ::Array(AWS::Route53::HostedZoneSummary)? = nil
      __var_max_items : ::Int32? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZoneSummaries" then __var_hosted_zone_summaries = (([] of HostedZoneSummary).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HostedZoneSummary.from_xml(reader) } })
        when "MaxItems"            then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "NextToken"           then __var_next_token = AWS::Core::XML.read_text(reader)
        else                            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone_summaries,
        __var_max_items,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_summaries.try do |__list|
          builder.element("HostedZoneSummaries") do
            __list.each do |__item|
              __item.to_xml(builder, "HostedZoneSummary")
            end
          end
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to retrieve a list of the public and private hosted zones that
  # are 			associated with the current Amazon Web Services account.
  class ListHostedZonesRequest
    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more hosted zones. To get more hosted zones, submit
    # 			another `ListHostedZones` request.
    #
    # For the value of `marker`, specify the value of `NextMarker` 			from
    # the previous response, which is the ID of the first hosted zone that
    # Amazon Route 			53 will return if you submit another request.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more hosted zones to get.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # (Optional) The maximum number of hosted zones that you want Amazon
    # Route 53 to return. 			If you have more than `maxitems` hosted zones,
    # the value of 				`IsTruncated` in the response is `true`, and the
    # value of 				`NextMarker` is the hosted zone ID of the first hosted
    # zone that Route 53 			will return if you submit another request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If you're using reusable delegation sets and you want to list all of
    # the hosted zones 			that are associated with a reusable delegation
    # set, specify the ID of that reusable 			delegation set.
    @delegation_set_id : ::String? = nil
    define_field_accessors(delegation_set_id, ::String)

    # (Optional) Specifies if the hosted zone is private.
    @hosted_zone_type : (AWS::Route53::HostedZoneType | ::String)? = nil
    define_field_accessors(hosted_zone_type, (AWS::Route53::HostedZoneType | ::String))

    def initialize(
      @marker : ::String? = nil,
      @max_items : ::Int32? = nil,
      @delegation_set_id : ::String? = nil,
      @hosted_zone_type : (AWS::Route53::HostedZoneType | ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __marker = @marker
      params.add("marker", AWS::Core::HttpField.to_query(__marker)) unless __marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      __delegation_set_id = @delegation_set_id
      params.add("delegationsetid", AWS::Core::HttpField.to_query(__delegation_set_id)) unless __delegation_set_id.nil?
      __hosted_zone_type = @hosted_zone_type
      params.add("hostedzonetype", AWS::Core::HttpField.to_query(__hosted_zone_type)) unless __hosted_zone_type.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListHostedZonesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListHostedZonesResponse
    # **Required.**
    # A complex type that contains general information about the hosted
    # zone.
    @hosted_zones : ::Array(AWS::Route53::HostedZone)? = nil
    define_field_accessors(hosted_zones, ::Array(AWS::Route53::HostedZone))

    # **Required.**
    # For the second and subsequent calls to `ListHostedZones`, 				`Marker`
    # is the value that you specified for the `marker` 			parameter in the
    # request that produced the current response.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # **Required.**
    # A flag indicating whether there are more hosted zones to be listed. If
    # the response 			was truncated, you can get more hosted zones by
    # submitting another 				`ListHostedZones` request and specifying the
    # value of 				`NextMarker` in the `marker` parameter.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `maxitems` parameter in the call
    # to 				`ListHostedZones` that produced the current response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, the value of `NextMarker` 			identifies
    # the first hosted zone in the next group of hosted zones. Submit
    # another 				`ListHostedZones` request, and specify the value of
    # 				`NextMarker` from the response in the `marker` 			parameter.
    #
    # This element is present only if `IsTruncated` is `true`.
    @next_marker : ::String? = nil
    define_field_accessors(next_marker, ::String)

    def initialize(
      @hosted_zones : ::Array(AWS::Route53::HostedZone)? = nil,
      @marker : ::String? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @next_marker : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zones = ::Array(AWS::Route53::HostedZone).new if @hosted_zones.nil?
      @marker = "" if @marker.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zones : ::Array(AWS::Route53::HostedZone)? = nil
      __var_marker : ::String? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_next_marker : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZones" then __var_hosted_zones = (([] of HostedZone).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << HostedZone.from_xml(reader) } })
        when "Marker"      then __var_marker = AWS::Core::XML.read_text(reader)
        when "IsTruncated" then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"    then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "NextMarker"  then __var_next_marker = AWS::Core::XML.read_text(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zones,
        __var_marker,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_next_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zones.try do |__list|
          builder.element("HostedZones") do
            __list.each do |__item|
              __item.to_xml(builder, "HostedZone")
            end
          end
        end
        @marker.try do |__value|
          builder.element("Marker") { builder.text(__value.to_s) }
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @next_marker.try do |__value|
          builder.element("NextMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListQueryLoggingConfigsRequest
    # (Optional) If you want to list the query logging configuration that is
    # associated with 			a hosted zone, specify the ID in `HostedZoneId`.
    #
    # If you don't specify a hosted zone ID, `ListQueryLoggingConfigs`
    # returns 			all of the configurations that are associated with the
    # current Amazon Web Services account.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # (Optional) If the current Amazon Web Services account has more than
    # 				`MaxResults` query logging configurations, use `NextToken` to
    # 			get the second and subsequent pages of results.
    #
    # For the first `ListQueryLoggingConfigs` request, omit this value.
    #
    # For the second and subsequent requests, get the value of `NextToken`
    # from 			the previous response and specify that value for `NextToken`
    # in the 			request.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # (Optional) The maximum number of query logging configurations that you
    # want Amazon 			Route 53 to return in response to the current request.
    # If the current Amazon Web Services account has more than `MaxResults`
    # configurations, use the 			value of
    # [NextToken](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListQueryLoggingConfigs.html#API_ListQueryLoggingConfigs_RequestSyntax)
    # in the response to get the next page of results.
    #
    # If you don't specify a value for `MaxResults`, Route 53 returns up to
    # 100 			configurations.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @next_token : ::String? = nil,
      @max_results : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __hosted_zone_id = @hosted_zone_id
      params.add("hostedzoneid", AWS::Core::HttpField.to_query(__hosted_zone_id)) unless __hosted_zone_id.nil?
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListQueryLoggingConfigsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListQueryLoggingConfigsResponse
    # **Required.**
    # An array that contains one
    # [QueryLoggingConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_QueryLoggingConfig.html)
    # element for each configuration for DNS query logging 			that is
    # associated with the current Amazon Web Services account.
    @query_logging_configs : ::Array(AWS::Route53::QueryLoggingConfig)? = nil
    define_field_accessors(query_logging_configs, ::Array(AWS::Route53::QueryLoggingConfig))

    # If a response includes the last of the query logging configurations
    # that are 			associated with the current Amazon Web Services account,
    # `NextToken` doesn't 			appear in the response.
    #
    # If a response doesn't include the last of the configurations, you can
    # get more 			configurations by submitting another
    # [ListQueryLoggingConfigs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListQueryLoggingConfigs.html)
    # request. Get the value of `NextToken` 			that Amazon Route 53 returned
    # in the previous response and include it in 				`NextToken` in the next
    # request.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @query_logging_configs : ::Array(AWS::Route53::QueryLoggingConfig)? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @query_logging_configs = ::Array(AWS::Route53::QueryLoggingConfig).new if @query_logging_configs.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_query_logging_configs : ::Array(AWS::Route53::QueryLoggingConfig)? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "QueryLoggingConfigs" then __var_query_logging_configs = (([] of QueryLoggingConfig).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << QueryLoggingConfig.from_xml(reader) } })
        when "NextToken"           then __var_next_token = AWS::Core::XML.read_text(reader)
        else                            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_query_logging_configs,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @query_logging_configs.try do |__list|
          builder.element("QueryLoggingConfigs") do
            __list.each do |__item|
              __item.to_xml(builder, "QueryLoggingConfig")
            end
          end
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListResourceRecordSetChangesRequest
    # **Required.**
    # The ID of the hosted zone that you want to list changes for.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # The name of the resource record sets that you want to list changes
    # for, for example, `www.example.com`. The name must be the name of the
    # hosted zone or a subdomain of it. If you specify `RecordName`, you
    # must also specify `RecordType`. If you specify neither, the results
    # include every change in the hosted zone.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # The DNS record type of the resource record sets that you want to list
    # changes for. If you specify `RecordType`, you must also specify
    # `RecordName`.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    # The start of the time range, in ISO 8601 format with a UTC offset, for
    # example `2026-12-01T00:00:00Z` or `2026-12-01T05:30:00.123+05:30`. You
    # can specify up to nine fractional digits. Route 53 rounds a value with
    # more than millisecond precision up to the next millisecond. The range
    # includes `SubmittedAfter`.
    #
    # If you don't specify a value, the range starts at `RetentionStartsAt`.
    # If you specify a value that's earlier than `RetentionStartsAt`, Route
    # 53 returns an `InvalidInput` error that includes the earliest time
    # that you can specify.
    #
    # Because submit times can be slightly out of order, a returned
    # `SubmittedAt` can fall just outside the range that you requested.
    @submitted_after : ::String? = nil
    define_field_accessors(submitted_after, ::String)

    # The end of the time range, in ISO 8601 format with a UTC offset, for
    # example `2026-12-02T00:00:00Z` or `2026-12-02T05:30:00.123+05:30`. You
    # can specify up to nine fractional digits. Route 53 rounds a value with
    # more than millisecond precision up to the next millisecond. The range
    # excludes `SubmittedBefore`. The value must be at least one millisecond
    # later than `SubmittedAfter`, or later than `RetentionStartsAt` if you
    # omit `SubmittedAfter`.
    #
    # If the range ends within a few seconds of the current time, a later
    # request for the same range might return more changes.
    @submitted_before : ::String? = nil
    define_field_accessors(submitted_before, ::String)

    # The order in which you want Route 53 to return changes. Valid values:
    #
    # - `DESCENDING` – Newest first. This is the default.
    # - `ASCENDING` – Oldest first.
    @sort_order : (AWS::Route53::ChangeHistorySortOrder | ::String)? = nil
    define_field_accessors(sort_order, (AWS::Route53::ChangeHistorySortOrder | ::String))

    # The maximum number of changes that you want Route 53 to return in this
    # response. Specify a value from 1 to 100. If you don't specify a value,
    # Route 53 returns up to 100 changes.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    # If the response to a previous `ListResourceRecordSetChanges` request
    # included a `NextToken` element, specify that value here to get the
    # next page of results. If the previous request included any of the
    # following parameters, include them with exactly the same values:
    # `SubmittedAfter`, `SubmittedBefore`, `SortOrder`, `RecordName`, and
    # `RecordType`. If you don't, Route 53 returns an `InvalidInput` error.
    # If you don't specify `NextToken`, Route 53 returns the first page of
    # results.
    #
    # A `NextToken` expires 24 hours after Route 53 returns it, and you can
    # use it only with the hosted zone that it was returned for.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
      @submitted_after : ::String? = nil,
      @submitted_before : ::String? = nil,
      @sort_order : (AWS::Route53::ChangeHistorySortOrder | ::String)? = nil,
      @max_results : ::Int32? = nil,
      @next_token : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __record_name = @record_name
      params.add("recordname", AWS::Core::HttpField.to_query(__record_name)) unless __record_name.nil?
      __record_type = @record_type
      params.add("recordtype", AWS::Core::HttpField.to_query(__record_type)) unless __record_type.nil?
      __submitted_after = @submitted_after
      params.add("submittedafter", AWS::Core::HttpField.to_query(__submitted_after)) unless __submitted_after.nil?
      __submitted_before = @submitted_before
      params.add("submittedbefore", AWS::Core::HttpField.to_query(__submitted_before)) unless __submitted_before.nil?
      __sort_order = @sort_order
      params.add("sortorder", AWS::Core::HttpField.to_query(__sort_order)) unless __sort_order.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListResourceRecordSetChangesRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListResourceRecordSetChangesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListResourceRecordSetChangesResponse
    # **Required.**
    # The changes on this page of results. The list is empty if there are no
    # changes that match the request.
    @resource_record_set_changes : ::Array(AWS::Route53::ResourceRecordSetChange)? = nil
    define_field_accessors(resource_record_set_changes, ::Array(AWS::Route53::ResourceRecordSetChange))

    # If there might be more changes to list, a token that you can specify
    # in the `NextToken` parameter of another request to get the next page
    # of results. If there are no more changes to list, the response doesn't
    # include `NextToken`.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @resource_record_set_changes : ::Array(AWS::Route53::ResourceRecordSetChange)? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @resource_record_set_changes = ::Array(AWS::Route53::ResourceRecordSetChange).new if @resource_record_set_changes.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_resource_record_set_changes : ::Array(AWS::Route53::ResourceRecordSetChange)? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ResourceRecordSetChanges" then __var_resource_record_set_changes = (([] of ResourceRecordSetChange).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ResourceRecordSetChange.from_xml(reader) } })
        when "NextToken"                then __var_next_token = AWS::Core::XML.read_text(reader)
        else                                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_resource_record_set_changes,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_record_set_changes.try do |__list|
          builder.element("ResourceRecordSetChanges") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceRecordSetChange")
            end
          end
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ListResourceRecordSetProtectionsRequest
    # **Required.**
    # The ID of the hosted zone that contains the protections that you want
    # to list.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # The first resource record set name that you want Route 53 to list
    # protections for. If you don't specify a value, the list starts with
    # the first protection in the hosted zone.
    #
    # If you specify `NextToken`, Route 53 ignores `StartRecordName`.
    @start_record_name : ::String? = nil
    define_field_accessors(start_record_name, ::String)

    # The first resource record set type, within the name specified by
    # `StartRecordName`, that you want Route 53 to list protections for. If
    # you specify `StartRecordType`, you must also specify
    # `StartRecordName`.
    #
    # If you specify `NextToken`, Route 53 ignores `StartRecordType`.
    @start_record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(start_record_type, (AWS::Route53::RRType | ::String))

    # The maximum number of protections that you want Route 53 to return in
    # this response. If you don't specify a value, or if you specify a value
    # greater than 300, Route 53 returns up to 300 protections.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    # If the response to a previous `ListResourceRecordSetProtections`
    # request included a `NextToken` element, specify that value here to get
    # the next page of results.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @start_record_name : ::String? = nil,
      @start_record_type : (AWS::Route53::RRType | ::String)? = nil,
      @max_results : ::Int32? = nil,
      @next_token : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __start_record_name = @start_record_name
      params.add("name", AWS::Core::HttpField.to_query(__start_record_name)) unless __start_record_name.nil?
      __start_record_type = @start_record_type
      params.add("type", AWS::Core::HttpField.to_query(__start_record_type)) unless __start_record_type.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListResourceRecordSetProtectionsRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListResourceRecordSetProtectionsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListResourceRecordSetProtectionsResponse
    # **Required.**
    # The protections in the hosted zone. The list is empty if the hosted
    # zone has no protections.
    @resource_record_set_protections : ::Array(AWS::Route53::ResourceRecordSetProtection)? = nil
    define_field_accessors(resource_record_set_protections, ::Array(AWS::Route53::ResourceRecordSetProtection))

    # If there are more protections to list, a token that you can specify in
    # the `NextToken` parameter of another request to get the next page of
    # results. If there are no more protections to list, the response
    # doesn't include `NextToken`.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @resource_record_set_protections : ::Array(AWS::Route53::ResourceRecordSetProtection)? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @resource_record_set_protections = ::Array(AWS::Route53::ResourceRecordSetProtection).new if @resource_record_set_protections.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_resource_record_set_protections : ::Array(AWS::Route53::ResourceRecordSetProtection)? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ResourceRecordSetProtections" then __var_resource_record_set_protections = (([] of ResourceRecordSetProtection).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ResourceRecordSetProtection.from_xml(reader) } })
        when "NextToken"                    then __var_next_token = AWS::Core::XML.read_text(reader)
        else                                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_resource_record_set_protections,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_record_set_protections.try do |__list|
          builder.element("ResourceRecordSetProtections") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceRecordSetProtection")
            end
          end
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request for the resource record sets that are associated with a
  # specified hosted 			zone.
  class ListResourceRecordSetsRequest
    # **Required.**
    # The ID of the hosted zone that contains the resource record sets that
    # you want to 			list.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # The first name in the lexicographic ordering of resource record sets
    # that you want to 			list. If the specified record name doesn't exist,
    # the results begin with the first 			resource record set that has a
    # name greater than the value of `name`.
    @start_record_name : ::String? = nil
    define_field_accessors(start_record_name, ::String)

    # The type of resource record set to begin the record listing from.
    #
    # Valid values for basic resource record sets: `A` | `AAAA` | 				`CAA`
    # | `CNAME` | `MX` | `NAPTR` | 				`NS` | `PTR` | `SOA` | `SPF` |
    # 				`SRV` | `TXT`
    #
    # Values for weighted, latency, geolocation, and failover resource
    # record sets: 				`A` | `AAAA` | `CAA` | `CNAME` | 				`MX` | `NAPTR` |
    # `PTR` | `SPF` | 				`SRV` | `TXT`
    #
    # Values for alias resource record sets:
    #
    # - **API Gateway custom regional API or edge-optimized API**: A
    # - **CloudFront distribution**: A or AAAA
    # - **Elastic Beanstalk environment that has a regionalized subdomain**:
    #   A
    # - **Elastic Load Balancing load balancer**: A | AAAA
    # - **S3 bucket**: A
    # - **VPC interface VPC endpoint**: A
    # - **Another resource record set in this hosted zone:** The type of the
    #   resource record set that the alias references.
    #
    # Constraint: Specifying `type` without specifying `name` returns 			an
    # `InvalidInput` error.
    @start_record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(start_record_type, (AWS::Route53::RRType | ::String))

    # *Resource record sets that have a routing policy other than
    # 				simple:* If results were truncated for a given DNS name and type,
    # specify 			the value of `NextRecordIdentifier` from the previous
    # response to get the 			next resource record set that has the current
    # DNS name and type.
    @start_record_identifier : ::String? = nil
    define_field_accessors(start_record_identifier, ::String)

    # (Optional) The maximum number of resource records sets to include in
    # the response body 			for this request. If the response includes more
    # than `maxitems` resource 			record sets, the value of the
    # `IsTruncated` element in the response is 				`true`, and the values of
    # the `NextRecordName` and 				`NextRecordType` elements in the response
    # identify the first resource 			record set in the next group of
    # `maxitems` resource record sets.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @start_record_name : ::String? = nil,
      @start_record_type : (AWS::Route53::RRType | ::String)? = nil,
      @start_record_identifier : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __start_record_name = @start_record_name
      params.add("name", AWS::Core::HttpField.to_query(__start_record_name)) unless __start_record_name.nil?
      __start_record_type = @start_record_type
      params.add("type", AWS::Core::HttpField.to_query(__start_record_type)) unless __start_record_type.nil?
      __start_record_identifier = @start_record_identifier
      params.add("identifier", AWS::Core::HttpField.to_query(__start_record_identifier)) unless __start_record_identifier.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListResourceRecordSetsRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListResourceRecordSetsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains list information for the resource record
  # set.
  class ListResourceRecordSetsResponse
    # **Required.**
    # Information about multiple resource record sets.
    @resource_record_sets : ::Array(AWS::Route53::ResourceRecordSet)? = nil
    define_field_accessors(resource_record_sets, ::Array(AWS::Route53::ResourceRecordSet))

    # **Required.**
    # A flag that indicates whether more resource record sets remain to be
    # listed. If your 			results were truncated, you can make a follow-up
    # pagination request by using the 				`NextRecordName` element.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The maximum number of records you requested.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If the results were truncated, the name of the next record in the
    # list.
    #
    # This element is present only if `IsTruncated` is true.
    @next_record_name : ::String? = nil
    define_field_accessors(next_record_name, ::String)

    # If the results were truncated, the type of the next record in the
    # list.
    #
    # This element is present only if `IsTruncated` is true.
    @next_record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(next_record_type, (AWS::Route53::RRType | ::String))

    # *Resource record sets that have a routing policy other than
    # 				simple:* If results were truncated for a given DNS name and type,
    # the 			value of `SetIdentifier` for the next resource record set that
    # has the 			current DNS name and type.
    #
    # For information about routing policies, see [Choosing a Routing
    # 				Policy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html)
    # in the *Amazon Route 53 Developer Guide*.
    @next_record_identifier : ::String? = nil
    define_field_accessors(next_record_identifier, ::String)

    def initialize(
      @resource_record_sets : ::Array(AWS::Route53::ResourceRecordSet)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @next_record_name : ::String? = nil,
      @next_record_type : (AWS::Route53::RRType | ::String)? = nil,
      @next_record_identifier : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @resource_record_sets = ::Array(AWS::Route53::ResourceRecordSet).new if @resource_record_sets.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_resource_record_sets : ::Array(AWS::Route53::ResourceRecordSet)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_next_record_name : ::String? = nil
      __var_next_record_type : (AWS::Route53::RRType | ::String)? = nil
      __var_next_record_identifier : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ResourceRecordSets"   then __var_resource_record_sets = (([] of ResourceRecordSet).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ResourceRecordSet.from_xml(reader) } })
        when "IsTruncated"          then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"             then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "NextRecordName"       then __var_next_record_name = AWS::Core::XML.read_text(reader)
        when "NextRecordType"       then __var_next_record_type = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "NextRecordIdentifier" then __var_next_record_identifier = AWS::Core::XML.read_text(reader)
        else                             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_resource_record_sets,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_next_record_name,
        __var_next_record_type,
        __var_next_record_identifier,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_record_sets.try do |__list|
          builder.element("ResourceRecordSets") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceRecordSet")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @next_record_name.try do |__value|
          builder.element("NextRecordName") { builder.text(__value.to_s) }
        end
        @next_record_type.try do |__value|
          builder.element("NextRecordType") { builder.text(__value.to_s) }
        end
        @next_record_identifier.try do |__value|
          builder.element("NextRecordIdentifier") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get a list of the reusable delegation sets that are
  # associated with the 			current Amazon Web Services account.
  class ListReusableDelegationSetsRequest
    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more reusable delegation sets. To get another group,
    # 			submit another `ListReusableDelegationSets` request.
    #
    # For the value of `marker`, specify the value of `NextMarker` 			from
    # the previous response, which is the ID of the first reusable
    # delegation set that 			Amazon Route 53 will return if you submit
    # another request.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more reusable delegation sets to get.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # The number of reusable delegation sets that you want Amazon Route 53
    # to return in the 			response to this request. If you specify a value
    # greater than 100, Route 53 returns only 			the first 100 reusable
    # delegation sets.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __marker = @marker
      params.add("marker", AWS::Core::HttpField.to_query(__marker)) unless __marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListReusableDelegationSetsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains information about the reusable delegation
  # sets that are 			associated with the current Amazon Web Services
  # account.
  class ListReusableDelegationSetsResponse
    # **Required.**
    # A complex type that contains one `DelegationSet` element for each
    # reusable 			delegation set that was created by the current Amazon Web
    # Services account.
    @delegation_sets : ::Array(AWS::Route53::DelegationSet)? = nil
    define_field_accessors(delegation_sets, ::Array(AWS::Route53::DelegationSet))

    # **Required.**
    # For the second and subsequent calls to `ListReusableDelegationSets`,
    # 				`Marker` is the value that you specified for the `marker`
    # 			parameter in the request that produced the current response.
    @marker : ::String? = nil
    define_field_accessors(marker, ::String)

    # **Required.**
    # A flag that indicates whether there are more reusable delegation sets
    # to be 			listed.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `maxitems` parameter in the call
    # to 				`ListReusableDelegationSets` that produced the current
    # response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, the value of `NextMarker` 			identifies
    # the next reusable delegation set that Amazon Route 53 will return if
    # you 			submit another `ListReusableDelegationSets` request and specify
    # the value of 				`NextMarker` in the `marker` parameter.
    @next_marker : ::String? = nil
    define_field_accessors(next_marker, ::String)

    def initialize(
      @delegation_sets : ::Array(AWS::Route53::DelegationSet)? = nil,
      @marker : ::String? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @next_marker : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @delegation_sets = ::Array(AWS::Route53::DelegationSet).new if @delegation_sets.nil?
      @marker = "" if @marker.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_delegation_sets : ::Array(AWS::Route53::DelegationSet)? = nil
      __var_marker : ::String? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_next_marker : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "DelegationSets" then __var_delegation_sets = (([] of DelegationSet).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << DelegationSet.from_xml(reader) } })
        when "Marker"         then __var_marker = AWS::Core::XML.read_text(reader)
        when "IsTruncated"    then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"       then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "NextMarker"     then __var_next_marker = AWS::Core::XML.read_text(reader)
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_delegation_sets,
        __var_marker,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_next_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @delegation_sets.try do |__list|
          builder.element("DelegationSets") do
            __list.each do |__item|
              __item.to_xml(builder, "DelegationSet")
            end
          end
        end
        @marker.try do |__value|
          builder.element("Marker") { builder.text(__value.to_s) }
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @next_marker.try do |__value|
          builder.element("NextMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type containing information about a request for a list of the
  # tags that are 			associated with an individual resource.
  class ListTagsForResourceRequest
    # **Required.**
    # The type of the resource.
    #
    # - The resource type for health checks is `healthcheck`.
    # - The resource type for health check sources is `healthchecksource`.
    # - The resource type for hosted zones is `hostedzone`.
    @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil
    define_field_accessors(resource_type, (AWS::Route53::TagResourceType | ::String))

    # **Required.**
    # The ID of the resource for which you want to retrieve tags.
    @resource_id : ::String? = nil
    define_field_accessors(resource_id, ::String)

    def initialize(
      @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil,
      @resource_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListTagsForResourceRequest", "resource_type") if @resource_type.nil?
      raise ::AWS::MissingRequiredFieldError.new("ListTagsForResourceRequest", "resource_id") if @resource_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListTagsForResourceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains information about the health checks or
  # hosted zones for 			which you want to list tags.
  class ListTagsForResourceResponse
    # **Required.**
    # A `ResourceTagSet` containing tags associated with the specified
    # 			resource.
    @resource_tag_set : AWS::Route53::ResourceTagSet? = nil
    define_field_accessors(resource_tag_set, AWS::Route53::ResourceTagSet)

    def initialize(
      @resource_tag_set : AWS::Route53::ResourceTagSet? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_resource_tag_set : AWS::Route53::ResourceTagSet? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ResourceTagSet" then __var_resource_tag_set = ResourceTagSet.from_xml(reader)
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_resource_tag_set,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_tag_set.try(&.to_xml(builder, "ResourceTagSet"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the health checks or
  # hosted zones for 			which you want to list tags.
  class ListTagsForResourcesRequest
    # **Required.**
    # The type of the resources.
    #
    # - The resource type for health checks is `healthcheck`.
    # - The resource type for health check sources is `healthchecksource`.
    # - The resource type for hosted zones is `hostedzone`.
    @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil
    define_field_accessors(resource_type, (AWS::Route53::TagResourceType | ::String))

    # **Required.**
    # A complex type that contains the ResourceId element for each resource
    # for which you 			want to get a list of tags.
    @resource_ids : ::Array(::String)? = nil
    define_field_accessors(resource_ids, ::Array(::String))

    def initialize(
      @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil,
      @resource_ids : ::Array(::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListTagsForResourcesRequest", "resource_type") if @resource_type.nil?
      raise ::AWS::MissingRequiredFieldError.new("ListTagsForResourcesRequest", "resource_ids") if @resource_ids.nil?
    end

    def make_xml_body(root_name : ::String = "ListTagsForResourcesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_ids.try do |__list|
          builder.element("ResourceIds") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("ResourceId") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # A complex type containing tags for the specified resources.
  class ListTagsForResourcesResponse
    # **Required.**
    # A list of `ResourceTagSet`s containing tags associated with the
    # specified 			resources.
    @resource_tag_sets : ::Array(AWS::Route53::ResourceTagSet)? = nil
    define_field_accessors(resource_tag_sets, ::Array(AWS::Route53::ResourceTagSet))

    def initialize(
      @resource_tag_sets : ::Array(AWS::Route53::ResourceTagSet)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @resource_tag_sets = ::Array(AWS::Route53::ResourceTagSet).new if @resource_tag_sets.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_resource_tag_sets : ::Array(AWS::Route53::ResourceTagSet)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ResourceTagSets" then __var_resource_tag_sets = (([] of ResourceTagSet).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ResourceTagSet.from_xml(reader) } })
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_resource_tag_sets,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_tag_sets.try do |__list|
          builder.element("ResourceTagSets") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceTagSet")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains the information about the request to list
  # the traffic 			policies that are associated with the current Amazon Web
  # Services account.
  class ListTrafficPoliciesRequest
    # (Conditional) For your first request to `ListTrafficPolicies`, don't
    # 			include the `TrafficPolicyIdMarker` parameter.
    #
    # If you have more traffic policies than the value of `MaxItems`,
    # 				`ListTrafficPolicies` returns only the first `MaxItems` 			traffic
    # policies. To get the next group of policies, submit another request to
    # 				`ListTrafficPolicies`. For the value of
    # 				`TrafficPolicyIdMarker`, specify the value of
    # 				`TrafficPolicyIdMarker` that was returned in the previous
    # 			response.
    @traffic_policy_id_marker : ::String? = nil
    define_field_accessors(traffic_policy_id_marker, ::String)

    # (Optional) The maximum number of traffic policies that you want Amazon
    # Route 53 to 			return in response to this request. If you have more
    # than `MaxItems` traffic 			policies, the value of `IsTruncated` in the
    # response is `true`, 			and the value of `TrafficPolicyIdMarker` is the
    # ID of the first traffic 			policy that Route 53 will return if you
    # submit another request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @traffic_policy_id_marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __traffic_policy_id_marker = @traffic_policy_id_marker
      params.add("trafficpolicyid", AWS::Core::HttpField.to_query(__traffic_policy_id_marker)) unless __traffic_policy_id_marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListTrafficPoliciesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListTrafficPoliciesResponse
    # **Required.**
    # A list that contains one `TrafficPolicySummary` element for each
    # traffic 			policy that was created by the current Amazon Web Services
    # account.
    @traffic_policy_summaries : ::Array(AWS::Route53::TrafficPolicySummary)? = nil
    define_field_accessors(traffic_policy_summaries, ::Array(AWS::Route53::TrafficPolicySummary))

    # **Required.**
    # A flag that indicates whether there are more traffic policies to be
    # listed. If the 			response was truncated, you can get the next group
    # of traffic policies by submitting 			another `ListTrafficPolicies`
    # request and specifying the value of 				`TrafficPolicyIdMarker` in the
    # `TrafficPolicyIdMarker` request 			parameter.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # If the value of `IsTruncated` is `true`, 				`TrafficPolicyIdMarker`
    # is the ID of the first traffic policy in the next 			group of
    # `MaxItems` traffic policies.
    @traffic_policy_id_marker : ::String? = nil
    define_field_accessors(traffic_policy_id_marker, ::String)

    # **Required.**
    # The value that you specified for the `MaxItems` parameter in the
    # 				`ListTrafficPolicies` request that produced the current response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @traffic_policy_summaries : ::Array(AWS::Route53::TrafficPolicySummary)? = nil,
      @is_truncated : ::Bool? = false,
      @traffic_policy_id_marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @traffic_policy_summaries = ::Array(AWS::Route53::TrafficPolicySummary).new if @traffic_policy_summaries.nil?
      @is_truncated = false if @is_truncated.nil?
      @traffic_policy_id_marker = "" if @traffic_policy_id_marker.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_summaries : ::Array(AWS::Route53::TrafficPolicySummary)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_traffic_policy_id_marker : ::String? = nil
      __var_max_items : ::Int32? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicySummaries" then __var_traffic_policy_summaries = (([] of TrafficPolicySummary).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << TrafficPolicySummary.from_xml(reader) } })
        when "IsTruncated"            then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "TrafficPolicyIdMarker"  then __var_traffic_policy_id_marker = AWS::Core::XML.read_text(reader)
        when "MaxItems"               then __var_max_items = AWS::Core::XML.read_i32(reader)
        else                               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_summaries,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_traffic_policy_id_marker,
        __var_max_items,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_summaries.try do |__list|
          builder.element("TrafficPolicySummaries") do
            __list.each do |__item|
              __item.to_xml(builder, "TrafficPolicySummary")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @traffic_policy_id_marker.try do |__value|
          builder.element("TrafficPolicyIdMarker") { builder.text(__value.to_s) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request for the traffic policy instances that you created in a
  # specified hosted 			zone.
  class ListTrafficPolicyInstancesByHostedZoneRequest
    # **Required.**
    # The ID of the hosted zone that you want to list traffic policy
    # instances for.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # If the value of `IsTruncated` in the previous response is true, you
    # have 			more traffic policy instances. To get more traffic policy
    # instances, submit another 				`ListTrafficPolicyInstances` request.
    # For the value of 				`trafficpolicyinstancename`, specify the value of
    # 				`TrafficPolicyInstanceNameMarker` from the previous response,
    # which is 			the name of the first traffic policy instance in the next
    # group of traffic policy 			instances.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @traffic_policy_instance_name_marker : ::String? = nil
    define_field_accessors(traffic_policy_instance_name_marker, ::String)

    # If the value of `IsTruncated` in the previous response is true, you
    # have 			more traffic policy instances. To get more traffic policy
    # instances, submit another 				`ListTrafficPolicyInstances` request.
    # For the value of 				`trafficpolicyinstancetype`, specify the value of
    # 				`TrafficPolicyInstanceTypeMarker` from the previous response,
    # which is 			the type of the first traffic policy instance in the next
    # group of traffic policy 			instances.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_instance_type_marker, (AWS::Route53::RRType | ::String))

    # The maximum number of traffic policy instances to be included in the
    # response body for 			this request. If you have more than `MaxItems`
    # traffic policy instances, the 			value of the `IsTruncated` element in
    # the response is `true`, and 			the values of `HostedZoneIdMarker`,
    # 				`TrafficPolicyInstanceNameMarker`, and
    # 				`TrafficPolicyInstanceTypeMarker` represent the first traffic
    # policy 			instance that Amazon Route 53 will return if you submit
    # another request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @traffic_policy_instance_name_marker : ::String? = nil,
      @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __hosted_zone_id = @hosted_zone_id
      params.add("id", AWS::Core::HttpField.to_query(__hosted_zone_id)) unless __hosted_zone_id.nil?
      __traffic_policy_instance_name_marker = @traffic_policy_instance_name_marker
      params.add("trafficpolicyinstancename", AWS::Core::HttpField.to_query(__traffic_policy_instance_name_marker)) unless __traffic_policy_instance_name_marker.nil?
      __traffic_policy_instance_type_marker = @traffic_policy_instance_type_marker
      params.add("trafficpolicyinstancetype", AWS::Core::HttpField.to_query(__traffic_policy_instance_type_marker)) unless __traffic_policy_instance_type_marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListTrafficPolicyInstancesByHostedZoneRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListTrafficPolicyInstancesByHostedZoneRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListTrafficPolicyInstancesByHostedZoneResponse
    # **Required.**
    # A list that contains one `TrafficPolicyInstance` element for each
    # traffic 			policy instance that matches the elements in the request.
    @traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil
    define_field_accessors(traffic_policy_instances, ::Array(AWS::Route53::TrafficPolicyInstance))

    # **Required.**
    # A flag that indicates whether there are more traffic policy instances
    # to be listed. If 			the response was truncated, you can get the next
    # group of traffic policy instances by 			submitting another
    # `ListTrafficPolicyInstancesByHostedZone` request and 			specifying the
    # values of `HostedZoneIdMarker`, 				`TrafficPolicyInstanceNameMarker`,
    # and 				`TrafficPolicyInstanceTypeMarker` in the corresponding request
    # 			parameters.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `MaxItems` parameter in the
    # 				`ListTrafficPolicyInstancesByHostedZone` request that produced the
    # 			current response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, 				`TrafficPolicyInstanceNameMarker` is
    # the name of the first traffic policy 			instance in the next group of
    # traffic policy instances.
    @traffic_policy_instance_name_marker : ::String? = nil
    define_field_accessors(traffic_policy_instance_name_marker, ::String)

    # If `IsTruncated` is true, `TrafficPolicyInstanceTypeMarker` is 			the
    # DNS type of the resource record sets that are associated with the
    # first traffic 			policy instance in the next group of traffic policy
    # instances.
    @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_instance_type_marker, (AWS::Route53::RRType | ::String))

    def initialize(
      @traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @traffic_policy_instance_name_marker : ::String? = nil,
      @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @traffic_policy_instances = ::Array(AWS::Route53::TrafficPolicyInstance).new if @traffic_policy_instances.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_traffic_policy_instance_name_marker : ::String? = nil
      __var_traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstances"          then __var_traffic_policy_instances = (([] of TrafficPolicyInstance).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << TrafficPolicyInstance.from_xml(reader) } })
        when "IsTruncated"                     then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"                        then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "TrafficPolicyInstanceNameMarker" then __var_traffic_policy_instance_name_marker = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyInstanceTypeMarker" then __var_traffic_policy_instance_type_marker = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        else                                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instances,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_traffic_policy_instance_name_marker,
        __var_traffic_policy_instance_type_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instances.try do |__list|
          builder.element("TrafficPolicyInstances") do
            __list.each do |__item|
              __item.to_xml(builder, "TrafficPolicyInstance")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_name_marker.try do |__value|
          builder.element("TrafficPolicyInstanceNameMarker") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_type_marker.try do |__value|
          builder.element("TrafficPolicyInstanceTypeMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains the information about the request to list
  # your traffic 			policy instances.
  class ListTrafficPolicyInstancesByPolicyRequest
    # **Required.**
    # The ID of the traffic policy for which you want to list traffic policy
    # 			instances.
    @traffic_policy_id : ::String? = nil
    define_field_accessors(traffic_policy_id, ::String)

    # **Required.**
    # The version of the traffic policy for which you want to list traffic
    # policy instances. 			The version must be associated with the traffic
    # policy that is specified by 				`TrafficPolicyId`.
    @traffic_policy_version : ::Int32? = nil
    define_field_accessors(traffic_policy_version, ::Int32)

    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more traffic policy instances. To get more traffic 			policy
    # instances, submit another `ListTrafficPolicyInstancesByPolicy`
    # 			request.
    #
    # For the value of `hostedzoneid`, specify the value of
    # 				`HostedZoneIdMarker` from the previous response, which is the
    # hosted zone 			ID of the first traffic policy instance that Amazon
    # Route 53 will return if you submit 			another request.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @hosted_zone_id_marker : ::String? = nil
    define_field_accessors(hosted_zone_id_marker, ::String)

    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more traffic policy instances. To get more traffic 			policy
    # instances, submit another `ListTrafficPolicyInstancesByPolicy`
    # 			request.
    #
    # For the value of `trafficpolicyinstancename`, specify the value of
    # 				`TrafficPolicyInstanceNameMarker` from the previous response,
    # which is 			the name of the first traffic policy instance that Amazon
    # Route 53 will return if you 			submit another request.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @traffic_policy_instance_name_marker : ::String? = nil
    define_field_accessors(traffic_policy_instance_name_marker, ::String)

    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more traffic policy instances. To get more traffic 			policy
    # instances, submit another `ListTrafficPolicyInstancesByPolicy`
    # 			request.
    #
    # For the value of `trafficpolicyinstancetype`, specify the value of
    # 				`TrafficPolicyInstanceTypeMarker` from the previous response,
    # which is 			the name of the first traffic policy instance that Amazon
    # Route 53 will return if you 			submit another request.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_instance_type_marker, (AWS::Route53::RRType | ::String))

    # The maximum number of traffic policy instances to be included in the
    # response body for 			this request. If you have more than `MaxItems`
    # traffic policy instances, the 			value of the `IsTruncated` element in
    # the response is `true`, and 			the values of `HostedZoneIdMarker`,
    # 				`TrafficPolicyInstanceNameMarker`, and
    # 				`TrafficPolicyInstanceTypeMarker` represent the first traffic
    # policy 			instance that Amazon Route 53 will return if you submit
    # another request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @traffic_policy_id : ::String? = nil,
      @traffic_policy_version : ::Int32? = nil,
      @hosted_zone_id_marker : ::String? = nil,
      @traffic_policy_instance_name_marker : ::String? = nil,
      @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __traffic_policy_id = @traffic_policy_id
      params.add("id", AWS::Core::HttpField.to_query(__traffic_policy_id)) unless __traffic_policy_id.nil?
      __traffic_policy_version = @traffic_policy_version
      params.add("version", AWS::Core::HttpField.to_query(__traffic_policy_version)) unless __traffic_policy_version.nil?
      __hosted_zone_id_marker = @hosted_zone_id_marker
      params.add("hostedzoneid", AWS::Core::HttpField.to_query(__hosted_zone_id_marker)) unless __hosted_zone_id_marker.nil?
      __traffic_policy_instance_name_marker = @traffic_policy_instance_name_marker
      params.add("trafficpolicyinstancename", AWS::Core::HttpField.to_query(__traffic_policy_instance_name_marker)) unless __traffic_policy_instance_name_marker.nil?
      __traffic_policy_instance_type_marker = @traffic_policy_instance_type_marker
      params.add("trafficpolicyinstancetype", AWS::Core::HttpField.to_query(__traffic_policy_instance_type_marker)) unless __traffic_policy_instance_type_marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListTrafficPolicyInstancesByPolicyRequest", "traffic_policy_id") if @traffic_policy_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("ListTrafficPolicyInstancesByPolicyRequest", "traffic_policy_version") if @traffic_policy_version.nil?
    end

    def make_xml_body(root_name : ::String = "ListTrafficPolicyInstancesByPolicyRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListTrafficPolicyInstancesByPolicyResponse
    # **Required.**
    # A list that contains one `TrafficPolicyInstance` element for each
    # traffic 			policy instance that matches the elements in the request.
    @traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil
    define_field_accessors(traffic_policy_instances, ::Array(AWS::Route53::TrafficPolicyInstance))

    # **Required.**
    # A flag that indicates whether there are more traffic policy instances
    # to be listed. If 			the response was truncated, you can get the next
    # group of traffic policy instances by 			calling
    # `ListTrafficPolicyInstancesByPolicy` again and specifying the values
    # 			of the `HostedZoneIdMarker`, `TrafficPolicyInstanceNameMarker`,
    # 			and `TrafficPolicyInstanceTypeMarker` elements in the corresponding
    # request 			parameters.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `MaxItems` parameter in the call
    # to 				`ListTrafficPolicyInstancesByPolicy` that produced the current
    # 			response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, `HostedZoneIdMarker` is 			the ID of the
    # hosted zone of the first traffic policy instance in the next group of
    # 			traffic policy instances.
    @hosted_zone_id_marker : ::String? = nil
    define_field_accessors(hosted_zone_id_marker, ::String)

    # If `IsTruncated` is `true`, 				`TrafficPolicyInstanceNameMarker` is
    # the name of the first traffic policy 			instance in the next group of
    # `MaxItems` traffic policy instances.
    @traffic_policy_instance_name_marker : ::String? = nil
    define_field_accessors(traffic_policy_instance_name_marker, ::String)

    # If `IsTruncated` is `true`, 				`TrafficPolicyInstanceTypeMarker` is
    # the DNS type of the resource record 			sets that are associated with
    # the first traffic policy instance in the next group of 				`MaxItems`
    # traffic policy instances.
    @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_instance_type_marker, (AWS::Route53::RRType | ::String))

    def initialize(
      @traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @hosted_zone_id_marker : ::String? = nil,
      @traffic_policy_instance_name_marker : ::String? = nil,
      @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @traffic_policy_instances = ::Array(AWS::Route53::TrafficPolicyInstance).new if @traffic_policy_instances.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_hosted_zone_id_marker : ::String? = nil
      __var_traffic_policy_instance_name_marker : ::String? = nil
      __var_traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstances"          then __var_traffic_policy_instances = (([] of TrafficPolicyInstance).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << TrafficPolicyInstance.from_xml(reader) } })
        when "IsTruncated"                     then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"                        then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "HostedZoneIdMarker"              then __var_hosted_zone_id_marker = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyInstanceNameMarker" then __var_traffic_policy_instance_name_marker = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyInstanceTypeMarker" then __var_traffic_policy_instance_type_marker = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        else                                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instances,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_hosted_zone_id_marker,
        __var_traffic_policy_instance_name_marker,
        __var_traffic_policy_instance_type_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instances.try do |__list|
          builder.element("TrafficPolicyInstances") do
            __list.each do |__item|
              __item.to_xml(builder, "TrafficPolicyInstance")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @hosted_zone_id_marker.try do |__value|
          builder.element("HostedZoneIdMarker") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_name_marker.try do |__value|
          builder.element("TrafficPolicyInstanceNameMarker") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_type_marker.try do |__value|
          builder.element("TrafficPolicyInstanceTypeMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to get information about the traffic policy instances that you
  # created by 			using the current Amazon Web Services account.
  class ListTrafficPolicyInstancesRequest
    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more traffic policy instances. To get more traffic 			policy
    # instances, submit another `ListTrafficPolicyInstances` request. For
    # 			the value of `HostedZoneId`, specify the value of
    # 				`HostedZoneIdMarker` from the previous response, which is the
    # hosted zone 			ID of the first traffic policy instance in the next
    # group of traffic policy 			instances.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @hosted_zone_id_marker : ::String? = nil
    define_field_accessors(hosted_zone_id_marker, ::String)

    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more traffic policy instances. To get more traffic 			policy
    # instances, submit another `ListTrafficPolicyInstances` request. For
    # 			the value of `trafficpolicyinstancename`, specify the value of
    # 				`TrafficPolicyInstanceNameMarker` from the previous response,
    # which is 			the name of the first traffic policy instance in the next
    # group of traffic policy 			instances.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @traffic_policy_instance_name_marker : ::String? = nil
    define_field_accessors(traffic_policy_instance_name_marker, ::String)

    # If the value of `IsTruncated` in the previous response was 				`true`,
    # you have more traffic policy instances. To get more traffic 			policy
    # instances, submit another `ListTrafficPolicyInstances` request. For
    # 			the value of `trafficpolicyinstancetype`, specify the value of
    # 				`TrafficPolicyInstanceTypeMarker` from the previous response,
    # which is 			the type of the first traffic policy instance in the next
    # group of traffic policy 			instances.
    #
    # If the value of `IsTruncated` in the previous response was
    # 				`false`, there are no more traffic policy instances to get.
    @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_instance_type_marker, (AWS::Route53::RRType | ::String))

    # The maximum number of traffic policy instances that you want Amazon
    # Route 53 to return 			in response to a `ListTrafficPolicyInstances`
    # request. If you have more than 				`MaxItems` traffic policy
    # instances, the value of the 				`IsTruncated` element in the response
    # is `true`, and the 			values of `HostedZoneIdMarker`,
    # `TrafficPolicyInstanceNameMarker`, 			and
    # `TrafficPolicyInstanceTypeMarker` represent the first traffic policy
    # 			instance in the next group of `MaxItems` traffic policy instances.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @hosted_zone_id_marker : ::String? = nil,
      @traffic_policy_instance_name_marker : ::String? = nil,
      @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __hosted_zone_id_marker = @hosted_zone_id_marker
      params.add("hostedzoneid", AWS::Core::HttpField.to_query(__hosted_zone_id_marker)) unless __hosted_zone_id_marker.nil?
      __traffic_policy_instance_name_marker = @traffic_policy_instance_name_marker
      params.add("trafficpolicyinstancename", AWS::Core::HttpField.to_query(__traffic_policy_instance_name_marker)) unless __traffic_policy_instance_name_marker.nil?
      __traffic_policy_instance_type_marker = @traffic_policy_instance_type_marker
      params.add("trafficpolicyinstancetype", AWS::Core::HttpField.to_query(__traffic_policy_instance_type_marker)) unless __traffic_policy_instance_type_marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ListTrafficPolicyInstancesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListTrafficPolicyInstancesResponse
    # **Required.**
    # A list that contains one `TrafficPolicyInstance` element for each
    # traffic 			policy instance that matches the elements in the request.
    @traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil
    define_field_accessors(traffic_policy_instances, ::Array(AWS::Route53::TrafficPolicyInstance))

    # **Required.**
    # A flag that indicates whether there are more traffic policy instances
    # to be listed. If 			the response was truncated, you can get more
    # traffic policy instances by calling 				`ListTrafficPolicyInstances`
    # again and specifying the values of the 				`HostedZoneIdMarker`,
    # `TrafficPolicyInstanceNameMarker`, and
    # 				`TrafficPolicyInstanceTypeMarker` in the corresponding request
    # 			parameters.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # The value that you specified for the `MaxItems` parameter in the call
    # to 				`ListTrafficPolicyInstances` that produced the current
    # response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    # If `IsTruncated` is `true`, `HostedZoneIdMarker` is 			the ID of the
    # hosted zone of the first traffic policy instance that Route 53 will
    # return 			if you submit another `ListTrafficPolicyInstances` request.
    @hosted_zone_id_marker : ::String? = nil
    define_field_accessors(hosted_zone_id_marker, ::String)

    # If `IsTruncated` is `true`, 				`TrafficPolicyInstanceNameMarker` is
    # the name of the first traffic policy 			instance that Route 53 will
    # return if you submit another 				`ListTrafficPolicyInstances` request.
    @traffic_policy_instance_name_marker : ::String? = nil
    define_field_accessors(traffic_policy_instance_name_marker, ::String)

    # If `IsTruncated` is `true`, 				`TrafficPolicyInstanceTypeMarker` is
    # the DNS type of the resource record 			sets that are associated with
    # the first traffic policy instance that Amazon Route 53 			will return
    # if you submit another `ListTrafficPolicyInstances` request.
    @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_instance_type_marker, (AWS::Route53::RRType | ::String))

    def initialize(
      @traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil,
      @is_truncated : ::Bool? = false,
      @max_items : ::Int32? = nil,
      @hosted_zone_id_marker : ::String? = nil,
      @traffic_policy_instance_name_marker : ::String? = nil,
      @traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @traffic_policy_instances = ::Array(AWS::Route53::TrafficPolicyInstance).new if @traffic_policy_instances.nil?
      @is_truncated = false if @is_truncated.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instances : ::Array(AWS::Route53::TrafficPolicyInstance)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_max_items : ::Int32? = nil
      __var_hosted_zone_id_marker : ::String? = nil
      __var_traffic_policy_instance_name_marker : ::String? = nil
      __var_traffic_policy_instance_type_marker : (AWS::Route53::RRType | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstances"          then __var_traffic_policy_instances = (([] of TrafficPolicyInstance).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << TrafficPolicyInstance.from_xml(reader) } })
        when "IsTruncated"                     then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "MaxItems"                        then __var_max_items = AWS::Core::XML.read_i32(reader)
        when "HostedZoneIdMarker"              then __var_hosted_zone_id_marker = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyInstanceNameMarker" then __var_traffic_policy_instance_name_marker = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyInstanceTypeMarker" then __var_traffic_policy_instance_type_marker = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        else                                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instances,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_max_items,
        __var_hosted_zone_id_marker,
        __var_traffic_policy_instance_name_marker,
        __var_traffic_policy_instance_type_marker,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instances.try do |__list|
          builder.element("TrafficPolicyInstances") do
            __list.each do |__item|
              __item.to_xml(builder, "TrafficPolicyInstance")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
        @hosted_zone_id_marker.try do |__value|
          builder.element("HostedZoneIdMarker") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_name_marker.try do |__value|
          builder.element("TrafficPolicyInstanceNameMarker") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_type_marker.try do |__value|
          builder.element("TrafficPolicyInstanceTypeMarker") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains the information about the request to list
  # your traffic 			policies.
  class ListTrafficPolicyVersionsRequest
    # **Required.**
    # Specify the value of `Id` of the traffic policy for which you want to
    # list 			all versions.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # For your first request to `ListTrafficPolicyVersions`, don't include
    # the 				`TrafficPolicyVersionMarker` parameter.
    #
    # If you have more traffic policy versions than the value of `MaxItems`,
    # 				`ListTrafficPolicyVersions` returns only the first group of
    # 				`MaxItems` versions. To get more traffic policy versions, submit
    # another 				`ListTrafficPolicyVersions` request. For the value of
    # 				`TrafficPolicyVersionMarker`, specify the value of
    # 				`TrafficPolicyVersionMarker` in the previous response.
    @traffic_policy_version_marker : ::String? = nil
    define_field_accessors(traffic_policy_version_marker, ::String)

    # The maximum number of traffic policy versions that you want Amazon
    # Route 53 to include 			in the response body for this request. If the
    # specified traffic policy has more than 				`MaxItems` versions, the
    # value of `IsTruncated` in the 			response is `true`, and the value of
    # the 				`TrafficPolicyVersionMarker` element is the ID of the first
    # version that 			Route 53 will return if you submit another request.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @id : ::String? = nil,
      @traffic_policy_version_marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __traffic_policy_version_marker = @traffic_policy_version_marker
      params.add("trafficpolicyversion", AWS::Core::HttpField.to_query(__traffic_policy_version_marker)) unless __traffic_policy_version_marker.nil?
      __max_items = @max_items
      params.add("maxitems", AWS::Core::HttpField.to_query(__max_items)) unless __max_items.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListTrafficPolicyVersionsRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "ListTrafficPolicyVersionsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListTrafficPolicyVersionsResponse
    # **Required.**
    # A list that contains one `TrafficPolicy` element for each traffic
    # policy 			version that is associated with the specified traffic
    # policy.
    @traffic_policies : ::Array(AWS::Route53::TrafficPolicy)? = nil
    define_field_accessors(traffic_policies, ::Array(AWS::Route53::TrafficPolicy))

    # **Required.**
    # A flag that indicates whether there are more traffic policies to be
    # listed. If the 			response was truncated, you can get the next group
    # of traffic policies by submitting 			another
    # `ListTrafficPolicyVersions` request and specifying the value of
    # 				`NextMarker` in the `marker` parameter.
    @is_truncated : ::Bool? = false
    define_field_accessors(is_truncated, ::Bool)

    # **Required.**
    # If `IsTruncated` is `true`, the value of
    # 				`TrafficPolicyVersionMarker` identifies the first traffic policy
    # that 			Amazon Route 53 will return if you submit another request.
    # Call 				`ListTrafficPolicyVersions` again and specify the value of
    # 				`TrafficPolicyVersionMarker` in the
    # 				`TrafficPolicyVersionMarker` request parameter.
    #
    # This element is present only if `IsTruncated` is `true`.
    @traffic_policy_version_marker : ::String? = nil
    define_field_accessors(traffic_policy_version_marker, ::String)

    # **Required.**
    # The value that you specified for the `maxitems` parameter in the
    # 				`ListTrafficPolicyVersions` request that produced the current
    # 			response.
    @max_items : ::Int32? = nil
    define_field_accessors(max_items, ::Int32)

    def initialize(
      @traffic_policies : ::Array(AWS::Route53::TrafficPolicy)? = nil,
      @is_truncated : ::Bool? = false,
      @traffic_policy_version_marker : ::String? = nil,
      @max_items : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @traffic_policies = ::Array(AWS::Route53::TrafficPolicy).new if @traffic_policies.nil?
      @is_truncated = false if @is_truncated.nil?
      @traffic_policy_version_marker = "" if @traffic_policy_version_marker.nil?
      @max_items = 0 if @max_items.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policies : ::Array(AWS::Route53::TrafficPolicy)? = nil
      __var_is_truncated : ::Bool? = nil
      __var_traffic_policy_version_marker : ::String? = nil
      __var_max_items : ::Int32? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicies"            then __var_traffic_policies = (([] of TrafficPolicy).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << TrafficPolicy.from_xml(reader) } })
        when "IsTruncated"                then __var_is_truncated = AWS::Core::XML.read_bool(reader)
        when "TrafficPolicyVersionMarker" then __var_traffic_policy_version_marker = AWS::Core::XML.read_text(reader)
        when "MaxItems"                   then __var_max_items = AWS::Core::XML.read_i32(reader)
        else                                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policies,
        __var_is_truncated.nil? ? (false) : __var_is_truncated,
        __var_traffic_policy_version_marker,
        __var_max_items,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policies.try do |__list|
          builder.element("TrafficPolicies") do
            __list.each do |__item|
              __item.to_xml(builder, "TrafficPolicy")
            end
          end
        end
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @traffic_policy_version_marker.try do |__value|
          builder.element("TrafficPolicyVersionMarker") { builder.text(__value.to_s) }
        end
        @max_items.try do |__value|
          builder.element("MaxItems") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about that can be associated
  # with your hosted 			zone.
  class ListVPCAssociationAuthorizationsRequest
    # **Required.**
    # The ID of the hosted zone for which you want a list of VPCs that can
    # be associated 			with the hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # *Optional*: If a response includes a `NextToken` 			element, there are
    # more VPCs that can be associated with the specified hosted zone. To
    # 			get the next page of results, submit another request, and include
    # the value of 				`NextToken` from the response in the `nexttoken`
    # parameter in 			another `ListVPCAssociationAuthorizations` request.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    # *Optional*: An integer that specifies the maximum number of VPCs
    # 			that you want Amazon Route 53 to return. If you don't specify a
    # value for 				`MaxResults`, Route 53 returns up to 50 VPCs per page.
    @max_results : ::Int32? = nil
    define_field_accessors(max_results, ::Int32)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @next_token : ::String? = nil,
      @max_results : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __next_token = @next_token
      params.add("nexttoken", AWS::Core::HttpField.to_query(__next_token)) unless __next_token.nil?
      __max_results = @max_results
      params.add("maxresults", AWS::Core::HttpField.to_query(__max_results)) unless __max_results.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ListVPCAssociationAuthorizationsRequest", "hosted_zone_id") if @hosted_zone_id.nil?
    end

    def make_xml_body(root_name : ::String = "ListVPCAssociationAuthorizationsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response information for the request.
  class ListVPCAssociationAuthorizationsResponse
    # **Required.**
    # The ID of the hosted zone that you can associate the listed VPCs with.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The list of VPCs that are authorized to be associated with the
    # specified hosted 			zone.
    @vp_cs : ::Array(AWS::Route53::VPC)? = nil
    define_field_accessors(vp_cs, ::Array(AWS::Route53::VPC))

    # When the response includes a `NextToken` element, there are more VPCs
    # that 			can be associated with the specified hosted zone. To get the
    # next page of VPCs, submit 			another
    # `ListVPCAssociationAuthorizations` request, and include the value of
    # 			the `NextToken` element from the response in the `nexttoken`
    # 			request parameter.
    @next_token : ::String? = nil
    define_field_accessors(next_token, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @vp_cs : ::Array(AWS::Route53::VPC)? = nil,
      @next_token : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @hosted_zone_id = "" if @hosted_zone_id.nil?
      @vp_cs = ::Array(AWS::Route53::VPC).new if @vp_cs.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone_id : ::String? = nil
      __var_vp_cs : ::Array(AWS::Route53::VPC)? = nil
      __var_next_token : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZoneId" then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "VPCs"         then __var_vp_cs = (([] of VPC).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << VPC.from_xml(reader) } })
        when "NextToken"    then __var_next_token = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone_id,
        __var_vp_cs,
        __var_next_token,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @vp_cs.try do |__list|
          builder.element("VPCs") do
            __list.each do |__item|
              __item.to_xml(builder, "VPC")
            end
          end
        end
        @next_token.try do |__value|
          builder.element("NextToken") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the CIDR location.
  class LocationSummary
    # A string that specifies a location name.
    @location_name : ::String? = nil
    define_field_accessors(location_name, ::String)

    def initialize(
      @location_name : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_location_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "LocationName" then __var_location_name = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_location_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @location_name.try do |__value|
          builder.element("LocationName") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class NoSuchChangePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A change with the specified change ID does not exist.
  class NoSuchChange < ServiceError
    getter payload : NoSuchChangePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchChangePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchChangePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchChangePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchChange",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchChangePayload = NoSuchChangePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchCidrCollectionExceptionPayload
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The CIDR collection you specified, doesn't exist.
  class NoSuchCidrCollectionException < ServiceError
    getter payload : NoSuchCidrCollectionExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchCidrCollectionExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchCidrCollectionExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchCidrCollectionExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchCidrCollectionException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchCidrCollectionExceptionPayload = NoSuchCidrCollectionExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchCidrLocationExceptionPayload
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The CIDR collection location doesn't match any locations in your
  # account.
  class NoSuchCidrLocationException < ServiceError
    getter payload : NoSuchCidrLocationExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchCidrLocationExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchCidrLocationExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchCidrLocationExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchCidrLocationException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchCidrLocationExceptionPayload = NoSuchCidrLocationExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchCloudWatchLogsLogGroupPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # There is no CloudWatch Logs log group with the specified ARN.
  class NoSuchCloudWatchLogsLogGroup < ServiceError
    getter payload : NoSuchCloudWatchLogsLogGroupPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchCloudWatchLogsLogGroupPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchCloudWatchLogsLogGroupPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchCloudWatchLogsLogGroupPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchCloudWatchLogsLogGroup",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchCloudWatchLogsLogGroupPayload = NoSuchCloudWatchLogsLogGroupPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchDelegationSetPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A reusable delegation set with the specified ID does not exist.
  class NoSuchDelegationSet < ServiceError
    getter payload : NoSuchDelegationSetPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchDelegationSetPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchDelegationSetPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchDelegationSetPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchDelegationSet",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchDelegationSetPayload = NoSuchDelegationSetPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchGeoLocationPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # Amazon Route 53 doesn't support the specified geographic location. For a
  # list of 			supported geolocation codes, see the
  # [GeoLocation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GeoLocation.html)
  # data 			type.
  class NoSuchGeoLocation < ServiceError
    getter payload : NoSuchGeoLocationPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchGeoLocationPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchGeoLocationPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchGeoLocationPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchGeoLocation",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchGeoLocationPayload = NoSuchGeoLocationPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchHealthCheckPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # No health check exists with the specified ID.
  class NoSuchHealthCheck < ServiceError
    getter payload : NoSuchHealthCheckPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchHealthCheckPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchHealthCheckPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchHealthCheckPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchHealthCheck",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchHealthCheckPayload = NoSuchHealthCheckPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchHealthCheckSourcePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # No health check source exists with the specified ID. Verify that the ID
  # is correct and that the health check source hasn't been deleted.
  class NoSuchHealthCheckSource < ServiceError
    getter payload : NoSuchHealthCheckSourcePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchHealthCheckSourcePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchHealthCheckSourcePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchHealthCheckSourcePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchHealthCheckSource",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchHealthCheckSourcePayload = NoSuchHealthCheckSourcePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchHostedZonePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # No hosted zone exists with the ID that you specified.
  class NoSuchHostedZone < ServiceError
    getter payload : NoSuchHostedZonePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchHostedZonePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchHostedZonePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchHostedZonePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchHostedZone",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchHostedZonePayload = NoSuchHostedZonePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchKeySigningKeyPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified key-signing key (KSK) doesn't exist.
  class NoSuchKeySigningKey < ServiceError
    getter payload : NoSuchKeySigningKeyPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchKeySigningKeyPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchKeySigningKeyPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchKeySigningKeyPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchKeySigningKey",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchKeySigningKeyPayload = NoSuchKeySigningKeyPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchQueryLoggingConfigPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # There is no DNS query logging configuration with the specified ID.
  class NoSuchQueryLoggingConfig < ServiceError
    getter payload : NoSuchQueryLoggingConfigPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchQueryLoggingConfigPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchQueryLoggingConfigPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchQueryLoggingConfigPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchQueryLoggingConfig",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchQueryLoggingConfigPayload = NoSuchQueryLoggingConfigPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchTrafficPolicyPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # No traffic policy exists with the specified ID.
  class NoSuchTrafficPolicy < ServiceError
    getter payload : NoSuchTrafficPolicyPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchTrafficPolicyPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchTrafficPolicyPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchTrafficPolicyPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchTrafficPolicy",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchTrafficPolicyPayload = NoSuchTrafficPolicyPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NoSuchTrafficPolicyInstancePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # No traffic policy instance exists with the specified ID.
  class NoSuchTrafficPolicyInstance < ServiceError
    getter payload : NoSuchTrafficPolicyInstancePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchTrafficPolicyInstancePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchTrafficPolicyInstancePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchTrafficPolicyInstancePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchTrafficPolicyInstance",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchTrafficPolicyInstancePayload = NoSuchTrafficPolicyInstancePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NotAuthorizedExceptionPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # Associating the specified VPC with the specified hosted zone has not
  # been 			authorized.
  class NotAuthorizedException < ServiceError
    getter payload : NotAuthorizedExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NotAuthorizedExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NotAuthorizedExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NotAuthorizedExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NotAuthorizedException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NotAuthorizedExceptionPayload = NotAuthorizedExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class PriorRequestNotCompletePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # If Amazon Route 53 can't process a request before the next request
  # arrives, it will 			reject subsequent requests for the same hosted zone
  # and return an `HTTP 400 				error` (`Bad request`). If Route 53 returns
  # this error repeatedly 			for the same request, we recommend that you
  # wait, in intervals of increasing duration, 			before you try the request
  # again.
  class PriorRequestNotComplete < ServiceError
    getter payload : PriorRequestNotCompletePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = PriorRequestNotCompletePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = PriorRequestNotCompletePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = PriorRequestNotCompletePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "PriorRequestNotComplete",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : PriorRequestNotCompletePayload = PriorRequestNotCompletePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class ProtectionAlreadyExistsPayload
    # **Required.**
    # The entries that already have a protection.
    @[::JSON::Field(key: "Errors")]
    @errors : ::Array(AWS::Route53::ProtectionError)? = nil
    define_field_accessors(errors, ::Array(AWS::Route53::ProtectionError))

    # A message that explains that a protection already exists for every
    # name and type in the `CreateResourceRecordSetProtections` request.
    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @errors : ::Array(AWS::Route53::ProtectionError)? = nil,
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_errors : ::Array(AWS::Route53::ProtectionError)? = nil
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Errors"  then __var_errors = (([] of ProtectionError).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ProtectionError.from_xml(reader) } })
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        errors: __var_errors,
        message: __var_message,
      )
    end
  end

  # A protection already exists for every name and type in the request, so
  # Route 53 didn't create any protections. The `Errors` element lists each
  # entry.
  class ProtectionAlreadyExists < ServiceError
    getter payload : ProtectionAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ProtectionAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ProtectionAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ProtectionAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ProtectionAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ProtectionAlreadyExistsPayload = ProtectionAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # Describes one entry in a `CreateResourceRecordSetProtections` or
  # `DeleteResourceRecordSetProtections` request that Route 53 couldn't
  # process.
  class ProtectionError
    # **Required.**
    # The name in the failing entry.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # **Required.**
    # The record type in the failing entry.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    # **Required.**
    # The reason that the entry failed. Valid values include the following:
    #
    # - `InvalidInput` means that the entry isn't valid. For example, the
    #   name isn't a valid DNS name, the name isn't in the hosted zone, the
    #   record type can't be protected, or the same name and type appear
    #   more than once in the request.
    # - `ProtectionAlreadyExists` means that a protection already exists for
    #   the name and type.
    # - `ProtectionNotFound` means that no protection exists for the name
    #   and type.
    @code : ::String? = nil
    define_field_accessors(code, ::String)

    # **Required.**
    # A message that explains why Route 53 couldn't process the entry.
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
      @code : ::String? = nil,
      @message : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @record_name = "" if @record_name.nil?
      @code = "" if @code.nil?
      @message = "" if @message.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_record_name : ::String? = nil
      __var_record_type : (AWS::Route53::RRType | ::String)? = nil
      __var_code : ::String? = nil
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "RecordName" then __var_record_name = AWS::Core::XML.read_text(reader)
        when "RecordType" then __var_record_type = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "Code"       then __var_code = AWS::Core::XML.read_text(reader)
        when "Message"    then __var_message = AWS::Core::XML.read_text(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_record_name,
        __var_record_type,
        __var_code,
        __var_message,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @record_name.try do |__value|
          builder.element("RecordName") { builder.text(__value.to_s) }
        end
        @record_type.try do |__value|
          builder.element("RecordType") { builder.text(__value.to_s) }
        end
        @code.try do |__value|
          builder.element("Code") { builder.text(__value.to_s) }
        end
        @message.try do |__value|
          builder.element("Message") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class PublicZoneVPCAssociationPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You're trying to associate a VPC with a public hosted zone. Amazon Route
  # 53 doesn't 			support associating a VPC with a public hosted zone.
  class PublicZoneVPCAssociation < ServiceError
    getter payload : PublicZoneVPCAssociationPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = PublicZoneVPCAssociationPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = PublicZoneVPCAssociationPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = PublicZoneVPCAssociationPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "PublicZoneVPCAssociation",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : PublicZoneVPCAssociationPayload = PublicZoneVPCAssociationPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains information about a configuration for DNS
  # query 			logging.
  class QueryLoggingConfig
    # **Required.**
    # The ID for a configuration for DNS query logging.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The ID of the hosted zone that CloudWatch Logs is logging queries for.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch Logs log group that
    # Amazon Route 53 			is publishing logs to.
    @cloud_watch_logs_log_group_arn : ::String? = nil
    define_field_accessors(cloud_watch_logs_log_group_arn, ::String)

    def initialize(
      @id : ::String? = nil,
      @hosted_zone_id : ::String? = nil,
      @cloud_watch_logs_log_group_arn : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @hosted_zone_id = "" if @hosted_zone_id.nil?
      @cloud_watch_logs_log_group_arn = "" if @cloud_watch_logs_log_group_arn.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_hosted_zone_id : ::String? = nil
      __var_cloud_watch_logs_log_group_arn : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"                        then __var_id = AWS::Core::XML.read_text(reader)
        when "HostedZoneId"              then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "CloudWatchLogsLogGroupArn" then __var_cloud_watch_logs_log_group_arn = AWS::Core::XML.read_text(reader)
        else                                  AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_hosted_zone_id,
        __var_cloud_watch_logs_log_group_arn,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @cloud_watch_logs_log_group_arn.try do |__value|
          builder.element("CloudWatchLogsLogGroupArn") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class QueryLoggingConfigAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You can create only one query logging configuration for a hosted zone,
  # and a query 			logging configuration already exists for this hosted
  # zone.
  class QueryLoggingConfigAlreadyExists < ServiceError
    getter payload : QueryLoggingConfigAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = QueryLoggingConfigAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = QueryLoggingConfigAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = QueryLoggingConfigAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "QueryLoggingConfigAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : QueryLoggingConfigAlreadyExistsPayload = QueryLoggingConfigAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::RRType, RRType,
    {Soa, "SOA", ""},
    {A, "A", ""},
    {Txt, "TXT", ""},
    {Ns, "NS", ""},
    {Cname, "CNAME", ""},
    {Mx, "MX", ""},
    {Naptr, "NAPTR", ""},
    {Ptr, "PTR", ""},
    {Srv, "SRV", ""},
    {Spf, "SPF", ""},
    {Aaaa, "AAAA", ""},
    {Caa, "CAA", ""},
    {Ds, "DS", ""},
    {Tlsa, "TLSA", ""},
    {Sshfp, "SSHFP", ""},
    {Svcb, "SVCB", ""},
    {Https, "HTTPS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::ResettableElementName, ResettableElementName,
    {FullyQualifiedDomainName, "FullyQualifiedDomainName", ""},
    {Regions, "Regions", ""},
    {ResourcePath, "ResourcePath", ""},
    {ChildHealthChecks, "ChildHealthChecks", ""},
  )

  # Information specific to the resource record.
  #
  # **Note:**
  #
  # If you're creating an alias resource record set, omit
  # 				`ResourceRecord`.
  class ResourceRecord
    # **Required.**
    # The current or new DNS record value, not to exceed 4,000 characters.
    # In the case of a 				`DELETE` action, if the current value does not
    # match the actual value, an 			error is returned. For descriptions
    # about how to format `Value` for different 			record types, see
    # [Supported DNS Resource 				Record
    # Types](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/ResourceRecordTypes.html)
    # in the *Amazon Route 53 Developer 			Guide*.
    #
    # You can specify more than one value for all record types except
    # `CNAME` and 				`SOA`.
    #
    # **Note:**
    #
    # If you're creating an alias resource record set, omit `Value`.
    @value : ::String? = nil
    define_field_accessors(value, ::String)

    def initialize(
      @value : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecord", "value") if @value.nil?
    end

    def correct_required_defaults! : Nil
      @value = "" if @value.nil?
    end

    def make_xml_body(root_name : ::String = "ResourceRecord") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_value : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Value" then __var_value = AWS::Core::XML.read_text(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @value.try do |__value|
          builder.element("Value") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # Information about the resource record set to create or delete.
  class ResourceRecordSet
    # **Required.**
    # For `ChangeResourceRecordSets` requests, the name of the record that
    # you 			want to create, update, or delete. For `ListResourceRecordSets`
    # responses, 			the name of a record in the specified hosted zone.
    #
    # **ChangeResourceRecordSets Only**
    #
    # Enter a fully qualified domain name, for example, `www.example.com`.
    # You 			can optionally include a trailing dot. If you omit the trailing
    # dot, Amazon Route 53 			assumes that the domain name that you specify
    # is fully qualified. This means that Route 			53 treats
    # `www.example.com` (without a trailing dot) and 				`www.example.com.`
    # (with a trailing dot) as identical.
    #
    # For information about how to specify characters other than `a-z`,
    # 				`0-9`, and `-` (hyphen) and how to specify internationalized
    # 			domain names, see [DNS Domain Name
    # 				Format](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DomainNameFormat.html)
    # in the *Amazon Route 53 Developer Guide*.
    #
    # You can use the asterisk (*) wildcard to replace the leftmost label in
    # a domain name, 			for example, `*.example.com`. Note the following:
    #
    # - The * must replace the entire label. For example, you can't specify
    #   `*prod.example.com` or `prod*.example.com`.
    # - The * can't replace any of the middle labels, for example,
    #   marketing.*.example.com.
    # - If you include * in any position other than the leftmost label in a
    #   domain name, DNS treats it as an * character (ASCII 42), not as a
    #   wildcard. You can't use the * wildcard for resource records sets
    #   that have a type of NS.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The DNS record type. For information about different record types and
    # how data is 			encoded for them, see [Supported DNS Resource
    # 				Record
    # Types](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/ResourceRecordTypes.html)
    # in the *Amazon Route 53 Developer 			Guide*.
    #
    # Valid values for basic resource record sets: `A` | `AAAA` | 				`CAA`
    # | `CNAME` | `DS` |`MX` | 				`NAPTR` | `NS` | `PTR` | `SOA` | 			`SPF`
    # | `SRV` | `TXT`| `TLSA`| `SSHFP`| `SVCB`| `HTTPS`
    #
    # Values for weighted, latency, geolocation, and failover resource
    # record sets: `A` 			| `AAAA` | `CAA` | `CNAME` | `MX` | 				`NAPTR` |
    # `PTR` | `SPF` | `SRV` | 				`TXT`| `TLSA`| `SSHFP`| `SVCB`|
    # 				`HTTPS`. When creating a group of weighted, latency, geolocation,
    # or 			failover resource record sets, specify the same value for all of
    # the resource record 			sets in the group.
    #
    # Valid values for multivalue answer resource record sets: `A` |
    # 				`AAAA` | `MX` | `NAPTR` | `PTR` | 			`SPF` | `SRV` | `TXT`| `CAA`|
    # `TLSA`| `SSHFP`| `SVCB`| `HTTPS`
    #
    # **Note:**
    #
    # SPF records were formerly used to verify the identity of the sender of
    # email 				messages. However, we no longer recommend that you create
    # resource record sets for 				which the value of `Type` is `SPF`. RFC
    # 7208, *Sender 					Policy Framework (SPF) for Authorizing Use of
    # Domains in Email, Version 					1*, has been updated to say, "...[I]ts
    # existence and mechanism defined 				in [RFC4408] have led to some
    # interoperability issues. Accordingly, its use is no 				longer
    # appropriate for SPF version 1; implementations are not to use it." In
    # RFC 				7208, see section 14.1, [The SPF DNS Record
    # Type](http://tools.ietf.org/html/rfc7208#section-14.1).
    #
    # Values for alias resource record sets:
    #
    # - **Amazon API Gateway custom regional APIs and edge-optimized APIs:**
    #   `A`
    # - **CloudFront distributions:** `A` If IPv6 is enabled for the
    #   distribution, create two resource record sets to route traffic to
    #   your distribution, one with a value of `A` and one with a value of
    #   `AAAA`.
    # - **Amazon API Gateway environment that has a regionalized
    #   subdomain**: `A`
    # - **ELB load balancers:** `A` | `AAAA`
    # - **Amazon S3 buckets:** `A`
    # - **Amazon Virtual Private Cloud interface VPC endpoints** `A`
    # - **Another resource record set in this hosted zone:** Specify the
    #   type of the resource record set that you're creating the alias for.
    #   All values are supported except `NS` and `SOA`. If you're creating
    #   an alias record that has the same name as the hosted zone (known as
    #   the zone apex), you can't route traffic to a record for which the
    #   value of `Type` is `CNAME`. This is because the alias record must
    #   have the same type as the record you're routing traffic to, and
    #   creating a CNAME record for the zone apex isn't supported even for
    #   an alias record.
    @type_ : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::RRType | ::String))

    # *Resource record sets that have a routing policy other than
    # 				simple:* An identifier that differentiates among multiple resource
    # record 			sets that have the same combination of name and type, such
    # as multiple weighted resource 			record sets named acme.example.com
    # that have a type of A. In a group of resource record 			sets that have
    # the same name and type, the value of `SetIdentifier` must be 			unique
    # for each resource record set.
    #
    # For information about routing policies, see [Choosing a Routing
    # 				Policy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html)
    # in the *Amazon Route 53 Developer Guide*.
    @set_identifier : ::String? = nil
    define_field_accessors(set_identifier, ::String)

    # *Weighted resource record sets only:* Among resource record sets
    # 			that have the same combination of DNS name and type, a value that
    # determines the 			proportion of DNS queries that Amazon Route 53
    # responds to using the current resource 			record set. Route 53
    # calculates the sum of the weights for the resource record sets that
    # 			have the same combination of DNS name and type. Route 53 then
    # responds to queries based 			on the ratio of a resource's weight to
    # the total. Note the following:
    #
    # - You must specify a value for the `Weight` element for every weighted
    #   resource record set.
    # - You can only specify one `ResourceRecord` per weighted resource
    #   record set.
    # - You can't create latency, failover, or geolocation resource record
    #   sets that have the same values for the `Name` and `Type` elements as
    #   weighted resource record sets.
    # - You can create a maximum of 100 weighted resource record sets that
    #   have the same values for the `Name` and `Type` elements.
    # - For weighted (but not weighted alias) resource record sets, if you
    #   set `Weight` to `0` for a resource record set, Route 53 never
    #   responds to queries with the applicable value for that resource
    #   record set. However, if you set `Weight` to `0` for all resource
    #   record sets that have the same combination of DNS name and type,
    #   traffic is routed to all resources with equal probability. The
    #   effect of setting `Weight` to `0` is different when you associate
    #   health checks with weighted resource record sets. For more
    #   information, see [Options for Configuring Route 53 Active-Active and
    #   Active-Passive
    #   Failover](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-configuring-options.html)
    #   in the *Amazon Route 53 Developer Guide*.
    @weight : ::Int64? = nil
    define_field_accessors(weight, ::Int64)

    # *Latency-based resource record sets only:* The Amazon EC2 Region
    # 			where you created the resource that this resource record set refers
    # to. The resource 			typically is an Amazon Web Services resource, such
    # as an EC2 instance or an ELB load 			balancer, and is referred to by
    # an IP address or a DNS domain name, depending on the 			record type.
    #
    # When Amazon Route 53 receives a DNS query for a domain name and type
    # for which you 			have created latency resource record sets, Route 53
    # selects the latency resource record 			set that has the lowest latency
    # between the end user and the associated Amazon EC2 			Region. Route 53
    # then returns the value that is associated with the selected resource
    # 			record set.
    #
    # Note the following:
    #
    # - You can only specify one `ResourceRecord` per latency resource
    #   record set.
    # - You can only create one latency resource record set for each Amazon
    #   EC2 Region.
    # - You aren't required to create latency resource record sets for all
    #   Amazon EC2 Regions. Route 53 will choose the region with the best
    #   latency from among the regions that you create latency resource
    #   record sets for.
    # - You can't create non-latency resource record sets that have the same
    #   values for the `Name` and `Type` elements as latency resource record
    #   sets.
    @region : (AWS::Route53::ResourceRecordSetRegion | ::String)? = nil
    define_field_accessors(region, (AWS::Route53::ResourceRecordSetRegion | ::String))

    # *Geolocation resource record sets only:* A complex type that lets you
    # 			control how Amazon Route 53 responds to DNS queries based on the
    # geographic origin of 			the query. For example, if you want all
    # queries from Africa to be routed to a web server 			with an IP address
    # of `192.0.2.111`, create a resource record set with a 				`Type` of
    # `A` and a `ContinentCode` of 				`AF`.
    #
    # If you create separate resource record sets for overlapping geographic
    # regions (for 			example, one resource record set for a continent and
    # one for a country on the same 			continent), priority goes to the
    # smallest geographic region. This allows you to route 			most queries
    # for a continent to one resource and to route queries for a country on
    # that 			continent to a different resource.
    #
    # You can't create two geolocation resource record sets that specify the
    # same geographic 			location.
    #
    # The value `*` in the `CountryCode` element matches all 			geographic
    # locations that aren't specified in other geolocation resource record
    # sets 			that have the same values for the `Name` and `Type`
    # 			elements.
    #
    # **Important:**
    #
    # Geolocation works by mapping IP addresses to locations. However, some
    # IP addresses 				aren't mapped to geographic locations, so even if you
    # create geolocation resource 				record sets that cover all seven
    # continents, Route 53 will receive some DNS queries 				from locations
    # that it can't identify. We recommend that you create a resource
    # 				record set for which the value of `CountryCode` is `*`. Two
    # 				groups of queries are routed to the resource that you specify in
    # this record: 				queries that come from locations for which you
    # haven't created geolocation resource 				record sets and queries from
    # IP addresses that aren't mapped to a location. If you 				don't create
    # a `*` resource record set, Route 53 returns a "no answer" 				response
    # for queries from those locations.
    #
    # You can't create non-geolocation resource record sets that have the
    # same values for 			the `Name` and `Type` elements as geolocation
    # resource record 			sets.
    @geo_location : AWS::Route53::GeoLocation? = nil
    define_field_accessors(geo_location, AWS::Route53::GeoLocation)

    # *Failover resource record sets only:* To configure failover, you
    # 			add the `Failover` element to two resource record sets. For one
    # resource 			record set, you specify `PRIMARY` as the value for
    # `Failover`; for 			the other resource record set, you specify
    # `SECONDARY`. In addition, you 			include the `HealthCheckId` element
    # and specify the health check that you 			want Amazon Route 53 to
    # perform for each resource record set.
    #
    # Except where noted, the following failover behaviors assume that you
    # have included the 				`HealthCheckId` element in both resource record
    # sets:
    #
    # - When the primary resource record set is healthy, Route 53 responds
    #   to DNS queries with the applicable value from the primary resource
    #   record set regardless of the health of the secondary resource record
    #   set.
    # - When the primary resource record set is unhealthy and the secondary
    #   resource record set is healthy, Route 53 responds to DNS queries
    #   with the applicable value from the secondary resource record set.
    # - When the secondary resource record set is unhealthy, Route 53
    #   responds to DNS queries with the applicable value from the primary
    #   resource record set regardless of the health of the primary resource
    #   record set.
    # - If you omit the `HealthCheckId` element for the secondary resource
    #   record set, and if the primary resource record set is unhealthy,
    #   Route 53 always responds to DNS queries with the applicable value
    #   from the secondary resource record set. This is true regardless of
    #   the health of the associated endpoint.
    #
    # You can't create non-failover resource record sets that have the same
    # values for the 				`Name` and `Type` elements as failover resource
    # record 			sets.
    #
    # For failover alias resource record sets, you must also include the
    # 				`EvaluateTargetHealth` element and set the value to true.
    #
    # For more information about configuring failover for Route 53, see the
    # following topics 			in the *Amazon Route 53 Developer Guide*:
    #
    # - [Route 53 Health Checks and DNS
    #   Failover](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # - [Configuring Failover in a Private Hosted
    #   Zone](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-private-hosted-zones.html)
    @failover : (AWS::Route53::ResourceRecordSetFailover | ::String)? = nil
    define_field_accessors(failover, (AWS::Route53::ResourceRecordSetFailover | ::String))

    # *Multivalue answer resource record sets only*: To route traffic
    # 			approximately randomly to multiple resources, such as web servers,
    # create one multivalue 			answer record for each resource and specify
    # `true` for 				`MultiValueAnswer`. Note the following:
    #
    # - If you associate a health check with a multivalue answer resource
    #   record set, Amazon Route 53 responds to DNS queries with the
    #   corresponding IP address only when the health check is healthy.
    # - If you don't associate a health check with a multivalue answer
    #   record, Route 53 always considers the record to be healthy.
    # - Route 53 responds to DNS queries with up to eight healthy records;
    #   if you have eight or fewer healthy records, Route 53 responds to all
    #   DNS queries with all the healthy records.
    # - If you have more than eight healthy records, Route 53 responds to
    #   different DNS resolvers with different combinations of healthy
    #   records.
    # - When all records are unhealthy, Route 53 responds to DNS queries
    #   with up to eight unhealthy records.
    # - If a resource becomes unavailable after a resolver caches a
    #   response, client software typically tries another of the IP
    #   addresses in the response.
    #
    # You can't create multivalue answer alias records.
    @multi_value_answer : ::Bool? = nil
    define_field_accessors(multi_value_answer, ::Bool)

    # The resource record cache time to live (TTL), in seconds. Note the
    # following:
    #
    # - If you're creating or updating an alias resource record set, omit
    #   `TTL`. Amazon Route 53 uses the value of `TTL` for the alias target.
    # - If you're associating this resource record set with a health check
    #   (if you're adding a `HealthCheckId` element), we recommend that you
    #   specify a `TTL` of 60 seconds or less so clients respond quickly to
    #   changes in health status.
    # - All of the resource record sets in a group of weighted resource
    #   record sets must have the same value for `TTL`.
    # - If a group of weighted resource record sets includes one or more
    #   weighted alias resource record sets for which the alias target is an
    #   ELB load balancer, we recommend that you specify a `TTL` of 60
    #   seconds for all of the non-alias weighted resource record sets that
    #   have the same name and type. Values other than 60 seconds (the TTL
    #   for load balancers) will change the effect of the values that you
    #   specify for `Weight`.
    @ttl : ::Int64? = nil
    define_field_accessors(ttl, ::Int64)

    # Information about the resource records to act upon.
    #
    # **Note:**
    #
    # If you're creating an alias resource record set, omit
    # 				`ResourceRecords`.
    @resource_records : ::Array(AWS::Route53::ResourceRecord)? = nil
    define_field_accessors(resource_records, ::Array(AWS::Route53::ResourceRecord))

    # *Alias resource record sets only:* Information about the Amazon Web
    # Services resource, such as a CloudFront distribution or an Amazon S3
    # bucket, that 			you want to route traffic to.
    #
    # If you're creating resource records sets for a private hosted zone,
    # note the 			following:
    #
    # - You can't create an alias resource record set in a private hosted
    #   zone to route traffic to a CloudFront distribution.
    # - For information about creating failover resource record sets in a
    #   private hosted zone, see [Configuring Failover in a Private Hosted
    #   Zone](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-private-hosted-zones.html)
    #   in the *Amazon Route 53 Developer Guide*.
    @alias_target : AWS::Route53::AliasTarget? = nil
    define_field_accessors(alias_target, AWS::Route53::AliasTarget)

    # If you want Amazon Route 53 to return this resource record set in
    # response to a DNS 			query only when the status of a health check is
    # healthy, include the 				`HealthCheckId` element and specify the ID of
    # the applicable health 			check.
    #
    # Route 53 determines whether a resource record set is healthy based on
    # one of the 			following:
    #
    # - By periodically sending a request to the endpoint that is specified
    #   in the health check
    # - By aggregating the status of a specified group of health checks
    #   (calculated health checks)
    # - By determining the current state of a CloudWatch alarm (CloudWatch
    #   metric health checks)
    #
    # **Important:**
    #
    # Route 53 doesn't check the health of the endpoint that is specified in
    # the 				resource record set, for example, the endpoint specified by
    # the IP address in the 					`Value` element. When you add a
    # `HealthCheckId` element to 				a resource record set, Route 53 checks
    # the health of the endpoint that you specified 				in the health check.
    #
    # For more information, see the following topics in the *Amazon Route 53
    # 				Developer Guide*:
    #
    # - [How Amazon Route 53 Determines Whether an Endpoint Is
    #   Healthy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-determining-health-of-endpoints.html)
    # - [Route 53 Health Checks and DNS
    #   Failover](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover.html)
    # - [Configuring Failover in a Private Hosted
    #   Zone](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-private-hosted-zones.html)
    #
    # **When to Specify HealthCheckId**
    #
    # Specifying a value for `HealthCheckId` is useful only when Route 53 is
    # 			choosing between two or more resource record sets to respond to a
    # DNS query, and you 			want Route 53 to base the choice in part on the
    # status of a health check. Configuring 			health checks makes sense
    # only in the following configurations:
    #
    # - **Non-alias resource record sets**: You're checking the health of a
    #   group of non-alias resource record sets that have the same routing
    #   policy, name, and type (such as multiple weighted records named
    #   www.example.com with a type of A) and you specify health check IDs
    #   for all the resource record sets. If the health check status for a
    #   resource record set is healthy, Route 53 includes the record among
    #   the records that it responds to DNS queries with. If the health
    #   check status for a resource record set is unhealthy, Route 53 stops
    #   responding to DNS queries using the value for that resource record
    #   set. If the health check status for all resource record sets in the
    #   group is unhealthy, Route 53 considers all resource record sets in
    #   the group healthy and responds to DNS queries accordingly.
    # - **Alias resource record sets**: You specify the following settings:
    #   You set `EvaluateTargetHealth` to true for an alias resource record
    #   set in a group of resource record sets that have the same routing
    #   policy, name, and type (such as multiple weighted records named
    #   www.example.com with a type of A).
    # - You configure the alias resource record set to route traffic to a
    #   non-alias resource record set in the same hosted zone.
    # - You specify a health check ID for the non-alias resource record set.
    #
    # If the health check status is healthy, Route 53 considers the alias
    # resource 					record set to be healthy and includes the alias record
    # among the records that it 					responds to DNS queries with.
    #
    # If the health check status is unhealthy, Route 53 stops responding to
    # DNS 					queries using the alias resource record set.
    #
    # **Note:**
    #
    # The alias resource record set can also route traffic to a
    # 							*group* of non-alias resource record sets that have 						the
    # same routing policy, name, and type. In that configuration, associate
    # 						health checks with all of the resource record sets in the group
    # of non-alias 						resource record sets.
    #
    # **Geolocation Routing**
    #
    # For geolocation resource record sets, if an endpoint is unhealthy,
    # Route 53 looks for 			a resource record set for the larger, associated
    # geographic region. For example, suppose 			you have resource record
    # sets for a state in the United States, for the entire United
    # 			States, for North America, and a resource record set that has `*`
    # for 				`CountryCode` is `*`, which applies to all locations. If the
    # 			endpoint for the state resource record set is unhealthy, Route 53
    # checks for healthy 			resource record sets in the following order
    # until it finds a resource record set for 			which the endpoint is
    # healthy:
    #
    # - The United States
    # - North America
    # - The default resource record set
    #
    # **Specifying the Health Check Endpoint by Domain 			Name**
    #
    # If your health checks specify the endpoint only by domain name, we
    # recommend that you 			create a separate health check for each
    # endpoint. For example, create a health check for 			each `HTTP` server
    # that is serving content for `www.example.com`. 			For the value of
    # `FullyQualifiedDomainName`, specify the domain name of the 			server
    # (such as `us-east-2-www.example.com`), not the name of the resource
    # 			record sets (`www.example.com`).
    #
    # **Important:**
    #
    # Health check results will be unpredictable if you do the following:
    #
    # - Create a health check that has the same value for
    #   `FullyQualifiedDomainName` as the name of a resource record set.
    # - Associate that health check with the resource record set.
    @health_check_id : ::String? = nil
    define_field_accessors(health_check_id, ::String)

    # When you create a traffic policy instance, Amazon Route 53
    # automatically creates a 			resource record set.
    # `TrafficPolicyInstanceId` is the ID of the traffic 			policy instance
    # that Route 53 created this resource record set for.
    #
    # **Important:**
    #
    # To delete the resource record set that is associated with a traffic
    # policy 				instance, use `DeleteTrafficPolicyInstance`. Route 53 will
    # delete the 				resource record set automatically. If you delete the
    # resource record set by using 					`ChangeResourceRecordSets`, Route 53
    # doesn't automatically delete the 				traffic policy instance, and
    # you'll continue to be charged for it even though it's 				no longer in
    # use.
    @traffic_policy_instance_id : ::String? = nil
    define_field_accessors(traffic_policy_instance_id, ::String)

    @cidr_routing_config : AWS::Route53::CidrRoutingConfig? = nil
    define_field_accessors(cidr_routing_config, AWS::Route53::CidrRoutingConfig)

    # *GeoproximityLocation resource record sets only:* A complex type that
    # lets you control how 				Route 53 responds to DNS queries based on
    # the geographic origin of the 			query and your resources.
    @geo_proximity_location : AWS::Route53::GeoProximityLocation? = nil
    define_field_accessors(geo_proximity_location, AWS::Route53::GeoProximityLocation)

    # *AZ-affinity resource record sets only:* The location that this
    # resource record set answers DNS queries from, such as an Availability
    # Zone (AZ) or an Amazon Web Services Region. For each query, Route 53
    # starts with the most specific location that the query matches and
    # falls back to a less specific location when there's no record for that
    # location or the record is unhealthy (its health check fails or, for an
    # alias record that has `EvaluateTargetHealth` set to `true`, its target
    # is unhealthy). You must also specify `SetIdentifier`, and you can't
    # specify another routing policy element, such as `Weight`, in the same
    # resource record set.
    #
    # For more information, see [AZ-affinity
    # routing](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy-azaffinity.html)
    # in the *Amazon Route 53 Developer Guide*.
    @az_affinity : AWS::Route53::AZAffinity? = nil
    define_field_accessors(az_affinity, AWS::Route53::AZAffinity)

    def initialize(
      @name : ::String? = nil,
      @type_ : (AWS::Route53::RRType | ::String)? = nil,
      @set_identifier : ::String? = nil,
      @weight : ::Int64? = nil,
      @region : (AWS::Route53::ResourceRecordSetRegion | ::String)? = nil,
      @geo_location : AWS::Route53::GeoLocation? = nil,
      @failover : (AWS::Route53::ResourceRecordSetFailover | ::String)? = nil,
      @multi_value_answer : ::Bool? = nil,
      @ttl : ::Int64? = nil,
      @resource_records : ::Array(AWS::Route53::ResourceRecord)? = nil,
      @alias_target : AWS::Route53::AliasTarget? = nil,
      @health_check_id : ::String? = nil,
      @traffic_policy_instance_id : ::String? = nil,
      @cidr_routing_config : AWS::Route53::CidrRoutingConfig? = nil,
      @geo_proximity_location : AWS::Route53::GeoProximityLocation? = nil,
      @az_affinity : AWS::Route53::AZAffinity? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecordSet", "name") if @name.nil?
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecordSet", "type_") if @type_.nil?
      @geo_location.try(&.validate!)
      @resource_records.try do |__v0|
        __v0.each(&.validate!)
      end
      @alias_target.try(&.validate!)
      @cidr_routing_config.try(&.validate!)
      @geo_proximity_location.try(&.validate!)
      @az_affinity.try(&.validate!)
    end

    def correct_required_defaults! : Nil
      @name = "" if @name.nil?
    end

    def make_xml_body(root_name : ::String = "ResourceRecordSet") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : ::String? = nil
      __var_type_ : (AWS::Route53::RRType | ::String)? = nil
      __var_set_identifier : ::String? = nil
      __var_weight : ::Int64? = nil
      __var_region : (AWS::Route53::ResourceRecordSetRegion | ::String)? = nil
      __var_geo_location : AWS::Route53::GeoLocation? = nil
      __var_failover : (AWS::Route53::ResourceRecordSetFailover | ::String)? = nil
      __var_multi_value_answer : ::Bool? = nil
      __var_ttl : ::Int64? = nil
      __var_resource_records : ::Array(AWS::Route53::ResourceRecord)? = nil
      __var_alias_target : AWS::Route53::AliasTarget? = nil
      __var_health_check_id : ::String? = nil
      __var_traffic_policy_instance_id : ::String? = nil
      __var_cidr_routing_config : AWS::Route53::CidrRoutingConfig? = nil
      __var_geo_proximity_location : AWS::Route53::GeoProximityLocation? = nil
      __var_az_affinity : AWS::Route53::AZAffinity? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Name"                    then __var_name = AWS::Core::XML.read_text(reader)
        when "Type"                    then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "SetIdentifier"           then __var_set_identifier = AWS::Core::XML.read_text(reader)
        when "Weight"                  then __var_weight = AWS::Core::XML.read_i64(reader)
        when "Region"                  then __var_region = (__enum_v = AWS::Core::XML.read_text(reader); ResourceRecordSetRegion.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ResourceRecordSetRegion, __enum_v))
        when "GeoLocation"             then __var_geo_location = GeoLocation.from_xml(reader)
        when "Failover"                then __var_failover = (__enum_v = AWS::Core::XML.read_text(reader); ResourceRecordSetFailover.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ResourceRecordSetFailover, __enum_v))
        when "MultiValueAnswer"        then __var_multi_value_answer = AWS::Core::XML.read_bool(reader)
        when "TTL"                     then __var_ttl = AWS::Core::XML.read_i64(reader)
        when "ResourceRecords"         then __var_resource_records = (([] of ResourceRecord).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ResourceRecord.from_xml(reader) } })
        when "AliasTarget"             then __var_alias_target = AliasTarget.from_xml(reader)
        when "HealthCheckId"           then __var_health_check_id = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyInstanceId" then __var_traffic_policy_instance_id = AWS::Core::XML.read_text(reader)
        when "CidrRoutingConfig"       then __var_cidr_routing_config = CidrRoutingConfig.from_xml(reader)
        when "GeoProximityLocation"    then __var_geo_proximity_location = GeoProximityLocation.from_xml(reader)
        when "AZAffinity"              then __var_az_affinity = AZAffinity.from_xml(reader)
        else                                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
        __var_type_,
        __var_set_identifier,
        __var_weight,
        __var_region,
        __var_geo_location,
        __var_failover,
        __var_multi_value_answer,
        __var_ttl,
        __var_resource_records,
        __var_alias_target,
        __var_health_check_id,
        __var_traffic_policy_instance_id,
        __var_cidr_routing_config,
        __var_geo_proximity_location,
        __var_az_affinity,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @set_identifier.try do |__value|
          builder.element("SetIdentifier") { builder.text(__value.to_s) }
        end
        @weight.try do |__value|
          builder.element("Weight") { builder.text(__value.to_s) }
        end
        @region.try do |__value|
          builder.element("Region") { builder.text(__value.to_s) }
        end
        @geo_location.try(&.to_xml(builder, "GeoLocation"))
        @failover.try do |__value|
          builder.element("Failover") { builder.text(__value.to_s) }
        end
        @multi_value_answer.try do |__value|
          builder.element("MultiValueAnswer") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @ttl.try do |__value|
          builder.element("TTL") { builder.text(__value.to_s) }
        end
        @resource_records.try do |__list|
          builder.element("ResourceRecords") do
            __list.each do |__item|
              __item.to_xml(builder, "ResourceRecord")
            end
          end
        end
        @alias_target.try(&.to_xml(builder, "AliasTarget"))
        @health_check_id.try do |__value|
          builder.element("HealthCheckId") { builder.text(__value.to_s) }
        end
        @traffic_policy_instance_id.try do |__value|
          builder.element("TrafficPolicyInstanceId") { builder.text(__value.to_s) }
        end
        @cidr_routing_config.try(&.to_xml(builder, "CidrRoutingConfig"))
        @geo_proximity_location.try(&.to_xml(builder, "GeoProximityLocation"))
        @az_affinity.try(&.to_xml(builder, "AZAffinity"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # One change to a resource record set in the change history of a hosted
  # zone, with the resource record set that the change wrote or deleted.
  class ResourceRecordSetChange
    # **Required.**
    # The ID of the change batch that contains the change. To get every
    # change in the change batch, specify this ID in
    # `GetHostedZoneChangeBatch`.
    @change_id : ::String? = nil
    define_field_accessors(change_id, ::String)

    # **Required.**
    # The Route 53 API operation that submitted the change. New values might
    # be added, so ignore values that your code doesn't recognize.
    @operation : (AWS::Route53::ChangeHistoryOperation | ::String)? = nil
    define_field_accessors(operation, (AWS::Route53::ChangeHistoryOperation | ::String))

    # **Required.**
    # The date and time, in UTC, when the change batch that contains the
    # change was submitted.
    @submitted_at : ::Time? = nil
    define_field_accessors(submitted_at, ::Time)

    # **Required.**
    # The action in the change: `CREATE`, `DELETE`, or `UPSERT`.
    @action : (AWS::Route53::ChangeAction | ::String)? = nil
    define_field_accessors(action, (AWS::Route53::ChangeAction | ::String))

    # **Required.**
    # The resource record set that the change wrote or deleted, in the same
    # form that `ListResourceRecordSets` returns. For example, the name is
    # in lowercase and ends with a dot. For an `UPSERT` or a `DELETE`, the
    # response doesn't contain the values that the resource record set had
    # before the change.
    @resource_record_set : AWS::Route53::ResourceRecordSet? = nil
    define_field_accessors(resource_record_set, AWS::Route53::ResourceRecordSet)

    # The Amazon Resource Name of the principal that submitted the request.
    # This element is absent when Route 53 has no principal to record for
    # the change.
    @submitted_by : ::String? = nil
    define_field_accessors(submitted_by, ::String)

    # The request ID of the call that submitted the change. CloudTrail
    # records the same value in `requestID`. This element is absent when
    # there was no request.
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    def initialize(
      @change_id : ::String? = nil,
      @operation : (AWS::Route53::ChangeHistoryOperation | ::String)? = nil,
      @submitted_at : ::Time? = nil,
      @action : (AWS::Route53::ChangeAction | ::String)? = nil,
      @resource_record_set : AWS::Route53::ResourceRecordSet? = nil,
      @submitted_by : ::String? = nil,
      @request_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @change_id = "" if @change_id.nil?
      @submitted_at = ::Time.unix(0) if @submitted_at.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_change_id : ::String? = nil
      __var_operation : (AWS::Route53::ChangeHistoryOperation | ::String)? = nil
      __var_submitted_at : ::Time? = nil
      __var_action : (AWS::Route53::ChangeAction | ::String)? = nil
      __var_resource_record_set : AWS::Route53::ResourceRecordSet? = nil
      __var_submitted_by : ::String? = nil
      __var_request_id : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ChangeId"          then __var_change_id = AWS::Core::XML.read_text(reader)
        when "Operation"         then __var_operation = (__enum_v = AWS::Core::XML.read_text(reader); ChangeHistoryOperation.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeHistoryOperation, __enum_v))
        when "SubmittedAt"       then __var_submitted_at = AWS::Core::XML.read_time(reader)
        when "Action"            then __var_action = (__enum_v = AWS::Core::XML.read_text(reader); ChangeAction.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ChangeAction, __enum_v))
        when "ResourceRecordSet" then __var_resource_record_set = ResourceRecordSet.from_xml(reader)
        when "SubmittedBy"       then __var_submitted_by = AWS::Core::XML.read_text(reader)
        when "RequestId"         then __var_request_id = AWS::Core::XML.read_text(reader)
        else                          AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_change_id,
        __var_operation,
        __var_submitted_at,
        __var_action,
        __var_resource_record_set,
        __var_submitted_by,
        __var_request_id,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @change_id.try do |__value|
          builder.element("ChangeId") { builder.text(__value.to_s) }
        end
        @operation.try do |__value|
          builder.element("Operation") { builder.text(__value.to_s) }
        end
        @submitted_at.try do |__value|
          builder.element("SubmittedAt") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @action.try do |__value|
          builder.element("Action") { builder.text(__value.to_s) }
        end
        @resource_record_set.try(&.to_xml(builder, "ResourceRecordSet"))
        @submitted_by.try do |__value|
          builder.element("SubmittedBy") { builder.text(__value.to_s) }
        end
        @request_id.try do |__value|
          builder.element("RequestId") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ResourceRecordSetFailover, ResourceRecordSetFailover,
    {Primary, "PRIMARY", ""},
    {Secondary, "SECONDARY", ""},
  )

  # A protection for the resource record sets in a hosted zone that have the
  # specified name and type. While the protection exists, Route 53 rejects
  # `ChangeResourceRecordSets` requests that create, update, or delete those
  # resource record sets.
  class ResourceRecordSetProtection
    # **Required.**
    # The name of the protected resource record sets.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # **Required.**
    # The DNS record type of the protected resource record sets.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    # The comment that was specified when the protection was created, if
    # any.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
      @comment : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @record_name = "" if @record_name.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_record_name : ::String? = nil
      __var_record_type : (AWS::Route53::RRType | ::String)? = nil
      __var_comment : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "RecordName" then __var_record_name = AWS::Core::XML.read_text(reader)
        when "RecordType" then __var_record_type = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "Comment"    then __var_comment = AWS::Core::XML.read_text(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_record_name,
        __var_record_type,
        __var_comment,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @record_name.try do |__value|
          builder.element("RecordName") { builder.text(__value.to_s) }
        end
        @record_type.try do |__value|
          builder.element("RecordType") { builder.text(__value.to_s) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A protection to create for the resource record sets in a hosted zone
  # that have the specified name and type.
  class ResourceRecordSetProtectionConfig
    # **Required.**
    # The name of the resource record sets to protect, for example,
    # `www.example.com`. The name must be the name of the hosted zone or a
    # subdomain of it.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # **Required.**
    # The DNS record type of the resource record sets to protect. You can't
    # protect records of type `DNAME` or of the DNSSEC record types that
    # Route 53 manages.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    # An optional comment about the protection, for example, the reason that
    # the resource record sets are protected. The comment can be up to 256
    # characters long. If you don't specify a comment, the protection
    # doesn't have a comment. When Route 53 rejects a
    # `ChangeResourceRecordSets` request because of this protection, the
    # error message includes the comment, so don't include sensitive
    # information.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecordSetProtectionConfig", "record_name") if @record_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecordSetProtectionConfig", "record_type") if @record_type.nil?
    end

    def make_xml_body(root_name : ::String = "ResourceRecordSetProtectionConfig") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @record_name.try do |__value|
          builder.element("RecordName") { builder.text(__value.to_s) }
        end
        @record_type.try do |__value|
          builder.element("RecordType") { builder.text(__value.to_s) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # The name and type that identify a resource record set protection.
  class ResourceRecordSetProtectionKey
    # **Required.**
    # The name of the protected resource record sets.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # **Required.**
    # The DNS record type of the protected resource record sets.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    def initialize(
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecordSetProtectionKey", "record_name") if @record_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("ResourceRecordSetProtectionKey", "record_type") if @record_type.nil?
    end

    def make_xml_body(root_name : ::String = "ResourceRecordSetProtectionKey") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @record_name.try do |__value|
          builder.element("RecordName") { builder.text(__value.to_s) }
        end
        @record_type.try do |__value|
          builder.element("RecordType") { builder.text(__value.to_s) }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ResourceRecordSetRegion, ResourceRecordSetRegion,
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {EuWest3, "eu-west-3", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuCentral2, "eu-central-2", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {EuNorth1, "eu-north-1", ""},
    {SaEast1, "sa-east-1", ""},
    {CnNorth1, "cn-north-1", ""},
    {CnNorthwest1, "cn-northwest-1", ""},
    {ApEast1, "ap-east-1", ""},
    {MeSouth1, "me-south-1", ""},
    {MeCentral1, "me-central-1", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApSouth2, "ap-south-2", ""},
    {AfSouth1, "af-south-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {EuSouth2, "eu-south-2", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {IlCentral1, "il-central-1", ""},
    {CaWest1, "ca-west-1", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {MxCentral1, "mx-central-1", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {UsGovEast1, "us-gov-east-1", ""},
    {UsGovWest1, "us-gov-west-1", ""},
    {ApEast2, "ap-east-2", ""},
    {ApSoutheast6, "ap-southeast-6", ""},
    {EuscDeEast1, "eusc-de-east-1", ""},
    {SaWest1, "sa-west-1", ""},
  )

  # A complex type containing a resource and its associated tags.
  class ResourceTagSet
    # The type of the resource.
    #
    # - The resource type for health checks is `healthcheck`.
    # - The resource type for health check sources is `healthchecksource`.
    # - The resource type for hosted zones is `hostedzone`.
    @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil
    define_field_accessors(resource_type, (AWS::Route53::TagResourceType | ::String))

    # The ID for the specified resource.
    @resource_id : ::String? = nil
    define_field_accessors(resource_id, ::String)

    # The tags associated with the specified resource.
    @tags : ::Array(AWS::Route53::Tag)? = nil
    define_field_accessors(tags, ::Array(AWS::Route53::Tag))

    def initialize(
      @resource_type : (AWS::Route53::TagResourceType | ::String)? = nil,
      @resource_id : ::String? = nil,
      @tags : ::Array(AWS::Route53::Tag)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_resource_type : (AWS::Route53::TagResourceType | ::String)? = nil
      __var_resource_id : ::String? = nil
      __var_tags : ::Array(AWS::Route53::Tag)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "ResourceType" then __var_resource_type = (__enum_v = AWS::Core::XML.read_text(reader); TagResourceType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(TagResourceType, __enum_v))
        when "ResourceId"   then __var_resource_id = AWS::Core::XML.read_text(reader)
        when "Tags"         then __var_tags = (([] of Tag).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << Tag.from_xml(reader) } })
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_resource_type,
        __var_resource_id,
        __var_tags,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @resource_type.try do |__value|
          builder.element("ResourceType") { builder.text(__value.to_s) }
        end
        @resource_id.try do |__value|
          builder.element("ResourceId") { builder.text(__value.to_s) }
        end
        @tags.try do |__list|
          builder.element("Tags") do
            __list.each do |__item|
              __item.to_xml(builder, "Tag")
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains the type of limit that you specified in the
  # request and 			the current value for that limit.
  class ReusableDelegationSetLimit
    # **Required.**
    # The limit that you requested: `MAX_ZONES_BY_REUSABLE_DELEGATION_SET`,
    # the 			maximum number of hosted zones that you can associate with the
    # specified reusable 			delegation set.
    @type_ : (AWS::Route53::ReusableDelegationSetLimitType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::ReusableDelegationSetLimitType | ::String))

    # **Required.**
    # The current value for the `MAX_ZONES_BY_REUSABLE_DELEGATION_SET`
    # 			limit.
    @value : ::Int64? = nil
    define_field_accessors(value, ::Int64)

    def initialize(
      @type_ : (AWS::Route53::ReusableDelegationSetLimitType | ::String)? = nil,
      @value : ::Int64? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @value = 0 if @value.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_type_ : (AWS::Route53::ReusableDelegationSetLimitType | ::String)? = nil
      __var_value : ::Int64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Type"  then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); ReusableDelegationSetLimitType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(ReusableDelegationSetLimitType, __enum_v))
        when "Value" then __var_value = AWS::Core::XML.read_i64(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_type_,
        __var_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @value.try do |__value|
          builder.element("Value") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::ReusableDelegationSetLimitType, ReusableDelegationSetLimitType,
    {MaxZonesByReusableDelegationSet, "MAX_ZONES_BY_REUSABLE_DELEGATION_SET", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53::Statistic, Statistic,
    {Average, "Average", ""},
    {Sum, "Sum", ""},
    {SampleCount, "SampleCount", ""},
    {Maximum, "Maximum", ""},
    {Minimum, "Minimum", ""},
  )

  # A complex type that contains the status that one Amazon Route 53 health
  # checker 			reports and the time of the health check.
  class StatusReport
    # A description of the status of the health check endpoint as reported
    # by one of the 			Amazon Route 53 health checkers.
    @status : ::String? = nil
    define_field_accessors(status, ::String)

    # The date and time that the health checker performed the health check
    # in [ISO 8601 format](https://en.wikipedia.org/wiki/ISO_8601) and
    # Coordinated 			Universal Time (UTC). For example, the value
    # `2017-03-27T17:48:16.751Z` 			represents March 27, 2017 at
    # 17:48:16.751 UTC.
    @checked_time : ::Time? = nil
    define_field_accessors(checked_time, ::Time)

    def initialize(
      @status : ::String? = nil,
      @checked_time : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_status : ::String? = nil
      __var_checked_time : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Status"      then __var_status = AWS::Core::XML.read_text(reader)
        when "CheckedTime" then __var_checked_time = AWS::Core::XML.read_time(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_status,
        __var_checked_time,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @status.try do |__value|
          builder.element("Status") { builder.text(__value.to_s) }
        end
        @checked_time.try do |__value|
          builder.element("CheckedTime") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that identifies one subnet for a health check source and
  # the security groups that Route 53 associates with the network
  # interfaces that it creates in that subnet.
  class SubnetConfiguration
    # **Required.**
    # The ID of the subnet that Route 53 uses to send health check
    # requests.
    @subnet_id : ::String? = nil
    define_field_accessors(subnet_id, ::String)

    # **Required.**
    # The ID of the Availability Zone that contains the subnet, for example
    # `use1-az1`. Specify the Availability Zone ID, not the Availability
    # Zone name.
    @availability_zone_id : ::String? = nil
    define_field_accessors(availability_zone_id, ::String)

    # **Required.**
    # The IDs of the security groups in the same virtual private cloud (VPC)
    # to associate with the network interfaces that Route 53 creates in
    # this subnet. The security groups must allow outbound traffic to the
    # endpoints that the health checks monitor.
    @security_group_id_list : ::Array(::String)? = nil
    define_field_accessors(security_group_id_list, ::Array(::String))

    def initialize(
      @subnet_id : ::String? = nil,
      @availability_zone_id : ::String? = nil,
      @security_group_id_list : ::Array(::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("SubnetConfiguration", "subnet_id") if @subnet_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("SubnetConfiguration", "availability_zone_id") if @availability_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("SubnetConfiguration", "security_group_id_list") if @security_group_id_list.nil?
    end

    def correct_required_defaults! : Nil
      @subnet_id = "" if @subnet_id.nil?
      @availability_zone_id = "" if @availability_zone_id.nil?
      @security_group_id_list = ::Array(::String).new if @security_group_id_list.nil?
    end

    def make_xml_body(root_name : ::String = "SubnetConfiguration") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_subnet_id : ::String? = nil
      __var_availability_zone_id : ::String? = nil
      __var_security_group_id_list : ::Array(::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "SubnetId"            then __var_subnet_id = AWS::Core::XML.read_text(reader)
        when "AvailabilityZoneId"  then __var_availability_zone_id = AWS::Core::XML.read_text(reader)
        when "SecurityGroupIdList" then __var_security_group_id_list = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        else                            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_subnet_id,
        __var_availability_zone_id,
        __var_security_group_id_list,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @subnet_id.try do |__value|
          builder.element("SubnetId") { builder.text(__value.to_s) }
        end
        @availability_zone_id.try do |__value|
          builder.element("AvailabilityZoneId") { builder.text(__value.to_s) }
        end
        @security_group_id_list.try do |__list|
          builder.element("SecurityGroupIdList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("SecurityGroupId") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about a tag that you want to
  # add or edit for 			the specified health check or hosted zone.
  class Tag
    # The value of `Key` depends on the operation that you want to
    # 			perform:
    #
    # - **Add a tag to a health check or hosted zone**: `Key` is the name
    #   that you want to give the new tag.
    # - **Edit a tag**: `Key` is the name of the tag that you want to change
    #   the `Value` for.
    # - **Delete a key**: `Key` is the name of the tag you want to remove.
    # - **Give a name to a health check**: Edit the default `Name` tag. In
    #   the Amazon Route 53 console, the list of your health checks includes
    #   a **Name** column that lets you see the name that you've given to
    #   each health check.
    @key : ::String? = nil
    define_field_accessors(key, ::String)

    # The value of `Value` depends on the operation that you want to
    # 			perform:
    #
    # - **Add a tag to a health check or hosted zone**: `Value` is the value
    #   that you want to give the new tag.
    # - **Edit a tag**: `Value` is the new value that you want to assign the
    #   tag.
    @value : ::String? = nil
    define_field_accessors(value, ::String)

    def initialize(
      @key : ::String? = nil,
      @value : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "Tag") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_key : ::String? = nil
      __var_value : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Key"   then __var_key = AWS::Core::XML.read_text(reader)
        when "Value" then __var_value = AWS::Core::XML.read_text(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_key,
        __var_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @key.try do |__value|
          builder.element("Key") { builder.text(__value.to_s) }
        end
        @value.try do |__value|
          builder.element("Value") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::TagResourceType, TagResourceType,
    {Healthcheck, "healthcheck", ""},
    {Hostedzone, "hostedzone", ""},
    {Healthchecksource, "healthchecksource", ""},
  )

  # Gets the value that Amazon Route 53 returns in response to a DNS request
  # for a 			specified record name and type. You can optionally specify the
  # IP address of a DNS 			resolver, an EDNS0 client subnet IP address, and
  # a subnet mask.
  class TestDNSAnswerRequest
    # **Required.**
    # The ID of the hosted zone that you want Amazon Route 53 to simulate a
    # query 			for.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The name of the resource record set that you want Amazon Route 53 to
    # simulate a query 			for.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # **Required.**
    # The type of the resource record set.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    # If you want to simulate a request from a specific DNS resolver,
    # specify the IP address 			for that resolver. If you omit this value,
    # `TestDnsAnswer` uses the IP 			address of a DNS resolver in the Amazon
    # Web Services US East (N. Virginia) Region 				(`us-east-1`).
    @resolver_ip : ::String? = nil
    define_field_accessors(resolver_ip, ::String)

    # If the resolver that you specified for resolverip supports EDNS0,
    # specify the IPv4 or 			IPv6 address of a client in the applicable
    # location, for example, 				`192.0.2.44` or
    # `2001:db8:85a3::8a2e:370:7334`.
    @edns0_client_subnet_ip : ::String? = nil
    define_field_accessors(edns0_client_subnet_ip, ::String)

    # If you specify an IP address for `edns0clientsubnetip`, you can
    # optionally 			specify the number of bits of the IP address that you
    # want the checking tool to include 			in the DNS query. For example, if
    # you specify `192.0.2.44` for 				`edns0clientsubnetip` and `24` for
    # 				`edns0clientsubnetmask`, the checking tool will simulate a request
    # from 			192.0.2.0/24. The default value is 24 bits for IPv4 addresses
    # and 64 bits for IPv6 			addresses.
    #
    # The range of valid values depends on whether `edns0clientsubnetip` is
    # an 			IPv4 or an IPv6 address:
    #
    # - **IPv4**: Specify a value between 0 and 32
    # - **IPv6**: Specify a value between 0 and 128
    @edns0_client_subnet_mask : ::String? = nil
    define_field_accessors(edns0_client_subnet_mask, ::String)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
      @resolver_ip : ::String? = nil,
      @edns0_client_subnet_ip : ::String? = nil,
      @edns0_client_subnet_mask : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __hosted_zone_id = @hosted_zone_id
      params.add("hostedzoneid", AWS::Core::HttpField.to_query(__hosted_zone_id)) unless __hosted_zone_id.nil?
      __record_name = @record_name
      params.add("recordname", AWS::Core::HttpField.to_query(__record_name)) unless __record_name.nil?
      __record_type = @record_type
      params.add("recordtype", AWS::Core::HttpField.to_query(__record_type)) unless __record_type.nil?
      __resolver_ip = @resolver_ip
      params.add("resolverip", AWS::Core::HttpField.to_query(__resolver_ip)) unless __resolver_ip.nil?
      __edns0_client_subnet_ip = @edns0_client_subnet_ip
      params.add("edns0clientsubnetip", AWS::Core::HttpField.to_query(__edns0_client_subnet_ip)) unless __edns0_client_subnet_ip.nil?
      __edns0_client_subnet_mask = @edns0_client_subnet_mask
      params.add("edns0clientsubnetmask", AWS::Core::HttpField.to_query(__edns0_client_subnet_mask)) unless __edns0_client_subnet_mask.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("TestDNSAnswerRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("TestDNSAnswerRequest", "record_name") if @record_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("TestDNSAnswerRequest", "record_type") if @record_type.nil?
    end

    def make_xml_body(root_name : ::String = "TestDNSAnswerRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # A complex type that contains the response to a `TestDNSAnswer` request.
  class TestDNSAnswerResponse
    # **Required.**
    # The Amazon Route 53 name server used to respond to the request.
    @nameserver : ::String? = nil
    define_field_accessors(nameserver, ::String)

    # **Required.**
    # The name of the resource record set that you submitted a request for.
    @record_name : ::String? = nil
    define_field_accessors(record_name, ::String)

    # **Required.**
    # The type of the resource record set that you submitted a request for.
    @record_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(record_type, (AWS::Route53::RRType | ::String))

    # **Required.**
    # A list that contains values that Amazon Route 53 returned for this
    # resource record 			set.
    @record_data : ::Array(::String)? = nil
    define_field_accessors(record_data, ::Array(::String))

    # **Required.**
    # A code that indicates whether the request is valid or not. The most
    # common response 			code is `NOERROR`, meaning that the request is
    # valid. If the response is not 			valid, Amazon Route 53 returns a
    # response code that describes the error. For a list of 			possible
    # response codes, see [DNS
    # RCODES](http://www.iana.org/assignments/dns-parameters/dns-parameters.xhtml#dns-parameters-6)
    # on the IANA website.
    @response_code : ::String? = nil
    define_field_accessors(response_code, ::String)

    # **Required.**
    # The protocol that Amazon Route 53 used to respond to the request,
    # either 				`UDP` or `TCP`.
    @protocol : ::String? = nil
    define_field_accessors(protocol, ::String)

    def initialize(
      @nameserver : ::String? = nil,
      @record_name : ::String? = nil,
      @record_type : (AWS::Route53::RRType | ::String)? = nil,
      @record_data : ::Array(::String)? = nil,
      @response_code : ::String? = nil,
      @protocol : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @nameserver = "" if @nameserver.nil?
      @record_name = "" if @record_name.nil?
      @record_data = ::Array(::String).new if @record_data.nil?
      @response_code = "" if @response_code.nil?
      @protocol = "" if @protocol.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nameserver : ::String? = nil
      __var_record_name : ::String? = nil
      __var_record_type : (AWS::Route53::RRType | ::String)? = nil
      __var_record_data : ::Array(::String)? = nil
      __var_response_code : ::String? = nil
      __var_protocol : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Nameserver"   then __var_nameserver = AWS::Core::XML.read_text(reader)
        when "RecordName"   then __var_record_name = AWS::Core::XML.read_text(reader)
        when "RecordType"   then __var_record_type = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "RecordData"   then __var_record_data = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "ResponseCode" then __var_response_code = AWS::Core::XML.read_text(reader)
        when "Protocol"     then __var_protocol = AWS::Core::XML.read_text(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nameserver,
        __var_record_name,
        __var_record_type,
        __var_record_data,
        __var_response_code,
        __var_protocol,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nameserver.try do |__value|
          builder.element("Nameserver") { builder.text(__value.to_s) }
        end
        @record_name.try do |__value|
          builder.element("RecordName") { builder.text(__value.to_s) }
        end
        @record_type.try do |__value|
          builder.element("RecordType") { builder.text(__value.to_s) }
        end
        @record_data.try do |__list|
          builder.element("RecordData") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("RecordDataEntry") { builder.text(__value_1.to_s) }
            end
          end
        end
        @response_code.try do |__value|
          builder.element("ResponseCode") { builder.text(__value.to_s) }
        end
        @protocol.try do |__value|
          builder.element("Protocol") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ThrottlingExceptionPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    getter payload : ThrottlingExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ThrottlingExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ThrottlingExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ThrottlingExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ThrottlingException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ThrottlingExceptionPayload = ThrottlingExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyHealthCheckSourcesPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You can't create this health check source because the current account
  # has reached its maximum number of health check sources. The maximum
  # includes every health check source that hasn't reached
  # `DELETE_COMPLETED` status, including a health check source with a status
  # of `CREATE_FAILED`.
  #
  # For information about default limits, see
  # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
  # in the *Amazon Route 53 Developer Guide*.
  #
  # For information about how to get the current limit for an account, see
  # [GetAccountLimit](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetAccountLimit.html).
  # To request a higher limit, [create a
  # case](http://aws.amazon.com/route53-request) with the Amazon Web
  # Services Support Center.
  class TooManyHealthCheckSources < ServiceError
    getter payload : TooManyHealthCheckSourcesPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyHealthCheckSourcesPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyHealthCheckSourcesPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyHealthCheckSourcesPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyHealthCheckSources",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyHealthCheckSourcesPayload = TooManyHealthCheckSourcesPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyHealthChecksPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This health check can't be created because the current account has
  # reached the limit 			on the number of active health checks, or because
  # the health check source for a private 			health check has reached its
  # limit on active health checks. In the second case, 			specify a
  # different health check source.
  #
  # For information about default limits, see
  # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
  # in the 				*Amazon Route 53 Developer Guide*.
  #
  # For information about how to get the current limit for an account, see
  # [GetAccountLimit](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetAccountLimit.html).
  # To request a higher limit, [create a
  # case](http://aws.amazon.com/route53-request) with the Amazon Web
  # Services Support 			Center.
  class TooManyHealthChecks < ServiceError
    getter payload : TooManyHealthChecksPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyHealthChecksPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyHealthChecksPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyHealthChecksPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyHealthChecks",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyHealthChecksPayload = TooManyHealthChecksPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyHostedZonesPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This operation can't be completed either because the current account has
  # reached the 			limit on the number of hosted zones or because you've
  # reached the limit on the number of 			hosted zones that can be
  # associated with a reusable delegation set.
  #
  # For information about default limits, see
  # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
  # in the 				*Amazon Route 53 Developer Guide*.
  #
  # To get the current limit on hosted zones that can be created by an
  # account, see
  # [GetAccountLimit](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetAccountLimit.html).
  #
  # To get the current limit on hosted zones that can be associated with a
  # reusable 			delegation set, see
  # [GetReusableDelegationSetLimit](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetReusableDelegationSetLimit.html).
  #
  # To request a higher limit, [create a
  # 				case](http://aws.amazon.com/route53-request) with the Amazon Web
  # Services Support Center.
  class TooManyHostedZones < ServiceError
    getter payload : TooManyHostedZonesPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyHostedZonesPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyHostedZonesPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyHostedZonesPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyHostedZones",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyHostedZonesPayload = TooManyHostedZonesPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyKeySigningKeysPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You've reached the limit for the number of key-signing keys (KSKs).
  # Remove at least 			one KSK, and then try again.
  class TooManyKeySigningKeys < ServiceError
    getter payload : TooManyKeySigningKeysPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyKeySigningKeysPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyKeySigningKeysPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyKeySigningKeysPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyKeySigningKeys",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyKeySigningKeysPayload = TooManyKeySigningKeysPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyTrafficPoliciesPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This traffic policy can't be created because the current account has
  # reached the limit 			on the number of traffic policies.
  #
  # For information about default limits, see
  # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
  # in the 				*Amazon Route 53 Developer Guide*.
  #
  # To get the current limit for an account, see
  # [GetAccountLimit](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetAccountLimit.html).
  #
  # To request a higher limit, [create a
  # 				case](http://aws.amazon.com/route53-request) with the Amazon Web
  # Services Support Center.
  class TooManyTrafficPolicies < ServiceError
    getter payload : TooManyTrafficPoliciesPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyTrafficPoliciesPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyTrafficPoliciesPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyTrafficPoliciesPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyTrafficPolicies",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyTrafficPoliciesPayload = TooManyTrafficPoliciesPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyTrafficPolicyInstancesPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This traffic policy instance can't be created because the current
  # account has reached 			the limit on the number of traffic policy
  # instances.
  #
  # For information about default limits, see
  # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
  # in the 				*Amazon Route 53 Developer Guide*.
  #
  # For information about how to get the current limit for an account, see
  # [GetAccountLimit](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetAccountLimit.html).
  #
  # To request a higher limit, [create a
  # 				case](http://aws.amazon.com/route53-request) with the Amazon Web
  # Services Support Center.
  class TooManyTrafficPolicyInstances < ServiceError
    getter payload : TooManyTrafficPolicyInstancesPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyTrafficPolicyInstancesPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyTrafficPolicyInstancesPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyTrafficPolicyInstancesPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyTrafficPolicyInstances",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyTrafficPolicyInstancesPayload = TooManyTrafficPolicyInstancesPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyTrafficPolicyVersionsForCurrentPolicyPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This traffic policy version can't be created because you've reached the
  # limit of 1000 			on the number of versions that you can create for the
  # current traffic policy.
  #
  # To create more traffic policy versions, you can use
  # [GetTrafficPolicy](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetTrafficPolicy.html)
  # 			to get the traffic policy document for a specified traffic policy
  # version, and then use
  # 				[CreateTrafficPolicy](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateTrafficPolicy.html)
  # to create a new traffic policy using the traffic policy 			document.
  class TooManyTrafficPolicyVersionsForCurrentPolicy < ServiceError
    getter payload : TooManyTrafficPolicyVersionsForCurrentPolicyPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyTrafficPolicyVersionsForCurrentPolicyPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyTrafficPolicyVersionsForCurrentPolicyPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyTrafficPolicyVersionsForCurrentPolicyPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyTrafficPolicyVersionsForCurrentPolicy",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyTrafficPolicyVersionsForCurrentPolicyPayload = TooManyTrafficPolicyVersionsForCurrentPolicyPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TooManyVPCAssociationAuthorizationsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # You've created the maximum number of authorizations that can be created
  # for the 			specified hosted zone. To authorize another VPC to be
  # associated with the hosted zone, 			submit a
  # `DeleteVPCAssociationAuthorization` request to remove an existing
  # 			authorization. To get a list of existing authorizations, submit a
  # 				`ListVPCAssociationAuthorizations` request.
  class TooManyVPCAssociationAuthorizations < ServiceError
    getter payload : TooManyVPCAssociationAuthorizationsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TooManyVPCAssociationAuthorizationsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TooManyVPCAssociationAuthorizationsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TooManyVPCAssociationAuthorizationsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TooManyVPCAssociationAuthorizations",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TooManyVPCAssociationAuthorizationsPayload = TooManyVPCAssociationAuthorizationsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains settings for a traffic policy.
  class TrafficPolicy
    # **Required.**
    # The ID that Amazon Route 53 assigned to a traffic policy when you
    # created it.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The version number that Amazon Route 53 assigns to a traffic policy.
    # For a new traffic 			policy, the value of `Version` is always 1.
    @version : ::Int32? = nil
    define_field_accessors(version, ::Int32)

    # **Required.**
    # The name that you specified when you created the traffic policy.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The DNS type of the resource record sets that Amazon Route 53 creates
    # when you use a 			traffic policy to create a traffic policy instance.
    @type_ : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::RRType | ::String))

    # **Required.**
    # The definition of a traffic policy in JSON format. You specify the
    # JSON document to 			use for a new traffic policy in the
    # `CreateTrafficPolicy` request. For more 			information about the JSON
    # format, see [Traffic Policy Document
    # Format](https://docs.aws.amazon.com/Route53/latest/APIReference/api-policies-traffic-policy-document-format.html).
    @document : ::String? = nil
    define_field_accessors(document, ::String)

    # The comment that you specify in the `CreateTrafficPolicy` request, if
    # 			any.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @id : ::String? = nil,
      @version : ::Int32? = nil,
      @name : ::String? = nil,
      @type_ : (AWS::Route53::RRType | ::String)? = nil,
      @document : ::String? = nil,
      @comment : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @version = 0 if @version.nil?
      @name = "" if @name.nil?
      @document = "" if @document.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_version : ::Int32? = nil
      __var_name : ::String? = nil
      __var_type_ : (AWS::Route53::RRType | ::String)? = nil
      __var_document : ::String? = nil
      __var_comment : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"       then __var_id = AWS::Core::XML.read_text(reader)
        when "Version"  then __var_version = AWS::Core::XML.read_i32(reader)
        when "Name"     then __var_name = AWS::Core::XML.read_text(reader)
        when "Type"     then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "Document" then __var_document = AWS::Core::XML.read_text(reader)
        when "Comment"  then __var_comment = AWS::Core::XML.read_text(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_version,
        __var_name,
        __var_type_,
        __var_document,
        __var_comment,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @version.try do |__value|
          builder.element("Version") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @document.try do |__value|
          builder.element("Document") { builder.text(__value.to_s) }
        end
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class TrafficPolicyAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # A traffic policy that has the same value for `Name` already exists.
  class TrafficPolicyAlreadyExists < ServiceError
    getter payload : TrafficPolicyAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TrafficPolicyAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TrafficPolicyAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TrafficPolicyAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TrafficPolicyAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TrafficPolicyAlreadyExistsPayload = TrafficPolicyAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class TrafficPolicyInUsePayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # One or more traffic policy instances were created by using the specified
  # traffic 			policy.
  class TrafficPolicyInUse < ServiceError
    getter payload : TrafficPolicyInUsePayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TrafficPolicyInUsePayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TrafficPolicyInUsePayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TrafficPolicyInUsePayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TrafficPolicyInUse",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TrafficPolicyInUsePayload = TrafficPolicyInUsePayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains settings for the new traffic policy
  # instance.
  class TrafficPolicyInstance
    # **Required.**
    # The ID that Amazon Route 53 assigned to the new traffic policy
    # instance.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The ID of the hosted zone that Amazon Route 53 created resource record
    # sets in.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # The DNS name, such as www.example.com, for which Amazon Route 53
    # responds to queries 			by using the resource record sets that are
    # associated with this traffic policy instance.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The TTL that Amazon Route 53 assigned to all of the resource record
    # sets that it 			created in the specified hosted zone.
    @ttl : ::Int64? = nil
    define_field_accessors(ttl, ::Int64)

    # **Required.**
    # The value of `State` is one of the following values:
    #
    # Applied
    #
    # Amazon Route 53 has finished creating resource record sets, and
    # changes 						have propagated to all Route 53 edge locations.
    #
    # Creating
    #
    # Route 53 is creating the resource record sets. Use
    # 							`GetTrafficPolicyInstance` to confirm that the
    # 							`CreateTrafficPolicyInstance` request completed
    # 						successfully.
    #
    # Failed
    #
    # Route 53 wasn't able to create or update the resource record sets.
    # When 						the value of `State` is `Failed`, see 							`Message` for
    # an explanation of what caused the request to 						fail.
    @state : ::String? = nil
    define_field_accessors(state, ::String)

    # **Required.**
    # If `State` is `Failed`, an explanation of the reason for the
    # 			failure. If `State` is another value, `Message` is empty.
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    # **Required.**
    # The ID of the traffic policy that Amazon Route 53 used to create
    # resource record sets 			in the specified hosted zone.
    @traffic_policy_id : ::String? = nil
    define_field_accessors(traffic_policy_id, ::String)

    # **Required.**
    # The version of the traffic policy that Amazon Route 53 used to create
    # resource record 			sets in the specified hosted zone.
    @traffic_policy_version : ::Int32? = nil
    define_field_accessors(traffic_policy_version, ::Int32)

    # **Required.**
    # The DNS type that Amazon Route 53 assigned to all of the resource
    # record sets that it 			created for this traffic policy instance.
    @traffic_policy_type : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(traffic_policy_type, (AWS::Route53::RRType | ::String))

    def initialize(
      @id : ::String? = nil,
      @hosted_zone_id : ::String? = nil,
      @name : ::String? = nil,
      @ttl : ::Int64? = nil,
      @state : ::String? = nil,
      @message : ::String? = nil,
      @traffic_policy_id : ::String? = nil,
      @traffic_policy_version : ::Int32? = nil,
      @traffic_policy_type : (AWS::Route53::RRType | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @hosted_zone_id = "" if @hosted_zone_id.nil?
      @name = "" if @name.nil?
      @ttl = 0 if @ttl.nil?
      @state = "" if @state.nil?
      @message = "" if @message.nil?
      @traffic_policy_id = "" if @traffic_policy_id.nil?
      @traffic_policy_version = 0 if @traffic_policy_version.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_hosted_zone_id : ::String? = nil
      __var_name : ::String? = nil
      __var_ttl : ::Int64? = nil
      __var_state : ::String? = nil
      __var_message : ::String? = nil
      __var_traffic_policy_id : ::String? = nil
      __var_traffic_policy_version : ::Int32? = nil
      __var_traffic_policy_type : (AWS::Route53::RRType | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"                   then __var_id = AWS::Core::XML.read_text(reader)
        when "HostedZoneId"         then __var_hosted_zone_id = AWS::Core::XML.read_text(reader)
        when "Name"                 then __var_name = AWS::Core::XML.read_text(reader)
        when "TTL"                  then __var_ttl = AWS::Core::XML.read_i64(reader)
        when "State"                then __var_state = AWS::Core::XML.read_text(reader)
        when "Message"              then __var_message = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyId"      then __var_traffic_policy_id = AWS::Core::XML.read_text(reader)
        when "TrafficPolicyVersion" then __var_traffic_policy_version = AWS::Core::XML.read_i32(reader)
        when "TrafficPolicyType"    then __var_traffic_policy_type = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        else                             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_hosted_zone_id,
        __var_name,
        __var_ttl,
        __var_state,
        __var_message,
        __var_traffic_policy_id,
        __var_traffic_policy_version,
        __var_traffic_policy_type,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @hosted_zone_id.try do |__value|
          builder.element("HostedZoneId") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @ttl.try do |__value|
          builder.element("TTL") { builder.text(__value.to_s) }
        end
        @state.try do |__value|
          builder.element("State") { builder.text(__value.to_s) }
        end
        @message.try do |__value|
          builder.element("Message") { builder.text(__value.to_s) }
        end
        @traffic_policy_id.try do |__value|
          builder.element("TrafficPolicyId") { builder.text(__value.to_s) }
        end
        @traffic_policy_version.try do |__value|
          builder.element("TrafficPolicyVersion") { builder.text(__value.to_s) }
        end
        @traffic_policy_type.try do |__value|
          builder.element("TrafficPolicyType") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class TrafficPolicyInstanceAlreadyExistsPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # There is already a traffic policy instance with the specified ID.
  class TrafficPolicyInstanceAlreadyExists < ServiceError
    getter payload : TrafficPolicyInstanceAlreadyExistsPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = TrafficPolicyInstanceAlreadyExistsPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = TrafficPolicyInstanceAlreadyExistsPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = TrafficPolicyInstanceAlreadyExistsPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "TrafficPolicyInstanceAlreadyExists",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : TrafficPolicyInstanceAlreadyExistsPayload = TrafficPolicyInstanceAlreadyExistsPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # A complex type that contains information about the latest version of one
  # traffic 			policy that is associated with the current Amazon Web
  # Services account.
  class TrafficPolicySummary
    # **Required.**
    # The ID that Amazon Route 53 assigned to the traffic policy when you
    # created it.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The name that you specified for the traffic policy when you created
    # it.
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    # **Required.**
    # The DNS type of the resource record sets that Amazon Route 53 creates
    # when you use a 			traffic policy to create a traffic policy instance.
    @type_ : (AWS::Route53::RRType | ::String)? = nil
    define_field_accessors(type_, (AWS::Route53::RRType | ::String))

    # **Required.**
    # The version number of the latest version of the traffic policy.
    @latest_version : ::Int32? = nil
    define_field_accessors(latest_version, ::Int32)

    # **Required.**
    # The number of traffic policies that are associated with the current
    # Amazon Web Services account.
    @traffic_policy_count : ::Int32? = nil
    define_field_accessors(traffic_policy_count, ::Int32)

    def initialize(
      @id : ::String? = nil,
      @name : ::String? = nil,
      @type_ : (AWS::Route53::RRType | ::String)? = nil,
      @latest_version : ::Int32? = nil,
      @traffic_policy_count : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @id = "" if @id.nil?
      @name = "" if @name.nil?
      @latest_version = 0 if @latest_version.nil?
      @traffic_policy_count = 0 if @traffic_policy_count.nil?
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_id : ::String? = nil
      __var_name : ::String? = nil
      __var_type_ : (AWS::Route53::RRType | ::String)? = nil
      __var_latest_version : ::Int32? = nil
      __var_traffic_policy_count : ::Int32? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Id"                 then __var_id = AWS::Core::XML.read_text(reader)
        when "Name"               then __var_name = AWS::Core::XML.read_text(reader)
        when "Type"               then __var_type_ = (__enum_v = AWS::Core::XML.read_text(reader); RRType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(RRType, __enum_v))
        when "LatestVersion"      then __var_latest_version = AWS::Core::XML.read_i32(reader)
        when "TrafficPolicyCount" then __var_traffic_policy_count = AWS::Core::XML.read_i32(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_id,
        __var_name,
        __var_type_,
        __var_latest_version,
        __var_traffic_policy_count,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @id.try do |__value|
          builder.element("Id") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @type_.try do |__value|
          builder.element("Type") { builder.text(__value.to_s) }
        end
        @latest_version.try do |__value|
          builder.element("LatestVersion") { builder.text(__value.to_s) }
        end
        @traffic_policy_count.try do |__value|
          builder.element("TrafficPolicyCount") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about a request to update a
  # health 			check.
  class UpdateHealthCheckRequest
    # **Required.**
    # The ID for the health check for which you want detailed information.
    # When you created 			the health check, `CreateHealthCheck` returned the
    # ID in the response, in the 				`HealthCheckId` element.
    @health_check_id : ::String? = nil
    define_field_accessors(health_check_id, ::String)

    # A sequential counter that Amazon Route 53 sets to `1` when you create
    # a 			health check and increments by 1 each time you update settings
    # for the health 			check.
    #
    # We recommend that you use `GetHealthCheck` or `ListHealthChecks` 			to
    # get the current value of `HealthCheckVersion` for the health check
    # that 			you want to update, and that you include that value in your
    # 				`UpdateHealthCheck` request. This prevents Route 53 from
    # overwriting an 			intervening update:
    #
    # - If the value in the `UpdateHealthCheck` request matches the value of
    #   `HealthCheckVersion` in the health check, Route 53 updates the
    #   health check with the new settings.
    # - If the value of `HealthCheckVersion` in the health check is greater,
    #   the health check was changed after you got the version number. Route
    #   53 does not update the health check, and it returns a
    #   `HealthCheckVersionMismatch` error.
    @health_check_version : ::Int64? = nil
    define_field_accessors(health_check_version, ::Int64)

    # The IPv4 or IPv6 IP address for the endpoint that you want Amazon
    # Route 53 to perform 			health checks on. If you don't specify a value
    # for `IPAddress`, Route 53 			sends a DNS request to resolve the domain
    # name that you specify in 				`FullyQualifiedDomainName` at the
    # interval that you specify in 				`RequestInterval`. Using an IP
    # address that is returned by DNS, Route 53 			then checks the health of
    # the endpoint.
    #
    # Use one of the following formats for the value of `IPAddress`:
    #
    # - **IPv4 address**: four values between 0 and 255, separated by
    #   periods (.), for example, `192.0.2.44`.
    # - **IPv6 address**: eight groups of four hexadecimal values, separated
    #   by colons (:), for example,
    #   `2001:0db8:85a3:0000:0000:abcd:0001:2345`. You can also shorten IPv6
    #   addresses as described in RFC 5952, for example,
    #   `2001:db8:85a3::abcd:1:2345`.
    #
    # For a public health check, if the endpoint is an EC2 instance, we
    # recommend that you create an Elastic IP 			address, associate it with
    # your EC2 instance, and specify the Elastic IP address for
    # 				`IPAddress`. This ensures that the IP address of your instance
    # never 			changes. For more information, see the applicable
    # documentation:
    #
    # - Linux: [Elastic IP Addresses
    #   (EIP)](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html)
    #   in the *Amazon EC2 User Guide for Linux Instances*
    # - Windows: [Elastic IP Addresses
    #   (EIP)](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/elastic-ip-addresses-eip.html)
    #   in the *Amazon EC2 User Guide for Windows Instances*
    #
    # **Note:**
    #
    # If a health check already has a value for `IPAddress`, you can change
    # 				the value. However, you can't update an existing health check to
    # add or remove the 				value of `IPAddress`.
    #
    # For more information, see
    # [FullyQualifiedDomainName](https://docs.aws.amazon.com/Route53/latest/APIReference/API_UpdateHealthCheck.html#Route53-UpdateHealthCheck-request-FullyQualifiedDomainName).
    #
    # Constraints: For a public health check (`EndpointType` of `PUBLIC`,
    # the 			default), Route 53 can't check the health of endpoints for
    # which the IP address is 			in local, private, non-routable, or
    # multicast ranges. For more information about IP 			addresses for which
    # you can't create public health checks, see the following documents:
    #
    # - [RFC 5735, Special Use IPv4
    #   Addresses](https://tools.ietf.org/html/rfc5735)
    # - [RFC 6598, IANA-Reserved IPv4 Prefix for Shared Address
    #   Space](https://tools.ietf.org/html/rfc6598)
    # - [RFC 5156, Special-Use IPv6
    #   Addresses](https://tools.ietf.org/html/rfc5156)
    #
    # For a private endpoint health check (`EndpointType` of `PRIVATE`),
    # 			if you specify `IPAddress`, it must be a private IPv4 or IPv6
    # address. Route 53 sends health checks to it from 			the health check
    # source that you specify in `HealthCheckSourceId`.
    @ip_address : ::String? = nil
    define_field_accessors(ip_address, ::String)

    # The port on the endpoint that you want Amazon Route 53 to perform
    # health checks 			on.
    #
    # **Note:**
    #
    # Don't specify a value for `Port` when you specify a value for
    # 					`Type` of `CLOUDWATCH_METRIC` or 				`CALCULATED`.
    @port : ::Int32? = nil
    define_field_accessors(port, ::Int32)

    # The path that you want Amazon Route 53 to request when performing
    # health checks. The 			path can be any value for which your endpoint
    # will return an HTTP status code of 2xx or 			3xx when the endpoint is
    # healthy, for example the file /docs/route53-health-check.html. 			You
    # can also include query string parameters, for example,
    # 				`/welcome.html?language=jp&login=y`.
    #
    # Specify this value only if you want to change it.
    @resource_path : ::String? = nil
    define_field_accessors(resource_path, ::String)

    # Amazon Route 53 behavior depends on whether you specify a value for
    # 				`IPAddress`.
    #
    # **Note:**
    #
    # If a health check already has a value for `IPAddress`, you can change
    # 				the value. However, you can't update an existing health check to
    # add or remove the 				value of `IPAddress`.
    #
    # **If you specify a value for** `IPAddress`:
    #
    # Route 53 sends health check requests to the specified IPv4 or IPv6
    # address and passes 			the value of `FullyQualifiedDomainName` in the
    # `Host` header for 			all health checks except TCP health checks. This
    # is typically the fully qualified DNS 			name of the endpoint on which
    # you want Route 53 to perform health checks.
    #
    # When Route 53 checks the health of an endpoint, here is how it
    # constructs the 				`Host` header:
    #
    # - If you specify a value of `80` for `Port` and `HTTP` or
    #   `HTTP_STR_MATCH` for `Type`, Route 53 passes the value of
    #   `FullyQualifiedDomainName` to the endpoint in the `Host` header.
    # - If you specify a value of `443` for `Port` and `HTTPS` or
    #   `HTTPS_STR_MATCH` for `Type`, Route 53 passes the value of
    #   `FullyQualifiedDomainName` to the endpoint in the `Host` header.
    # - If you specify another value for `Port` and any value except `TCP`
    #   for `Type`, Route 53 passes *`FullyQualifiedDomainName`:`Port`* to
    #   the endpoint in the `Host` header.
    #
    # If you don't specify a value for `FullyQualifiedDomainName`, Route 53
    # 			substitutes the value of `IPAddress` in the `Host` header in each
    # 			of the above cases.
    #
    # **If you don't specify a value for** `IPAddress`:
    #
    # If you don't specify a value for `IPAddress`, Route 53 sends a DNS
    # request 			to the domain that you specify in
    # `FullyQualifiedDomainName` at the interval 			you specify in
    # `RequestInterval`. Using an IPv4 address that is returned by 			DNS,
    # Route 53 then checks the health of the endpoint.
    #
    # If you don't specify a value for `IPAddress`, you can’t update the
    # health check to remove the `FullyQualifiedDomainName`; if you don’t
    # specify a value for `IPAddress` on creation, a
    # 			`FullyQualifiedDomainName` is required.
    #
    # **Note:**
    #
    # If you don't specify a value for `IPAddress`, Route 53 uses only IPv4
    # 				to send health checks to the endpoint. If there's no resource
    # record set with a type 				of A for the name that you specify for
    # `FullyQualifiedDomainName`, the 				health check fails with a "DNS
    # resolution failed" error.
    #
    # If you want to check the health of weighted, latency, or failover
    # resource record sets 			and you choose to specify the endpoint only by
    # `FullyQualifiedDomainName`, we 			recommend that you create a separate
    # health check for each endpoint. For example, create 			a health check
    # for each HTTP server that is serving content for www.example.com. For
    # the 			value of `FullyQualifiedDomainName`, specify the domain name of
    # the server 			(such as `us-east-2-www.example.com`), not the name of
    # the resource record 			sets (www.example.com).
    #
    # **Important:**
    #
    # In this configuration, if the value of `FullyQualifiedDomainName`
    # 				matches the name of the resource record sets and you then
    # associate the health check 				with those resource record sets, health
    # check results will be unpredictable.
    #
    # In addition, if the value of `Type` is `HTTP`, 				`HTTPS`,
    # `HTTP_STR_MATCH`, or `HTTPS_STR_MATCH`, 			Route 53 passes the value
    # of `FullyQualifiedDomainName` in the 				`Host` header, as it does
    # when you specify a value for 				`IPAddress`. If the value of `Type`
    # is `TCP`, Route 			53 doesn't pass a `Host` header.
    @fully_qualified_domain_name : ::String? = nil
    define_field_accessors(fully_qualified_domain_name, ::String)

    # If the value of `Type` is `HTTP_STR_MATCH` or 				`HTTPS_STR_MATCH`,
    # the string that you want Amazon Route 53 to search for 			in the
    # response body from the specified resource. If the string appears in
    # the response 			body, Route 53 considers the resource healthy. (You
    # can't change the value of 				`Type` when you update a health check.)
    @search_string : ::String? = nil
    define_field_accessors(search_string, ::String)

    # The number of consecutive health checks that an endpoint must pass or
    # fail for Amazon 			Route 53 to change the current status of the
    # endpoint from unhealthy to healthy or vice 			versa. For more
    # information, see [How Amazon Route 53 Determines Whether an Endpoint
    # Is
    # Healthy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-determining-health-of-endpoints.html)
    # in the 				*Amazon Route 53 Developer Guide*.
    #
    # Otherwise, if you don't specify a value for `FailureThreshold`, the
    # default value is 			three health checks.
    @failure_threshold : ::Int32? = nil
    define_field_accessors(failure_threshold, ::Int32)

    # Specify whether you want Amazon Route 53 to invert the status of a
    # health check, for 			example, to consider a health check unhealthy
    # when it otherwise would be considered 			healthy.
    @inverted : ::Bool? = nil
    define_field_accessors(inverted, ::Bool)

    # Stops Route 53 from performing health checks. When you disable a
    # health check, here's 			what happens:
    #
    # - **Health checks that check the health of endpoints:** Route 53 stops
    #   submitting requests to your application, server, or other resource.
    # - **Calculated health checks:** Route 53 stops aggregating the status
    #   of the referenced health checks.
    # - **Health checks that monitor CloudWatch alarms:** Route 53 stops
    #   monitoring the corresponding CloudWatch metrics.
    #
    # After you disable a health check, Route 53 considers the status of the
    # health check to 			always be healthy. If you configured DNS failover,
    # Route 53 continues to route traffic 			to the corresponding resources.
    # Additionally, in disabled state, you can also invert the 			status of
    # the health check to route traffic differently. For more information,
    # see
    # 				[Inverted](https://docs.aws.amazon.com/Route53/latest/APIReference/API_UpdateHealthCheck.html#Route53-UpdateHealthCheck-request-Inverted).
    #
    # Charges for a health check still apply when the health check is
    # disabled. For more 			information, see [Amazon Route 53
    # 				Pricing](http://aws.amazon.com/route53/pricing/).
    @disabled : ::Bool? = nil
    define_field_accessors(disabled, ::Bool)

    # The number of child health checks that are associated with a
    # `CALCULATED` 			health that Amazon Route 53 must consider healthy for
    # the `CALCULATED` health 			check to be considered healthy. To specify
    # the child health checks that you want to 			associate with a
    # `CALCULATED` health check, use the 				`ChildHealthChecks` and
    # `ChildHealthCheck` elements.
    #
    # Note the following:
    #
    # - If you specify a number greater than the number of child health
    #   checks, Route 53 always considers this health check to be unhealthy.
    # - If you specify `0`, Route 53 always considers this health check to
    #   be healthy.
    @health_threshold : ::Int32? = nil
    define_field_accessors(health_threshold, ::Int32)

    # A complex type that contains one `ChildHealthCheck` element for each
    # health 			check that you want to associate with a `CALCULATED` health
    # check.
    @child_health_checks : ::Array(::String)? = nil
    define_field_accessors(child_health_checks, ::Array(::String))

    # Specify whether you want Amazon Route 53 to send the value of
    # 				`FullyQualifiedDomainName` to the endpoint in the
    # 				`client_hello` message during `TLS` negotiation. This allows
    # 			the endpoint to respond to `HTTPS` health check requests with the
    # applicable 			SSL/TLS certificate.
    #
    # Some endpoints require that HTTPS requests include the host name in
    # the 				`client_hello` message. If you don't enable SNI, the status of
    # the health 			check will be SSL alert `handshake_failure`. A health
    # check can also have 			that status for other reasons. If SNI is
    # enabled and you're still getting the error, 			check the SSL/TLS
    # configuration on your endpoint and confirm that your certificate is
    # 			valid.
    #
    # The SSL/TLS certificate on your endpoint includes a domain name in the
    # `Common 				Name` field and possibly several more in the `Subject
    # Alternative 				Names` field. One of the domain names in the
    # certificate should match the 			value that you specify for
    # `FullyQualifiedDomainName`. If the endpoint 			responds to the
    # `client_hello` message with a certificate that does not 			include the
    # domain name that you specified in `FullyQualifiedDomainName`, a
    # 			health checker will retry the handshake. In the second attempt, the
    # health checker will 			omit `FullyQualifiedDomainName` from the
    # `client_hello` 			message.
    @enable_sni : ::Bool? = nil
    define_field_accessors(enable_sni, ::Bool)

    # A complex type that contains one `Region` element for each region that
    # you 			want Amazon Route 53 health checkers to check the specified
    # endpoint from.
    @regions : ::Array((AWS::Route53::HealthCheckRegion | ::String))? = nil
    define_field_accessors(regions, ::Array((AWS::Route53::HealthCheckRegion | ::String)))

    # A complex type that identifies the CloudWatch alarm that you want
    # Amazon Route 53 			health checkers to use to determine whether the
    # specified health check is 			healthy.
    @alarm_identifier : AWS::Route53::AlarmIdentifier? = nil
    define_field_accessors(alarm_identifier, AWS::Route53::AlarmIdentifier)

    # When CloudWatch has insufficient data about the metric to determine
    # the alarm state, 			the status that you want Amazon Route 53 to assign
    # to the health check:
    #
    # - `Healthy`: Route 53 considers the health check to be healthy.
    # - `Unhealthy`: Route 53 considers the health check to be unhealthy.
    # - `LastKnownStatus`: By default, Route 53 uses the status of the
    #   health check from the last time CloudWatch had sufficient data to
    #   determine the alarm state. For new health checks that have no last
    #   known status, the status for the health check is healthy.
    @insufficient_data_health_status : (AWS::Route53::InsufficientDataHealthStatus | ::String)? = nil
    define_field_accessors(insufficient_data_health_status, (AWS::Route53::InsufficientDataHealthStatus | ::String))

    # A complex type that contains one `ResettableElementName` element for
    # each 			element that you want to reset to the default value. Valid
    # values for 				`ResettableElementName` include the following:
    #
    # - `ChildHealthChecks`: Amazon Route 53 resets
    #   [ChildHealthChecks](https://docs.aws.amazon.com/Route53/latest/APIReference/API_HealthCheckConfig.html#Route53-Type-HealthCheckConfig-ChildHealthChecks)
    #   to null.
    # - `FullyQualifiedDomainName`: Route 53 resets
    #   [FullyQualifiedDomainName](https://docs.aws.amazon.com/Route53/latest/APIReference/API_UpdateHealthCheck.html#Route53-UpdateHealthCheck-request-FullyQualifiedDomainName).
    #   to null.
    # - `Regions`: Route 53 resets the
    #   [Regions](https://docs.aws.amazon.com/Route53/latest/APIReference/API_HealthCheckConfig.html#Route53-Type-HealthCheckConfig-Regions)
    #   list to the default set of regions.
    # - `ResourcePath`: Route 53 resets
    #   [ResourcePath](https://docs.aws.amazon.com/Route53/latest/APIReference/API_HealthCheckConfig.html#Route53-Type-HealthCheckConfig-ResourcePath)
    #   to null.
    @reset_elements : ::Array((AWS::Route53::ResettableElementName | ::String))? = nil
    define_field_accessors(reset_elements, ::Array((AWS::Route53::ResettableElementName | ::String)))

    # The ID of the health check source from which Route 53 sends requests
    # to the endpoint. Applies only to health checks that have an
    # `EndpointType` of `PRIVATE`. The health check source must be in the
    # same account and have a status of `CREATE_COMPLETED`.
    #
    # Each health check source supports a limited number of active health
    # checks. If you reach that limit, specify a different health check
    # source.
    @health_check_source_id : ::String? = nil
    define_field_accessors(health_check_source_id, ::String)

    def initialize(
      @health_check_id : ::String? = nil,
      @health_check_version : ::Int64? = nil,
      @ip_address : ::String? = nil,
      @port : ::Int32? = nil,
      @resource_path : ::String? = nil,
      @fully_qualified_domain_name : ::String? = nil,
      @search_string : ::String? = nil,
      @failure_threshold : ::Int32? = nil,
      @inverted : ::Bool? = nil,
      @disabled : ::Bool? = nil,
      @health_threshold : ::Int32? = nil,
      @child_health_checks : ::Array(::String)? = nil,
      @enable_sni : ::Bool? = nil,
      @regions : ::Array((AWS::Route53::HealthCheckRegion | ::String))? = nil,
      @alarm_identifier : AWS::Route53::AlarmIdentifier? = nil,
      @insufficient_data_health_status : (AWS::Route53::InsufficientDataHealthStatus | ::String)? = nil,
      @reset_elements : ::Array((AWS::Route53::ResettableElementName | ::String))? = nil,
      @health_check_source_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UpdateHealthCheckRequest", "health_check_id") if @health_check_id.nil?
      @alarm_identifier.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "UpdateHealthCheckRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check_version.try do |__value|
          builder.element("HealthCheckVersion") { builder.text(__value.to_s) }
        end
        @ip_address.try do |__value|
          builder.element("IPAddress") { builder.text(__value.to_s) }
        end
        @port.try do |__value|
          builder.element("Port") { builder.text(__value.to_s) }
        end
        @resource_path.try do |__value|
          builder.element("ResourcePath") { builder.text(__value.to_s) }
        end
        @fully_qualified_domain_name.try do |__value|
          builder.element("FullyQualifiedDomainName") { builder.text(__value.to_s) }
        end
        @search_string.try do |__value|
          builder.element("SearchString") { builder.text(__value.to_s) }
        end
        @failure_threshold.try do |__value|
          builder.element("FailureThreshold") { builder.text(__value.to_s) }
        end
        @inverted.try do |__value|
          builder.element("Inverted") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @disabled.try do |__value|
          builder.element("Disabled") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @health_threshold.try do |__value|
          builder.element("HealthThreshold") { builder.text(__value.to_s) }
        end
        @child_health_checks.try do |__list|
          builder.element("ChildHealthChecks") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("ChildHealthCheck") { builder.text(__value_1.to_s) }
            end
          end
        end
        @enable_sni.try do |__value|
          builder.element("EnableSNI") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @regions.try do |__list|
          builder.element("Regions") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("Region") { builder.text(__value_1.to_s) }
            end
          end
        end
        @alarm_identifier.try(&.to_xml(builder, "AlarmIdentifier"))
        @insufficient_data_health_status.try do |__value|
          builder.element("InsufficientDataHealthStatus") { builder.text(__value.to_s) }
        end
        @reset_elements.try do |__list|
          builder.element("ResetElements") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("ResettableElementName") { builder.text(__value_1.to_s) }
            end
          end
        end
        @health_check_source_id.try do |__value|
          builder.element("HealthCheckSourceId") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response to the `UpdateHealthCheck`
  # 			request.
  class UpdateHealthCheckResponse
    # **Required.**
    # A complex type that contains the response to an `UpdateHealthCheck`
    # 			request.
    @health_check : AWS::Route53::HealthCheck? = nil
    define_field_accessors(health_check, AWS::Route53::HealthCheck)

    def initialize(
      @health_check : AWS::Route53::HealthCheck? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_health_check : AWS::Route53::HealthCheck? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HealthCheck" then __var_health_check = HealthCheck.from_xml(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_health_check,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @health_check.try(&.to_xml(builder, "HealthCheck"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A request to update the comment for a hosted zone.
  class UpdateHostedZoneCommentRequest
    # **Required.**
    # The ID for the hosted zone that you want to update the comment for.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # The new comment for the hosted zone. If you don't specify a value for
    # 				`Comment`, Amazon Route 53 deletes the existing value of the
    # 				`Comment` element, if any.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @id : ::String? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UpdateHostedZoneCommentRequest", "id") if @id.nil?
    end

    def make_xml_body(root_name : ::String = "UpdateHostedZoneCommentRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response to the
  # `UpdateHostedZoneComment` 			request.
  class UpdateHostedZoneCommentResponse
    # **Required.**
    # A complex type that contains the response to the
    # `UpdateHostedZoneComment` 			request.
    @hosted_zone : AWS::Route53::HostedZone? = nil
    define_field_accessors(hosted_zone, AWS::Route53::HostedZone)

    def initialize(
      @hosted_zone : AWS::Route53::HostedZone? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hosted_zone : AWS::Route53::HostedZone? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "HostedZone" then __var_hosted_zone = HostedZone.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hosted_zone,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone.try(&.to_xml(builder, "HostedZone"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class UpdateHostedZoneFeaturesRequest
    # **Required.**
    # The ID of the hosted zone for which you want to update features. This
    # is the unique identifier for your hosted zone.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # Specifies whether to enable accelerated recovery for the hosted zone.
    # Set to `true` to enable accelerated recovery, or `false` to disable
    # it.
    @enable_accelerated_recovery : ::Bool? = nil
    define_field_accessors(enable_accelerated_recovery, ::Bool)

    # Specifies whether to enable public DNS fallback for the hosted zone.
    # Set to `true` to enable public DNS fallback, or `false` to disable it.
    #
    # Public DNS fallback applies to the entire hosted zone and to all VPCs
    # that are associated with it. To check whether a change has propagated,
    # call `GetHostedZone` and review `PublicDNSFallbackStatus` in the
    # response.
    #
    # Public DNS fallback is supported only for private hosted zones.
    @enable_public_dns_fallback : ::Bool? = nil
    define_field_accessors(enable_public_dns_fallback, ::Bool)

    # Specify the Change Guardrails to turn on or off for the hosted zone.
    # Each entry specifies the name of a guardrail and one of the following
    # statuses:
    #
    # - `ENABLED`: Turns on the guardrail.
    # - `DISABLED`: Turns off the guardrail.
    #
    # Guardrails that aren't in the request keep their current status.
    #
    # You can turn on an optional guardrail only if the tier of the hosted
    # zone offers it. You can't turn off a guardrail that the tier includes,
    # such as `NS_FORMAT_CHECK`. In either case, Route 53 returns an
    # `InvalidInput` error.
    @change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil
    define_field_accessors(change_guardrails, ::Array(AWS::Route53::ChangeGuardrail))

    # Specifies whether to validate the request without changing any
    # features. Route 53 returns the same errors as for a real request, but
    # doesn't change the hosted zone. The default is `false`.
    @dry_run : ::Bool? = nil
    define_field_accessors(dry_run, ::Bool)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @enable_accelerated_recovery : ::Bool? = nil,
      @enable_public_dns_fallback : ::Bool? = nil,
      @change_guardrails : ::Array(AWS::Route53::ChangeGuardrail)? = nil,
      @dry_run : ::Bool? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UpdateHostedZoneFeaturesRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      @change_guardrails.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "UpdateHostedZoneFeaturesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @enable_accelerated_recovery.try do |__value|
          builder.element("EnableAcceleratedRecovery") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @enable_public_dns_fallback.try do |__value|
          builder.element("EnablePublicDNSFallback") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @change_guardrails.try do |__list|
          builder.element("ChangeGuardrails") do
            __list.each do |__item|
              __item.to_xml(builder, "ChangeGuardrail")
            end
          end
        end
        @dry_run.try do |__value|
          builder.element("DryRun") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  class UpdateHostedZoneFeaturesResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class UpdateHostedZoneTierRequest
    # **Required.**
    # Specify the ID of the hosted zone whose tier you want to change.
    @hosted_zone_id : ::String? = nil
    define_field_accessors(hosted_zone_id, ::String)

    # **Required.**
    # Specify the tier to move the hosted zone to. Valid values are the
    # following:
    #
    # - `STANDARD`: The default tier for new hosted zones.
    # - `ADVANCED`: A tier that includes Change History and offers more
    #   optional features.
    @hosted_zone_tier : (AWS::Route53::HostedZoneTier | ::String)? = nil
    define_field_accessors(hosted_zone_tier, (AWS::Route53::HostedZoneTier | ::String))

    # Specifies whether to validate the request without changing the tier.
    # Route 53 returns the same errors as for a real request, but doesn't
    # change the hosted zone. The default is `false`.
    @dry_run : ::Bool? = nil
    define_field_accessors(dry_run, ::Bool)

    def initialize(
      @hosted_zone_id : ::String? = nil,
      @hosted_zone_tier : (AWS::Route53::HostedZoneTier | ::String)? = nil,
      @dry_run : ::Bool? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UpdateHostedZoneTierRequest", "hosted_zone_id") if @hosted_zone_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("UpdateHostedZoneTierRequest", "hosted_zone_tier") if @hosted_zone_tier.nil?
    end

    def make_xml_body(root_name : ::String = "UpdateHostedZoneTierRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hosted_zone_tier.try do |__value|
          builder.element("HostedZoneTier") { builder.text(__value.to_s) }
        end
        @dry_run.try do |__value|
          builder.element("DryRun") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  class UpdateHostedZoneTierResponse
    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  # A complex type that contains information about the traffic policy that
  # you want to 			update the comment for.
  class UpdateTrafficPolicyCommentRequest
    # **Required.**
    # The value of `Id` for the traffic policy that you want to update the
    # 			comment for.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The value of `Version` for the traffic policy that you want to update
    # the 			comment for.
    @version : ::Int32? = nil
    define_field_accessors(version, ::Int32)

    # **Required.**
    # The new comment for the specified traffic policy and version.
    @comment : ::String? = nil
    define_field_accessors(comment, ::String)

    def initialize(
      @id : ::String? = nil,
      @version : ::Int32? = nil,
      @comment : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyCommentRequest", "id") if @id.nil?
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyCommentRequest", "version") if @version.nil?
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyCommentRequest", "comment") if @comment.nil?
    end

    def make_xml_body(root_name : ::String = "UpdateTrafficPolicyCommentRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @comment.try do |__value|
          builder.element("Comment") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains the response information for the traffic
  # policy.
  class UpdateTrafficPolicyCommentResponse
    # **Required.**
    # A complex type that contains settings for the specified traffic
    # policy.
    @traffic_policy : AWS::Route53::TrafficPolicy? = nil
    define_field_accessors(traffic_policy, AWS::Route53::TrafficPolicy)

    def initialize(
      @traffic_policy : AWS::Route53::TrafficPolicy? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy : AWS::Route53::TrafficPolicy? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicy" then __var_traffic_policy = TrafficPolicy.from_xml(reader)
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy.try(&.to_xml(builder, "TrafficPolicy"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # A complex type that contains information about the resource record sets
  # that you want 			to update based on a specified traffic policy instance.
  class UpdateTrafficPolicyInstanceRequest
    # **Required.**
    # The ID of the traffic policy instance that you want to update.
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    # **Required.**
    # The TTL that you want Amazon Route 53 to assign to all of the updated
    # resource record 			sets.
    @ttl : ::Int64? = nil
    define_field_accessors(ttl, ::Int64)

    # **Required.**
    # The ID of the traffic policy that you want Amazon Route 53 to use to
    # update resource 			record sets for the specified traffic policy
    # instance.
    @traffic_policy_id : ::String? = nil
    define_field_accessors(traffic_policy_id, ::String)

    # **Required.**
    # The version of the traffic policy that you want Amazon Route 53 to use
    # to update 			resource record sets for the specified traffic policy
    # instance.
    @traffic_policy_version : ::Int32? = nil
    define_field_accessors(traffic_policy_version, ::Int32)

    def initialize(
      @id : ::String? = nil,
      @ttl : ::Int64? = nil,
      @traffic_policy_id : ::String? = nil,
      @traffic_policy_version : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyInstanceRequest", "id") if @id.nil?
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyInstanceRequest", "ttl") if @ttl.nil?
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyInstanceRequest", "traffic_policy_id") if @traffic_policy_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("UpdateTrafficPolicyInstanceRequest", "traffic_policy_version") if @traffic_policy_version.nil?
    end

    def make_xml_body(root_name : ::String = "UpdateTrafficPolicyInstanceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @ttl.try do |__value|
          builder.element("TTL") { builder.text(__value.to_s) }
        end
        @traffic_policy_id.try do |__value|
          builder.element("TrafficPolicyId") { builder.text(__value.to_s) }
        end
        @traffic_policy_version.try do |__value|
          builder.element("TrafficPolicyVersion") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # A complex type that contains information about the resource record sets
  # that Amazon 			Route 53 created based on a specified traffic policy.
  class UpdateTrafficPolicyInstanceResponse
    # **Required.**
    # A complex type that contains settings for the updated traffic policy
    # instance.
    @traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil
    define_field_accessors(traffic_policy_instance, AWS::Route53::TrafficPolicyInstance)

    def initialize(
      @traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_traffic_policy_instance : AWS::Route53::TrafficPolicyInstance? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TrafficPolicyInstance" then __var_traffic_policy_instance = TrafficPolicyInstance.from_xml(reader)
        else                              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_traffic_policy_instance,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @traffic_policy_instance.try(&.to_xml(builder, "TrafficPolicyInstance"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  # (Private hosted zones only) A complex type that contains information
  # about an Amazon VPC.
  #
  # If you associate a private hosted zone with an Amazon VPC when you make
  # a
  # 				[CreateHostedZone](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateHostedZone.html)
  # 			request, the following parameters are also required.
  class VPC
    # (Private hosted zones only) The region that an Amazon VPC was created
    # 			in.
    @vpc_region : (AWS::Route53::VPCRegion | ::String)? = nil
    define_field_accessors(vpc_region, (AWS::Route53::VPCRegion | ::String))

    @vpc_id : ::String? = nil
    define_field_accessors(vpc_id, ::String)

    def initialize(
      @vpc_region : (AWS::Route53::VPCRegion | ::String)? = nil,
      @vpc_id : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "VPC") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_vpc_region : (AWS::Route53::VPCRegion | ::String)? = nil
      __var_vpc_id : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "VPCRegion" then __var_vpc_region = (__enum_v = AWS::Core::XML.read_text(reader); VPCRegion.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(VPCRegion, __enum_v))
        when "VPCId"     then __var_vpc_id = AWS::Core::XML.read_text(reader)
        else                  AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_vpc_region,
        __var_vpc_id,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "https://route53.amazonaws.com/doc/2013-04-01/" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @vpc_region.try do |__value|
          builder.element("VPCRegion") { builder.text(__value.to_s) }
        end
        @vpc_id.try do |__value|
          builder.element("VPCId") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class VPCAssociationAuthorizationNotFoundPayload
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The VPC that you specified is not authorized to be associated with the
  # hosted 			zone.
  class VPCAssociationAuthorizationNotFound < ServiceError
    getter payload : VPCAssociationAuthorizationNotFoundPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = VPCAssociationAuthorizationNotFoundPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = VPCAssociationAuthorizationNotFoundPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = VPCAssociationAuthorizationNotFoundPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "VPCAssociationAuthorizationNotFound",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : VPCAssociationAuthorizationNotFoundPayload = VPCAssociationAuthorizationNotFoundPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class VPCAssociationNotFoundPayload
    # The specified VPC or hosted zone weren't found.
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # The specified VPC and hosted zone are not currently associated.
  class VPCAssociationNotFound < ServiceError
    getter payload : VPCAssociationNotFoundPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = VPCAssociationNotFoundPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = VPCAssociationNotFoundPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = VPCAssociationNotFoundPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "VPCAssociationNotFound",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : VPCAssociationNotFoundPayload = VPCAssociationNotFoundPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53::VPCRegion, VPCRegion,
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {EuWest3, "eu-west-3", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuCentral2, "eu-central-2", ""},
    {ApEast1, "ap-east-1", ""},
    {MeSouth1, "me-south-1", ""},
    {UsGovWest1, "us-gov-west-1", ""},
    {UsGovEast1, "us-gov-east-1", ""},
    {UsIsoEast1, "us-iso-east-1", ""},
    {UsIsoWest1, "us-iso-west-1", ""},
    {UsIsobEast1, "us-isob-east-1", ""},
    {MeCentral1, "me-central-1", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApSouth2, "ap-south-2", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {EuNorth1, "eu-north-1", ""},
    {SaEast1, "sa-east-1", ""},
    {CaCentral1, "ca-central-1", ""},
    {CnNorth1, "cn-north-1", ""},
    {CnNorthwest1, "cn-northwest-1", ""},
    {AfSouth1, "af-south-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {EuSouth2, "eu-south-2", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {IlCentral1, "il-central-1", ""},
    {CaWest1, "ca-west-1", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {MxCentral1, "mx-central-1", ""},
    {UsIsofSouth1, "us-isof-south-1", ""},
    {UsIsofEast1, "us-isof-east-1", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {ApEast2, "ap-east-2", ""},
    {EuIsoeWest1, "eu-isoe-west-1", ""},
    {ApSoutheast6, "ap-southeast-6", ""},
    {UsIsobWest1, "us-isob-west-1", ""},
    {EuscDeEast1, "eusc-de-east-1", ""},
    {SaWest1, "sa-west-1", ""},
  )
end
