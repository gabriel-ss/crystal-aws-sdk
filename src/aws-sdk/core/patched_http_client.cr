require "http/client"
require "./cancellation_context"

module AWS
  # `HTTP::Client` subclass that adapts stdlib's `exec` to the SDK's
  # per-attempt contract:
  #
  #   1. `retry_once` is a bare `yield`. Stdlib silently resends a
  #      replayable request (GET/HEAD/OPTIONS/TRACE without a body) after
  #      an ECONNRESET-shaped `IO::Error` on a stale keep-alive; that
  #      second wire attempt bypasses `RetryMiddleware`'s attempt count,
  #      the observability hooks, `AWS_MAX_ATTEMPTS` and cancellation.
  #   2. `exec_internal_single` forces the connect before
  #      `CancellationContext.guard!`. Stdlib assigns `@io` only after the
  #      TCP + TLS handshake, so a cancel-close during connect is a no-op;
  #      checking after connect means a cancelled request sends no bytes.
  #   3. `poison!` latches a flag that `io` checks before reconnecting, so
  #      a cancel can't be followed by stdlib lazily dialing a new socket.
  #
  # The overrides depend on the stdlib private names `retry_once` and
  # `exec_internal_single`; a rename fails compilation.
  class PatchedHTTPClient < ::HTTP::Client
    # Set by `poison!`, which the cancel handle calls (see
    # `ConnectionPool#attach_cancellation`). Not set by plain `close`:
    # stdlib closes after every `Connection: close` response, and that
    # must not retire the client. Atomic because the cancel runs on
    # another fiber, possibly another thread.
    @poisoned = Atomic(UInt8).new(0_u8)

    def poison! : Nil
      @poisoned.set(1_u8)
      close
    end

    private def poisoned? : Bool
      @poisoned.get != 0
    end

    # Single attempt; errors propagate to `RetryMiddleware`. Nothing
    # (no `super`) ties this to the stdlib method, so the raise below
    # catches a stdlib rename that would orphan it.
    {% raise "AWS::PatchedHTTPClient: stdlib `HTTP::Client` no longer defines `retry_once` — the override at this line is orphaned and stdlib's silent resend on ECONNRESET-shaped IO::Error is back in effect for replayable requests (GET/HEAD/OPTIONS/TRACE without a body). Rename this override to whatever replaced it (or update the strategy) so `RetryMiddleware`'s per-attempt accounting stays the sole source of truth for attempt count, observability hooks, and `AWS_MAX_ATTEMPTS`." unless ::HTTP::Client.methods.map(&.name.stringify).includes?("retry_once") %}

    private def retry_once(request, &)
      yield
    end

    # `super` dials a new socket when `@io` is nil; a poisoned client
    # refuses with an `IO::Error`, which the pipeline maps to
    # `RequestCancelledError`.
    private def io
      raise ::IO::Error.new("PatchedHTTPClient closed — refusing to reconnect (cancel latched)") if poisoned?
      super
    end

    # Connect first, then check for cancellation, so a cancel that
    # arrived during the handshake stops the request before any bytes
    # are sent.
    private def exec_internal_single(request, implicit_compression = false)
      io
      ::AWS::CancellationContext.guard!
      super
    end

    # Block form, used for streamed responses.
    private def exec_internal_single(request, implicit_compression = false, &)
      io
      ::AWS::CancellationContext.guard!
      super { |response| yield response }
    end
  end
end
