require "wait_group"

# MT stress harness for concurrent-access sites, using
# `Fiber::ExecutionContext::Parallel` (enabled by default since Crystal
# 1.21). Each call gets its own parallel context, which the GC reclaims.
module AWS::Spec
  # Runs `block` in `fibers` fibers over up to `workers` scheduler threads,
  # repeated `iterations` times. Yields the fiber index so callers can
  # partition work.
  def self.mt_stress(
    fibers : Int32 = 8,
    workers : Int32 = 4,
    iterations : Int32 = 100,
    &block : Int32 ->
  ) : Nil
    # `spawn`'s block can't reach the method's `&block` directly.
    payload = block
    parallel = ::Fiber::ExecutionContext::Parallel.new("mt-stress", maximum: workers)
    # The first exception from any stress fiber is re-raised in the calling
    # fiber, so a crashing block fails the spec instead of letting its
    # assertions pass vacuously.
    captured_mutex = ::Mutex.new
    captured : ::Exception? = nil
    iterations.times do
      wg = ::WaitGroup.new(fibers)
      fibers.times do |i|
        parallel.spawn(name: "stress-#{i}") do
          payload.call(i)
        rescue ex
          captured_mutex.synchronize do
            captured ||= ex
          end
        ensure
          wg.done
        end
      end
      wg.wait
      # Stop at the first failing iteration.
      raise captured.not_nil! if captured
    end
  end
end
