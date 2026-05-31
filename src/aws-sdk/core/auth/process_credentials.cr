require "json"
require "process"
require "./common"
require "../errors"

module AWS::Auth
  # Write-only buffer that raises `OverflowError` once more than `limit` bytes
  # are written, so a runaway helper cannot exhaust memory.
  private class BoundedOutputSink < IO
    class OverflowError < Exception
      getter limit : Int32

      def initialize(@limit)
        super("output exceeded #{@limit} bytes")
      end
    end

    @buffer = IO::Memory.new
    getter size : Int32 = 0
    getter limit : Int32

    def initialize(@limit : Int32)
    end

    def read(slice : Bytes) : Int32
      raise NotImplementedError.new("BoundedOutputSink is write-only")
    end

    def write(slice : Bytes) : Nil
      if @size.to_i64 + slice.size > @limit
        raise OverflowError.new(@limit)
      end
      @size += slice.size
      @buffer.write(slice)
    end

    def to_s : String
      @buffer.to_s
    end
  end

  # Credentials from a profile's `credential_process` command, run through the
  # platform shell as the other AWS SDKs do. Stdin and stderr are inherited so
  # interactive helpers reach the terminal; stdout must be JSON:
  #
  #   {
  #     "Version": 1,
  #     "AccessKeyId": "...",
  #     "SecretAccessKey": "...",
  #     "SessionToken": "...",         // optional
  #     "Expiration": "ISO8601 UTC"    // optional — omit = static
  #   }
  #
  # Any `Version` other than 1 is rejected. Without `Expiration` the
  # credentials never refresh.
  #
  # https://docs.aws.amazon.com/sdkref/latest/guide/feature-process-credentials.html
  class ProcessCredentials
    include CredentialProviderWithRefresh

    # The helper failed to spawn, exited non-zero, timed out, or exceeded the
    # output cap. Its stderr already went to the terminal.
    class CredentialProcessError < ::AWS::Error
      getter directive : String
      getter exit_code : Int32?

      def initialize(@directive : String, @exit_code : Int32?, detail : String? = nil)
        suffix = detail ? ": #{detail}" : " (helper stderr streamed to terminal)"
        super("credential_process #{@directive.inspect} exited #{@exit_code.inspect}#{suffix}")
      end
    end

    # The helper exited 0 but its stdout is not a valid credential document.
    class CredentialProcessParseError < ::AWS::Error
      getter directive : String

      def initialize(@directive : String, message : String)
        super("credential_process #{@directive.inspect}: #{message}")
      end
    end

    # Fields are nilable so a missing one yields a parse error naming it.
    # Unknown keys are ignored.
    private struct ProcessResponse
      include ::JSON::Serializable

      @[::JSON::Field(key: "Version")]
      getter version : Int32?

      @[::JSON::Field(key: "AccessKeyId")]
      getter access_key_id : String?

      @[::JSON::Field(key: "SecretAccessKey")]
      getter secret_access_key : String?

      @[::JSON::Field(key: "SessionToken")]
      getter session_token : String?

      @[::JSON::Field(key: "Expiration")]
      getter expiration : Time?

      # Used by account-based endpoint resolution.
      @[::JSON::Field(key: "AccountId")]
      getter account_id : String?
    end

    @credentials : Credentials?

    DEFAULT_PROCESS_TIMEOUT    = 1.minute
    DEFAULT_MAX_PROCESS_OUTPUT = 1_048_576 # 1 MiB. AWS credential envelopes are ~500 bytes.

    def initialize(
      @directive : String,
      @timeout : Time::Span = DEFAULT_PROCESS_TIMEOUT,
      @max_output : Int32 = DEFAULT_MAX_PROCESS_OUTPUT,
    )
      stripped = @directive.strip
      raise CredentialProcessParseError.new(@directive, "directive is empty") if stripped.empty?
      # A timeout that fires before `Process.new` returns leaves no handle to
      # signal, so the child would outlive it; spawning can take tens of ms.
      if @timeout < 1.second
        raise ::AWS::Error.new(
          "credential_process timeout must be at least 1 second (got #{@timeout}); a sub-second budget races the child-process spawn and leaves the helper running past the deadline"
        )
      end
    end

    def refresh : Nil
      # The helper runs in a fiber so the deadline can be enforced: on expiry,
      # SIGTERM, then SIGKILL after a short grace period.
      stdout = BoundedOutputSink.new(@max_output)
      process : ::Process? = nil
      done = ::Channel(::Process::Status | ::Exception).new(1)
      ::spawn do
        # `Process.new` exposes the handle so the deadline path can signal it.
        proc = ::Process.new(
          @directive,
          shell: true,
          input: ::Process::Redirect::Inherit,
          output: stdout,
          error: ::Process::Redirect::Inherit,
        )
        process = proc
        done.send(proc.wait)
      rescue ex
        done.send(ex)
      end

      status : ::Process::Status? = nil
      select
      when result = done.receive
        case result
        in ::Process::Status
          status = result
        in ::Exception
          # On overflow the child may still be running; kill it.
          if result.is_a?(BoundedOutputSink::OverflowError)
            if proc = process
              proc.signal(::Signal::KILL) rescue nil
            end
            raise CredentialProcessError.new(
              @directive,
              nil,
              detail: "process output exceeded #{@max_output} bytes mid-stream",
            )
          end
          raise CredentialProcessError.new(@directive, nil, detail: "process spawn failed: #{result.message}")
        end
      when timeout(@timeout)
        if proc = process
          proc.signal(::Signal::TERM) rescue nil
          # `exists?` guards against signalling a recycled PID.
          ::spawn do
            ::sleep 500.milliseconds
            proc.signal(::Signal::KILL) if proc.exists?
          rescue
            # The process is gone or cannot be signalled.
          end
        end
        raise CredentialProcessError.new(
          @directive,
          nil,
          detail: "process exceeded #{@timeout.total_seconds.to_i}s deadline",
        )
      end

      if stdout.size > @max_output
        raise CredentialProcessError.new(
          @directive,
          status.try(&.exit_code?),
          detail: "process stdout exceeded #{@max_output} bytes (got #{stdout.size})",
        )
      end

      unless status.try(&.success?)
        raise CredentialProcessError.new(@directive, status.try(&.exit_code?))
      end

      body = stdout.to_s
      raise CredentialProcessParseError.new(@directive, "stdout was empty") if body.strip.empty?
      parsed = begin
        ProcessResponse.from_json(body)
      rescue ex : ::JSON::SerializableError | ::JSON::ParseException
        raise CredentialProcessParseError.new(@directive, "JSON parse failed (#{ex.class.name}): #{ex.message}")
      end

      version = parsed.version
      raise CredentialProcessParseError.new(@directive, "expected `Version: 1`, got #{version.inspect}") unless version == 1
      # Empty keys are rejected like missing ones, as in Go.
      access = parsed.access_key_id
      if access.nil? || access.empty?
        raise CredentialProcessParseError.new(@directive, access.nil? ? "missing `AccessKeyId`" : "`AccessKeyId` is empty")
      end
      secret = parsed.secret_access_key
      if secret.nil? || secret.empty?
        raise CredentialProcessParseError.new(@directive, secret.nil? ? "missing `SecretAccessKey`" : "`SecretAccessKey` is empty")
      end

      # Already-expired credentials raise (as botocore does), so the refresh
      # failure cooldown applies instead of re-running the helper per request.
      expiration = parsed.expiration
      if expiration && expiration <= Time.utc
        raise CredentialProcessError.new(
          @directive,
          nil,
          "refreshed credentials are already expired (Expiration=#{expiration} <= now=#{Time.utc}); helper is returning stale credentials",
        )
      end

      @credentials = Credentials.new(
        access_key_id: access,
        secret_access_key: secret,
        session_token: parsed.session_token,
        expiration: expiration,
        account_id: parsed.account_id,
      )
    end
  end
end
