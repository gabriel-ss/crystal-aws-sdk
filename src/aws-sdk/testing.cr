require "./core/testing/mock"
require "./core/testing/errors"
require "./core/testing/config"

module AWS::Testing
  # Its presence (checked at the end of compilation, so require order
  # doesn't matter) makes `mock_for` emit the stub machinery; without this
  # file clients carry none.
  LOADED = true
end
