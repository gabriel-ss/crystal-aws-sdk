require "../errors"

module AWS::Testing
  # Raised when a mocked `Client` operation is called without a stub
  # (unless `allow_unstubbed_calls` is set).
  class UnstubbedOperationError < ::AWS::Error
    getter operation : Symbol

    def initialize(@operation : Symbol)
      super("No stub defined for operation `#{@operation}`. Call `stub_#{@operation}` on the Client class before invoking it.")
    end
  end
end
