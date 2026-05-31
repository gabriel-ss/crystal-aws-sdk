require "./errors"
require "./shared_config"
require "./auth/common"
require "./auth/ec2_credentials"

module AWS::RegionResolver
  extend self

  # Raised when no region source (env, shared config, IMDS) resolves.
  class RegionNotFoundError < ::AWS::Error
    getter profile : String

    def initialize(@profile : String)
      super("AWS region could not be inferred for profile '#{@profile}' from AWS_REGION, AWS_DEFAULT_REGION, ~/.aws/credentials, or ~/.aws/config")
    end
  end

  # Resolves the region, in order:
  #
  #   1. `AWS_REGION`
  #   2. `AWS_DEFAULT_REGION` (legacy AWS CLI variable)
  #   3. The profile's `region` in `~/.aws/credentials` / `~/.aws/config`
  #      (credentials file wins on overlap)
  #   4. IMDS `placement/region`, unless `AWS_EC2_METADATA_DISABLED=true`
  #
  # Raises `RegionNotFoundError` when nothing resolves. `profile: nil`
  # uses `AWS_PROFILE`, then `AWS_DEFAULT_PROFILE`, then `"default"`.
  # Empty env values count as unset.
  def from_environment(profile : String? = nil) : String
    if region = ENV["AWS_REGION"]?.presence
      return region
    end

    if region = ENV["AWS_DEFAULT_REGION"]?.presence
      return region
    end

    resolved_profile = profile || ENV["AWS_PROFILE"]?.presence || ENV["AWS_DEFAULT_PROFILE"]?.presence || "default"
    profile_data = SharedConfig.load_profile(resolved_profile)
    if profile_data && (region = profile_data["region"]?.presence)
      return region
    end

    # nil when IMDS is disabled, unreachable (non-EC2 host), times out
    # or returns non-2xx.
    if region = Auth::EC2Credentials.fetch_region(profile)
      return region
    end

    raise RegionNotFoundError.new(resolved_profile)
  end
end
