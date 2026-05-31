# Per-client retry budget shared by all operations, so a correlated failure
# can't be multiplied by concurrent calls times retries: once the bucket is
# empty, failures surface without retrying.
#
# AWS SDK Standard retry mode, with smithy-go's costs: a retry withdraws 5
# tokens (10 for an attempt timeout); a success after retries refunds the
# last retry's cost; a first-attempt success refunds 1. First attempts are
# free, and the bucket is capped at `CAPACITY`. Thread-safe.
class AWS::RetryTokenBucket
  CAPACITY           = 500.0
  RETRY_COST         =   5.0
  THROTTLING_COST    =   5.0
  TIMEOUT_RETRY_COST =  10.0
  NO_RETRY_REFUND    =   1.0

  @available : Float64
  @mutex : Mutex

  def initialize(
    @capacity : Float64 = CAPACITY,
    @retry_cost : Float64 = RETRY_COST,
    @throttling_cost : Float64 = THROTTLING_COST,
    @timeout_retry_cost : Float64 = TIMEOUT_RETRY_COST,
    @no_retry_refund : Float64 = NO_RETRY_REFUND,
  )
    @available = @capacity
    @mutex = Mutex.new
  end

  # Returns false, withdrawing nothing, if fewer than `cost` tokens remain.
  def try_withdraw(cost : Float64) : Bool
    @mutex.synchronize do
      if @available >= cost
        @available -= cost
        true
      else
        false
      end
    end
  end

  # Retry categories. Throttling costs the same as Transient but is kept
  # distinct for the adaptive rate limiter.
  enum Kind
    Transient
    Throttling
    Timeout
  end

  def try_withdraw_for(kind : Kind) : Bool
    try_withdraw(cost_for(kind))
  end

  private def cost_for(kind : Kind) : Float64
    case kind
    in .throttling? then @throttling_cost
    in .transient?  then @retry_cost
    in .timeout?    then @timeout_retry_cost
    end
  end

  # After retries, refunds the cost of `last_cost_kind`; otherwise refunds
  # `@no_retry_refund` and ignores `last_cost_kind`. Capped at `@capacity`.
  def record_success(retried : Bool, last_cost_kind : Kind = Kind::Transient) : Nil
    refund(retried ? cost_for(last_cost_kind) : @no_retry_refund)
  end

  # Current token count; for tests.
  def available_tokens : Float64
    @mutex.synchronize { @available }
  end

  # Returns a withdrawn cost for a retry that never reached the wire
  # (cancelled during backoff). Capped at `@capacity`.
  def refund(cost : Float64) : Nil
    @mutex.synchronize do
      @available = Math.min(@capacity, @available + cost)
    end
  end

  def refund_for(kind : Kind) : Nil
    refund(cost_for(kind))
  end
end
