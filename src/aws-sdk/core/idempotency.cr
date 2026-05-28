require "uuid"

module AWS::Core
  # Default generator for Smithy `@idempotencyToken` members: a fresh v4
  # UUID per call.
  DEFAULT_IDEMPOTENCY_TOKEN_GENERATOR = -> { ::UUID.random.to_s }

  # Module-wide default; `with_token_generator` overrides it per fiber.
  @@global_idempotency_token_generator : Proc(String) = DEFAULT_IDEMPOTENCY_TOKEN_GENERATOR

  # Per-fiber override stacks, keyed by fiber id. The mutex guards the
  # Hash structure; each stack is written only by its own fiber.
  @@fiber_local_overrides_mutex = ::Mutex.new
  @@fiber_local_overrides = {} of UInt64 => Array(Proc(String))

  # The current fiber's innermost override, else the module-wide default.
  #
  # The unlocked `empty?` check is a fast path: it can race another
  # fiber's insert, but that insert never applies to this fiber, and this
  # fiber always sees its own inserts.
  def self.idempotency_token_generator : Proc(String)
    return @@global_idempotency_token_generator if @@fiber_local_overrides.empty?
    fiber_id = ::Fiber.current.object_id
    @@fiber_local_overrides_mutex.synchronize do
      stack = @@fiber_local_overrides[fiber_id]?
      return stack.last if stack && !stack.empty?
    end
    @@global_idempotency_token_generator
  end

  # Sets the module-wide default, visible to every fiber. Prefer
  # `with_token_generator` in concurrent specs.
  def self.idempotency_token_generator=(gen : Proc(String)) : Proc(String)
    @@global_idempotency_token_generator = gen
  end

  # Uses `gen` as the current fiber's generator for the duration of the
  # block. Nests; other fibers are unaffected.
  #
  #   AWS::Core.with_token_generator(-> { "fixed-uuid" }) do
  #     result = client.some_op(input)
  #     result.wire_body.should contain("fixed-uuid")
  #   end
  def self.with_token_generator(gen : Proc(String), &)
    fiber_id = ::Fiber.current.object_id
    @@fiber_local_overrides_mutex.synchronize do
      (@@fiber_local_overrides[fiber_id] ||= [] of Proc(String)) << gen
    end
    begin
      yield
    ensure
      @@fiber_local_overrides_mutex.synchronize do
        stack = @@fiber_local_overrides[fiber_id]?
        stack.try &.pop
        @@fiber_local_overrides.delete(fiber_id) if stack.try(&.empty?)
      end
    end
  end
end
