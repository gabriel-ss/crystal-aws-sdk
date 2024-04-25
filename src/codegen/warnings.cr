module AWS::Codegen
  # Collects codegen warnings. By default any warning fails the run;
  # `--allow-warnings` (or `AWS_CODEGEN_ALLOW_WARNINGS=1`) disables the gate.
  # Output is already written when the gate runs, so failed output must be discarded.
  module Warnings
    extend self

    @@entries = [] of String

    # Prints to STDERR immediately and records the warning for the post-run gate.
    def emit(message : String) : Nil
      STDERR.puts "[codegen] #{message}"
      @@entries << message
    end

    def any? : Bool
      !@@entries.empty?
    end

    def count : Int32
      @@entries.size
    end

    def reset : Nil
      @@entries.clear
    end
  end

  # Shorthand for `Warnings.emit`, which adds the `[codegen]` prefix.
  def self.warn(message : String) : Nil
    Warnings.emit(message)
  end
end
