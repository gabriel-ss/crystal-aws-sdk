require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceCommerceAnalytics
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("MarketplaceCommerceAnalytics20150701", "marketplacecommerceanalytics", "1.1", config, sdk_id: "Marketplace Commerce Analytics")
    end

    # Given a data set type and data set publication date, asynchronously
    # publishes the requested data set to the specified S3 bucket and
    # notifies the specified SNS topic once the data is available. Returns a
    # unique request identifier that can be used to correlate requests with
    # notifications from the SNS topic. Data sets will be published in
    # comma-separated values (CSV) format with the file name
    # {data_set_type}_YYYY-MM-DD.csv. If a file with the same name already
    # exists (e.g. if the same data set is requested twice), the original
    # file will be overwritten by the new file. Requires a Role with an
    # attached permissions policy providing Allow permissions for the
    # following actions: s3:PutObject, s3:GetBucketLocation,
    # sns:GetTopicAttributes, sns:Publish, iam:GetRolePolicy.
    json_operation generate_data_set, "GenerateDataSet", ::AWS::MarketplaceCommerceAnalytics::GenerateDataSetRequest, ::AWS::MarketplaceCommerceAnalytics::GenerateDataSetResponse,
      errors: [MarketplaceCommerceAnalyticsException]

    # **Deprecated.** This target has been deprecated. As of December 2022
    # Product Support Connection is no longer supported.
    #
    # *This target has been deprecated.* Given a data set type and a from
    # date, asynchronously publishes the requested customer support data to
    # the specified S3 bucket and notifies the specified SNS topic once the
    # data is available. Returns a unique request identifier that can be
    # used to correlate requests with notifications from the SNS topic. Data
    # sets will be published in comma-separated values (CSV) format with the
    # file name {data_set_type}_YYYY-MM-DD'T'HH-mm-ss'Z'.csv. If a file with
    # the same name already exists (e.g. if the same data set is requested
    # twice), the original file will be overwritten by the new file.
    # Requires a Role with an attached permissions policy providing Allow
    # permissions for the following actions: s3:PutObject,
    # s3:GetBucketLocation, sns:GetTopicAttributes, sns:Publish,
    # iam:GetRolePolicy.
    @[Deprecated("This target has been deprecated. As of December 2022 Product Support Connection is no longer supported.")]
    json_operation start_support_data_export, "StartSupportDataExport", ::AWS::MarketplaceCommerceAnalytics::StartSupportDataExportRequest, ::AWS::MarketplaceCommerceAnalytics::StartSupportDataExportResponse,
      errors: [MarketplaceCommerceAnalyticsException]

    OPERATIONS = {
      {name: :generate_data_set, input: GenerateDataSetRequest, output: GenerateDataSetResponse, kind: :request},
      {name: :start_support_data_export, input: StartSupportDataExportRequest, output: StartSupportDataExportResponse, kind: :request},
    }
  end
end
