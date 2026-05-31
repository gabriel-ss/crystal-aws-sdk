module AWS::Testing
  # When true, an unstubbed call on a mocked Client goes to the real
  # implementation; when false (default), it raises
  # `UnstubbedOperationError`. Most specific wins:
  #
  #   instance.allow_unstubbed_calls (Bool? — nil inherits) →
  #   Client.allow_unstubbed_calls   (Bool? — nil inherits) →
  #   AWS::Testing.allow_unstubbed_calls (Bool — global default)
  class_property allow_unstubbed_calls : Bool = false

  # Each stubbed Client's `reset_stubs`, for `reset_all_stubs`.
  @@reset_callbacks = [] of Proc(Nil)

  # Used by `mock_for` to register a callback.
  def self.register_reset_callback(&block : -> Nil) : Nil
    @@reset_callbacks << block
  end

  # Drains every registered Client's stubs and call logs. Typical
  # use:
  #
  # ```
  # Spec.before_each { AWS::Testing.reset_all_stubs }
  # ```
  def self.reset_all_stubs : Nil
    @@reset_callbacks.each(&.call)
  end
end

module AWS::Core::Testing
  # Adds stubbing to a service's `Client`; every generated service calls it.
  # Expands in `macro finished`, so it emits only when `aws-sdk/testing`
  # (`AWS::Testing::LOADED`) is required anywhere in the program, in any
  # order, and `previous_def` reaches the generated operation.
  #
  # For each operation:
  #   - `Client.stub_<op>(&block)`: what the operation returns.
  #   - `Client.<op>_calls` (`<op>_call_count` for Unit inputs): inputs
  #     received, recorded before the stub runs, so a raising stub's input
  #     is still recorded. Kept across examples until `reset_stubs`.
  #   - An override of `<op>` that calls the stub, or else follows
  #     `allow_unstubbed_calls`.
  #
  # Stubs are process-wide, shared by all fibers; writes take a per-Client
  # mutex, reads do not.
  macro mock_for(client_class)
    class {{ client_class }}
      macro finished
        \{% if ::AWS::Testing.has_constant?("LOADED") %}
          # nil inherits `AWS::Testing.allow_unstubbed_calls`.
          class_property allow_unstubbed_calls : ::Bool? = nil

          # nil inherits the class setting.
          property allow_unstubbed_calls : ::Bool? = nil

          # Guards every write to the stub registry.
          @@__stub_mutex = ::Mutex.new

          # `reset_stubs` is registered on the first `stub_<op>` call, not
          # in the class body, which may run after top-level code that
          # calls `reset_all_stubs`.
          @@__reset_registered = false

          private def self.__ensure_reset_registered : ::Nil
            return if @@__reset_registered
            @@__stub_mutex.synchronize do
              return if @@__reset_registered
              ::AWS::Testing.register_reset_callback { reset_stubs }
              @@__reset_registered = true
            end
          end

          {% for op in client_class.resolve.constant("OPERATIONS") %}
            {% name = op[:name].id %}
            {% kind = op[:kind].id.symbolize %}
            {% if kind == :unit_input %}
              @@{{ name }}_stub : Proc({{ op[:output] }})?
              @@{{ name }}_call_count : ::Int32 = 0

              def self.stub_{{ name }}(&block : -> {{ op[:output] }})
                __ensure_reset_registered
                @@__stub_mutex.synchronize { @@{{ name }}_stub = block }
              end

              def self.{{ name }}_call_count : ::Int32
                @@{{ name }}_call_count
              end

              def {{ name }} : {{ op[:output] }}
                if stub = @@{{ name }}_stub
                  @@__stub_mutex.synchronize { @@{{ name }}_call_count += 1 }
                  return stub.call
                end
                __mock_check_unstubbed!({{ op[:name] }})
                previous_def
              end
            {% else %}
              # All input-taking forms share one stub and one call log.
              @@{{ name }}_stub : Proc({{ op[:input] }}, {{ op[:output] }})?
              @@{{ name }}_calls = [] of {{ op[:input] }}

              def self.stub_{{ name }}(&block : {{ op[:input] }} -> {{ op[:output] }})
                __ensure_reset_registered
                @@__stub_mutex.synchronize { @@{{ name }}_stub = block }
              end

              def self.{{ name }}_calls : ::Array({{ op[:input] }})
                @@{{ name }}_calls
              end

              {% if kind == :event_stream || kind == :streaming %}
                def {{ name }}(input : {{ op[:input] }}, &block : {{ op[:output] }} ->) : ::Nil
                  if stub = @@{{ name }}_stub
                    @@__stub_mutex.synchronize { @@{{ name }}_calls << input }
                    block.call(stub.call(input))
                    return
                  end
                  __mock_check_unstubbed!({{ op[:name] }})
                  previous_def(input, &block)
                end
              {% end %}

              {% if kind == :request || kind == :streaming %}
                def {{ name }}(input : {{ op[:input] }}) : {{ op[:output] }}
                  if stub = @@{{ name }}_stub
                    @@__stub_mutex.synchronize { @@{{ name }}_calls << input }
                    return stub.call(input)
                  end
                  __mock_check_unstubbed!({{ op[:name] }})
                  previous_def
                end
              {% end %}
            {% end %}
          {% end %}

          # Drops this Client's stubs and call logs.
          def self.reset_stubs
            @@__stub_mutex.synchronize do
              {% for op in client_class.resolve.constant("OPERATIONS") %}
                @@{{ op[:name].id }}_stub = nil
                {% if op[:kind].id.symbolize == :unit_input %}
                  @@{{ op[:name].id }}_call_count = 0
                {% else %}
                  @@{{ op[:name].id }}_calls.clear
                {% end %}
              {% end %}
            end
          end

          # Only nil inherits the next setting in instance, class, global order.
          private def __mock_check_unstubbed!(operation : ::Symbol) : ::Nil
            allowed = @allow_unstubbed_calls
            allowed = self.class.allow_unstubbed_calls if allowed.nil?
            allowed = ::AWS::Testing.allow_unstubbed_calls if allowed.nil?
            raise ::AWS::Testing::UnstubbedOperationError.new(operation) unless allowed
          end
        \{% end %}
      end
    end
  end
end
