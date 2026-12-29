require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceCommerceAnalytics
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCommerceAnalytics::DataSetType, DataSetType,
    {CustomerSubscriberHourlyMonthlySubscriptions, "customer_subscriber_hourly_monthly_subscriptions", ""},
    {CustomerSubscriberAnnualSubscriptions, "customer_subscriber_annual_subscriptions", ""},
    {DailyBusinessUsageByInstanceType, "daily_business_usage_by_instance_type", ""},
    {DailyBusinessFees, "daily_business_fees", ""},
    {DailyBusinessFreeTrialConversions, "daily_business_free_trial_conversions", ""},
    {DailyBusinessNewInstances, "daily_business_new_instances", ""},
    {DailyBusinessNewProductSubscribers, "daily_business_new_product_subscribers", ""},
    {DailyBusinessCanceledProductSubscribers, "daily_business_canceled_product_subscribers", ""},
    {MonthlyRevenueBillingAndRevenueData, "monthly_revenue_billing_and_revenue_data", ""},
    {MonthlyRevenueAnnualSubscriptions, "monthly_revenue_annual_subscriptions", ""},
    {MonthlyRevenueFieldDemonstrationUsage, "monthly_revenue_field_demonstration_usage", ""},
    {MonthlyRevenueFlexiblePaymentSchedule, "monthly_revenue_flexible_payment_schedule", ""},
    {DisbursedAmountByProduct, "disbursed_amount_by_product", ""},
    {DisbursedAmountByProductWithUncollectedFunds, "disbursed_amount_by_product_with_uncollected_funds", ""},
    {DisbursedAmountByInstanceHours, "disbursed_amount_by_instance_hours", ""},
    {DisbursedAmountByCustomerGeo, "disbursed_amount_by_customer_geo", ""},
    {DisbursedAmountByAgeOfUncollectedFunds, "disbursed_amount_by_age_of_uncollected_funds", ""},
    {DisbursedAmountByAgeOfDisbursedFunds, "disbursed_amount_by_age_of_disbursed_funds", ""},
    {DisbursedAmountByAgeOfPastDueFunds, "disbursed_amount_by_age_of_past_due_funds", ""},
    {DisbursedAmountByUncollectedFundsBreakdown, "disbursed_amount_by_uncollected_funds_breakdown", ""},
    {CustomerProfileByIndustry, "customer_profile_by_industry", ""},
    {CustomerProfileByRevenue, "customer_profile_by_revenue", ""},
    {CustomerProfileByGeography, "customer_profile_by_geography", ""},
    {SalesCompensationBilledRevenue, "sales_compensation_billed_revenue", ""},
    {UsSalesAndUseTaxRecords, "us_sales_and_use_tax_records", ""},
  )

  # Container for the parameters to the GenerateDataSet operation.
  class GenerateDataSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The desired data set type.
    #
    # - **customer_subscriber_hourly_monthly_subscriptions** From 2017-09-15
    #   to present: Available daily by 24:00 UTC.
    # - **customer_subscriber_annual_subscriptions** From 2017-09-15 to
    #   present: Available daily by 24:00 UTC.
    # - **daily_business_usage_by_instance_type** From 2017-09-15 to
    #   present: Available daily by 24:00 UTC.
    # - **daily_business_fees** From 2017-09-15 to present: Available daily
    #   by 24:00 UTC.
    # - **daily_business_free_trial_conversions** From 2017-09-15 to
    #   present: Available daily by 24:00 UTC.
    # - **daily_business_new_instances** From 2017-09-15 to present:
    #   Available daily by 24:00 UTC.
    # - **daily_business_new_product_subscribers** From 2017-09-15 to
    #   present: Available daily by 24:00 UTC.
    # - **daily_business_canceled_product_subscribers** From 2017-09-15 to
    #   present: Available daily by 24:00 UTC.
    # - **monthly_revenue_billing_and_revenue_data** From 2017-09-15 to
    #   present: Available monthly on the 15th day of the month by 24:00
    #   UTC. Data includes metered transactions (e.g. hourly) from one month
    #   prior.
    # - **monthly_revenue_annual_subscriptions** From 2017-09-15 to present:
    #   Available monthly on the 15th day of the month by 24:00 UTC. Data
    #   includes up-front software charges (e.g. annual) from one month
    #   prior.
    # - **monthly_revenue_field_demonstration_usage** From 2018-03-15 to
    #   present: Available monthly on the 15th day of the month by 24:00
    #   UTC.
    # - **monthly_revenue_flexible_payment_schedule** From 2018-11-15 to
    #   present: Available monthly on the 15th day of the month by 24:00
    #   UTC.
    # - **disbursed_amount_by_product** From 2017-09-15 to present:
    #   Available every 30 days by 24:00 UTC.
    # - **disbursed_amount_by_instance_hours** From 2017-09-15 to present:
    #   Available every 30 days by 24:00 UTC.
    # - **disbursed_amount_by_customer_geo** From 2017-09-15 to present:
    #   Available every 30 days by 24:00 UTC.
    # - **disbursed_amount_by_age_of_uncollected_funds** From 2017-09-15 to
    #   present: Available every 30 days by 24:00 UTC.
    # - **disbursed_amount_by_age_of_disbursed_funds** From 2017-09-15 to
    #   present: Available every 30 days by 24:00 UTC.
    # - **disbursed_amount_by_age_of_past_due_funds** From 2018-04-07 to
    #   present: Available every 30 days by 24:00 UTC.
    # - **disbursed_amount_by_uncollected_funds_breakdown** From 2019-10-04
    #   to present: Available every 30 days by 24:00 UTC.
    # - **sales_compensation_billed_revenue** From 2017-09-15 to present:
    #   Available monthly on the 15th day of the month by 24:00 UTC. Data
    #   includes metered transactions (e.g. hourly) from one month prior,
    #   and up-front software charges (e.g. annual) from one month prior.
    # - **us_sales_and_use_tax_records** From 2017-09-15 to present:
    #   Available monthly on the 15th day of the month by 24:00 UTC.
    # - **disbursed_amount_by_product_with_uncollected_funds** This data set
    #   is deprecated. Download related reports from AMMP instead!
    # - **customer_profile_by_industry** This data set is deprecated.
    #   Download related reports from AMMP instead!
    # - **customer_profile_by_revenue** This data set is deprecated.
    #   Download related reports from AMMP instead!
    # - **customer_profile_by_geography** This data set is deprecated.
    #   Download related reports from AMMP instead!
    member data_set_type : (AWS::MarketplaceCommerceAnalytics::DataSetType | ::String), "dataSetType", converter: AWS::MarketplaceCommerceAnalytics::Converters::DataSetType, required: true

    # **Required.**
    # The date a data set was published. For daily data sets, provide a date
    # with day-level granularity for the desired day. For monthly data sets
    # except those with prefix disbursed_amount, provide a date with
    # month-level granularity for the desired month (the day value will be
    # ignored). For data sets with prefix disbursed_amount, provide a date
    # with day-level granularity for the desired day. For these data sets we
    # will look backwards in time over the range of 31 days until the first
    # data set is found (the latest one).
    member data_set_publication_date : ::Time, "dataSetPublicationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Role with an attached
    # permissions policy to interact with the provided AWS services.
    member role_name_arn : ::String, "roleNameArn", required: true

    # **Required.**
    # The name (friendly name, not ARN) of the destination S3 bucket.
    member destination_s3_bucket_name : ::String, "destinationS3BucketName", required: true

    # (Optional) The desired S3 prefix for the published data set, similar
    # to a directory path in standard file systems. For example, if given
    # the bucket name "mybucket" and the prefix "myprefix/mydatasets", the
    # output file "outputfile" would be published to
    # "s3://mybucket/myprefix/mydatasets/outputfile". If the prefix
    # directory structure does not exist, it will be created. If no prefix
    # is provided, the data set will be published to the S3 bucket root.
    member destination_s3_prefix : ::String, "destinationS3Prefix"

    # **Required.**
    # Amazon Resource Name (ARN) for the SNS Topic that will be notified
    # when the data set has been published or if an error has occurred.
    member sns_topic_arn : ::String, "snsTopicArn", required: true

    # (Optional) Key-value pairs which will be returned, unmodified, in the
    # Amazon SNS notification message and the data set metadata file. These
    # key-value pairs can be used to correlated responses with tracking
    # information from other systems.
    member customer_defined_values : ::Hash(::String, ::String), "customerDefinedValues"

    define_shape_methods
  end

  # Container for the result of the GenerateDataSet operation.
  class GenerateDataSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier representing a specific request to the
    # GenerateDataSet operation. This identifier can be used to correlate a
    # request with notifications from the SNS topic.
    member data_set_request_id : ::String, "dataSetRequestId"

    define_shape_methods
  end

  struct MarketplaceCommerceAnalyticsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This message describes details of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when an internal service error occurs.
  class MarketplaceCommerceAnalyticsException < ServiceError
    json_error MarketplaceCommerceAnalyticsExceptionPayload, message: message, message_key: "message"
  end

  # **Deprecated.** This target has been deprecated. As of December 2022
  # Product Support Connection is no longer supported.
  #
  # *This target has been deprecated.* Container for the parameters to the
  # StartSupportDataExport operation.
  class StartSupportDataExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # *This target has been deprecated.* Specifies the data set type to be
    # written to the output csv file. The data set types
    # customer_support_contacts_data and test_customer_support_contacts_data
    # both result in a csv file containing the following fields: Product Id,
    # Product Code, Customer Guid, Subscription Guid, Subscription Start
    # Date, Organization, AWS Account Id, Given Name, Surname, Telephone
    # Number, Email, Title, Country Code, ZIP Code, Operation Type, and
    # Operation Time.
    #
    # - *customer_support_contacts_data* Customer support contact data. The
    #   data set will contain all changes (Creates, Updates, and Deletes) to
    #   customer support contact data from the date specified in the
    #   from_date parameter.
    # - *test_customer_support_contacts_data* An example data set containing
    #   static test data in the same format as
    #   customer_support_contacts_data
    member data_set_type : (AWS::MarketplaceCommerceAnalytics::SupportDataSetType | ::String), "dataSetType", converter: AWS::MarketplaceCommerceAnalytics::Converters::SupportDataSetType, required: true

    # **Required.**
    # *This target has been deprecated.* The start date from which to
    # retrieve the data set in UTC. This parameter only affects the
    # customer_support_contacts_data data set type.
    member from_date : ::Time, "fromDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # *This target has been deprecated.* The Amazon Resource Name (ARN) of
    # the Role with an attached permissions policy to interact with the
    # provided AWS services.
    member role_name_arn : ::String, "roleNameArn", required: true

    # **Required.**
    # *This target has been deprecated.* The name (friendly name, not ARN)
    # of the destination S3 bucket.
    member destination_s3_bucket_name : ::String, "destinationS3BucketName", required: true

    # *This target has been deprecated.* (Optional) The desired S3 prefix
    # for the published data set, similar to a directory path in standard
    # file systems. For example, if given the bucket name "mybucket" and the
    # prefix "myprefix/mydatasets", the output file "outputfile" would be
    # published to "s3://mybucket/myprefix/mydatasets/outputfile". If the
    # prefix directory structure does not exist, it will be created. If no
    # prefix is provided, the data set will be published to the S3 bucket
    # root.
    member destination_s3_prefix : ::String, "destinationS3Prefix"

    # **Required.**
    # *This target has been deprecated.* Amazon Resource Name (ARN) for the
    # SNS Topic that will be notified when the data set has been published
    # or if an error has occurred.
    member sns_topic_arn : ::String, "snsTopicArn", required: true

    # *This target has been deprecated.* (Optional) Key-value pairs which
    # will be returned, unmodified, in the Amazon SNS notification message
    # and the data set metadata file.
    member customer_defined_values : ::Hash(::String, ::String), "customerDefinedValues"

    define_shape_methods
  end

  # **Deprecated.** This target has been deprecated. As of December 2022
  # Product Support Connection is no longer supported.
  #
  # *This target has been deprecated.* Container for the result of the
  # StartSupportDataExport operation.
  class StartSupportDataExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # *This target has been deprecated.* A unique identifier representing a
    # specific request to the StartSupportDataExport operation. This
    # identifier can be used to correlate a request with notifications from
    # the SNS topic.
    member data_set_request_id : ::String, "dataSetRequestId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCommerceAnalytics::SupportDataSetType, SupportDataSetType,
    {CustomerSupportContactsData, "customer_support_contacts_data", ""},
    {TestCustomerSupportContactsData, "test_customer_support_contacts_data", ""},
  )
end
