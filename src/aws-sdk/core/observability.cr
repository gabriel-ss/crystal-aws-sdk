require "http/request"
require "http/client/response"

module AWS
  # Request lifecycle events for `on_request` / `on_response` /
  # `on_error` hooks (per `Config` or process-global). Events fire per
  # wire attempt: an operation that retries twice emits three of each.
  module Observability
    # Fired just before the wire send. `attempt` is 0 on the first try.
    record RequestEvent,
      operation : String,
      service : String,
      region : String,
      attempt : Int32,
      request : ::HTTP::Request

    # Fired when a response arrives, whatever its status. `duration`
    # includes `pool_wait`, the time spent waiting for a pooled
    # connection (a growing `pool_wait` suggests `pool_size` is too small).
    record ResponseEvent,
      operation : String,
      service : String,
      region : String,
      attempt : Int32,
      request : ::HTTP::Request,
      response : ::HTTP::Client::Response,
      duration : ::Time::Span,
      pool_wait : ::Time::Span? = nil

    # Fired when the wire call raised before a response arrived (a
    # transport failure, not an HTTP error status). `pool_wait` is `nil`
    # when no connection was acquired.
    record ErrorEvent,
      operation : String,
      service : String,
      region : String,
      attempt : Int32,
      request : ::HTTP::Request,
      error : ::Exception,
      duration : ::Time::Span,
      pool_wait : ::Time::Span? = nil

    alias RequestHook = Proc(RequestEvent, Nil)
    alias ResponseHook = Proc(ResponseEvent, Nil)
    alias ErrorHook = Proc(ErrorEvent, Nil)

    # Process-global hooks, applied to every client (including ones built
    # by code you don't control). Read per event, so hooks registered
    # after a client was built still apply. Per event (`.effective_hooks`):
    #   * config hooks `nil` (the default): global hooks fire.
    #   * config hooks empty: nothing fires (per-client opt-out).
    #   * config hooks non-empty: global hooks, then the config's.
    #
    # Registration is copy-on-write under a mutex, so firing needs no lock.
    @@global_request_hooks = [] of RequestHook
    @@global_response_hooks = [] of ResponseHook
    @@global_error_hooks = [] of ErrorHook
    @@registration_mutex = ::Mutex.new

    # Appends a process-global request hook:
    #
    # ```
    # AWS::Observability.on_request do |event|
    #   Log.debug { "#{event.service}.#{event.operation} attempt #{event.attempt}" }
    # end
    # ```
    def self.on_request(&hook : RequestEvent ->) : Nil
      @@registration_mutex.synchronize do
        @@global_request_hooks = @@global_request_hooks.dup << hook
      end
    end

    # Appends a process-global response hook.
    def self.on_response(&hook : ResponseEvent ->) : Nil
      @@registration_mutex.synchronize do
        @@global_response_hooks = @@global_response_hooks.dup << hook
      end
    end

    # Appends a process-global error hook.
    def self.on_error(&hook : ErrorEvent ->) : Nil
      @@registration_mutex.synchronize do
        @@global_error_hooks = @@global_error_hooks.dup << hook
      end
    end

    # Snapshot of the global hooks; registration never mutates it.
    def self.global_request_hooks : Array(RequestHook)
      @@global_request_hooks
    end

    def self.global_response_hooks : Array(ResponseHook)
      @@global_response_hooks
    end

    def self.global_error_hooks : Array(ErrorHook)
      @@global_error_hooks
    end

    # Drops every process-global hook. Intended for test teardown.
    def self.clear_global_hooks : Nil
      @@registration_mutex.synchronize do
        @@global_request_hooks = [] of RequestHook
        @@global_response_hooks = [] of ResponseHook
        @@global_error_hooks = [] of ErrorHook
      end
    end

    # The hooks to run for one event (layering described above).
    def self.effective_hooks(config_hooks : Array(T)?, global_hooks : Array(T)) : Array(T) forall T
      return global_hooks if config_hooks.nil?
      return config_hooks if config_hooks.empty? || global_hooks.empty?
      global_hooks + config_hooks
    end

    # Lowercased names of headers whose values must never reach a log or
    # trace: signatures, session/bearer tokens, SSE-C keys, proxy
    # credentials, cookies, and WorkDocs' `Authentication` token.
    # Hand-maintained, not derived from the model's `@sensitive` traits.
    SENSITIVE_HEADERS = Set{
      "authorization",
      "proxy-authorization",
      "proxy-authenticate",
      "x-amz-security-token",
      "x-amz-s3session-token",
      "x-amz-sso_bearer_token",
      "x-amz-server-side-encryption-customer-key",
      "x-amz-server-side-encryption-customer-key-md5",
      "x-amz-copy-source-server-side-encryption-customer-key",
      "x-amz-copy-source-server-side-encryption-customer-key-md5",
      "authentication",
      "cookie",
      "set-cookie",
    }

    # Returns a copy of `headers` with the values of `SENSITIVE_HEADERS`
    # (plus `extra`, case-insensitive) replaced by `[REDACTED]`.
    def self.redact_headers(headers : ::HTTP::Headers, extra : Enumerable(String) = ([] of String)) : ::HTTP::Headers
      sensitive = SENSITIVE_HEADERS.dup
      extra.each { |name| sensitive << name.downcase }
      redacted = ::HTTP::Headers.new
      headers.each do |name, values|
        if sensitive.includes?(name.downcase)
          redacted[name] = "[REDACTED]"
        else
          values.each { |v| redacted.add(name, v) }
        end
      end
      redacted
    end
  end
end
