require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerMetrics
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("metrics.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker Metrics")
    end

    # Used to retrieve training metrics from SageMaker.
    rest_operation batch_get_metrics, "BatchGetMetrics", ::AWS::SageMakerMetrics::BatchGetMetricsRequest, ::AWS::SageMakerMetrics::BatchGetMetricsResponse, "POST", "/BatchGetMetrics",
      body: input.to_json, content_type: "application/json"

    # Used to ingest training metrics into SageMaker. These metrics can be
    # visualized in SageMaker Studio.
    rest_operation batch_put_metrics, "BatchPutMetrics", ::AWS::SageMakerMetrics::BatchPutMetricsRequest, ::AWS::SageMakerMetrics::BatchPutMetricsResponse, "PUT", "/BatchPutMetrics",
      body: input.to_json, content_type: "application/json"

    OPERATIONS = {
      {name: :batch_get_metrics, input: BatchGetMetricsRequest, output: BatchGetMetricsResponse, kind: :request},
      {name: :batch_put_metrics, input: BatchPutMetricsRequest, output: BatchPutMetricsResponse, kind: :request},
    }
  end
end
