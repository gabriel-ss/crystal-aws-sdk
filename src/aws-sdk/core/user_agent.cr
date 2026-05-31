require "./version"

module AWS::Core
  # User-Agent for the credential providers' direct HTTP calls (STS, ECS,
  # IMDS, SSO), so CloudTrail attributes them to the SDK. Service clients
  # set their own via the middleware chain.
  USER_AGENT = "aws-sdk-crystal/#{VERSION} crystal/#{Crystal::VERSION}"
end
