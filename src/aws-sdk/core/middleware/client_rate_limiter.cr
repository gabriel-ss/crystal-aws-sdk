require "./cancellation_handle"

# Client-side rate limiter for the AWS adaptive retry mode: slows every
# attempt, first or retry, once the service throttles. Adaptive mode wires it
# alongside `RetryTokenBucket` (which only denies retries); standard mode uses
# the bucket alone.
#
# The algorithm (AIMD with CUBIC-style rate recovery), constants and variable
# names follow the AWS SDK family. The limiter stays disabled until the first
# throttle and never disables again. One `Mutex` guards all state; the sleep
# happens outside it.
#
# `acquire_token` pre-debits before sleeping, so concurrent fibers facing the
# same shortfall wait staggered amounts; a cancelled wait refunds the debit.
# A throttle that lands while a fiber sleeps does not shorten its computed
# wait, so it may wake slightly early under the new rate.
class AWS::ClientRateLimiter
  # TCP CUBIC parameters (Ha, Rhee, Xu 2008 §3.1), as in the AWS SDK family.
  BETA           = 0.7
  SCALE_CONSTANT = 0.4
  # EMA factor for the measured transmission rate.
  SMOOTH = 0.8
  # Floor on the tuned rate: below it the cubic recovery curve, anchored at
  # `last_max_rate`, could not climb back.
  MIN_FILL_RATE = 0.5
  # The bucket must always be able to hold at least one token.
  MIN_CAPACITY = 1.0
  # Width (seconds) of the request-count buckets fed into the rate EMA.
  TIME_BUCKET_RANGE = 0.5

  @mutex : Mutex
  # Tokens/sec; meaningless until the first throttle enables the limiter.
  @fill_rate : Float64 = 0.0
  @max_capacity : Float64 = 0.0
  @current_capacity : Float64 = 0.0
  @last_timestamp : Float64?
  # Anchor of the cubic recovery curve.
  @last_throttle_time : Float64 = 0.0
  # Cube root of `last_max_rate * (1-BETA) / SCALE_CONSTANT`, recomputed per
  # throttle: seconds after the throttle at which the curve regains `last_max_rate`.
  @time_window : Float64 = 0.0
  # Seeded on the first observation; seeding with 0.0 would make the first
  # bucket delta wall-clock-sized and drive the measured rate toward zero.
  @last_tx_rate_bucket : Float64? = nil
  @request_count : Int32 = 0
  # Rate at the most recent throttle; `last_max_rate * BETA` is the post-throttle rate.
  @last_max_rate : Float64 = 0.0
  # Smoothed send rate. New rates are capped at twice this, so one success after
  # a long idle period can't push the fill rate far above what was actually sent.
  @measured_tx_rate : Float64 = 0.0
  @enabled : Bool = false

  def initialize
    @mutex = Mutex.new
  end

  # Waits for permission to send an attempt. No-op until the first throttle.
  # Otherwise refills by elapsed time, debits `amount`, and sleeps for any
  # shortfall. The sleep wakes early on cancellation via `context`'s cancel
  # handles, and a cancelled wait refunds the debit.
  def acquire_token(context : AWS::Middleware::Context, amount : Float64 = 1.0) : Nil
    wait : Time::Span? = nil
    @mutex.synchronize do
      return unless @enabled
      refill_token_bucket_locked
      if @current_capacity >= amount
        @current_capacity -= amount
        return
      end
      # Pre-debit so a fiber arriving while another is parked computes a
      # longer wait instead of racing for the same refilled token.
      wait_seconds = (amount - @current_capacity) / @fill_rate
      @current_capacity -= amount
      wait = wait_seconds.seconds
    end
    if w = wait
      cancellable_sleep(context, w)
      if context.cancellation_observed?
        @mutex.synchronize { @current_capacity = Math.min(@max_capacity, @current_capacity + amount) }
      end
    end
  end

  # Updates the fill rate after a response: multiplicative decrease on throttle,
  # cubic increase on success. The first throttle enables the limiter.
  def update(throttling : Bool) : Nil
    @mutex.synchronize do
      timestamp = now_seconds
      # Runs on both branches: a first-ever throttle needs a measured rate, or
      # `last_max_rate` would be 0 and the fill rate would collapse to the floor.
      update_measured_rate_locked(timestamp)
      if throttling
        rate_to_use = @enabled ? Math.min(@measured_tx_rate, @fill_rate) : @measured_tx_rate
        # On a first-ever throttle the measured rate is still 0 (the first
        # observation only seeds the bucket); start the curve from
        # `MIN_CAPACITY` instead of zero.
        rate_to_use = MIN_CAPACITY if rate_to_use <= 0.0
        @last_max_rate = rate_to_use
        @time_window = calculate_time_window
        @last_throttle_time = timestamp
        calculated_rate = cubic_throttle
        @enabled = true
        update_rate_locked(calculated_rate)
      else
        calculated_rate = cubic_success(timestamp)
        update_rate_locked(calculated_rate)
      end
    end
  end

  # Current fill rate in tokens/sec.
  def fill_rate : Float64
    @mutex.synchronize { @fill_rate }
  end

  def enabled? : Bool
    @mutex.synchronize { @enabled }
  end

  # Tokens `acquire_token` would see right now. Read-only: does not commit the
  # refill, so polling does not change the next real acquire.
  def available_tokens : Float64
    @mutex.synchronize do
      if (last = @last_timestamp).nil?
        @current_capacity
      else
        fill_amount = (now_seconds - last) * @fill_rate
        Math.min(@max_capacity, @current_capacity + fill_amount)
      end
    end
  end

  # ---- caller must hold @mutex ----

  private def refill_token_bucket_locked : Nil
    timestamp = now_seconds
    if (last = @last_timestamp).nil?
      @last_timestamp = timestamp
      return
    end
    fill_amount = (timestamp - last) * @fill_rate
    @current_capacity = Math.min(@max_capacity, @current_capacity + fill_amount)
    @last_timestamp = timestamp
  end

  private def update_rate_locked(new_rps : Float64) : Nil
    # Cap at twice the measured rate (AWS SDK convention).
    capped = Math.min(new_rps, 2.0 * @measured_tx_rate)
    refill_token_bucket_locked
    @fill_rate = Math.max(capped, MIN_FILL_RATE)
    @max_capacity = Math.max(capped, MIN_CAPACITY)
    @current_capacity = Math.min(@current_capacity, @max_capacity)
  end

  private def update_measured_rate_locked(timestamp : Float64) : Nil
    time_bucket = (timestamp / TIME_BUCKET_RANGE).floor * TIME_BUCKET_RANGE
    @request_count += 1
    last = @last_tx_rate_bucket
    if last.nil?
      @last_tx_rate_bucket = time_bucket
      return
    end
    if time_bucket > last
      delta = time_bucket - last
      current_rate = @request_count.to_f / delta
      @measured_tx_rate = current_rate * SMOOTH + @measured_tx_rate * (1.0 - SMOOTH)
      @request_count = 0
      @last_tx_rate_bucket = time_bucket
    end
  end

  private def calculate_time_window : Float64
    base = @last_max_rate * (1.0 - BETA) / SCALE_CONSTANT
    base ** (1.0 / 3.0)
  end

  private def cubic_success(timestamp : Float64) : Float64
    dt = (timestamp - @last_throttle_time) - @time_window
    SCALE_CONSTANT * (dt ** 3) + @last_max_rate
  end

  private def cubic_throttle : Float64
    @last_max_rate * BETA
  end

  # Monotonic, so clock steps can't produce negative deltas in the cubic term.
  # Only deltas matter, so the per-process anchor cancels out. Specs override
  # `now_seconds` to inject a deterministic clock.
  @@epoch : Time::Instant = Time.instant

  protected def now_seconds : Float64
    (Time.instant - @@epoch).total_seconds
  end

  # Sleeps for `duration`, waking early when the scope or any cancel handle
  # fires. Specs override it to advance a fake clock instead of parking.
  protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
    context.scope.sleep_until_cancelled(duration)
  end
end
