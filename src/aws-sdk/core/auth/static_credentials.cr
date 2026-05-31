module AWS::Auth
  # Credentials passed inline by the caller. Not part of the default chain.
  class StaticCredentials
    include CredentialProvider

    def initialize(access_key_id : String, secret_access_key : String, session_token : String? = nil)
      @credentials = Credentials.new(
        access_key_id: access_key_id,
        secret_access_key: secret_access_key,
        session_token: session_token,
      )
    end

    def credentials : Credentials
      @credentials
    end
  end
end
