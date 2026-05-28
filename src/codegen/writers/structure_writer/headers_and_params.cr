# Request-side `make_headers` and `make_params` emission.
class AWS::Codegen::Render::Structure
  # Emits `def make_headers` for the `@httpHeader` and `@httpPrefixHeaders`
  # bindings (restJson1 and restXml); an empty `HTTP::Headers` when there are none.
  private def write_make_headers(io : IO)
    unless has_header_params?
      io << "    def make_headers\n      HTTP::Headers.new\n    end\n"
      return
    end

    io << "    def make_headers\n"
    io << "      headers = HTTP::Headers.new\n"
    @shape_members.reject(&.http_header.nil?).each do |member|
      header_name = member.http_header.not_nil!
      format_kw = http_field_format_kwarg(member)
      io << "      __" << member.property_name << " = @" << member.property_name << "\n"
      # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-httpheader-trait
      # Lists are sent as one comma-joined value.
      if member.list?
        # Nil omits the header; an empty list sends it with an empty value, as
        # Smithy's `NullAndEmptyHeaders` test requires. The element timestamp
        # format comes from the list's member.
        list_format_kw = http_field_list_element_format_kwarg(member)
        io << "      unless (__l = __" << member.property_name << ").nil?\n"
        io << "        headers.add(" << header_name.inspect << ", AWS::Core::HttpField.join_header_list(__l"
        io << list_format_kw << "))\n"
        io << "      end\n"
      else
        # Strings with `@mediaType` are always base64-encoded (Smithy `@httpHeader`).
        encode_expr = if member.media_type
                        "::Base64.strict_encode(__#{member.property_name})"
                      else
                        "AWS::Core::HttpField.to_header(__#{member.property_name}#{format_kw})"
                      end
        io << "      headers.add(" << header_name.inspect << ", " << encode_expr << ")"
        io << " unless __" << member.property_name << ".nil?"
        io << "\n"
      end
    end
    # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-httpprefixheaders-trait
    # One `<prefix><key>` header per map entry; list values are comma-joined.
    @shape_members.reject(&.http_prefix_headers.nil?).each do |member|
      prefix = member.http_prefix_headers.not_nil!
      io << "      __" << member.property_name << " = @" << member.property_name << "\n"
      # An explicit `@httpHeader` wins over a prefix-headers entry of the same name.
      if member.prefix_headers_list_values?
        io << "      __" << member.property_name << ".try &.each do |__key, __values|\n"
        io << "        next if headers.has_key?(" << prefix.inspect << " + __key)\n"
        # Empty lists are sent as empty headers (Smithy `NullAndEmptyHeaders`).
        io << "        headers.add(" << prefix.inspect << " + __key, AWS::Core::HttpField.join_header_list(__values))\n"
        io << "      end\n"
      else
        io << "      __" << member.property_name << ".try &.each do |__key, __value|\n"
        io << "        next if headers.has_key?(" << prefix.inspect << " + __key)\n"
        io << "        headers.add(" << prefix.inspect << " + __key, AWS::Core::HttpField.to_header(__value))\n"
        io << "      end\n"
      end
    end
    io << "      headers\n"
    io << "    end\n"
  end

  # Emits `def make_params : URI::Params?` for `@httpQuery` and
  # `@httpQueryParams` bindings; returns nil when there are none.
  private def write_make_params(io : IO)
    unless has_query_params?
      io << "    def make_params\n    end\n"
      return
    end

    io << "    def make_params\n"
    io << "      params = URI::Params.new\n"
    http_query_members = @shape_members.reject(&.http_query_param.nil?)
    http_query_params_members = @shape_members.select(&.http_query_params?)
    http_query_members.each do |member|
      io << "      __" << member.property_name << " = @" << member.property_name << "\n"
      format_kw = http_field_format_kwarg(member)
      # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-httpquery-trait
      # A list repeats the parameter once per element.
      if member.list?
        # The element timestamp format comes from the list's member.
        list_format_kw = http_field_list_element_format_kwarg(member)
        iterator = ".try &.each"
        io << "      __" << member.property_name << iterator << " do |__elem|\n"
        io << "        params.add(" << member.http_query_param.not_nil!.inspect << ", AWS::Core::HttpField.to_query(__elem" << list_format_kw << "))\n"
        io << "      end\n"
      else
        io << "      params.add(" << member.http_query_param.not_nil!.inspect << ", AWS::Core::HttpField.to_query(__" << member.property_name << format_kw << "))"
        io << " unless __" << member.property_name << ".nil?"
        io << "\n"
      end
    end
    # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-httpqueryparams-trait
    # One pair per map entry (one per element for list values). Keys owned by an
    # `@httpQuery` member are excluded, as the spec requires.
    unless http_query_params_members.empty?
      if http_query_members.empty?
        io << "      reserved_query_keys = nil\n"
      else
        io << "      reserved_query_keys = Set{"
        http_query_members.each_with_index do |m, i|
          io << ", " if i > 0
          io << m.http_query_param.not_nil!.inspect
        end
        io << "}\n"
      end
    end
    http_query_params_members.each do |member|
      io << "      __" << member.property_name << " = @" << member.property_name << "\n"
      io << "      __" << member.property_name << ".try &.each do |__key, __value|\n"
      io << "        next if reserved_query_keys && reserved_query_keys.includes?(__key)\n"
      if member.http_query_params_list_values?
        io << "        __value.each { |__elem| params.add(__key, AWS::Core::HttpField.to_query(__elem)) }\n"
      else
        io << "        params.add(__key, AWS::Core::HttpField.to_query(__value))\n"
      end
      io << "      end\n"
    end
    io << "      params\n"
    io << "    end\n"
  end

  # `, format: "..."` for a member with `@timestampFormat`; empty otherwise,
  # leaving the binding's default (`http-date` for headers, `date-time` for
  # queries / labels).
  private def http_field_format_kwarg(member : AWS::Codegen::Render::ShapeMember) : String
    fmt = member.timestamp_format
    fmt.nil? ? "" : ", format: #{fmt.inspect}"
  end

  # Timestamp format for the elements of a list-typed header / query binding:
  # the list member's (or its target shape's) `@timestampFormat`, not the outer
  # member's.
  private def http_field_list_element_format_kwarg(member : AWS::Codegen::Render::ShapeMember) : String
    fmt = member.list_member_timestamp_format
    fmt.nil? ? "" : ", format: #{fmt.inspect}"
  end
end
