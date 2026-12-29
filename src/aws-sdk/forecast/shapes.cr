require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Forecast
  # Defines the modifications that you are making to an attribute for a
  # what-if forecast. For example, you can use this operation to create a
  # what-if forecast that investigates a 10% off sale on all shoes. To do
  # this, you specify `"AttributeName": "shoes"`, `"Operation": "MULTIPLY"`,
  # and `"Value": "0.90"`. Pair this operation with the TimeSeriesCondition
  # operation within the
  # CreateWhatIfForecastRequest$TimeSeriesTransformations operation to
  # define a subset of attribute items that are modified.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The related time series that you are modifying. This value is case
    # insensitive.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The operation that is applied to the provided attribute. Operations
    # include:
    #
    # - `ADD` - adds `Value` to all rows of `AttributeName`.
    # - `SUBTRACT` - subtracts `Value` from all rows of `AttributeName`.
    # - `MULTIPLY` - multiplies all rows of `AttributeName` by `Value`.
    # - `DIVIDE` - divides all rows of `AttributeName` by `Value`.
    member operation : (AWS::Forecast::Operation | ::String), "Operation", converter: AWS::Forecast::Converters::Operation, required: true

    # **Required.**
    # The value that is applied for the chosen `Operation`.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Describes an additional dataset. This object is part of the DataConfig
  # object. Forecast supports the Weather Index and Holidays additional
  # datasets.
  #
  # **Weather Index**
  #
  # The Amazon Forecast Weather Index is a built-in dataset that
  # incorporates historical and projected weather information into your
  # model. The Weather Index supplements your datasets with over two years
  # of historical weather data and up to 14 days of projected weather data.
  # For more information, see [Amazon Forecast Weather
  # Index](https://docs.aws.amazon.com/forecast/latest/dg/weather.html).
  #
  # **Holidays**
  #
  # Holidays is a built-in dataset that incorporates national holiday
  # information into your model. It provides native support for the holiday
  # calendars of 66 countries. To view the holiday calendars, refer to the
  # [Jollyday](http://jollyday.sourceforge.net/data.html) library. For more
  # information, see [Holidays
  # Featurization](https://docs.aws.amazon.com/forecast/latest/dg/holidays.html).
  class AdditionalDataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the additional dataset. Valid names: `"holiday"` and
    # `"weather"`.
    member name : ::String, "Name", required: true

    # **Weather Index**
    #
    # To enable the Weather Index, do not specify a value for
    # `Configuration`.
    #
    # **Holidays**
    #
    # **Holidays**
    #
    # To enable Holidays, set `CountryCode` to one of the following
    # two-letter country codes:
    #
    # - "AL" - ALBANIA
    # - "AR" - ARGENTINA
    # - "AT" - AUSTRIA
    # - "AU" - AUSTRALIA
    # - "BA" - BOSNIA HERZEGOVINA
    # - "BE" - BELGIUM
    # - "BG" - BULGARIA
    # - "BO" - BOLIVIA
    # - "BR" - BRAZIL
    # - "BY" - BELARUS
    # - "CA" - CANADA
    # - "CL" - CHILE
    # - "CO" - COLOMBIA
    # - "CR" - COSTA RICA
    # - "HR" - CROATIA
    # - "CZ" - CZECH REPUBLIC
    # - "DK" - DENMARK
    # - "EC" - ECUADOR
    # - "EE" - ESTONIA
    # - "ET" - ETHIOPIA
    # - "FI" - FINLAND
    # - "FR" - FRANCE
    # - "DE" - GERMANY
    # - "GR" - GREECE
    # - "HU" - HUNGARY
    # - "IS" - ICELAND
    # - "IN" - INDIA
    # - "IE" - IRELAND
    # - "IT" - ITALY
    # - "JP" - JAPAN
    # - "KZ" - KAZAKHSTAN
    # - "KR" - KOREA
    # - "LV" - LATVIA
    # - "LI" - LIECHTENSTEIN
    # - "LT" - LITHUANIA
    # - "LU" - LUXEMBOURG
    # - "MK" - MACEDONIA
    # - "MT" - MALTA
    # - "MX" - MEXICO
    # - "MD" - MOLDOVA
    # - "ME" - MONTENEGRO
    # - "NL" - NETHERLANDS
    # - "NZ" - NEW ZEALAND
    # - "NI" - NICARAGUA
    # - "NG" - NIGERIA
    # - "NO" - NORWAY
    # - "PA" - PANAMA
    # - "PY" - PARAGUAY
    # - "PE" - PERU
    # - "PL" - POLAND
    # - "PT" - PORTUGAL
    # - "RO" - ROMANIA
    # - "RU" - RUSSIA
    # - "RS" - SERBIA
    # - "SK" - SLOVAKIA
    # - "SI" - SLOVENIA
    # - "ZA" - SOUTH AFRICA
    # - "ES" - SPAIN
    # - "SE" - SWEDEN
    # - "CH" - SWITZERLAND
    # - "UA" - UKRAINE
    # - "AE" - UNITED ARAB EMIRATES
    # - "US" - UNITED STATES
    # - "UK" - UNITED KINGDOM
    # - "UY" - URUGUAY
    # - "VE" - VENEZUELA
    member configuration : ::Hash(::String, ::Array(::String)), "Configuration"

    define_shape_methods
  end

  # Provides information about the method used to transform attributes.
  #
  # The following is an example using the RETAIL domain:
  #
  # `{`
  #
  # `"AttributeName": "demand",`
  #
  # `"Transformations": {"aggregation": "sum", "middlefill": "zero",
  # "backfill": "zero"}`
  #
  # `}`
  class AttributeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute as specified in the schema. Amazon Forecast
    # supports the target field of the target time series and the related
    # time series datasets. For example, for the RETAIL domain, the target
    # is `demand`.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The method parameters (key-value pairs), which are a map of override
    # parameters. Specify these parameters to override the default values.
    # Related Time Series attributes do not accept aggregation parameters.
    #
    # The following list shows the parameters and their valid values for the
    # "filling" featurization method for a **Target Time Series** dataset.
    # Default values are bolded.
    #
    # - `aggregation`: **sum**, `avg`, `first`, `min`, `max`
    # - `frontfill`: **none**
    # - `middlefill`: **zero**, `nan` (not a number), `value`, `median`,
    #   `mean`, `min`, `max`
    # - `backfill`: **zero**, `nan`, `value`, `median`, `mean`, `min`, `max`
    #
    # The following list shows the parameters and their valid values for a
    # **Related Time Series** featurization method (there are no defaults):
    #
    # - `middlefill`: `zero`, `value`, `median`, `mean`, `min`, `max`
    # - `backfill`: `zero`, `value`, `median`, `mean`, `min`, `max`
    # - `futurefill`: `zero`, `value`, `median`, `mean`, `min`, `max`
    #
    # To set a filling method to a specific value, set the fill parameter to
    # `value` and define the value in a corresponding `_value` parameter.
    # For example, to set backfilling to a value of 2, include the
    # following: `"backfill": "value"` and `"backfill_value":"2"`.
    member transformations : ::Hash(::String, ::String), "Transformations", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::AttributeType, AttributeType,
    {String, "string", ""},
    {Integer, "integer", ""},
    {Float, "float", ""},
    {Timestamp, "timestamp", ""},
    {Geolocation, "geolocation", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Forecast::AutoMLOverrideStrategy, AutoMLOverrideStrategy,
    {LatencyOptimized, "LatencyOptimized", ""},
    {AccuracyOptimized, "AccuracyOptimized", ""},
  )

  # Metrics you can use as a baseline for comparison purposes. Use these
  # metrics when you interpret monitoring results for an auto predictor.
  class Baseline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The initial [accuracy
    # metrics](https://docs.aws.amazon.com/forecast/latest/dg/metrics.html)
    # for the predictor you are monitoring. Use these metrics as a baseline
    # for comparison purposes as you use your predictor and the metrics
    # change.
    member predictor_baseline : AWS::Forecast::PredictorBaseline, "PredictorBaseline"

    define_shape_methods
  end

  # An individual metric that you can use for comparison as you evaluate
  # your monitoring results.
  class BaselineMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric.
    member name : ::String, "Name"

    # The value for the metric.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Specifies a categorical hyperparameter and it's range of tunable values.
  # This object is part of the ParameterRanges object.
  class CategoricalParameterRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the categorical hyperparameter to tune.
    member name : ::String, "Name", required: true

    # **Required.**
    # A list of the tunable categories for the hyperparameter.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::Condition, Condition,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
  )

  # Specifies a continuous hyperparameter and it's range of tunable values.
  # This object is part of the ParameterRanges object.
  class ContinuousParameterRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the hyperparameter to tune.
    member name : ::String, "Name", required: true

    # **Required.**
    # The maximum tunable value of the hyperparameter.
    member max_value : ::Float64, "MaxValue", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The minimum tunable value of the hyperparameter.
    member min_value : ::Float64, "MinValue", converter: AWS::JSON::Float64Converter, required: true

    # The scale that hyperparameter tuning uses to search the hyperparameter
    # range. Valid values:
    #
    # Auto
    #
    # Amazon Forecast hyperparameter tuning chooses the best scale for the
    # hyperparameter.
    #
    # Linear
    #
    # Hyperparameter tuning searches the values in the hyperparameter range
    # by using a linear scale.
    #
    # Logarithmic
    #
    # Hyperparameter tuning searches the values in the hyperparameter range
    # by using a logarithmic scale.
    #
    # Logarithmic scaling works only for ranges that have values greater
    # than 0.
    #
    # ReverseLogarithmic
    #
    # hyperparameter tuning searches the values in the hyperparameter range
    # by using a reverse logarithmic scale.
    #
    # Reverse logarithmic scaling works only for ranges that are entirely
    # within the range 0
    #
    # For information about choosing a hyperparameter scale, see
    # [Hyperparameter
    # Scaling](http://docs.aws.amazon.com/sagemaker/latest/dg/automatic-model-tuning-define-ranges.html#scaling-type).
    # One of the following values:
    member scaling_type : (AWS::Forecast::ScalingType | ::String), "ScalingType", converter: AWS::Forecast::Converters::ScalingType

    define_shape_methods
  end

  class CreateAutoPredictorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique name for the predictor
    member predictor_name : ::String, "PredictorName", required: true

    # The number of time-steps that the model predicts. The forecast horizon
    # is also called the prediction length.
    #
    # The maximum forecast horizon is the lesser of 500 time-steps or 1/4 of
    # the TARGET_TIME_SERIES dataset length. If you are retraining an
    # existing AutoPredictor, then the maximum forecast horizon is the
    # lesser of 500 time-steps or 1/3 of the TARGET_TIME_SERIES dataset
    # length.
    #
    # If you are upgrading to an AutoPredictor or retraining an existing
    # AutoPredictor, you cannot update the forecast horizon parameter. You
    # can meet this requirement by providing longer time-series in the
    # dataset.
    member forecast_horizon : ::Int32, "ForecastHorizon"

    # The forecast types used to train a predictor. You can specify up to
    # five forecast types. Forecast types can be quantiles from 0.01 to
    # 0.99, by increments of 0.01 or higher. You can also specify the mean
    # forecast with `mean`.
    member forecast_types : ::Array(::String), "ForecastTypes"

    # An array of dimension (field) names that specify how to group the
    # generated forecast.
    #
    # For example, if you are generating forecasts for item sales across all
    # your stores, and your dataset contains a `store_id` field, you would
    # specify `store_id` as a dimension to group sales forecasts for each
    # store.
    member forecast_dimensions : ::Array(::String), "ForecastDimensions"

    # The frequency of predictions in a forecast.
    #
    # Valid intervals are an integer followed by Y (Year), M (Month), W
    # (Week), D (Day), H (Hour), and min (Minute). For example, "1D"
    # indicates every day and "15min" indicates every 15 minutes. You cannot
    # specify a value that would overlap with the next larger frequency.
    # That means, for example, you cannot specify a frequency of 60 minutes,
    # because that is equivalent to 1 hour. The valid values for each
    # frequency are the following:
    #
    # - Minute - 1-59
    # - Hour - 1-23
    # - Day - 1-6
    # - Week - 1-4
    # - Month - 1-11
    # - Year - 1
    #
    # Thus, if you want every other week forecasts, specify "2W". Or, if you
    # want quarterly forecasts, you specify "3M".
    #
    # The frequency must be greater than or equal to the TARGET_TIME_SERIES
    # dataset frequency.
    #
    # When a RELATED_TIME_SERIES dataset is provided, the frequency must be
    # equal to the RELATED_TIME_SERIES dataset frequency.
    member forecast_frequency : ::String, "ForecastFrequency"

    # The data configuration for your dataset group and any additional
    # datasets.
    member data_config : AWS::Forecast::DataConfig, "DataConfig"

    member encryption_config : AWS::Forecast::EncryptionConfig, "EncryptionConfig"

    # The ARN of the predictor to retrain or upgrade. This parameter is only
    # used when retraining or upgrading a predictor. When creating a new
    # predictor, do not specify a value for this parameter.
    #
    # When upgrading or retraining a predictor, only specify values for the
    # `ReferencePredictorArn` and `PredictorName`. The value for
    # `PredictorName` must be a unique predictor name.
    member reference_predictor_arn : ::String, "ReferencePredictorArn"

    # The accuracy metric used to optimize the predictor.
    member optimization_metric : (AWS::Forecast::OptimizationMetric | ::String), "OptimizationMetric", converter: AWS::Forecast::Converters::OptimizationMetric

    # Create an Explainability resource for the predictor.
    member explain_predictor : ::Bool, "ExplainPredictor"

    # Optional metadata to help you categorize and organize your predictors.
    # Each tag consists of a key and an optional value, both of which you
    # define. Tag keys and values are case sensitive.
    #
    # The following restrictions apply to tags:
    #
    # - For each resource, each tag key must be unique and each tag key must
    #   have one value.
    # - Maximum number of tags per resource: 50.
    # - Maximum key length: 128 Unicode characters in UTF-8.
    # - Maximum value length: 256 Unicode characters in UTF-8.
    # - Accepted characters: all letters and numbers, spaces representable
    #   in UTF-8, and + - = . _ : / @. If your tagging schema is used across
    #   other services and resources, the character restrictions of those
    #   services also apply.
    # - Key prefixes cannot include any upper or lowercase combination of
    #   `aws:` or `AWS:`. Values can have this prefix. If a tag value has
    #   `aws` as its prefix but the key does not, Forecast considers it to
    #   be a user tag and will count against the limit of 50 tags. Tags with
    #   only the key prefix of `aws` do not count against your tags per
    #   resource limit. You cannot edit or delete tag keys with this prefix.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The configuration details for predictor monitoring. Provide a name for
    # the monitor resource to enable predictor monitoring.
    #
    # Predictor monitoring allows you to see how your predictor's
    # performance changes over time. For more information, see [Predictor
    # Monitoring](https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring.html).
    member monitor_config : AWS::Forecast::MonitorConfig, "MonitorConfig"

    # The time boundary Forecast uses to align and aggregate any data that
    # doesn't align with your forecast frequency. Provide the unit of time
    # and the time boundary as a key value pair. For more information on
    # specifying a time boundary, see [Specifying a Time
    # Boundary](https://docs.aws.amazon.com/forecast/latest/dg/data-aggregation.html#specifying-time-boundary).
    # If you don't provide a time boundary, Forecast uses a set of [Default
    # Time
    # Boundaries](https://docs.aws.amazon.com/forecast/latest/dg/data-aggregation.html#default-time-boundaries).
    member time_alignment_boundary : AWS::Forecast::TimeAlignmentBoundary, "TimeAlignmentBoundary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " predictor_name="
      @predictor_name.inspect(io)
      io << ", forecast_horizon="
      @forecast_horizon.inspect(io)
      io << ", forecast_types="
      @forecast_types.inspect(io)
      io << ", forecast_dimensions="
      @forecast_dimensions.inspect(io)
      io << ", forecast_frequency="
      @forecast_frequency.inspect(io)
      io << ", data_config="
      @data_config.inspect(io)
      io << ", encryption_config="
      @encryption_config.inspect(io)
      io << ", reference_predictor_arn="
      @reference_predictor_arn.inspect(io)
      io << ", optimization_metric="
      @optimization_metric.inspect(io)
      io << ", explain_predictor="
      @explain_predictor.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", monitor_config="
      @monitor_config.inspect(io)
      io << ", time_alignment_boundary="
      @time_alignment_boundary.inspect(io)
      io << ">"
    end
  end

  class CreateAutoPredictorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the predictor.
    member predictor_arn : ::String, "PredictorArn"

    define_shape_methods
  end

  class CreateDatasetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the dataset group.
    member dataset_group_name : ::String, "DatasetGroupName", required: true

    # **Required.**
    # The domain associated with the dataset group. When you add a dataset
    # to a dataset group, this value and the value specified for the
    # `Domain` parameter of the
    # [CreateDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html)
    # operation must match.
    #
    # The `Domain` and `DatasetType` that you choose determine the fields
    # that must be present in training data that you import to a dataset.
    # For example, if you choose the `RETAIL` domain and
    # `TARGET_TIME_SERIES` as the `DatasetType`, Amazon Forecast requires
    # that `item_id`, `timestamp`, and `demand` fields are present in your
    # data. For more information, see [Dataset
    # groups](https://docs.aws.amazon.com/forecast/latest/dg/howitworks-datasets-groups.html).
    member domain : (AWS::Forecast::Domain | ::String), "Domain", converter: AWS::Forecast::Converters::Domain, required: true

    # An array of Amazon Resource Names (ARNs) of the datasets that you want
    # to include in the dataset group.
    member dataset_arns : ::Array(::String), "DatasetArns"

    # The optional metadata that you apply to the dataset group to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_group_name="
      @dataset_group_name.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", dataset_arns="
      @dataset_arns.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDatasetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset group.
    member dataset_group_arn : ::String, "DatasetGroupArn"

    define_shape_methods
  end

  class CreateDatasetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the dataset import job. We recommend including the
    # current timestamp in the name, for example, `20190721DatasetImport`.
    # This can help you avoid getting a `ResourceAlreadyExistsException`
    # exception.
    member dataset_import_job_name : ::String, "DatasetImportJobName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Forecast dataset that you
    # want to import data to.
    member dataset_arn : ::String, "DatasetArn", required: true

    # **Required.**
    # The location of the training data to import and an Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # data. The training data must be stored in an Amazon S3 bucket.
    #
    # If encryption is used, `DataSource` must include an Key Management
    # Service (KMS) key and the IAM role must allow Amazon Forecast
    # permission to access the key. The KMS key and IAM role must match
    # those specified in the `EncryptionConfig` parameter of the
    # [CreateDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html)
    # operation.
    member data_source : AWS::Forecast::DataSource, "DataSource", required: true

    # The format of timestamps in the dataset. The format that you specify
    # depends on the `DataFrequency` specified when the dataset was created.
    # The following formats are supported
    #
    # - "yyyy-MM-dd" For the following data frequencies: Y, M, W, and D
    # - "yyyy-MM-dd HH:mm:ss" For the following data frequencies: H, 30min,
    #   15min, and 1min; and optionally, for: Y, M, W, and D
    #
    # If the format isn't specified, Amazon Forecast expects the format to
    # be "yyyy-MM-dd HH:mm:ss".
    member timestamp_format : ::String, "TimestampFormat"

    # A single time zone for every item in your dataset. This option is
    # ideal for datasets with all timestamps within a single time zone, or
    # if all timestamps are normalized to a single time zone.
    #
    # Refer to the [Joda-Time
    # API](http://joda-time.sourceforge.net/timezones.html) for a complete
    # list of valid time zone names.
    member time_zone : ::String, "TimeZone"

    # Automatically derive time zone information from the geolocation
    # attribute. This option is ideal for datasets that contain timestamps
    # in multiple time zones and those timestamps are expressed in local
    # time.
    member use_geolocation_for_time_zone : ::Bool, "UseGeolocationForTimeZone"

    # The format of the geolocation attribute. The geolocation attribute can
    # be formatted in one of two ways:
    #
    # - `LAT_LONG` - the latitude and longitude in decimal format (Example:
    #   47.61_-122.33).
    # - `CC_POSTALCODE` (US Only) - the country code (US), followed by the
    #   5-digit ZIP code (Example: US_98121).
    member geolocation_format : ::String, "GeolocationFormat"

    # The optional metadata that you apply to the dataset import job to help
    # you categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The format of the imported data, CSV or PARQUET. The default value is
    # CSV.
    member format : ::String, "Format"

    # Specifies whether the dataset import job is a `FULL` or `INCREMENTAL`
    # import. A `FULL` dataset import replaces all of the existing data with
    # the newly imported data. An `INCREMENTAL` import appends the imported
    # data to the existing data.
    member import_mode : (AWS::Forecast::ImportMode | ::String), "ImportMode", converter: AWS::Forecast::Converters::ImportMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_import_job_name="
      @dataset_import_job_name.inspect(io)
      io << ", dataset_arn="
      @dataset_arn.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", timestamp_format="
      @timestamp_format.inspect(io)
      io << ", time_zone="
      @time_zone.inspect(io)
      io << ", use_geolocation_for_time_zone="
      @use_geolocation_for_time_zone.inspect(io)
      io << ", geolocation_format="
      @geolocation_format.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", format="
      @format.inspect(io)
      io << ", import_mode="
      @import_mode.inspect(io)
      io << ">"
    end
  end

  class CreateDatasetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset import job.
    member dataset_import_job_arn : ::String, "DatasetImportJobArn"

    define_shape_methods
  end

  class CreateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the dataset.
    member dataset_name : ::String, "DatasetName", required: true

    # **Required.**
    # The domain associated with the dataset. When you add a dataset to a
    # dataset group, this value and the value specified for the `Domain`
    # parameter of the
    # [CreateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html)
    # operation must match.
    #
    # The `Domain` and `DatasetType` that you choose determine the fields
    # that must be present in the training data that you import to the
    # dataset. For example, if you choose the `RETAIL` domain and
    # `TARGET_TIME_SERIES` as the `DatasetType`, Amazon Forecast requires
    # `item_id`, `timestamp`, and `demand` fields to be present in your
    # data. For more information, see [Importing
    # datasets](https://docs.aws.amazon.com/forecast/latest/dg/howitworks-datasets-groups.html).
    member domain : (AWS::Forecast::Domain | ::String), "Domain", converter: AWS::Forecast::Converters::Domain, required: true

    # **Required.**
    # The dataset type. Valid values depend on the chosen `Domain`.
    member dataset_type : (AWS::Forecast::DatasetType | ::String), "DatasetType", converter: AWS::Forecast::Converters::DatasetType, required: true

    # The frequency of data collection. This parameter is required for
    # RELATED_TIME_SERIES datasets.
    #
    # Valid intervals are an integer followed by Y (Year), M (Month), W
    # (Week), D (Day), H (Hour), and min (Minute). For example, "1D"
    # indicates every day and "15min" indicates every 15 minutes. You cannot
    # specify a value that would overlap with the next larger frequency.
    # That means, for example, you cannot specify a frequency of 60 minutes,
    # because that is equivalent to 1 hour. The valid values for each
    # frequency are the following:
    #
    # - Minute - 1-59
    # - Hour - 1-23
    # - Day - 1-6
    # - Week - 1-4
    # - Month - 1-11
    # - Year - 1
    #
    # Thus, if you want every other week forecasts, specify "2W". Or, if you
    # want quarterly forecasts, you specify "3M".
    member data_frequency : ::String, "DataFrequency"

    # **Required.**
    # The schema for the dataset. The schema attributes and their order must
    # match the fields in your data. The dataset `Domain` and `DatasetType`
    # that you choose determine the minimum required fields in your training
    # data. For information about the required fields for a specific dataset
    # domain and type, see [Dataset Domains and Dataset
    # Types](https://docs.aws.amazon.com/forecast/latest/dg/howitworks-domains-ds-types.html).
    member schema : AWS::Forecast::Schema, "Schema", required: true

    # An Key Management Service (KMS) key and the Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # key.
    member encryption_config : AWS::Forecast::EncryptionConfig, "EncryptionConfig"

    # The optional metadata that you apply to the dataset to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_name="
      @dataset_name.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", dataset_type="
      @dataset_type.inspect(io)
      io << ", data_frequency="
      @data_frequency.inspect(io)
      io << ", schema="
      @schema.inspect(io)
      io << ", encryption_config="
      @encryption_config.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset.
    member dataset_arn : ::String, "DatasetArn"

    define_shape_methods
  end

  class CreateExplainabilityExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique name for the Explainability export.
    member explainability_export_name : ::String, "ExplainabilityExportName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Explainability to export.
    member explainability_arn : ::String, "ExplainabilityArn", required: true

    # **Required.**
    member destination : AWS::Forecast::DataDestination, "Destination", required: true

    # Optional metadata to help you categorize and organize your resources.
    # Each tag consists of a key and an optional value, both of which you
    # define. Tag keys and values are case sensitive.
    #
    # The following restrictions apply to tags:
    #
    # - For each resource, each tag key must be unique and each tag key must
    #   have one value.
    # - Maximum number of tags per resource: 50.
    # - Maximum key length: 128 Unicode characters in UTF-8.
    # - Maximum value length: 256 Unicode characters in UTF-8.
    # - Accepted characters: all letters and numbers, spaces representable
    #   in UTF-8, and + - = . _ : / @. If your tagging schema is used across
    #   other services and resources, the character restrictions of those
    #   services also apply.
    # - Key prefixes cannot include any upper or lowercase combination of
    #   `aws:` or `AWS:`. Values can have this prefix. If a tag value has
    #   `aws` as its prefix but the key does not, Forecast considers it to
    #   be a user tag and will count against the limit of 50 tags. Tags with
    #   only the key prefix of `aws` do not count against your tags per
    #   resource limit. You cannot edit or delete tag keys with this prefix.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The format of the exported data, CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " explainability_export_name="
      @explainability_export_name.inspect(io)
      io << ", explainability_arn="
      @explainability_arn.inspect(io)
      io << ", destination="
      @destination.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", format="
      @format.inspect(io)
      io << ">"
    end
  end

  class CreateExplainabilityExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the export.
    member explainability_export_arn : ::String, "ExplainabilityExportArn"

    define_shape_methods
  end

  class CreateExplainabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique name for the Explainability.
    member explainability_name : ::String, "ExplainabilityName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Predictor or Forecast used to
    # create the Explainability.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The configuration settings that define the granularity of time series
    # and time points for the Explainability.
    member explainability_config : AWS::Forecast::ExplainabilityConfig, "ExplainabilityConfig", required: true

    member data_source : AWS::Forecast::DataSource, "DataSource"

    member schema : AWS::Forecast::Schema, "Schema"

    # Create an Explainability visualization that is viewable within the
    # Amazon Web Services console.
    member enable_visualization : ::Bool, "EnableVisualization"

    # If `TimePointGranularity` is set to `SPECIFIC`, define the first point
    # for the Explainability.
    #
    # Use the following timestamp format: yyyy-MM-ddTHH:mm:ss (example:
    # 2015-01-01T20:00:00)
    member start_date_time : ::String, "StartDateTime"

    # If `TimePointGranularity` is set to `SPECIFIC`, define the last time
    # point for the Explainability.
    #
    # Use the following timestamp format: yyyy-MM-ddTHH:mm:ss (example:
    # 2015-01-01T20:00:00)
    member end_date_time : ::String, "EndDateTime"

    # Optional metadata to help you categorize and organize your resources.
    # Each tag consists of a key and an optional value, both of which you
    # define. Tag keys and values are case sensitive.
    #
    # The following restrictions apply to tags:
    #
    # - For each resource, each tag key must be unique and each tag key must
    #   have one value.
    # - Maximum number of tags per resource: 50.
    # - Maximum key length: 128 Unicode characters in UTF-8.
    # - Maximum value length: 256 Unicode characters in UTF-8.
    # - Accepted characters: all letters and numbers, spaces representable
    #   in UTF-8, and + - = . _ : / @. If your tagging schema is used across
    #   other services and resources, the character restrictions of those
    #   services also apply.
    # - Key prefixes cannot include any upper or lowercase combination of
    #   `aws:` or `AWS:`. Values can have this prefix. If a tag value has
    #   `aws` as its prefix but the key does not, Forecast considers it to
    #   be a user tag and will count against the limit of 50 tags. Tags with
    #   only the key prefix of `aws` do not count against your tags per
    #   resource limit. You cannot edit or delete tag keys with this prefix.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " explainability_name="
      @explainability_name.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", explainability_config="
      @explainability_config.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", schema="
      @schema.inspect(io)
      io << ", enable_visualization="
      @enable_visualization.inspect(io)
      io << ", start_date_time="
      @start_date_time.inspect(io)
      io << ", end_date_time="
      @end_date_time.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateExplainabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Explainability.
    member explainability_arn : ::String, "ExplainabilityArn"

    define_shape_methods
  end

  class CreateForecastExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the forecast export job.
    member forecast_export_job_name : ::String, "ForecastExportJobName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the forecast that you want to
    # export.
    member forecast_arn : ::String, "ForecastArn", required: true

    # **Required.**
    # The location where you want to save the forecast and an Identity and
    # Access Management (IAM) role that Amazon Forecast can assume to access
    # the location. The forecast must be exported to an Amazon S3 bucket.
    #
    # If encryption is used, `Destination` must include an Key Management
    # Service (KMS) key. The IAM role must allow Amazon Forecast permission
    # to access the key.
    member destination : AWS::Forecast::DataDestination, "Destination", required: true

    # The optional metadata that you apply to the forecast export job to
    # help you categorize and organize them. Each tag consists of a key and
    # an optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The format of the exported data, CSV or PARQUET. The default value is
    # CSV.
    member format : ::String, "Format"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " forecast_export_job_name="
      @forecast_export_job_name.inspect(io)
      io << ", forecast_arn="
      @forecast_arn.inspect(io)
      io << ", destination="
      @destination.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", format="
      @format.inspect(io)
      io << ">"
    end
  end

  class CreateForecastExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the export job.
    member forecast_export_job_arn : ::String, "ForecastExportJobArn"

    define_shape_methods
  end

  class CreateForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the forecast.
    member forecast_name : ::String, "ForecastName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor to use to generate the
    # forecast.
    member predictor_arn : ::String, "PredictorArn", required: true

    # The quantiles at which probabilistic forecasts are generated. **You
    # can currently specify up to 5 quantiles per forecast**. Accepted
    # values include `0.01 to 0.99` (increments of .01 only) and `mean`. The
    # mean forecast is different from the median (0.50) when the
    # distribution is not symmetric (for example, Beta and Negative
    # Binomial).
    #
    # The default quantiles are the quantiles you specified during predictor
    # creation. If you didn't specify quantiles, the default values are
    # `["0.1", "0.5", "0.9"]`.
    member forecast_types : ::Array(::String), "ForecastTypes"

    # The optional metadata that you apply to the forecast to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # Defines the set of time series that are used to create the forecasts
    # in a `TimeSeriesIdentifiers` object.
    #
    # The `TimeSeriesIdentifiers` object needs the following information:
    #
    # - `DataSource`
    # - `Format`
    # - `Schema`
    member time_series_selector : AWS::Forecast::TimeSeriesSelector, "TimeSeriesSelector"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " forecast_name="
      @forecast_name.inspect(io)
      io << ", predictor_arn="
      @predictor_arn.inspect(io)
      io << ", forecast_types="
      @forecast_types.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", time_series_selector="
      @time_series_selector.inspect(io)
      io << ">"
    end
  end

  class CreateForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the forecast.
    member forecast_arn : ::String, "ForecastArn"

    define_shape_methods
  end

  class CreateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the monitor resource.
    member monitor_name : ::String, "MonitorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor to monitor.
    member resource_arn : ::String, "ResourceArn", required: true

    # A list of
    # [tags](https://docs.aws.amazon.com/forecast/latest/dg/tagging-forecast-resources.html)
    # to apply to the monitor resource.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " monitor_name="
      @monitor_name.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the monitor resource.
    member monitor_arn : ::String, "MonitorArn"

    define_shape_methods
  end

  class CreatePredictorBacktestExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the backtest export job.
    member predictor_backtest_export_job_name : ::String, "PredictorBacktestExportJobName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor that you want to
    # export.
    member predictor_arn : ::String, "PredictorArn", required: true

    # **Required.**
    member destination : AWS::Forecast::DataDestination, "Destination", required: true

    # Optional metadata to help you categorize and organize your backtests.
    # Each tag consists of a key and an optional value, both of which you
    # define. Tag keys and values are case sensitive.
    #
    # The following restrictions apply to tags:
    #
    # - For each resource, each tag key must be unique and each tag key must
    #   have one value.
    # - Maximum number of tags per resource: 50.
    # - Maximum key length: 128 Unicode characters in UTF-8.
    # - Maximum value length: 256 Unicode characters in UTF-8.
    # - Accepted characters: all letters and numbers, spaces representable
    #   in UTF-8, and + - = . _ : / @. If your tagging schema is used across
    #   other services and resources, the character restrictions of those
    #   services also apply.
    # - Key prefixes cannot include any upper or lowercase combination of
    #   `aws:` or `AWS:`. Values can have this prefix. If a tag value has
    #   `aws` as its prefix but the key does not, Forecast considers it to
    #   be a user tag and will count against the limit of 50 tags. Tags with
    #   only the key prefix of `aws` do not count against your tags per
    #   resource limit. You cannot edit or delete tag keys with this prefix.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The format of the exported data, CSV or PARQUET. The default value is
    # CSV.
    member format : ::String, "Format"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " predictor_backtest_export_job_name="
      @predictor_backtest_export_job_name.inspect(io)
      io << ", predictor_arn="
      @predictor_arn.inspect(io)
      io << ", destination="
      @destination.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", format="
      @format.inspect(io)
      io << ">"
    end
  end

  class CreatePredictorBacktestExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the predictor backtest export job
    # that you want to export.
    member predictor_backtest_export_job_arn : ::String, "PredictorBacktestExportJobArn"

    define_shape_methods
  end

  class CreatePredictorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the predictor.
    member predictor_name : ::String, "PredictorName", required: true

    # The Amazon Resource Name (ARN) of the algorithm to use for model
    # training. Required if `PerformAutoML` is not set to `true`.
    #
    # **Supported algorithms:**
    #
    # - `arn:aws:forecast:::algorithm/ARIMA`
    # - `arn:aws:forecast:::algorithm/CNN-QR`
    # - `arn:aws:forecast:::algorithm/Deep_AR_Plus`
    # - `arn:aws:forecast:::algorithm/ETS`
    # - `arn:aws:forecast:::algorithm/NPTS`
    # - `arn:aws:forecast:::algorithm/Prophet`
    member algorithm_arn : ::String, "AlgorithmArn"

    # **Required.**
    # Specifies the number of time-steps that the model is trained to
    # predict. The forecast horizon is also called the prediction length.
    #
    # For example, if you configure a dataset for daily data collection
    # (using the `DataFrequency` parameter of the CreateDataset operation)
    # and set the forecast horizon to 10, the model returns predictions for
    # 10 days.
    #
    # The maximum forecast horizon is the lesser of 500 time-steps or 1/3 of
    # the TARGET_TIME_SERIES dataset length.
    member forecast_horizon : ::Int32, "ForecastHorizon", required: true

    # Specifies the forecast types used to train a predictor. You can
    # specify up to five forecast types. Forecast types can be quantiles
    # from 0.01 to 0.99, by increments of 0.01 or higher. You can also
    # specify the mean forecast with `mean`.
    #
    # The default value is `["0.10", "0.50", "0.9"]`.
    member forecast_types : ::Array(::String), "ForecastTypes"

    # Whether to perform AutoML. When Amazon Forecast performs AutoML, it
    # evaluates the algorithms it provides and chooses the best algorithm
    # and configuration for your training dataset.
    #
    # The default value is `false`. In this case, you are required to
    # specify an algorithm.
    #
    # Set `PerformAutoML` to `true` to have Amazon Forecast perform AutoML.
    # This is a good option if you aren't sure which algorithm is suitable
    # for your training data. In this case, `PerformHPO` must be false.
    member perform_auto_ml : ::Bool, "PerformAutoML"

    # **Note:**
    #
    # The `LatencyOptimized` AutoML override strategy is only available in
    # private beta. Contact Amazon Web Services Support or your account
    # manager to learn more about access privileges.
    #
    # Used to overide the default AutoML strategy, which is to optimize
    # predictor accuracy. To apply an AutoML strategy that minimizes
    # training time, use `LatencyOptimized`.
    #
    # This parameter is only valid for predictors trained using AutoML.
    member auto_ml_override_strategy : (AWS::Forecast::AutoMLOverrideStrategy | ::String), "AutoMLOverrideStrategy", converter: AWS::Forecast::Converters::AutoMLOverrideStrategy

    # Whether to perform hyperparameter optimization (HPO). HPO finds
    # optimal hyperparameter values for your training data. The process of
    # performing HPO is known as running a hyperparameter tuning job.
    #
    # The default value is `false`. In this case, Amazon Forecast uses
    # default hyperparameter values from the chosen algorithm.
    #
    # To override the default values, set `PerformHPO` to `true` and,
    # optionally, supply the HyperParameterTuningJobConfig object. The
    # tuning job specifies a metric to optimize, which hyperparameters
    # participate in tuning, and the valid range for each tunable
    # hyperparameter. In this case, you are required to specify an algorithm
    # and `PerformAutoML` must be false.
    #
    # The following algorithms support HPO:
    #
    # - DeepAR+
    # - CNN-QR
    member perform_hpo : ::Bool, "PerformHPO"

    # The hyperparameters to override for model training. The
    # hyperparameters that you can override are listed in the individual
    # algorithms. For the list of supported algorithms, see
    # aws-forecast-choosing-recipes.
    member training_parameters : ::Hash(::String, ::String), "TrainingParameters"

    # Used to override the default evaluation parameters of the specified
    # algorithm. Amazon Forecast evaluates a predictor by splitting a
    # dataset into training data and testing data. The evaluation parameters
    # define how to perform the split and the number of iterations.
    member evaluation_parameters : AWS::Forecast::EvaluationParameters, "EvaluationParameters"

    # Provides hyperparameter override values for the algorithm. If you
    # don't provide this parameter, Amazon Forecast uses default values. The
    # individual algorithms specify which hyperparameters support
    # hyperparameter optimization (HPO). For more information, see
    # aws-forecast-choosing-recipes.
    #
    # If you included the `HPOConfig` object, you must set `PerformHPO` to
    # true.
    member hpo_config : AWS::Forecast::HyperParameterTuningJobConfig, "HPOConfig"

    # **Required.**
    # Describes the dataset group that contains the data to use to train the
    # predictor.
    member input_data_config : AWS::Forecast::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # The featurization configuration.
    member featurization_config : AWS::Forecast::FeaturizationConfig, "FeaturizationConfig", required: true

    # An Key Management Service (KMS) key and the Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # key.
    member encryption_config : AWS::Forecast::EncryptionConfig, "EncryptionConfig"

    # The optional metadata that you apply to the predictor to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The accuracy metric used to optimize the predictor.
    member optimization_metric : (AWS::Forecast::OptimizationMetric | ::String), "OptimizationMetric", converter: AWS::Forecast::Converters::OptimizationMetric

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " predictor_name="
      @predictor_name.inspect(io)
      io << ", algorithm_arn="
      @algorithm_arn.inspect(io)
      io << ", forecast_horizon="
      @forecast_horizon.inspect(io)
      io << ", forecast_types="
      @forecast_types.inspect(io)
      io << ", perform_auto_ml="
      @perform_auto_ml.inspect(io)
      io << ", auto_ml_override_strategy="
      @auto_ml_override_strategy.inspect(io)
      io << ", perform_hpo="
      @perform_hpo.inspect(io)
      io << ", training_parameters="
      @training_parameters.inspect(io)
      io << ", evaluation_parameters="
      @evaluation_parameters.inspect(io)
      io << ", hpo_config="
      @hpo_config.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", featurization_config="
      @featurization_config.inspect(io)
      io << ", encryption_config="
      @encryption_config.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", optimization_metric="
      @optimization_metric.inspect(io)
      io << ">"
    end
  end

  class CreatePredictorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the predictor.
    member predictor_arn : ::String, "PredictorArn"

    define_shape_methods
  end

  class CreateWhatIfAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the what-if analysis. Each name must be unique.
    member what_if_analysis_name : ::String, "WhatIfAnalysisName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the baseline forecast.
    member forecast_arn : ::String, "ForecastArn", required: true

    # Defines the set of time series that are used in the what-if analysis
    # with a `TimeSeriesIdentifiers` object. What-if analyses are performed
    # only for the time series in this object.
    #
    # The `TimeSeriesIdentifiers` object needs the following information:
    #
    # - `DataSource`
    # - `Format`
    # - `Schema`
    member time_series_selector : AWS::Forecast::TimeSeriesSelector, "TimeSeriesSelector"

    # A list of
    # [tags](https://docs.aws.amazon.com/forecast/latest/dg/tagging-forecast-resources.html)
    # to apply to the what if forecast.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " what_if_analysis_name="
      @what_if_analysis_name.inspect(io)
      io << ", forecast_arn="
      @forecast_arn.inspect(io)
      io << ", time_series_selector="
      @time_series_selector.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateWhatIfAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if analysis.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn"

    define_shape_methods
  end

  class CreateWhatIfForecastExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the what-if forecast to export.
    member what_if_forecast_export_name : ::String, "WhatIfForecastExportName", required: true

    # **Required.**
    # The list of what-if forecast Amazon Resource Names (ARNs) to export.
    member what_if_forecast_arns : ::Array(::String), "WhatIfForecastArns", required: true

    # **Required.**
    # The location where you want to save the forecast and an Identity and
    # Access Management (IAM) role that Amazon Forecast can assume to access
    # the location. The forecast must be exported to an Amazon S3 bucket.
    #
    # If encryption is used, `Destination` must include an Key Management
    # Service (KMS) key. The IAM role must allow Amazon Forecast permission
    # to access the key.
    member destination : AWS::Forecast::DataDestination, "Destination", required: true

    # A list of
    # [tags](https://docs.aws.amazon.com/forecast/latest/dg/tagging-forecast-resources.html)
    # to apply to the what if forecast.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    # The format of the exported data, CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " what_if_forecast_export_name="
      @what_if_forecast_export_name.inspect(io)
      io << ", what_if_forecast_arns="
      @what_if_forecast_arns.inspect(io)
      io << ", destination="
      @destination.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", format="
      @format.inspect(io)
      io << ">"
    end
  end

  class CreateWhatIfForecastExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if forecast.
    member what_if_forecast_export_arn : ::String, "WhatIfForecastExportArn"

    define_shape_methods
  end

  class CreateWhatIfForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the what-if forecast. Names must be unique within each
    # what-if analysis.
    member what_if_forecast_name : ::String, "WhatIfForecastName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if analysis.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn", required: true

    # The transformations that are applied to the baseline time series. Each
    # transformation contains an action and a set of conditions. An action
    # is applied only when all conditions are met. If no conditions are
    # provided, the action is applied to all items.
    member time_series_transformations : ::Array(AWS::Forecast::TimeSeriesTransformation), "TimeSeriesTransformations"

    # The replacement time series dataset, which contains the rows that you
    # want to change in the related time series dataset. A replacement time
    # series does not need to contain all rows that are in the baseline
    # related time series. Include only the rows (measure-dimension
    # combinations) that you want to include in the what-if forecast.
    #
    # This dataset is merged with the original time series to create a
    # transformed dataset that is used for the what-if analysis.
    #
    # This dataset should contain the items to modify (such as item_id or
    # workforce_type), any relevant dimensions, the timestamp column, and at
    # least one of the related time series columns. This file should not
    # contain duplicate timestamps for the same time series.
    #
    # Timestamps and item_ids not included in this dataset are not included
    # in the what-if analysis.
    member time_series_replacements_data_source : AWS::Forecast::TimeSeriesReplacementsDataSource, "TimeSeriesReplacementsDataSource"

    # A list of
    # [tags](https://docs.aws.amazon.com/forecast/latest/dg/tagging-forecast-resources.html)
    # to apply to the what if forecast.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " what_if_forecast_name="
      @what_if_forecast_name.inspect(io)
      io << ", what_if_analysis_arn="
      @what_if_analysis_arn.inspect(io)
      io << ", time_series_transformations="
      @time_series_transformations.inspect(io)
      io << ", time_series_replacements_data_source="
      @time_series_replacements_data_source.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateWhatIfForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if forecast.
    member what_if_forecast_arn : ::String, "WhatIfForecastArn"

    define_shape_methods
  end

  # The data configuration for your dataset group and any additional
  # datasets.
  class DataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dataset group used to train the predictor.
    member dataset_group_arn : ::String, "DatasetGroupArn", required: true

    # Aggregation and filling options for attributes in your dataset group.
    member attribute_configs : ::Array(AWS::Forecast::AttributeConfig), "AttributeConfigs"

    # Additional built-in datasets like Holidays and the Weather Index.
    member additional_datasets : ::Array(AWS::Forecast::AdditionalDataset), "AdditionalDatasets"

    define_shape_methods
  end

  # The destination for an export job. Provide an S3 path, an Identity and
  # Access Management (IAM) role that allows Amazon Forecast to access the
  # location, and an Key Management Service (KMS) key (optional).
  class DataDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to an Amazon Simple Storage Service (Amazon S3) bucket along
    # with the credentials to access the bucket.
    member s3_config : AWS::Forecast::S3Config, "S3Config", required: true

    define_shape_methods
  end

  # The source of your data, an Identity and Access Management (IAM) role
  # that allows Amazon Forecast to access the data and, optionally, an Key
  # Management Service (KMS) key.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the data stored in an Amazon Simple Storage Service
    # (Amazon S3) bucket along with the credentials to access the data.
    member s3_config : AWS::Forecast::S3Config, "S3Config", required: true

    define_shape_methods
  end

  # Provides a summary of the dataset group properties used in the
  # [ListDatasetGroups](https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasetGroups.html)
  # operation. To get the complete set of properties, call the
  # [DescribeDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html)
  # operation, and provide the `DatasetGroupArn`.
  class DatasetGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset group.
    member dataset_group_arn : ::String, "DatasetGroupArn"

    # The name of the dataset group.
    member dataset_group_name : ::String, "DatasetGroupName"

    # When the dataset group was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the dataset group was created or last updated from a call to the
    # [UpdateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html)
    # operation. While the dataset group is being updated,
    # `LastModificationTime` is the current time of the `ListDatasetGroups`
    # call.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides a summary of the dataset import job properties used in the
  # [ListDatasetImportJobs](https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasetImportJobs.html)
  # operation. To get the complete set of properties, call the
  # [DescribeDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetImportJob.html)
  # operation, and provide the `DatasetImportJobArn`.
  class DatasetImportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset import job.
    member dataset_import_job_arn : ::String, "DatasetImportJobArn"

    # The name of the dataset import job.
    member dataset_import_job_name : ::String, "DatasetImportJobName"

    # The location of the training data to import and an Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # data. The training data must be stored in an Amazon S3 bucket.
    #
    # If encryption is used, `DataSource` includes an Key Management Service
    # (KMS) key.
    member data_source : AWS::Forecast::DataSource, "DataSource"

    # The status of the dataset import job. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the dataset import job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The import mode of the dataset import job, FULL or INCREMENTAL.
    member import_mode : (AWS::Forecast::ImportMode | ::String), "ImportMode", converter: AWS::Forecast::Converters::ImportMode

    define_shape_methods
  end

  # Provides a summary of the dataset properties used in the
  # [ListDatasets](https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasets.html)
  # operation. To get the complete set of properties, call the
  # [DescribeDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html)
  # operation, and provide the `DatasetArn`.
  class DatasetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset.
    member dataset_arn : ::String, "DatasetArn"

    # The name of the dataset.
    member dataset_name : ::String, "DatasetName"

    # The dataset type.
    member dataset_type : (AWS::Forecast::DatasetType | ::String), "DatasetType", converter: AWS::Forecast::Converters::DatasetType

    # The domain associated with the dataset.
    member domain : (AWS::Forecast::Domain | ::String), "Domain", converter: AWS::Forecast::Converters::Domain

    # When the dataset was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When you create a dataset, `LastModificationTime` is the same as
    # `CreationTime`. While data is being imported to the dataset,
    # `LastModificationTime` is the current time of the `ListDatasets` call.
    # After a
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
    # operation has finished, `LastModificationTime` is when the import job
    # completed or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::DatasetType, DatasetType,
    {TargetTimeSeries, "TARGET_TIME_SERIES", ""},
    {RelatedTimeSeries, "RELATED_TIME_SERIES", ""},
    {ItemMetadata, "ITEM_METADATA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Forecast::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  class DeleteDatasetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset group to delete.
    member dataset_group_arn : ::String, "DatasetGroupArn", required: true

    define_shape_methods
  end

  class DeleteDatasetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset import job to delete.
    member dataset_import_job_arn : ::String, "DatasetImportJobArn", required: true

    define_shape_methods
  end

  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset to delete.
    member dataset_arn : ::String, "DatasetArn", required: true

    define_shape_methods
  end

  class DeleteExplainabilityExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Explainability export to delete.
    member explainability_export_arn : ::String, "ExplainabilityExportArn", required: true

    define_shape_methods
  end

  class DeleteExplainabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Explainability resource to
    # delete.
    member explainability_arn : ::String, "ExplainabilityArn", required: true

    define_shape_methods
  end

  class DeleteForecastExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the forecast export job to delete.
    member forecast_export_job_arn : ::String, "ForecastExportJobArn", required: true

    define_shape_methods
  end

  class DeleteForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the forecast to delete.
    member forecast_arn : ::String, "ForecastArn", required: true

    define_shape_methods
  end

  class DeleteMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor resource to delete.
    member monitor_arn : ::String, "MonitorArn", required: true

    define_shape_methods
  end

  class DeletePredictorBacktestExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor backtest export job to
    # delete.
    member predictor_backtest_export_job_arn : ::String, "PredictorBacktestExportJobArn", required: true

    define_shape_methods
  end

  class DeletePredictorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor to delete.
    member predictor_arn : ::String, "PredictorArn", required: true

    define_shape_methods
  end

  class DeleteResourceTreeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the parent resource to delete. All
    # child resources of the parent resource will also be deleted.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteWhatIfAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if analysis that you want
    # to delete.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn", required: true

    define_shape_methods
  end

  class DeleteWhatIfForecastExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if forecast export that you
    # want to delete.
    member what_if_forecast_export_arn : ::String, "WhatIfForecastExportArn", required: true

    define_shape_methods
  end

  class DeleteWhatIfForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if forecast that you want
    # to delete.
    member what_if_forecast_arn : ::String, "WhatIfForecastArn", required: true

    define_shape_methods
  end

  class DescribeAutoPredictorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor.
    member predictor_arn : ::String, "PredictorArn", required: true

    define_shape_methods
  end

  class DescribeAutoPredictorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the predictor
    member predictor_arn : ::String, "PredictorArn"

    # The name of the predictor.
    member predictor_name : ::String, "PredictorName"

    # The number of time-steps that the model predicts. The forecast horizon
    # is also called the prediction length.
    member forecast_horizon : ::Int32, "ForecastHorizon"

    # The forecast types used during predictor training. Default value is
    # ["0.1","0.5","0.9"].
    member forecast_types : ::Array(::String), "ForecastTypes"

    # The frequency of predictions in a forecast.
    #
    # Valid intervals are Y (Year), M (Month), W (Week), D (Day), H (Hour),
    # 30min (30 minutes), 15min (15 minutes), 10min (10 minutes), 5min (5
    # minutes), and 1min (1 minute). For example, "Y" indicates every year
    # and "5min" indicates every five minutes.
    member forecast_frequency : ::String, "ForecastFrequency"

    # An array of dimension (field) names that specify the attributes used
    # to group your time series.
    member forecast_dimensions : ::Array(::String), "ForecastDimensions"

    # An array of the ARNs of the dataset import jobs used to import
    # training data for the predictor.
    member dataset_import_job_arns : ::Array(::String), "DatasetImportJobArns"

    # The data configuration for your dataset group and any additional
    # datasets.
    member data_config : AWS::Forecast::DataConfig, "DataConfig"

    member encryption_config : AWS::Forecast::EncryptionConfig, "EncryptionConfig"

    # The ARN and state of the reference predictor. This parameter is only
    # valid for retrained or upgraded predictors.
    member reference_predictor_summary : AWS::Forecast::ReferencePredictorSummary, "ReferencePredictorSummary"

    # The estimated time remaining in minutes for the predictor training job
    # to complete.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # The status of the predictor. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # In the event of an error, a message detailing the cause of the error.
    member message : ::String, "Message"

    # The timestamp of the CreateAutoPredictor request.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The accuracy metric used to optimize the predictor.
    member optimization_metric : (AWS::Forecast::OptimizationMetric | ::String), "OptimizationMetric", converter: AWS::Forecast::Converters::OptimizationMetric

    # Provides the status and ARN of the Predictor Explainability.
    member explainability_info : AWS::Forecast::ExplainabilityInfo, "ExplainabilityInfo"

    # A object with the Amazon Resource Name (ARN) and status of the monitor
    # resource.
    member monitor_info : AWS::Forecast::MonitorInfo, "MonitorInfo"

    # The time boundary Forecast uses when aggregating data.
    member time_alignment_boundary : AWS::Forecast::TimeAlignmentBoundary, "TimeAlignmentBoundary"

    define_shape_methods
  end

  class DescribeDatasetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset group.
    member dataset_group_arn : ::String, "DatasetGroupArn", required: true

    define_shape_methods
  end

  class DescribeDatasetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset group.
    member dataset_group_name : ::String, "DatasetGroupName"

    # The ARN of the dataset group.
    member dataset_group_arn : ::String, "DatasetGroupArn"

    # An array of Amazon Resource Names (ARNs) of the datasets contained in
    # the dataset group.
    member dataset_arns : ::Array(::String), "DatasetArns"

    # The domain associated with the dataset group.
    member domain : (AWS::Forecast::Domain | ::String), "Domain", converter: AWS::Forecast::Converters::Domain

    # The status of the dataset group. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    # - `UPDATE_PENDING`, `UPDATE_IN_PROGRESS`, `UPDATE_FAILED`
    #
    # The `UPDATE` states apply when you call the
    # [UpdateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html)
    # operation.
    #
    # **Note:**
    #
    # The `Status` of the dataset group must be `ACTIVE` before you can use
    # the dataset group to create a predictor.
    member status : ::String, "Status"

    # When the dataset group was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the dataset group was created or last updated from a call to the
    # [UpdateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html)
    # operation. While the dataset group is being updated,
    # `LastModificationTime` is the current time of the
    # `DescribeDatasetGroup` call.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeDatasetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset import job.
    member dataset_import_job_arn : ::String, "DatasetImportJobArn", required: true

    define_shape_methods
  end

  class DescribeDatasetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset import job.
    member dataset_import_job_name : ::String, "DatasetImportJobName"

    # The ARN of the dataset import job.
    member dataset_import_job_arn : ::String, "DatasetImportJobArn"

    # The Amazon Resource Name (ARN) of the dataset that the training data
    # was imported to.
    member dataset_arn : ::String, "DatasetArn"

    # The format of timestamps in the dataset. The format that you specify
    # depends on the `DataFrequency` specified when the dataset was created.
    # The following formats are supported
    #
    # - "yyyy-MM-dd" For the following data frequencies: Y, M, W, and D
    # - "yyyy-MM-dd HH:mm:ss" For the following data frequencies: H, 30min,
    #   15min, and 1min; and optionally, for: Y, M, W, and D
    member timestamp_format : ::String, "TimestampFormat"

    # The single time zone applied to every item in the dataset
    member time_zone : ::String, "TimeZone"

    # Whether `TimeZone` is automatically derived from the geolocation
    # attribute.
    member use_geolocation_for_time_zone : ::Bool, "UseGeolocationForTimeZone", default: false

    # The format of the geolocation attribute. Valid Values:`"LAT_LONG"` and
    # `"CC_POSTALCODE"`.
    member geolocation_format : ::String, "GeolocationFormat"

    # The location of the training data to import and an Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # data.
    #
    # If encryption is used, `DataSource` includes an Key Management Service
    # (KMS) key.
    member data_source : AWS::Forecast::DataSource, "DataSource"

    # The estimated time remaining in minutes for the dataset import job to
    # complete.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # Statistical information about each field in the input data.
    member field_statistics : ::Hash(::String, AWS::Forecast::Statistics), "FieldStatistics"

    # The size of the dataset in gigabytes (GB) after the import job has
    # finished.
    member data_size : ::Float64, "DataSize", converter: AWS::JSON::Float64Converter

    # The status of the dataset import job. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the dataset import job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The format of the imported data, CSV or PARQUET.
    member format : ::String, "Format"

    # The import mode of the dataset import job, FULL or INCREMENTAL.
    member import_mode : (AWS::Forecast::ImportMode | ::String), "ImportMode", converter: AWS::Forecast::Converters::ImportMode

    define_shape_methods
  end

  class DescribeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset.
    member dataset_arn : ::String, "DatasetArn", required: true

    define_shape_methods
  end

  class DescribeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset.
    member dataset_arn : ::String, "DatasetArn"

    # The name of the dataset.
    member dataset_name : ::String, "DatasetName"

    # The domain associated with the dataset.
    member domain : (AWS::Forecast::Domain | ::String), "Domain", converter: AWS::Forecast::Converters::Domain

    # The dataset type.
    member dataset_type : (AWS::Forecast::DatasetType | ::String), "DatasetType", converter: AWS::Forecast::Converters::DatasetType

    # The frequency of data collection.
    #
    # Valid intervals are Y (Year), M (Month), W (Week), D (Day), H (Hour),
    # 30min (30 minutes), 15min (15 minutes), 10min (10 minutes), 5min (5
    # minutes), and 1min (1 minute). For example, "M" indicates every month
    # and "30min" indicates every 30 minutes.
    member data_frequency : ::String, "DataFrequency"

    # An array of `SchemaAttribute` objects that specify the dataset fields.
    # Each `SchemaAttribute` specifies the name and data type of a field.
    member schema : AWS::Forecast::Schema, "Schema"

    # The Key Management Service (KMS) key and the Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # key.
    member encryption_config : AWS::Forecast::EncryptionConfig, "EncryptionConfig"

    # The status of the dataset. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    # - `UPDATE_PENDING`, `UPDATE_IN_PROGRESS`, `UPDATE_FAILED`
    #
    # The `UPDATE` states apply while data is imported to the dataset from a
    # call to the
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
    # operation and reflect the status of the dataset import job. For
    # example, when the import job status is `CREATE_IN_PROGRESS`, the
    # status of the dataset is `UPDATE_IN_PROGRESS`.
    #
    # **Note:**
    #
    # The `Status` of the dataset must be `ACTIVE` before you can import
    # training data.
    member status : ::String, "Status"

    # When the dataset was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When you create a dataset, `LastModificationTime` is the same as
    # `CreationTime`. While data is being imported to the dataset,
    # `LastModificationTime` is the current time of the `DescribeDataset`
    # call. After a
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
    # operation has finished, `LastModificationTime` is when the import job
    # completed or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeExplainabilityExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Explainability export.
    member explainability_export_arn : ::String, "ExplainabilityExportArn", required: true

    define_shape_methods
  end

  class DescribeExplainabilityExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Explainability export.
    member explainability_export_arn : ::String, "ExplainabilityExportArn"

    # The name of the Explainability export.
    member explainability_export_name : ::String, "ExplainabilityExportName"

    # The Amazon Resource Name (ARN) of the Explainability export.
    member explainability_arn : ::String, "ExplainabilityArn"

    member destination : AWS::Forecast::DataDestination, "Destination"

    # Information about any errors that occurred during the export.
    member message : ::String, "Message"

    # The status of the Explainability export. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # When the Explainability export was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The format of the exported data, CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods
  end

  class DescribeExplainabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Explaianability to describe.
    member explainability_arn : ::String, "ExplainabilityArn", required: true

    define_shape_methods
  end

  class DescribeExplainabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Explainability.
    member explainability_arn : ::String, "ExplainabilityArn"

    # The name of the Explainability.
    member explainability_name : ::String, "ExplainabilityName"

    # The Amazon Resource Name (ARN) of the Predictor or Forecast used to
    # create the Explainability resource.
    member resource_arn : ::String, "ResourceArn"

    # The configuration settings that define the granularity of time series
    # and time points for the Explainability.
    member explainability_config : AWS::Forecast::ExplainabilityConfig, "ExplainabilityConfig"

    # Whether the visualization was enabled for the Explainability resource.
    member enable_visualization : ::Bool, "EnableVisualization"

    member data_source : AWS::Forecast::DataSource, "DataSource"

    member schema : AWS::Forecast::Schema, "Schema"

    # If `TimePointGranularity` is set to `SPECIFIC`, the first time point
    # in the Explainability.
    member start_date_time : ::String, "StartDateTime"

    # If `TimePointGranularity` is set to `SPECIFIC`, the last time point in
    # the Explainability.
    member end_date_time : ::String, "EndDateTime"

    # The estimated time remaining in minutes for the CreateExplainability
    # job to complete.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # If an error occurred, a message about the error.
    member message : ::String, "Message"

    # The status of the Explainability resource. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # When the Explainability resource was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeForecastExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the forecast export job.
    member forecast_export_job_arn : ::String, "ForecastExportJobArn", required: true

    define_shape_methods
  end

  class DescribeForecastExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the forecast export job.
    member forecast_export_job_arn : ::String, "ForecastExportJobArn"

    # The name of the forecast export job.
    member forecast_export_job_name : ::String, "ForecastExportJobName"

    # The Amazon Resource Name (ARN) of the exported forecast.
    member forecast_arn : ::String, "ForecastArn"

    # The path to the Amazon Simple Storage Service (Amazon S3) bucket where
    # the forecast is exported.
    member destination : AWS::Forecast::DataDestination, "Destination"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # The status of the forecast export job. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the forecast export job must be `ACTIVE` before you
    # can access the forecast in your S3 bucket.
    member status : ::String, "Status"

    # When the forecast export job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The format of the exported data, CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods
  end

  class DescribeForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the forecast.
    member forecast_arn : ::String, "ForecastArn", required: true

    define_shape_methods
  end

  class DescribeForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The forecast ARN as specified in the request.
    member forecast_arn : ::String, "ForecastArn"

    # The name of the forecast.
    member forecast_name : ::String, "ForecastName"

    # The quantiles at which probabilistic forecasts were generated.
    member forecast_types : ::Array(::String), "ForecastTypes"

    # The ARN of the predictor used to generate the forecast.
    member predictor_arn : ::String, "PredictorArn"

    # The ARN of the dataset group that provided the data used to train the
    # predictor.
    member dataset_group_arn : ::String, "DatasetGroupArn"

    # The estimated time remaining in minutes for the forecast job to
    # complete.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # The status of the forecast. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the forecast must be `ACTIVE` before you can query or
    # export the forecast.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the forecast creation task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time series to include in the forecast.
    member time_series_selector : AWS::Forecast::TimeSeriesSelector, "TimeSeriesSelector"

    define_shape_methods
  end

  class DescribeMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor resource to describe.
    member monitor_arn : ::String, "MonitorArn", required: true

    define_shape_methods
  end

  class DescribeMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the monitor.
    member monitor_name : ::String, "MonitorName"

    # The Amazon Resource Name (ARN) of the monitor resource described.
    member monitor_arn : ::String, "MonitorArn"

    # The Amazon Resource Name (ARN) of the auto predictor being monitored.
    member resource_arn : ::String, "ResourceArn"

    # The status of the monitor resource.
    member status : ::String, "Status"

    # The timestamp of the latest evaluation completed by the monitor.
    member last_evaluation_time : ::Time, "LastEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # The state of the monitor's latest evaluation.
    member last_evaluation_state : ::String, "LastEvaluationState"

    # Metrics you can use as a baseline for comparison purposes. Use these
    # values you interpret monitoring results for an auto predictor.
    member baseline : AWS::Forecast::Baseline, "Baseline"

    # An error message, if any, for the monitor.
    member message : ::String, "Message"

    # The timestamp for when the monitor resource was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the latest modification to the monitor.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The estimated number of minutes remaining before the monitor resource
    # finishes its current evaluation.
    member estimated_evaluation_time_remaining_in_minutes : ::Int64, "EstimatedEvaluationTimeRemainingInMinutes"

    define_shape_methods
  end

  class DescribePredictorBacktestExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor backtest export job.
    member predictor_backtest_export_job_arn : ::String, "PredictorBacktestExportJobArn", required: true

    define_shape_methods
  end

  class DescribePredictorBacktestExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the predictor backtest export job.
    member predictor_backtest_export_job_arn : ::String, "PredictorBacktestExportJobArn"

    # The name of the predictor backtest export job.
    member predictor_backtest_export_job_name : ::String, "PredictorBacktestExportJobName"

    # The Amazon Resource Name (ARN) of the predictor.
    member predictor_arn : ::String, "PredictorArn"

    member destination : AWS::Forecast::DataDestination, "Destination"

    # Information about any errors that may have occurred during the
    # backtest export.
    member message : ::String, "Message"

    # The status of the predictor backtest export job. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # When the predictor backtest export job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The format of the exported data, CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods
  end

  class DescribePredictorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor that you want
    # information about.
    member predictor_arn : ::String, "PredictorArn", required: true

    define_shape_methods
  end

  class DescribePredictorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the predictor.
    member predictor_arn : ::String, "PredictorArn"

    # The name of the predictor.
    member predictor_name : ::String, "PredictorName"

    # The Amazon Resource Name (ARN) of the algorithm used for model
    # training.
    member algorithm_arn : ::String, "AlgorithmArn"

    # When `PerformAutoML` is specified, the ARN of the chosen algorithm.
    member auto_ml_algorithm_arns : ::Array(::String), "AutoMLAlgorithmArns"

    # The number of time-steps of the forecast. The forecast horizon is also
    # called the prediction length.
    member forecast_horizon : ::Int32, "ForecastHorizon"

    # The forecast types used during predictor training. Default value is
    # `["0.1","0.5","0.9"]`
    member forecast_types : ::Array(::String), "ForecastTypes"

    # Whether the predictor is set to perform AutoML.
    member perform_auto_ml : ::Bool, "PerformAutoML"

    # **Note:**
    #
    # The `LatencyOptimized` AutoML override strategy is only available in
    # private beta. Contact Amazon Web Services Support or your account
    # manager to learn more about access privileges.
    #
    # The AutoML strategy used to train the predictor. Unless
    # `LatencyOptimized` is specified, the AutoML strategy optimizes
    # predictor accuracy.
    #
    # This parameter is only valid for predictors trained using AutoML.
    member auto_ml_override_strategy : (AWS::Forecast::AutoMLOverrideStrategy | ::String), "AutoMLOverrideStrategy", converter: AWS::Forecast::Converters::AutoMLOverrideStrategy

    # Whether the predictor is set to perform hyperparameter optimization
    # (HPO).
    member perform_hpo : ::Bool, "PerformHPO"

    # The default training parameters or overrides selected during model
    # training. When running AutoML or choosing HPO with CNN-QR or DeepAR+,
    # the optimized values for the chosen hyperparameters are returned. For
    # more information, see aws-forecast-choosing-recipes.
    member training_parameters : ::Hash(::String, ::String), "TrainingParameters"

    # Used to override the default evaluation parameters of the specified
    # algorithm. Amazon Forecast evaluates a predictor by splitting a
    # dataset into training data and testing data. The evaluation parameters
    # define how to perform the split and the number of iterations.
    member evaluation_parameters : AWS::Forecast::EvaluationParameters, "EvaluationParameters"

    # The hyperparameter override values for the algorithm.
    member hpo_config : AWS::Forecast::HyperParameterTuningJobConfig, "HPOConfig"

    # Describes the dataset group that contains the data to use to train the
    # predictor.
    member input_data_config : AWS::Forecast::InputDataConfig, "InputDataConfig"

    # The featurization configuration.
    member featurization_config : AWS::Forecast::FeaturizationConfig, "FeaturizationConfig"

    # An Key Management Service (KMS) key and the Identity and Access
    # Management (IAM) role that Amazon Forecast can assume to access the
    # key.
    member encryption_config : AWS::Forecast::EncryptionConfig, "EncryptionConfig"

    # Details on the the status and results of the backtests performed to
    # evaluate the accuracy of the predictor. You specify the number of
    # backtests to perform when you call the operation.
    member predictor_execution_details : AWS::Forecast::PredictorExecutionDetails, "PredictorExecutionDetails"

    # The estimated time remaining in minutes for the predictor training job
    # to complete.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # Whether the predictor was created with CreateAutoPredictor.
    member is_auto_predictor : ::Bool, "IsAutoPredictor"

    # An array of the ARNs of the dataset import jobs used to import
    # training data for the predictor.
    member dataset_import_job_arns : ::Array(::String), "DatasetImportJobArns"

    # The status of the predictor. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    #
    # **Note:**
    #
    # The `Status` of the predictor must be `ACTIVE` before you can use the
    # predictor to create a forecast.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the model training task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The accuracy metric used to optimize the predictor.
    member optimization_metric : (AWS::Forecast::OptimizationMetric | ::String), "OptimizationMetric", converter: AWS::Forecast::Converters::OptimizationMetric

    define_shape_methods
  end

  class DescribeWhatIfAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if analysis that you are
    # interested in.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn", required: true

    define_shape_methods
  end

  class DescribeWhatIfAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the what-if analysis.
    member what_if_analysis_name : ::String, "WhatIfAnalysisName"

    # The Amazon Resource Name (ARN) of the what-if analysis.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn"

    # The Amazon Resource Name (ARN) of the what-if forecast.
    member forecast_arn : ::String, "ForecastArn"

    # The approximate time remaining to complete the what-if analysis, in
    # minutes.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # The status of the what-if analysis. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the what-if analysis must be `ACTIVE` before you can
    # access the analysis.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the what-if analysis was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    member time_series_selector : AWS::Forecast::TimeSeriesSelector, "TimeSeriesSelector"

    define_shape_methods
  end

  class DescribeWhatIfForecastExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if forecast export that you
    # are interested in.
    member what_if_forecast_export_arn : ::String, "WhatIfForecastExportArn", required: true

    define_shape_methods
  end

  class DescribeWhatIfForecastExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if forecast export.
    member what_if_forecast_export_arn : ::String, "WhatIfForecastExportArn"

    # The name of the what-if forecast export.
    member what_if_forecast_export_name : ::String, "WhatIfForecastExportName"

    # An array of Amazon Resource Names (ARNs) that represent all of the
    # what-if forecasts exported in this resource.
    member what_if_forecast_arns : ::Array(::String), "WhatIfForecastArns"

    member destination : AWS::Forecast::DataDestination, "Destination"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # The status of the what-if forecast. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the what-if forecast export must be `ACTIVE` before
    # you can access the forecast export.
    member status : ::String, "Status"

    # When the what-if forecast export was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The approximate time remaining to complete the what-if forecast
    # export, in minutes.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The format of the exported data, CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods
  end

  class DescribeWhatIfForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if forecast that you are
    # interested in.
    member what_if_forecast_arn : ::String, "WhatIfForecastArn", required: true

    define_shape_methods
  end

  class DescribeWhatIfForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the what-if forecast.
    member what_if_forecast_name : ::String, "WhatIfForecastName"

    # The Amazon Resource Name (ARN) of the what-if forecast.
    member what_if_forecast_arn : ::String, "WhatIfForecastArn"

    # The Amazon Resource Name (ARN) of the what-if analysis that contains
    # this forecast.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn"

    # The approximate time remaining to complete the what-if forecast, in
    # minutes.
    member estimated_time_remaining_in_minutes : ::Int64, "EstimatedTimeRemainingInMinutes"

    # The status of the what-if forecast. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the what-if forecast must be `ACTIVE` before you can
    # access the forecast.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the what-if forecast was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # An array of `Action` and `TimeSeriesConditions` elements that describe
    # what transformations were applied to which time series.
    member time_series_transformations : ::Array(AWS::Forecast::TimeSeriesTransformation), "TimeSeriesTransformations"

    # An array of `S3Config`, `Schema`, and `Format` elements that describe
    # the replacement time series.
    member time_series_replacements_data_source : AWS::Forecast::TimeSeriesReplacementsDataSource, "TimeSeriesReplacementsDataSource"

    # The quantiles at which probabilistic forecasts are generated. You can
    # specify up to five quantiles per what-if forecast in the
    # CreateWhatIfForecast operation. If you didn't specify quantiles, the
    # default values are `["0.1", "0.5", "0.9"]`.
    member forecast_types : ::Array(::String), "ForecastTypes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::Domain, Domain,
    {Retail, "RETAIL", ""},
    {Custom, "CUSTOM", ""},
    {InventoryPlanning, "INVENTORY_PLANNING", ""},
    {Ec2Capacity, "EC2_CAPACITY", ""},
    {WorkForce, "WORK_FORCE", ""},
    {WebTraffic, "WEB_TRAFFIC", ""},
    {Metrics, "METRICS", ""},
  )

  # An Key Management Service (KMS) key and an Identity and Access
  # Management (IAM) role that Amazon Forecast can assume to access the key.
  # You can specify this optional object in the CreateDataset and
  # CreatePredictor requests.
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role that Amazon Forecast can assume to access the
    # KMS key.
    #
    # Passing a role across Amazon Web Services accounts is not allowed. If
    # you pass a role that isn't in your account, you get an
    # `InvalidInputException` error.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the KMS key.
    member kms_key_arn : ::String, "KMSKeyArn", required: true

    define_shape_methods
  end

  # Provides detailed error metrics to evaluate the performance of a
  # predictor. This object is part of the Metrics object.
  class ErrorMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Forecast type used to compute WAPE, MAPE, MASE, and RMSE.
    member forecast_type : ::String, "ForecastType"

    # The weighted absolute percentage error (WAPE).
    member wape : ::Float64, "WAPE", converter: AWS::JSON::Float64Converter

    # The root-mean-square error (RMSE).
    member rmse : ::Float64, "RMSE", converter: AWS::JSON::Float64Converter

    # The Mean Absolute Scaled Error (MASE)
    member mase : ::Float64, "MASE", converter: AWS::JSON::Float64Converter

    # The Mean Absolute Percentage Error (MAPE)
    member mape : ::Float64, "MAPE", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Parameters that define how to split a dataset into training data and
  # testing data, and the number of iterations to perform. These parameters
  # are specified in the predefined algorithms but you can override them in
  # the CreatePredictor request.
  class EvaluationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of times to split the input data. The default is 1. Valid
    # values are 1 through 5.
    member number_of_backtest_windows : ::Int32, "NumberOfBacktestWindows"

    # The point from the end of the dataset where you want to split the data
    # for model training and testing (evaluation). Specify the value as the
    # number of data points. The default is the value of the forecast
    # horizon. `BackTestWindowOffset` can be used to mimic a past virtual
    # forecast start date. This value must be greater than or equal to the
    # forecast horizon and less than half of the TARGET_TIME_SERIES dataset
    # length.
    #
    # `ForecastHorizon` <= `BackTestWindowOffset` < 1/2 * TARGET_TIME_SERIES
    # dataset length
    member back_test_window_offset : ::Int32, "BackTestWindowOffset"

    define_shape_methods
  end

  # The results of evaluating an algorithm. Returned as part of the
  # GetAccuracyMetrics response.
  class EvaluationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the algorithm that was evaluated.
    member algorithm_arn : ::String, "AlgorithmArn"

    # The array of test windows used for evaluating the algorithm. The
    # `NumberOfBacktestWindows` from the EvaluationParameters object
    # determines the number of windows in the array.
    member test_windows : ::Array(AWS::Forecast::WindowSummary), "TestWindows"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::EvaluationType, EvaluationType,
    {Summary, "SUMMARY", ""},
    {Computed, "COMPUTED", ""},
  )

  # The ExplainabilityConfig data type defines the number of time series and
  # time points included in CreateExplainability.
  #
  # If you provide a predictor ARN for `ResourceArn`, you must set both
  # `TimePointGranularity` and `TimeSeriesGranularity` to “ALL”. When
  # creating Predictor Explainability, Amazon Forecast considers all time
  # series and time points.
  #
  # If you provide a forecast ARN for `ResourceArn`, you can set
  # `TimePointGranularity` and `TimeSeriesGranularity` to either “ALL”
  # or “Specific”.
  class ExplainabilityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # To create an Explainability for all time series in your datasets, use
    # `ALL`. To create an Explainability for specific time series in your
    # datasets, use `SPECIFIC`.
    #
    # Specify time series by uploading a CSV or Parquet file to an Amazon S3
    # bucket and set the location within the DataDestination data type.
    member time_series_granularity : (AWS::Forecast::TimeSeriesGranularity | ::String), "TimeSeriesGranularity", converter: AWS::Forecast::Converters::TimeSeriesGranularity, required: true

    # **Required.**
    # To create an Explainability for all time points in your forecast
    # horizon, use `ALL`. To create an Explainability for specific time
    # points in your forecast horizon, use `SPECIFIC`.
    #
    # Specify time points with the `StartDateTime` and `EndDateTime`
    # parameters within the CreateExplainability operation.
    member time_point_granularity : (AWS::Forecast::TimePointGranularity | ::String), "TimePointGranularity", converter: AWS::Forecast::Converters::TimePointGranularity, required: true

    define_shape_methods
  end

  # Provides a summary of the Explainability export properties used in the
  # ListExplainabilityExports operation. To get a complete set of
  # properties, call the DescribeExplainabilityExport operation, and provide
  # the `ExplainabilityExportArn`.
  class ExplainabilityExportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Explainability export.
    member explainability_export_arn : ::String, "ExplainabilityExportArn"

    # The name of the Explainability export
    member explainability_export_name : ::String, "ExplainabilityExportName"

    member destination : AWS::Forecast::DataDestination, "Destination"

    # The status of the Explainability export. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # Information about any errors that may have occurred during the
    # Explainability export.
    member message : ::String, "Message"

    # When the Explainability was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about the Explainability resource.
  class ExplainabilityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Explainability.
    member explainability_arn : ::String, "ExplainabilityArn"

    # The status of the Explainability. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    define_shape_methods
  end

  # Provides a summary of the Explainability properties used in the
  # ListExplainabilities operation. To get a complete set of properties,
  # call the DescribeExplainability operation, and provide the listed
  # `ExplainabilityArn`.
  class ExplainabilitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Explainability.
    member explainability_arn : ::String, "ExplainabilityArn"

    # The name of the Explainability.
    member explainability_name : ::String, "ExplainabilityName"

    # The Amazon Resource Name (ARN) of the Predictor or Forecast used to
    # create the Explainability.
    member resource_arn : ::String, "ResourceArn"

    # The configuration settings that define the granularity of time series
    # and time points for the Explainability.
    member explainability_config : AWS::Forecast::ExplainabilityConfig, "ExplainabilityConfig"

    # The status of the Explainability. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # Information about any errors that may have occurred during the
    # Explainability creation process.
    member message : ::String, "Message"

    # When the Explainability was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # **Note:**
  #
  # This object belongs to the CreatePredictor operation. If you created
  # your predictor with CreateAutoPredictor, see AttributeConfig.
  #
  # Provides featurization (transformation) information for a dataset field.
  # This object is part of the FeaturizationConfig object.
  #
  # For example:
  #
  # `{`
  #
  # `"AttributeName": "demand",`
  #
  # `FeaturizationPipeline [ {`
  #
  # `"FeaturizationMethodName": "filling",`
  #
  # `"FeaturizationMethodParameters": {"aggregation": "avg", "backfill":
  # "nan"}`
  #
  # `} ]`
  #
  # `}`
  class Featurization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema attribute that specifies the data field to be
    # featurized. Amazon Forecast supports the target field of the
    # `TARGET_TIME_SERIES` and the `RELATED_TIME_SERIES` datasets. For
    # example, for the `RETAIL` domain, the target is `demand`, and for the
    # `CUSTOM` domain, the target is `target_value`. For more information,
    # see howitworks-missing-values.
    member attribute_name : ::String, "AttributeName", required: true

    # An array of one `FeaturizationMethod` object that specifies the
    # feature transformation method.
    member featurization_pipeline : ::Array(AWS::Forecast::FeaturizationMethod), "FeaturizationPipeline"

    define_shape_methods
  end

  # **Note:**
  #
  # This object belongs to the CreatePredictor operation. If you created
  # your predictor with CreateAutoPredictor, see AttributeConfig.
  #
  # In a CreatePredictor operation, the specified algorithm trains a model
  # using the specified dataset group. You can optionally tell the operation
  # to modify data fields prior to training a model. These modifications are
  # referred to as *featurization*.
  #
  # You define featurization using the `FeaturizationConfig` object. You
  # specify an array of transformations, one for each field that you want to
  # featurize. You then include the `FeaturizationConfig` object in your
  # `CreatePredictor` request. Amazon Forecast applies the featurization to
  # the `TARGET_TIME_SERIES` and `RELATED_TIME_SERIES` datasets before model
  # training.
  #
  # You can create multiple featurization configurations. For example, you
  # might call the `CreatePredictor` operation twice by specifying different
  # featurization configurations.
  class FeaturizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The frequency of predictions in a forecast.
    #
    # Valid intervals are an integer followed by Y (Year), M (Month), W
    # (Week), D (Day), H (Hour), and min (Minute). For example, "1D"
    # indicates every day and "15min" indicates every 15 minutes. You cannot
    # specify a value that would overlap with the next larger frequency.
    # That means, for example, you cannot specify a frequency of 60 minutes,
    # because that is equivalent to 1 hour. The valid values for each
    # frequency are the following:
    #
    # - Minute - 1-59
    # - Hour - 1-23
    # - Day - 1-6
    # - Week - 1-4
    # - Month - 1-11
    # - Year - 1
    #
    # Thus, if you want every other week forecasts, specify "2W". Or, if you
    # want quarterly forecasts, you specify "3M".
    #
    # The frequency must be greater than or equal to the TARGET_TIME_SERIES
    # dataset frequency.
    #
    # When a RELATED_TIME_SERIES dataset is provided, the frequency must be
    # equal to the TARGET_TIME_SERIES dataset frequency.
    member forecast_frequency : ::String, "ForecastFrequency", required: true

    # An array of dimension (field) names that specify how to group the
    # generated forecast.
    #
    # For example, suppose that you are generating a forecast for item sales
    # across all of your stores, and your dataset contains a `store_id`
    # field. If you want the sales forecast for each item by store, you
    # would specify `store_id` as the dimension.
    #
    # All forecast dimensions specified in the `TARGET_TIME_SERIES` dataset
    # don't need to be specified in the `CreatePredictor` request. All
    # forecast dimensions specified in the `RELATED_TIME_SERIES` dataset
    # must be specified in the `CreatePredictor` request.
    member forecast_dimensions : ::Array(::String), "ForecastDimensions"

    # An array of featurization (transformation) information for the fields
    # of a dataset.
    member featurizations : ::Array(AWS::Forecast::Featurization), "Featurizations"

    define_shape_methods
  end

  # Provides information about the method that featurizes (transforms) a
  # dataset field. The method is part of the `FeaturizationPipeline` of the
  # Featurization object.
  #
  # The following is an example of how you specify a `FeaturizationMethod`
  # object.
  #
  # `{`
  #
  # `"FeaturizationMethodName": "filling",`
  #
  # `"FeaturizationMethodParameters": {"aggregation": "sum", "middlefill":
  # "zero", "backfill": "zero"}`
  #
  # `}`
  class FeaturizationMethod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the method. The "filling" method is the only supported
    # method.
    member featurization_method_name : (AWS::Forecast::FeaturizationMethodName | ::String), "FeaturizationMethodName", converter: AWS::Forecast::Converters::FeaturizationMethodName, required: true

    # The method parameters (key-value pairs), which are a map of override
    # parameters. Specify these parameters to override the default values.
    # Related Time Series attributes do not accept aggregation parameters.
    #
    # The following list shows the parameters and their valid values for the
    # "filling" featurization method for a **Target Time Series** dataset.
    # Bold signifies the default value.
    #
    # - `aggregation`: **sum**, `avg`, `first`, `min`, `max`
    # - `frontfill`: **none**
    # - `middlefill`: **zero**, `nan` (not a number), `value`, `median`,
    #   `mean`, `min`, `max`
    # - `backfill`: **zero**, `nan`, `value`, `median`, `mean`, `min`, `max`
    #
    # The following list shows the parameters and their valid values for a
    # **Related Time Series** featurization method (there are no defaults):
    #
    # - `middlefill`: `zero`, `value`, `median`, `mean`, `min`, `max`
    # - `backfill`: `zero`, `value`, `median`, `mean`, `min`, `max`
    # - `futurefill`: `zero`, `value`, `median`, `mean`, `min`, `max`
    #
    # To set a filling method to a specific value, set the fill parameter to
    # `value` and define the value in a corresponding `_value` parameter.
    # For example, to set backfilling to a value of 2, include the
    # following: `"backfill": "value"` and `"backfill_value":"2"`.
    member featurization_method_parameters : ::Hash(::String, ::String), "FeaturizationMethodParameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::FeaturizationMethodName, FeaturizationMethodName,
    {Filling, "filling", ""},
  )

  # Describes a filter for choosing a subset of objects. Each filter
  # consists of a condition and a match statement. The condition is either
  # `IS` or `IS_NOT`, which specifies whether to include or exclude the
  # objects that match the statement, respectively. The match statement
  # consists of a key and a value.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter to filter on.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value to match.
    member value : ::String, "Value", required: true

    # **Required.**
    # The condition to apply. To include the objects that match the
    # statement, specify `IS`. To exclude matching objects, specify
    # `IS_NOT`.
    member condition : (AWS::Forecast::FilterConditionString | ::String), "Condition", converter: AWS::Forecast::Converters::FilterConditionString, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::FilterConditionString, FilterConditionString,
    {Is, "IS", ""},
    {IsNot, "IS_NOT", ""},
  )

  # Provides a summary of the forecast export job properties used in the
  # ListForecastExportJobs operation. To get the complete set of properties,
  # call the DescribeForecastExportJob operation, and provide the listed
  # `ForecastExportJobArn`.
  class ForecastExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the forecast export job.
    member forecast_export_job_arn : ::String, "ForecastExportJobArn"

    # The name of the forecast export job.
    member forecast_export_job_name : ::String, "ForecastExportJobName"

    # The path to the Amazon Simple Storage Service (Amazon S3) bucket where
    # the forecast is exported.
    member destination : AWS::Forecast::DataDestination, "Destination"

    # The status of the forecast export job. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the forecast export job must be `ACTIVE` before you
    # can access the forecast in your S3 bucket.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the forecast export job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides a summary of the forecast properties used in the ListForecasts
  # operation. To get the complete set of properties, call the
  # DescribeForecast operation, and provide the `ForecastArn` that is listed
  # in the summary.
  class ForecastSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the forecast.
    member forecast_arn : ::String, "ForecastArn"

    # The name of the forecast.
    member forecast_name : ::String, "ForecastName"

    # The ARN of the predictor used to generate the forecast.
    member predictor_arn : ::String, "PredictorArn"

    # Whether the Forecast was created from an AutoPredictor.
    member created_using_auto_predictor : ::Bool, "CreatedUsingAutoPredictor"

    # The Amazon Resource Name (ARN) of the dataset group that provided the
    # data used to train the predictor.
    member dataset_group_arn : ::String, "DatasetGroupArn"

    # The status of the forecast. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the forecast must be `ACTIVE` before you can query or
    # export the forecast.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the forecast creation task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetAccuracyMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the predictor to get metrics for.
    member predictor_arn : ::String, "PredictorArn", required: true

    define_shape_methods
  end

  class GetAccuracyMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of results from evaluating the predictor.
    member predictor_evaluation_results : ::Array(AWS::Forecast::EvaluationResult), "PredictorEvaluationResults"

    # Whether the predictor was created with CreateAutoPredictor.
    member is_auto_predictor : ::Bool, "IsAutoPredictor"

    # **Note:**
    #
    # The `LatencyOptimized` AutoML override strategy is only available in
    # private beta. Contact Amazon Web Services Support or your account
    # manager to learn more about access privileges.
    #
    # The AutoML strategy used to train the predictor. Unless
    # `LatencyOptimized` is specified, the AutoML strategy optimizes
    # predictor accuracy.
    #
    # This parameter is only valid for predictors trained using AutoML.
    member auto_ml_override_strategy : (AWS::Forecast::AutoMLOverrideStrategy | ::String), "AutoMLOverrideStrategy", converter: AWS::Forecast::Converters::AutoMLOverrideStrategy

    # The accuracy metric used to optimize the predictor.
    member optimization_metric : (AWS::Forecast::OptimizationMetric | ::String), "OptimizationMetric", converter: AWS::Forecast::Converters::OptimizationMetric

    define_shape_methods
  end

  # Configuration information for a hyperparameter tuning job. You specify
  # this object in the CreatePredictor request.
  #
  # A *hyperparameter* is a parameter that governs the model training
  # process. You set hyperparameters before training starts, unlike model
  # parameters, which are determined during training. The values of the
  # hyperparameters effect which values are chosen for the model parameters.
  #
  # In a *hyperparameter tuning job*, Amazon Forecast chooses the set of
  # hyperparameter values that optimize a specified metric. Forecast
  # accomplishes this by running many training jobs over a range of
  # hyperparameter values. The optimum set of values depends on the
  # algorithm, the training data, and the specified metric objective.
  class HyperParameterTuningJobConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ranges of valid values for the hyperparameters.
    member parameter_ranges : AWS::Forecast::ParameterRanges, "ParameterRanges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::ImportMode, ImportMode,
    {Full, "FULL", ""},
    {Incremental, "INCREMENTAL", ""},
  )

  # **Note:**
  #
  # This object belongs to the CreatePredictor operation. If you created
  # your predictor with CreateAutoPredictor, see DataConfig.
  #
  # The data used to train a predictor. The data includes a dataset group
  # and any supplementary features. You specify this object in the
  # CreatePredictor request.
  class InputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset group.
    member dataset_group_arn : ::String, "DatasetGroupArn", required: true

    # An array of supplementary features. The only supported feature is a
    # holiday calendar.
    member supplementary_features : ::Array(AWS::Forecast::SupplementaryFeature), "SupplementaryFeatures"

    define_shape_methods
  end

  # Specifies an integer hyperparameter and it's range of tunable values.
  # This object is part of the ParameterRanges object.
  class IntegerParameterRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the hyperparameter to tune.
    member name : ::String, "Name", required: true

    # **Required.**
    # The maximum tunable value of the hyperparameter.
    member max_value : ::Int32, "MaxValue", required: true

    # **Required.**
    # The minimum tunable value of the hyperparameter.
    member min_value : ::Int32, "MinValue", required: true

    # The scale that hyperparameter tuning uses to search the hyperparameter
    # range. Valid values:
    #
    # Auto
    #
    # Amazon Forecast hyperparameter tuning chooses the best scale for the
    # hyperparameter.
    #
    # Linear
    #
    # Hyperparameter tuning searches the values in the hyperparameter range
    # by using a linear scale.
    #
    # Logarithmic
    #
    # Hyperparameter tuning searches the values in the hyperparameter range
    # by using a logarithmic scale.
    #
    # Logarithmic scaling works only for ranges that have values greater
    # than 0.
    #
    # ReverseLogarithmic
    #
    # Not supported for `IntegerParameterRange`.
    #
    # Reverse logarithmic scaling works only for ranges that are entirely
    # within the range 0
    #
    # For information about choosing a hyperparameter scale, see
    # [Hyperparameter
    # Scaling](http://docs.aws.amazon.com/sagemaker/latest/dg/automatic-model-tuning-define-ranges.html#scaling-type).
    # One of the following values:
    member scaling_type : (AWS::Forecast::ScalingType | ::String), "ScalingType", converter: AWS::Forecast::Converters::ScalingType

    define_shape_methods
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't process the request because it includes an invalid value or a
  # value that exceeds the valid range.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The token is not valid. Tokens expire after 24 hours.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The limit on the number of resources per account has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListDatasetGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatasetGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each dataset group's properties.
    member dataset_groups : ::Array(AWS::Forecast::DatasetGroupSummary), "DatasetGroups"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDatasetImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the datasets that match the
    # statement from the list, respectively. The match statement consists of
    # a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the datasets that match the statement, specify
    #   `IS`. To exclude matching datasets, specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `DatasetArn` and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all dataset import jobs whose status is ACTIVE,
    # you specify the following filter:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "Status", "Value": "ACTIVE"
    # } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListDatasetImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each dataset import job's
    # properties.
    member dataset_import_jobs : ::Array(AWS::Forecast::DatasetImportJobSummary), "DatasetImportJobs"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each dataset's properties.
    member datasets : ::Array(AWS::Forecast::DatasetSummary), "Datasets"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExplainabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a NextToken. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items returned in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, provide a condition and a match
    # statement. The condition is either `IS` or `IS_NOT`, which specifies
    # whether to include or exclude the resources that match the statement
    # from the list. The match statement consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `ResourceArn` and `Status`.
    # - `Value` - The value to match.
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListExplainabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize the properties of each
    # Explainability resource.
    member explainabilities : ::Array(AWS::Forecast::ExplainabilitySummary), "Explainabilities"

    # Returns this token if the response is truncated. To retrieve the next
    # set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExplainabilityExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a NextToken. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, provide a condition and a match
    # statement. The condition is either `IS` or `IS_NOT`, which specifies
    # whether to include or exclude resources that match the statement from
    # the list. The match statement consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `ResourceArn` and `Status`.
    # - `Value` - The value to match.
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListExplainabilityExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize the properties of each
    # Explainability export.
    member explainability_exports : ::Array(AWS::Forecast::ExplainabilityExportSummary), "ExplainabilityExports"

    # Returns this token if the response is truncated. To retrieve the next
    # set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListForecastExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the forecast export jobs that
    # match the statement from the list, respectively. The match statement
    # consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the forecast export jobs that match the
    #   statement, specify `IS`. To exclude matching forecast export jobs,
    #   specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `ForecastArn` and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all jobs that export a forecast named
    # *electricityforecast*, specify the following filter:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "ForecastArn", "Value":
    # "arn:aws:forecast:us-west-2::forecast/electricityforecast" } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListForecastExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each export job's properties.
    member forecast_export_jobs : ::Array(AWS::Forecast::ForecastExportJobSummary), "ForecastExportJobs"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListForecastsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the forecasts that match the
    # statement from the list, respectively. The match statement consists of
    # a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the forecasts that match the statement, specify
    #   `IS`. To exclude matching forecasts, specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `DatasetGroupArn`, `PredictorArn`, and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all forecasts whose status is not ACTIVE, you
    # would specify:
    #
    # `"Filters": [ { "Condition": "IS_NOT", "Key": "Status", "Value":
    # "ACTIVE" } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListForecastsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each forecast's properties.
    member forecasts : ::Array(AWS::Forecast::ForecastSummary), "Forecasts"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMonitorEvaluationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The maximum number of monitoring results to return.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor resource to get results
    # from.
    member monitor_arn : ::String, "MonitorArn", required: true

    # An array of filters. For each filter, provide a condition and a match
    # statement. The condition is either `IS` or `IS_NOT`, which specifies
    # whether to include or exclude the resources that match the statement
    # from the list. The match statement consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. The only valid value
    #   is `EvaluationState`.
    # - `Value` - The value to match. Valid values are only `SUCCESS` or
    #   `FAILURE`.
    #
    # For example, to list only successful monitor evaluations, you would
    # specify:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "EvaluationState", "Value":
    # "SUCCESS" } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListMonitorEvaluationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    # Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The monitoring results and predictor events collected by the monitor
    # resource during different windows of time.
    #
    # For information about monitoring see [Viewing Monitoring
    # Results](https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring-results.html).
    # For more information about retrieving monitoring results see [Viewing
    # Monitoring
    # Results](https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring-results.html).
    member predictor_monitor_evaluations : ::Array(AWS::Forecast::PredictorMonitorEvaluation), "PredictorMonitorEvaluations"

    define_shape_methods
  end

  class ListMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The maximum number of monitors to include in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, provide a condition and a match
    # statement. The condition is either `IS` or `IS_NOT`, which specifies
    # whether to include or exclude the resources that match the statement
    # from the list. The match statement consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. The only valid value
    #   is `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all monitors who's status is ACTIVE, you would
    # specify:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "Status", "Value": "ACTIVE"
    # } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each monitor's properties.
    member monitors : ::Array(AWS::Forecast::MonitorSummary), "Monitors"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPredictorBacktestExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a NextToken. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, provide a condition and a match
    # statement. The condition is either `IS` or `IS_NOT`, which specifies
    # whether to include or exclude the predictor backtest export jobs that
    # match the statement from the list. The match statement consists of a
    # key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the predictor backtest export jobs that match
    #   the statement, specify `IS`. To exclude matching predictor backtest
    #   export jobs, specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `PredictorArn` and `Status`.
    # - `Value` - The value to match.
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListPredictorBacktestExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize the properties of each predictor
    # backtest export job.
    member predictor_backtest_export_jobs : ::Array(AWS::Forecast::PredictorBacktestExportJobSummary), "PredictorBacktestExportJobs"

    # Returns this token if the response is truncated. To retrieve the next
    # set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPredictorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the predictors that match the
    # statement from the list, respectively. The match statement consists of
    # a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the predictors that match the statement,
    #   specify `IS`. To exclude matching predictors, specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `DatasetGroupArn` and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all predictors whose status is ACTIVE, you would
    # specify:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "Status", "Value": "ACTIVE"
    # } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListPredictorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that summarize each predictor's properties.
    member predictors : ::Array(AWS::Forecast::PredictorSummary), "Predictors"

    # If the response is truncated, Amazon Forecast returns this token. To
    # retrieve the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Array(AWS::Forecast::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListWhatIfAnalysesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the what-if analysis jobs that
    # match the statement from the list, respectively. The match statement
    # consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the what-if analysis jobs that match the
    #   statement, specify `IS`. To exclude matching what-if analysis jobs,
    #   specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `WhatIfAnalysisArn` and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all jobs that export a forecast named
    # *electricityWhatIf*, specify the following filter:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "WhatIfAnalysisArn",
    # "Value": "arn:aws:forecast:us-west-2::forecast/electricityWhatIf" } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListWhatIfAnalysesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `WhatIfAnalysisSummary` objects that describe the matched
    # analyses.
    member what_if_analyses : ::Array(AWS::Forecast::WhatIfAnalysisSummary), "WhatIfAnalyses"

    # If the response is truncated, Forecast returns this token. To retrieve
    # the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWhatIfForecastExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next  request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the what-if forecast export
    # jobs that match the statement from the list, respectively. The match
    # statement consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the forecast export jobs that match the
    #   statement, specify `IS`. To exclude matching forecast export jobs,
    #   specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `WhatIfForecastExportArn` and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all jobs that export a forecast named
    # *electricityWIFExport*, specify the following filter:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "WhatIfForecastExportArn",
    # "Value": "arn:aws:forecast:us-west-2::forecast/electricityWIFExport" }
    # ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListWhatIfForecastExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `WhatIfForecastExports` objects that describe the matched
    # forecast exports.
    member what_if_forecast_exports : ::Array(AWS::Forecast::WhatIfForecastExportSummary), "WhatIfForecastExports"

    # If the response is truncated, Forecast returns this token. To retrieve
    # the next set of results, use the token in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWhatIfForecastsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next  request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    # The number of items to return in the response.
    member max_results : ::Int32, "MaxResults"

    # An array of filters. For each filter, you provide a condition and a
    # match statement. The condition is either `IS` or `IS_NOT`, which
    # specifies whether to include or exclude the what-if forecast export
    # jobs that match the statement from the list, respectively. The match
    # statement consists of a key and a value.
    #
    # **Filter properties**
    #
    # - `Condition` - The condition to apply. Valid values are `IS` and
    #   `IS_NOT`. To include the forecast export jobs that match the
    #   statement, specify `IS`. To exclude matching forecast export jobs,
    #   specify `IS_NOT`.
    # - `Key` - The name of the parameter to filter on. Valid values are
    #   `WhatIfForecastArn` and `Status`.
    # - `Value` - The value to match.
    #
    # For example, to list all jobs that export a forecast named
    # *electricityWhatIfForecast*, specify the following filter:
    #
    # `"Filters": [ { "Condition": "IS", "Key": "WhatIfForecastArn",
    # "Value":
    # "arn:aws:forecast:us-west-2::forecast/electricityWhatIfForecast" } ]`
    member filters : ::Array(AWS::Forecast::Filter), "Filters"

    define_shape_methods
  end

  class ListWhatIfForecastsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `WhatIfForecasts` objects that describe the matched
    # forecasts.
    member what_if_forecasts : ::Array(AWS::Forecast::WhatIfForecastSummary), "WhatIfForecasts"

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next  request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # An individual metric Forecast calculated when monitoring predictor
  # usage. You can compare the value for this metric to the metric's value
  # in the Baseline to see how your predictor's performance is changing.
  #
  # For more information about metrics generated by Forecast see [Evaluating
  # Predictor
  # Accuracy](https://docs.aws.amazon.com/forecast/latest/dg/metrics.html)
  class MetricResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric.
    member metric_name : ::String, "MetricName"

    # The value for the metric.
    member metric_value : ::Float64, "MetricValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides metrics that are used to evaluate the performance of a
  # predictor. This object is part of the WindowSummary object.
  class Metrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** This property is deprecated, please refer to
    # ErrorMetrics for both RMSE and WAPE
    #
    # The root-mean-square error (RMSE).
    member rmse : ::Float64, "RMSE", converter: AWS::JSON::Float64Converter

    # An array of weighted quantile losses. Quantiles divide a probability
    # distribution into regions of equal probability. The distribution in
    # this case is the loss function.
    member weighted_quantile_losses : ::Array(AWS::Forecast::WeightedQuantileLoss), "WeightedQuantileLosses"

    # Provides detailed error metrics for each forecast type. Metrics
    # include root-mean square-error (RMSE), mean absolute percentage error
    # (MAPE), mean absolute scaled error (MASE), and weighted average
    # percentage error (WAPE).
    member error_metrics : ::Array(AWS::Forecast::ErrorMetric), "ErrorMetrics"

    # The average value of all weighted quantile losses.
    member average_weighted_quantile_loss : ::Float64, "AverageWeightedQuantileLoss", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration details for the predictor monitor.
  class MonitorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the monitor resource.
    member monitor_name : ::String, "MonitorName", required: true

    define_shape_methods
  end

  # The source of the data the monitor used during the evaluation.
  class MonitorDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the dataset import job used to
    # import the data that initiated the monitor evaluation.
    member dataset_import_job_arn : ::String, "DatasetImportJobArn"

    # The Amazon Resource Name (ARN) of the forecast the monitor used during
    # the evaluation.
    member forecast_arn : ::String, "ForecastArn"

    # The Amazon Resource Name (ARN) of the predictor resource you are
    # monitoring.
    member predictor_arn : ::String, "PredictorArn"

    define_shape_methods
  end

  # Provides information about the monitor resource.
  class MonitorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the monitor resource.
    member monitor_arn : ::String, "MonitorArn"

    # The status of the monitor. States include:
    #
    # - `ACTIVE`
    # - `ACTIVE_STOPPING`, `ACTIVE_STOPPED`
    # - `UPDATE_IN_PROGRESS`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    define_shape_methods
  end

  # Provides a summary of the monitor properties used in the ListMonitors
  # operation. To get a complete set of properties, call the DescribeMonitor
  # operation, and provide the listed `MonitorArn`.
  class MonitorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the monitor resource.
    member monitor_arn : ::String, "MonitorArn"

    # The name of the monitor resource.
    member monitor_name : ::String, "MonitorName"

    # The Amazon Resource Name (ARN) of the predictor being monitored.
    member resource_arn : ::String, "ResourceArn"

    # The status of the monitor. States include:
    #
    # - `ACTIVE`
    # - `ACTIVE_STOPPING`, `ACTIVE_STOPPED`
    # - `UPDATE_IN_PROGRESS`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # When the monitor resource was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the monitor resource was modified. The timestamp depends
    # on the status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `STOPPED` - When the resource stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the monitor creation finished or
    #   failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::Month, Month,
    {January, "JANUARY", ""},
    {February, "FEBRUARY", ""},
    {March, "MARCH", ""},
    {April, "APRIL", ""},
    {May, "MAY", ""},
    {June, "JUNE", ""},
    {July, "JULY", ""},
    {August, "AUGUST", ""},
    {September, "SEPTEMBER", ""},
    {October, "OCTOBER", ""},
    {November, "NOVEMBER", ""},
    {December, "DECEMBER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Forecast::Operation, Operation,
    {Add, "ADD", ""},
    {Subtract, "SUBTRACT", ""},
    {Multiply, "MULTIPLY", ""},
    {Divide, "DIVIDE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Forecast::OptimizationMetric, OptimizationMetric,
    {Wape, "WAPE", ""},
    {Rmse, "RMSE", ""},
    {AverageWeightedQuantileLoss, "AverageWeightedQuantileLoss", ""},
    {Mase, "MASE", ""},
    {Mape, "MAPE", ""},
  )

  # Specifies the categorical, continuous, and integer hyperparameters, and
  # their ranges of tunable values. The range of tunable values determines
  # which values that a hyperparameter tuning job can choose for the
  # specified hyperparameter. This object is part of the
  # HyperParameterTuningJobConfig object.
  class ParameterRanges
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the tunable range for each categorical hyperparameter.
    member categorical_parameter_ranges : ::Array(AWS::Forecast::CategoricalParameterRange), "CategoricalParameterRanges"

    # Specifies the tunable range for each continuous hyperparameter.
    member continuous_parameter_ranges : ::Array(AWS::Forecast::ContinuousParameterRange), "ContinuousParameterRanges"

    # Specifies the tunable range for each integer hyperparameter.
    member integer_parameter_ranges : ::Array(AWS::Forecast::IntegerParameterRange), "IntegerParameterRanges"

    define_shape_methods
  end

  # Provides a summary of the predictor backtest export job properties used
  # in the ListPredictorBacktestExportJobs operation. To get a complete set
  # of properties, call the DescribePredictorBacktestExportJob operation,
  # and provide the listed `PredictorBacktestExportJobArn`.
  class PredictorBacktestExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the predictor backtest export job.
    member predictor_backtest_export_job_arn : ::String, "PredictorBacktestExportJobArn"

    # The name of the predictor backtest export job.
    member predictor_backtest_export_job_name : ::String, "PredictorBacktestExportJobName"

    member destination : AWS::Forecast::DataDestination, "Destination"

    # The status of the predictor backtest export job. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    member status : ::String, "Status"

    # Information about any errors that may have occurred during the
    # backtest export.
    member message : ::String, "Message"

    # When the predictor backtest export job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Metrics you can use as a baseline for comparison purposes. Use these
  # metrics when you interpret monitoring results for an auto predictor.
  class PredictorBaseline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The initial [accuracy
    # metrics](https://docs.aws.amazon.com/forecast/latest/dg/metrics.html)
    # for the predictor. Use these metrics as a baseline for comparison
    # purposes as you use your predictor and the metrics change.
    member baseline_metrics : ::Array(AWS::Forecast::BaselineMetric), "BaselineMetrics"

    define_shape_methods
  end

  # Provides details about a predictor event, such as a retraining.
  class PredictorEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of event. For example, `Retrain`. A retraining event denotes
    # the timepoint when a predictor was retrained. Any monitor results from
    # before the `Datetime` are from the previous predictor. Any new metrics
    # are for the newly retrained predictor.
    member detail : ::String, "Detail"

    # The timestamp for when the event occurred.
    member datetime : ::Time, "Datetime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The algorithm used to perform a backtest and the status of those tests.
  class PredictorExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the algorithm used to test the predictor.
    member algorithm_arn : ::String, "AlgorithmArn"

    # An array of test windows used to evaluate the algorithm. The
    # `NumberOfBacktestWindows` from the object determines the number of
    # windows in the array.
    member test_windows : ::Array(AWS::Forecast::TestWindowSummary), "TestWindows"

    define_shape_methods
  end

  # Contains details on the backtests performed to evaluate the accuracy of
  # the predictor. The tests are returned in descending order of accuracy,
  # with the most accurate backtest appearing first. You specify the number
  # of backtests to perform when you call the operation.
  class PredictorExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the backtests performed to evaluate the accuracy of the
    # predictor against a particular algorithm. The
    # `NumberOfBacktestWindows` from the object determines the number of
    # windows in the array.
    member predictor_executions : ::Array(AWS::Forecast::PredictorExecution), "PredictorExecutions"

    define_shape_methods
  end

  # Describes the results of a monitor evaluation.
  class PredictorMonitorEvaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource to monitor.
    member resource_arn : ::String, "ResourceArn"

    # The Amazon Resource Name (ARN) of the monitor resource.
    member monitor_arn : ::String, "MonitorArn"

    # The timestamp that indicates when the monitor evaluation was started.
    member evaluation_time : ::Time, "EvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the monitor evaluation. The state can be `SUCCESS` or
    # `FAILURE`.
    member evaluation_state : ::String, "EvaluationState"

    # The timestamp that indicates the start of the window that is used for
    # monitor evaluation.
    member window_start_datetime : ::Time, "WindowStartDatetime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates the end of the window that is used for
    # monitor evaluation.
    member window_end_datetime : ::Time, "WindowEndDatetime", converter: AWS::JSON::EpochSecondsConverter

    # Provides details about a predictor event, such as a retraining.
    member predictor_event : AWS::Forecast::PredictorEvent, "PredictorEvent"

    # The source of the data the monitor resource used during the
    # evaluation.
    member monitor_data_source : AWS::Forecast::MonitorDataSource, "MonitorDataSource"

    # A list of metrics Forecast calculated when monitoring a predictor. You
    # can compare the value for each metric in the list to the metric's
    # value in the Baseline to see how your predictor's performance is
    # changing.
    member metric_results : ::Array(AWS::Forecast::MetricResult), "MetricResults"

    # The number of items considered during the evaluation.
    member num_items_evaluated : ::Int64, "NumItemsEvaluated"

    # Information about any errors that may have occurred during the monitor
    # evaluation.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Provides a summary of the predictor properties that are used in the
  # ListPredictors operation. To get the complete set of properties, call
  # the DescribePredictor operation, and provide the listed `PredictorArn`.
  class PredictorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the predictor.
    member predictor_arn : ::String, "PredictorArn"

    # The name of the predictor.
    member predictor_name : ::String, "PredictorName"

    # The Amazon Resource Name (ARN) of the dataset group that contains the
    # data used to train the predictor.
    member dataset_group_arn : ::String, "DatasetGroupArn"

    # Whether AutoPredictor was used to create the predictor.
    member is_auto_predictor : ::Bool, "IsAutoPredictor"

    # A summary of the reference predictor used if the predictor was
    # retrained or upgraded.
    member reference_predictor_summary : AWS::Forecast::ReferencePredictorSummary, "ReferencePredictorSummary"

    # The status of the predictor. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    #
    # **Note:**
    #
    # The `Status` of the predictor must be `ACTIVE` before you can use the
    # predictor to create a forecast.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the model training task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides a summary of the reference predictor used when retraining or
  # upgrading a predictor.
  class ReferencePredictorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the reference predictor.
    member arn : ::String, "Arn"

    # Whether the reference predictor is `Active` or `Deleted`.
    member state : (AWS::Forecast::State | ::String), "State", converter: AWS::Forecast::Converters::State

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There is already a resource with this name. Try again with a different
  # name.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource is in use.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a resource with that Amazon Resource Name (ARN). Check the
  # ARN and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class ResumeResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor resource to resume.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # The path to the file(s) in an Amazon Simple Storage Service (Amazon S3)
  # bucket, and an Identity and Access Management (IAM) role that Amazon
  # Forecast can assume to access the file(s). Optionally, includes an Key
  # Management Service (KMS) key. This object is part of the DataSource
  # object that is submitted in the CreateDatasetImportJob request, and part
  # of the DataDestination object.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to an Amazon Simple Storage Service (Amazon S3) bucket or
    # file(s) in an Amazon S3 bucket.
    member path : ::String, "Path", required: true

    # **Required.**
    # The ARN of the Identity and Access Management (IAM) role that Amazon
    # Forecast can assume to access the Amazon S3 bucket or files. If you
    # provide a value for the `KMSKeyArn` key, the role must allow access to
    # the key.
    #
    # Passing a role across Amazon Web Services accounts is not allowed. If
    # you pass a role that isn't in your account, you get an
    # `InvalidInputException` error.
    member role_arn : ::String, "RoleArn", required: true

    # The Amazon Resource Name (ARN) of an Key Management Service (KMS) key.
    member kms_key_arn : ::String, "KMSKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::ScalingType, ScalingType,
    {Auto, "Auto", ""},
    {Linear, "Linear", ""},
    {Logarithmic, "Logarithmic", ""},
    {ReverseLogarithmic, "ReverseLogarithmic", ""},
  )

  # Defines the fields of a dataset.
  class Schema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of attributes specifying the name and type of each field in a
    # dataset.
    member attributes : ::Array(AWS::Forecast::SchemaAttribute), "Attributes"

    define_shape_methods
  end

  # An attribute of a schema, which defines a dataset field. A schema
  # attribute is required for every field in a dataset. The
  # [Schema](https://docs.aws.amazon.com/forecast/latest/dg/API_Schema.html)
  # object contains an array of `SchemaAttribute` objects.
  class SchemaAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset field.
    member attribute_name : ::String, "AttributeName"

    # The data type of the field.
    #
    # For a related time series dataset, other than date, item_id, and
    # forecast dimensions attributes, all attributes should be of numerical
    # type (integer/float).
    member attribute_type : (AWS::Forecast::AttributeType | ::String), "AttributeType", converter: AWS::Forecast::Converters::AttributeType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::State, State,
    {Active, "Active", ""},
    {Deleted, "Deleted", ""},
  )

  # Provides statistics for each data field imported into to an Amazon
  # Forecast dataset with the
  # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
  # operation.
  class Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of values in the field. If the response value is -1, refer
    # to `CountLong`.
    member count : ::Int32, "Count"

    # The number of distinct values in the field. If the response value is
    # -1, refer to `CountDistinctLong`.
    member count_distinct : ::Int32, "CountDistinct"

    # The number of null values in the field. If the response value is -1,
    # refer to `CountNullLong`.
    member count_null : ::Int32, "CountNull"

    # The number of NAN (not a number) values in the field. If the response
    # value is -1, refer to `CountNanLong`.
    member count_nan : ::Int32, "CountNan"

    # For a numeric field, the minimum value in the field.
    member min : ::String, "Min"

    # For a numeric field, the maximum value in the field.
    member max : ::String, "Max"

    # For a numeric field, the average value in the field.
    member avg : ::Float64, "Avg", converter: AWS::JSON::Float64Converter

    # For a numeric field, the standard deviation.
    member stddev : ::Float64, "Stddev", converter: AWS::JSON::Float64Converter

    # The number of values in the field. `CountLong` is used instead of
    # `Count` if the value is greater than 2,147,483,647.
    member count_long : ::Int64, "CountLong"

    # The number of distinct values in the field. `CountDistinctLong` is
    # used instead of `CountDistinct` if the value is greater than
    # 2,147,483,647.
    member count_distinct_long : ::Int64, "CountDistinctLong"

    # The number of null values in the field. `CountNullLong` is used
    # instead of `CountNull` if the value is greater than 2,147,483,647.
    member count_null_long : ::Int64, "CountNullLong"

    # The number of NAN (not a number) values in the field. `CountNanLong`
    # is used instead of `CountNan` if the value is greater than
    # 2,147,483,647.
    member count_nan_long : ::Int64, "CountNanLong"

    define_shape_methods
  end

  class StopResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource to stop.
    # The supported ARNs are `DatasetImportJobArn`, `PredictorArn`,
    # `PredictorBacktestExportJobArn`, `ForecastArn`,
    # `ForecastExportJobArn`, `ExplainabilityArn`, and
    # `ExplainabilityExportArn`.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # **Note:**
  #
  # This object belongs to the CreatePredictor operation. If you created
  # your predictor with CreateAutoPredictor, see AdditionalDataset.
  #
  # Describes a supplementary feature of a dataset group. This object is
  # part of the InputDataConfig object. Forecast supports the Weather Index
  # and Holidays built-in featurizations.
  #
  # **Weather Index**
  #
  # The Amazon Forecast Weather Index is a built-in featurization that
  # incorporates historical and projected weather information into your
  # model. The Weather Index supplements your datasets with over two years
  # of historical weather data and up to 14 days of projected weather data.
  # For more information, see [Amazon Forecast Weather
  # Index](https://docs.aws.amazon.com/forecast/latest/dg/weather.html).
  #
  # **Holidays**
  #
  # Holidays is a built-in featurization that incorporates a
  # feature-engineered dataset of national holiday information into your
  # model. It provides native support for the holiday calendars of 66
  # countries. To view the holiday calendars, refer to the
  # [Jollyday](http://jollyday.sourceforge.net/data.html) library. For more
  # information, see [Holidays
  # Featurization](https://docs.aws.amazon.com/forecast/latest/dg/holidays.html).
  class SupplementaryFeature
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the feature. Valid values: `"holiday"` and `"weather"`.
    member name : ::String, "Name", required: true

    # **Required.**
    # **Weather Index**
    #
    # To enable the Weather Index, set the value to `"true"`
    #
    # **Holidays**
    #
    # To enable Holidays, specify a country with one of the following
    # two-letter country codes:
    #
    # - "AL" - ALBANIA
    # - "AR" - ARGENTINA
    # - "AT" - AUSTRIA
    # - "AU" - AUSTRALIA
    # - "BA" - BOSNIA HERZEGOVINA
    # - "BE" - BELGIUM
    # - "BG" - BULGARIA
    # - "BO" - BOLIVIA
    # - "BR" - BRAZIL
    # - "BY" - BELARUS
    # - "CA" - CANADA
    # - "CL" - CHILE
    # - "CO" - COLOMBIA
    # - "CR" - COSTA RICA
    # - "HR" - CROATIA
    # - "CZ" - CZECH REPUBLIC
    # - "DK" - DENMARK
    # - "EC" - ECUADOR
    # - "EE" - ESTONIA
    # - "ET" - ETHIOPIA
    # - "FI" - FINLAND
    # - "FR" - FRANCE
    # - "DE" - GERMANY
    # - "GR" - GREECE
    # - "HU" - HUNGARY
    # - "IS" - ICELAND
    # - "IN" - INDIA
    # - "IE" - IRELAND
    # - "IT" - ITALY
    # - "JP" - JAPAN
    # - "KZ" - KAZAKHSTAN
    # - "KR" - KOREA
    # - "LV" - LATVIA
    # - "LI" - LIECHTENSTEIN
    # - "LT" - LITHUANIA
    # - "LU" - LUXEMBOURG
    # - "MK" - MACEDONIA
    # - "MT" - MALTA
    # - "MX" - MEXICO
    # - "MD" - MOLDOVA
    # - "ME" - MONTENEGRO
    # - "NL" - NETHERLANDS
    # - "NZ" - NEW ZEALAND
    # - "NI" - NICARAGUA
    # - "NG" - NIGERIA
    # - "NO" - NORWAY
    # - "PA" - PANAMA
    # - "PY" - PARAGUAY
    # - "PE" - PERU
    # - "PL" - POLAND
    # - "PT" - PORTUGAL
    # - "RO" - ROMANIA
    # - "RU" - RUSSIA
    # - "RS" - SERBIA
    # - "SK" - SLOVAKIA
    # - "SI" - SLOVENIA
    # - "ZA" - SOUTH AFRICA
    # - "ES" - SPAIN
    # - "SE" - SWEDEN
    # - "CH" - SWITZERLAND
    # - "UA" - UKRAINE
    # - "AE" - UNITED ARAB EMIRATES
    # - "US" - UNITED STATES
    # - "UK" - UNITED KINGDOM
    # - "UY" - URUGUAY
    # - "VE" - VENEZUELA
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The optional metadata that you apply to a resource to help you
  # categorize and organize them. Each tag consists of a key and an optional
  # value, both of which you define.
  #
  # The following basic restrictions apply to tags:
  #
  # - Maximum number of tags per resource - 50.
  # - For each resource, each tag key must be unique, and each tag key can
  #   have only one value.
  # - Maximum key length - 128 Unicode characters in UTF-8.
  # - Maximum value length - 256 Unicode characters in UTF-8.
  # - If your tagging schema is used across multiple services and resources,
  #   remember that other services may have restrictions on allowed
  #   characters. Generally allowed characters are: letters, numbers, and
  #   spaces representable in UTF-8, and the following characters: + - = . _
  #   : / @.
  # - Tag keys and values are case sensitive.
  # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
  #   such as a prefix for keys as it is reserved for Amazon Web Services
  #   use. You cannot edit or delete tag keys with this prefix. Values can
  #   have this prefix. If a tag value has `aws` as its prefix but the key
  #   does not, then Forecast considers it to be a user tag and will count
  #   against the limit of 50 tags. Tags with only the key prefix of `aws`
  #   do not count against your tags per resource limit.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One part of a key-value pair that makes up a tag. A `key` is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "Key", required: true

    # **Required.**
    # The optional part of a key-value pair that makes up a tag. A `value`
    # acts as a descriptor within a tag category (key).
    member value : ::String, "Value", required: true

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

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to add to the resource. A tag is an array of key-value pairs.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use `aws:`, `AWS:`, or any upper or lowercase combination of
    #   such as a prefix for keys as it is reserved for Amazon Web Services
    #   use. You cannot edit or delete tag keys with this prefix. Values can
    #   have this prefix. If a tag value has `aws` as its prefix but the key
    #   does not, then Forecast considers it to be a user tag and will count
    #   against the limit of 50 tags. Tags with only the key prefix of `aws`
    #   do not count against your tags per resource limit.
    member tags : ::Array(AWS::Forecast::Tag), "Tags", required: true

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

  # The status, start time, and end time of a backtest, as well as a failure
  # reason if applicable.
  class TestWindowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time at which the test began.
    member test_window_start : ::Time, "TestWindowStart", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the test ended.
    member test_window_end : ::Time, "TestWindowEnd", converter: AWS::JSON::EpochSecondsConverter

    # The status of the test. Possible status values are:
    #
    # - `ACTIVE`
    # - `CREATE_IN_PROGRESS`
    # - `CREATE_FAILED`
    member status : ::String, "Status"

    # If the test failed, the reason why it failed.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The time boundary Forecast uses to align and aggregate your data to
  # match your forecast frequency. Provide the unit of time and the time
  # boundary as a key value pair. If you don't provide a time boundary,
  # Forecast uses a set of [Default Time
  # Boundaries](https://docs.aws.amazon.com/forecast/latest/dg/data-aggregation.html#default-time-boundaries).
  #
  # For more information about aggregation, see [Data Aggregation for
  # Different Forecast
  # Frequencies](https://docs.aws.amazon.com/forecast/latest/dg/data-aggregation.html).
  # For more information setting a custom time boundary, see [Specifying a
  # Time
  # Boundary](https://docs.aws.amazon.com/forecast/latest/dg/data-aggregation.html#specifying-time-boundary).
  class TimeAlignmentBoundary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The month to use for time alignment during aggregation. The month must
    # be in uppercase.
    member month : (AWS::Forecast::Month | ::String), "Month", converter: AWS::Forecast::Converters::Month

    # The day of the month to use for time alignment during aggregation.
    member day_of_month : ::Int32, "DayOfMonth"

    # The day of week to use for time alignment during aggregation. The day
    # must be in uppercase.
    member day_of_week : (AWS::Forecast::DayOfWeek | ::String), "DayOfWeek", converter: AWS::Forecast::Converters::DayOfWeek

    # The hour of day to use for time alignment during aggregation.
    member hour : ::Int32, "Hour"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::TimePointGranularity, TimePointGranularity,
    {All, "ALL", ""},
    {Specific, "SPECIFIC", ""},
  )

  # Creates a subset of items within an attribute that are modified. For
  # example, you can use this operation to create a subset of items that
  # cost $5 or less. To do this, you specify `"AttributeName": "price"`,
  # `"AttributeValue": "5"`, and `"Condition": "LESS_THAN"`. Pair this
  # operation with the Action operation within the
  # CreateWhatIfForecastRequest$TimeSeriesTransformations operation to
  # define how the attribute is modified.
  class TimeSeriesCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The item_id, dimension name, IM name, or timestamp that you are
    # modifying.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The value that is applied for the chosen `Condition`.
    member attribute_value : ::String, "AttributeValue", required: true

    # **Required.**
    # The condition to apply. Valid values are `EQUALS`, `NOT_EQUALS`,
    # `LESS_THAN` and `GREATER_THAN`.
    member condition : (AWS::Forecast::Condition | ::String), "Condition", converter: AWS::Forecast::Converters::Condition, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Forecast::TimeSeriesGranularity, TimeSeriesGranularity,
    {All, "ALL", ""},
    {Specific, "SPECIFIC", ""},
  )

  # Details about the import file that contains the time series for which
  # you want to create forecasts.
  class TimeSeriesIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member data_source : AWS::Forecast::DataSource, "DataSource"

    member schema : AWS::Forecast::Schema, "Schema"

    # The format of the data, either CSV or PARQUET.
    member format : ::String, "Format"

    define_shape_methods
  end

  # A replacement dataset is a modified version of the baseline related time
  # series that contains only the values that you want to include in a
  # what-if forecast. The replacement dataset must contain the forecast
  # dimensions and item identifiers in the baseline related time series as
  # well as at least 1 changed time series. This dataset is merged with the
  # baseline related time series to create a transformed dataset that is
  # used for the what-if forecast.
  class TimeSeriesReplacementsDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member s3_config : AWS::Forecast::S3Config, "S3Config", required: true

    # **Required.**
    member schema : AWS::Forecast::Schema, "Schema", required: true

    # The format of the replacement data, CSV or PARQUET.
    member format : ::String, "Format"

    # The timestamp format of the replacement data.
    member timestamp_format : ::String, "TimestampFormat"

    define_shape_methods
  end

  # Defines the set of time series that are used to create the forecasts in
  # a `TimeSeriesIdentifiers` object.
  #
  # The `TimeSeriesIdentifiers` object needs the following information:
  #
  # - `DataSource`
  # - `Format`
  # - `Schema`
  class TimeSeriesSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the import file that contains the time series for which
    # you want to create forecasts.
    member time_series_identifiers : AWS::Forecast::TimeSeriesIdentifiers, "TimeSeriesIdentifiers"

    define_shape_methods
  end

  # A transformation function is a pair of operations that select and modify
  # the rows in a related time series. You select the rows that you want
  # with a condition operation and you modify the rows with a transformation
  # operation. All conditions are joined with an AND operation, meaning that
  # all conditions must be true for the transformation to be applied.
  # Transformations are applied in the order that they are listed.
  class TimeSeriesTransformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of actions that define a time series and how it is
    # transformed. These transformations create a new time series that is
    # used for the what-if analysis.
    member action : AWS::Forecast::Action, "Action"

    # An array of conditions that define which members of the related time
    # series are transformed.
    member time_series_conditions : ::Array(AWS::Forecast::TimeSeriesCondition), "TimeSeriesConditions"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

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

  class UpdateDatasetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dataset group.
    member dataset_group_arn : ::String, "DatasetGroupArn", required: true

    # **Required.**
    # An array of the Amazon Resource Names (ARNs) of the datasets to add to
    # the dataset group.
    member dataset_arns : ::Array(::String), "DatasetArns", required: true

    define_shape_methods
  end

  class UpdateDatasetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The weighted loss value for a quantile. This object is part of the
  # Metrics object.
  class WeightedQuantileLoss
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quantile. Quantiles divide a probability distribution into regions
    # of equal probability. For example, if the distribution was divided
    # into 5 regions of equal probability, the quantiles would be 0.2, 0.4,
    # 0.6, and 0.8.
    member quantile : ::Float64, "Quantile", converter: AWS::JSON::Float64Converter

    # The difference between the predicted value and the actual value over
    # the quantile, weighted (normalized) by dividing by the sum over all
    # quantiles.
    member loss_value : ::Float64, "LossValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides a summary of the what-if analysis properties used in the
  # ListWhatIfAnalyses operation. To get the complete set of properties,
  # call the DescribeWhatIfAnalysis operation, and provide the
  # `WhatIfAnalysisArn` that is listed in the summary.
  class WhatIfAnalysisSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if analysis.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn"

    # The name of the what-if analysis.
    member what_if_analysis_name : ::String, "WhatIfAnalysisName"

    # The Amazon Resource Name (ARN) of the baseline forecast that is being
    # used in this what-if analysis.
    member forecast_arn : ::String, "ForecastArn"

    # The status of the what-if analysis. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the what-if analysis must be `ACTIVE` before you can
    # access the analysis.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the what-if analysis was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides a summary of the what-if forecast export properties used in the
  # ListWhatIfForecastExports operation. To get the complete set of
  # properties, call the DescribeWhatIfForecastExport operation, and provide
  # the `WhatIfForecastExportArn` that is listed in the summary.
  class WhatIfForecastExportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if forecast export.
    member what_if_forecast_export_arn : ::String, "WhatIfForecastExportArn"

    # An array of Amazon Resource Names (ARNs) that define the what-if
    # forecasts included in the export.
    member what_if_forecast_arns : ::Array(::String), "WhatIfForecastArns"

    # The what-if forecast export name.
    member what_if_forecast_export_name : ::String, "WhatIfForecastExportName"

    # The path to the Amazon Simple Storage Service (Amazon S3) bucket where
    # the forecast is exported.
    member destination : AWS::Forecast::DataDestination, "Destination"

    # The status of the what-if forecast export. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the what-if analysis must be `ACTIVE` before you can
    # access the analysis.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the what-if forecast export was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides a summary of the what-if forecast properties used in the
  # ListWhatIfForecasts operation. To get the complete set of properties,
  # call the DescribeWhatIfForecast operation, and provide the
  # `WhatIfForecastArn` that is listed in the summary.
  class WhatIfForecastSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the what-if forecast.
    member what_if_forecast_arn : ::String, "WhatIfForecastArn"

    # The name of the what-if forecast.
    member what_if_forecast_name : ::String, "WhatIfForecastName"

    # The Amazon Resource Name (ARN) of the what-if analysis that contains
    # this what-if forecast.
    member what_if_analysis_arn : ::String, "WhatIfAnalysisArn"

    # The status of the what-if forecast. States include:
    #
    # - `ACTIVE`
    # - `CREATE_PENDING`, `CREATE_IN_PROGRESS`, `CREATE_FAILED`
    # - `CREATE_STOPPING`, `CREATE_STOPPED`
    # - `DELETE_PENDING`, `DELETE_IN_PROGRESS`, `DELETE_FAILED`
    #
    # **Note:**
    #
    # The `Status` of the what-if analysis must be `ACTIVE` before you can
    # access the analysis.
    member status : ::String, "Status"

    # If an error occurred, an informational message about the error.
    member message : ::String, "Message"

    # When the what-if forecast was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the resource was modified. The timestamp depends on the
    # status of the job:
    #
    # - `CREATE_PENDING` - The `CreationTime`.
    # - `CREATE_IN_PROGRESS` - The current timestamp.
    # - `CREATE_STOPPING` - The current timestamp.
    # - `CREATE_STOPPED` - When the job stopped.
    # - `ACTIVE` or `CREATE_FAILED` - When the job finished or failed.
    member last_modification_time : ::Time, "LastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The metrics for a time range within the evaluation portion of a dataset.
  # This object is part of the EvaluationResult object.
  #
  # The `TestWindowStart` and `TestWindowEnd` parameters are determined by
  # the `BackTestWindowOffset` parameter of the EvaluationParameters object.
  class WindowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp that defines the start of the window.
    member test_window_start : ::Time, "TestWindowStart", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that defines the end of the window.
    member test_window_end : ::Time, "TestWindowEnd", converter: AWS::JSON::EpochSecondsConverter

    # The number of data points within the window.
    member item_count : ::Int32, "ItemCount"

    # The type of evaluation.
    #
    # - `SUMMARY` - The average metrics across all windows.
    # - `COMPUTED` - The metrics for the specified window.
    member evaluation_type : (AWS::Forecast::EvaluationType | ::String), "EvaluationType", converter: AWS::Forecast::Converters::EvaluationType

    # Provides metrics used to evaluate the performance of a predictor.
    member metrics : AWS::Forecast::Metrics, "Metrics"

    define_shape_methods
  end
end
