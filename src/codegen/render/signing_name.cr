# SigV4 signing name: the `aws.auth#sigv4` name, else the endpoint prefix. The
# two differ for some services (Bedrock Runtime signs as `bedrock`).
module AWS::Codegen::Render
  def self.signing_name_for(sigv4_name : String?, endpoint_prefix : String) : String
    sigv4_name || endpoint_prefix
  end

  # Returns `{bearer_auth_env_key, bearer_only}` for the service:
  # * no `@httpBearerAuth` → `{nil, false}`
  # * bearer + SigV4 → `{signing_name, false}`: dual-mode, with the token
  #   discovered from `AWS_BEARER_TOKEN_<SIGNING_NAME>` as the JS and Go SDKs do
  # * bearer without SigV4, or an `@auth` list naming only bearer →
  #   `{nil, true}`; no env lookup, and the client fails at construction
  #   without a bearer source.
  def self.bearer_flags_for(service : ServiceAPI::Shape::Service, signing_name : String) : {String?, Bool}
    traits = service.traits
    return {nil, false} unless traits.http_bearer_auth?
    has_sigv4 = !traits.sigv4.nil?
    schemes = traits.auth_schemes
    # The service-level `@auth` list bounds what any operation can use.
    narrowed_to_bearer = schemes && schemes.all? { |s| s == "smithy.api#httpBearerAuth" }
    if narrowed_to_bearer || !has_sigv4
      {nil, true}
    else
      {signing_name, false}
    end
  end
end
