require "spec"
# `mock_for` expands in `macro finished`, so these requires can come in any order.
require "../src/aws-sdk"
require "../src/aws-sdk/testing"
# Stub-using and wire-path specs share one binary, so unstubbed calls fall
# through to the wire by default; per-class / per-instance overrides can
# turn that off.
AWS::Testing.allow_unstubbed_calls = true

# Mocked Clients keep stubs and call logs in class variables; drain them
# before every example so state can't leak across examples under
# `--order random`.
Spec.before_each { AWS::Testing.reset_all_stubs }

# Crystal exports every symbol, and the linker takes the `@` in a method's
# mangled name (`Child@Parent#method`) for a symbol version. The whole suite has
# more of those than ELF's limit of 32,767, and the program would not start.
{% if flag?(:linux) %}
  @[Link(ldflags: "-Wl,--no-export-dynamic")]
  lib LibC
  end
{% end %}
