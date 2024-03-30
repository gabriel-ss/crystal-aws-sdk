require "../../src/aws-sdk/core/middleware/pipeline"
require "../../src/aws-sdk/core/middleware/retry"
require "../../src/aws-sdk/core/credentials_resolver"

# Fixtures shared by the middleware and `PooledClient` specs.
module MiddlewareSpecHelpers
  # A retry middleware that never waits.
  class SilentRetry < AWS::RetryMiddleware
    protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
    end
  end

  # A config with static credentials; `options` are further `Config.new` arguments.
  def self.config(*, region : String = "us-east-1", **options) : AWS::Config
    AWS::Config.new(
      **options,
      region: region,
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    )
  end

  def self.context(
    *,
    method : String = "GET",
    path : String = "/",
    headers : HTTP::Headers = HTTP::Headers.new,
    body : IO | String? = nil,
    endpoint : String = "https://example.amazonaws.com",
    service : String = "test",
    region : String = "us-east-1",
    operation : String = "Test",
    config : AWS::Config = MiddlewareSpecHelpers.config,
    traits : AWS::Middleware::OperationTraits = AWS::Middleware::OperationTraits.new,
  ) : AWS::Middleware::Context
    AWS::Middleware::Context.new(
      request: HTTP::Request.new(method, path, headers, body),
      endpoint: URI.parse(endpoint),
      service: service,
      region: region,
      operation: operation,
      config: config,
      traits: traits,
    )
  end
end
