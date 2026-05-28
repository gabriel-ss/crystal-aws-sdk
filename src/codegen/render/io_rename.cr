module AWS::Codegen::Render
  # Replaces a trailing Input/Request/Output/Response/Result suffix with
  # `canonical`, or returns nil when `name` has none of them. Kept free of
  # codegen-model dependencies so its spec can require it alone.
  def self.rewrite_io_suffix(name : String, canonical : String) : String?
    {"Input", "Request", "Output", "Response", "Result"}.each do |sfx|
      # A shape named exactly like the suffix (`Input`) is left alone.
      return name.chomp(sfx) + canonical if name.ends_with?(sfx) && name.size > sfx.size
    end
    nil
  end
end
