module AWS::Auth
  # Raised at config load when a profile or `[sso-session]` section lacks a
  # required field. The message names the section, field, and file to check.
  class ProfileMissingFieldError < ::AWS::Error
    getter field : String

    def initialize(@field : String, profile : String?)
      section_label = profile.try(&.inspect) || "(unnamed)"
      hint = ProfileMissingFieldError.hint_for(@field, profile)
      super(
        "AWS profile #{section_label} is missing required field #{@field.inspect}. #{hint}"
      )
    end

    # `sso_*` fields live in `~/.aws/config`; others in `~/.aws/credentials`.
    def self.hint_for(field : String, profile : String?) : String
      if field.starts_with?("sso_")
        section_hint =
          if profile && profile.starts_with?("sso-session ")
            "the `[sso-session #{profile.lchop("sso-session ").inspect}]` block"
          else
            "the profile's [section]"
          end
        "Check `~/.aws/config` (or the file pointed at by `AWS_CONFIG_FILE`) — #{section_hint} must set `#{field}`."
      else
        "Check `~/.aws/credentials` (or the file pointed at by `AWS_SHARED_CREDENTIALS_FILE`) — the profile's [section] must set `#{field}` (typically alongside its `aws_access_key_id` / `aws_secret_access_key` pair)."
      end
    end
  end

  # Raised when a profile has only part of a credential block (e.g. a secret
  # key without an access key). Falling through to ECS / EC2 metadata would
  # substitute the host identity. Go rejects the same shapes.
  class MalformedProfileError < ::AWS::Error
    getter profile : String
    getter detail : String

    def initialize(@profile : String, @detail : String)
      super("Malformed AWS profile #{@profile.inspect}: #{@detail}. Silently falling through to instance/task metadata here would be an identity-substitution risk, so the SDK refuses instead.")
    end
  end

  # Raised when a profile declares more than one credential source
  # (e.g. `source_profile` and `credential_source`). One source per profile,
  # as Go's `validateCredentialType` enforces.
  class MultiSourceProfileError < ::AWS::Error
    getter profile : String
    getter sources : Array(String)

    def initialize(@profile : String, @sources : Array(String))
      super("AWS profile #{@profile.inspect} declares conflicting credential sources: #{@sources.inspect}. Exactly one of `source_profile`, `credential_source`, `credential_process`, `web_identity_token_file`, `sso_session`, `sso_account_id`, or static `aws_access_key_id`/`aws_secret_access_key` is allowed per profile.")
    end
  end

  # Raised for a profile with `login_session` (written by `aws login`), which
  # this SDK does not resolve. Raising keeps the default chain from falling
  # through to the host role.
  class LoginSessionNotSupportedError < ::AWS::Error
    getter profile : String
    getter session_arn : String

    def initialize(@profile : String, @session_arn : String)
      super("AWS profile #{@profile.inspect} carries `login_session = #{@session_arn.inspect}` — a session ARN cached by `aws login`. This SDK does not yet resolve login-session credentials; use `credential_process`, `sso_session`, or a static / assume-role profile instead. Silently falling through to instance/task metadata would substitute the host identity for the pinned profile.")
    end
  end

  # Static credentials from one profile's section in `~/.aws/credentials` or
  # `~/.aws/config`. `source_profile` chaining is `CredentialsResolver`'s job.
  class SharedCredentials
    include CredentialProvider

    getter profile_data : Hash(String, String)

    def self.resolve(profile_name : String) : CredentialProvider?
      profile_data = load_profile(profile_name)
      return if profile_data.nil?
      new(profile_data, profile_name: profile_name)
    end

    # nil when the profile is in neither file; `for_profile` raises instead.
    def self.load_profile(profile : String) : Hash(String, String)?
      ::AWS::SharedConfig.load_profile(profile)
    end

    # Raises `ProfileNotFoundError` when the profile is absent.
    def self.for_profile(profile : String) : self
      data = load_profile(profile) || raise ProfileNotFoundError.new(profile)
      new(data, profile_name: profile)
    end

    # Builds a provider from an already-loaded profile section.
    def self.from_data(profile_data : Hash(String, String), *, profile_name : String? = nil) : self
      new(profile_data, profile_name: profile_name)
    end

    # `profile_name` is used only in error messages.
    def initialize(@profile_data : Hash(String, String), *, profile_name : String? = nil)
      # Missing or empty keys raise here, at config load, not at sign time.
      access_key_id = @profile_data["aws_access_key_id"]?.presence ||
                      raise ProfileMissingFieldError.new("aws_access_key_id", profile_name)
      secret_access_key = @profile_data["aws_secret_access_key"]?.presence ||
                          raise ProfileMissingFieldError.new("aws_secret_access_key", profile_name)
      @credentials = Credentials.new(
        access_key_id: access_key_id,
        secret_access_key: secret_access_key,
        # An empty token is dropped. The legacy `aws_security_token` key is
        # not read (only botocore honors it).
        session_token: @profile_data["aws_session_token"]?.presence,
      )
    end

    def credentials : Credentials
      @credentials
    end

    # Leaves out `profile_data`, which holds the raw keys.
    def inspect(io : ::IO) : Nil
      io << "#<" << self.class.name << " credentials=" << @credentials << '>'
    end
  end
end
