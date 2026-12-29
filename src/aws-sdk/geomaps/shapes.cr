require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GeoMaps
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because of insufficient access or permissions.
  # Check with an administrator to verify your permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::Buildings, Buildings,
    {Buildings3D, "Buildings3D", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::ColorScheme, ColorScheme,
    {Light, "Light", ""},
    {Dark, "Dark", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::ContourDensity, ContourDensity,
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  class GetGlyphsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the `FontStack` to retrieve.
    #
    # Example: `Amazon Ember Bold,Noto Sans Bold`.
    #
    # The supported font stacks are as follows:
    #
    # - Amazon Ember Bold
    # - Amazon Ember Bold Italic
    # - Amazon Ember Bold,Noto Sans Bold
    # - Amazon Ember Bold,Noto Sans Bold,Noto Sans Arabic Bold
    # - Amazon Ember Condensed RC BdItalic
    # - Amazon Ember Condensed RC Bold
    # - Amazon Ember Condensed RC Bold Italic
    # - Amazon Ember Condensed RC Bold,Noto Sans Bold
    # - Amazon Ember Condensed RC Bold,Noto Sans Bold,Noto Sans Arabic
    #   Condensed Bold
    # - Amazon Ember Condensed RC Light
    # - Amazon Ember Condensed RC Light Italic
    # - Amazon Ember Condensed RC LtItalic
    # - Amazon Ember Condensed RC Regular
    # - Amazon Ember Condensed RC Regular Italic
    # - Amazon Ember Condensed RC Regular,Noto Sans Regular
    # - Amazon Ember Condensed RC Regular,Noto Sans Regular,Noto Sans Arabic
    #   Condensed Regular
    # - Amazon Ember Condensed RC RgItalic
    # - Amazon Ember Condensed RC ThItalic
    # - Amazon Ember Condensed RC Thin
    # - Amazon Ember Condensed RC Thin Italic
    # - Amazon Ember Heavy
    # - Amazon Ember Heavy Italic
    # - Amazon Ember Light
    # - Amazon Ember Light Italic
    # - Amazon Ember Medium
    # - Amazon Ember Medium Italic
    # - Amazon Ember Medium,Noto Sans Medium
    # - Amazon Ember Medium,Noto Sans Medium,Noto Sans Arabic Medium
    # - Amazon Ember Regular
    # - Amazon Ember Regular Italic
    # - Amazon Ember Regular Italic,Noto Sans Italic
    # - Amazon Ember Regular Italic,Noto Sans Italic,Noto Sans Arabic
    #   Regular
    # - Amazon Ember Regular,Noto Sans Regular
    # - Amazon Ember Regular,Noto Sans Regular,Noto Sans Arabic Regular
    # - Amazon Ember Thin
    # - Amazon Ember Thin Italic
    # - AmazonEmberCdRC_Bd
    # - AmazonEmberCdRC_BdIt
    # - AmazonEmberCdRC_Lt
    # - AmazonEmberCdRC_LtIt
    # - AmazonEmberCdRC_Rg
    # - AmazonEmberCdRC_RgIt
    # - AmazonEmberCdRC_Th
    # - AmazonEmberCdRC_ThIt
    # - AmazonEmber_Bd
    # - AmazonEmber_BdIt
    # - AmazonEmber_He
    # - AmazonEmber_HeIt
    # - AmazonEmber_Lt
    # - AmazonEmber_LtIt
    # - AmazonEmber_Md
    # - AmazonEmber_MdIt
    # - AmazonEmber_Rg
    # - AmazonEmber_RgIt
    # - AmazonEmber_Th
    # - AmazonEmber_ThIt
    # - Noto Sans Black
    # - Noto Sans Black Italic
    # - Noto Sans Bold
    # - Noto Sans Bold Italic
    # - Noto Sans Extra Bold
    # - Noto Sans Extra Bold Italic
    # - Noto Sans Extra Light
    # - Noto Sans Extra Light Italic
    # - Noto Sans Italic
    # - Noto Sans Light
    # - Noto Sans Light Italic
    # - Noto Sans Medium
    # - Noto Sans Medium Italic
    # - Noto Sans Regular
    # - Noto Sans Semi Bold
    # - Noto Sans Semi Bold Italic
    # - Noto Sans Thin
    # - Noto Sans Thin Italic
    # - NotoSans-Bold
    # - NotoSans-Italic
    # - NotoSans-Medium
    # - NotoSans-Regular
    # - Open Sans Regular,Arial Unicode MS Regular
    member font_stack : ::String, "FontStack", ignore_serialize: true, required: true, http: {location: :label, wire: "FontStack"}

    # **Required.**
    # A Unicode range of characters to download glyphs for. This must be
    # aligned to multiples of 256.
    #
    # Example: `0-255.pbf`
    member font_unicode_range : ::String, "FontUnicodeRange", ignore_serialize: true, required: true, http: {location: :label, wire: "FontUnicodeRange"}

    define_shape_methods
  end

  class GetGlyphsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Glyph, as a binary blob.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # Header that represents the format of the response. The response
    # returns the following as the HTTP body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # Header that instructs caching configuration for the client.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # The glyph's Etag.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class GetSpritesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # `Sprites` API: The name of the sprite ﬁle to retrieve, following
    # pattern `sprites(@2x)?\.(png|json)`.
    #
    # Example: `sprites.png`
    member file_name : ::String, "FileName", ignore_serialize: true, required: true, http: {location: :label, wire: "FileName"}

    # **Required.**
    # Style specifies the desired map style for the `Sprites` APIs.
    member style : (AWS::GeoMaps::MapStyle | ::String), "Style", converter: AWS::GeoMaps::Converters::MapStyle, ignore_serialize: true, required: true, http: {location: :label, wire: "Style"}

    # **Required.**
    # Sets the color tone for the map sprites, such as dark and light.
    #
    # Example: `Light`
    #
    # Default value: `Light`
    #
    # **Note:**
    #
    # Valid values for ColorScheme are case sensitive.
    member color_scheme : (AWS::GeoMaps::ColorScheme | ::String), "ColorScheme", converter: AWS::GeoMaps::Converters::ColorScheme, ignore_serialize: true, required: true, http: {location: :label, wire: "ColorScheme"}

    # **Required.**
    # Optimizes map styles for specific use case or industry. You can choose
    # allowed variant only with Standard map style.
    #
    # Example: `Default`
    #
    # **Note:**
    #
    # Valid values for Variant are case sensitive.
    member variant : (AWS::GeoMaps::Variant | ::String), "Variant", converter: AWS::GeoMaps::Converters::Variant, ignore_serialize: true, required: true, http: {location: :label, wire: "Variant"}

    define_shape_methods
  end

  class GetSpritesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the sprite sheet or JSON offset file (image/png or
    # application/json, depending on input).
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # Header that represents the format of the response. The response
    # returns the following as the HTTP body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # Header that instructs caching configuration for the client.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # The sprite's Etag.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class GetStaticMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Takes in two pairs of coordinates in World Geodetic System (WGS 84)
    # format: [longitude, latitude], denoting south-westerly and
    # north-easterly edges of the image. The underlying area becomes the
    # view of the image.
    #
    # Example: -123.17075,49.26959,-123.08125,49.31429
    member bounding_box : ::String, "BoundingBox", ignore_serialize: true, http: {location: :query, wire: "bounding-box"}

    # Takes in two or more pair of coordinates in World Geodetic System (WGS
    # 84) format: [longitude, latitude], with each coordinate separated by a
    # comma. The API will generate an image to encompass all of the provided
    # coordinates.
    #
    # **Note:**
    #
    # Cannot be used with `Zoom` and or `Radius`
    #
    # Example: 97.170451,78.039098,99.045536,27.176178
    member bounded_positions : ::String, "BoundedPositions", ignore_serialize: true, http: {location: :query, wire: "bounded-positions"}

    # Takes in a pair of coordinates in World Geodetic System (WGS 84)
    # format: [longitude, latitude], which becomes the center point of the
    # image. This parameter requires that either zoom or radius is set.
    #
    # **Note:**
    #
    # Cannot be used with `Zoom` and or `Radius`
    #
    # Example: 49.295,-123.108
    member center : ::String, "Center", ignore_serialize: true, http: {location: :query, wire: "center"}

    # Sets the color tone for the map, such as dark and light.
    #
    # Example: `Light`
    #
    # Default value: `Light`
    #
    # **Note:**
    #
    # Valid values for `ColorScheme` are case sensitive.
    member color_scheme : (AWS::GeoMaps::ColorScheme | ::String), "ColorScheme", converter: AWS::GeoMaps::Converters::ColorScheme, ignore_serialize: true, http: {location: :query, wire: "color-scheme"}

    # Takes in a string to draw geometries on the image. The input is a
    # comma separated format as follows format: `[Lon, Lat]`
    #
    # Example:
    # `line:-122.407653,37.798557,-122.413291,37.802443;color=%23DD0000;width=7;outline-color=#00DD00;outline-width=5yd|point:-122.40572,37.80004;label=Fog
    # Hill Market;size=large;text-color=%23DD0000;color=#EE4B2B`
    #
    # **Note:**
    #
    # Currently it supports the following geometry types: point, line and
    # polygon. It does not support multiPoint , multiLine and multiPolgyon.
    member compact_overlay : ::String, "CompactOverlay", ignore_serialize: true, http: {location: :query, wire: "compact-overlay"}

    # It is a flag that takes in true or false. It prevents the labels that
    # are on the edge of the image from being cut or obscured.
    member crop_labels : ::Bool, "CropLabels", ignore_serialize: true, http: {location: :query, wire: "crop-labels"}

    # Takes in a string to draw geometries on the image. The input is a
    # valid GeoJSON collection object.
    #
    # Example: `{"type":"FeatureCollection","features":
    # [{"type":"Feature","geometry":{"type":"MultiPoint","coordinates":
    # [[-90.076345,51.504107],[-0.074451,51.506892]]},"properties":
    # {"color":"#00DD00"}}]}`
    member geo_json_overlay : ::String, "GeoJsonOverlay", ignore_serialize: true, http: {location: :query, wire: "geojson-overlay"}

    # **Required.**
    # Specifies the height of the map image.
    member height : ::Int32, "Height", ignore_serialize: true, required: true, http: {location: :query, wire: "height"}

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # Overrides the label size auto-calculated by `FileName`. Takes in one
    # of the values - `Small` or `Large`.
    member label_size : (AWS::GeoMaps::LabelSize | ::String), "LabelSize", converter: AWS::GeoMaps::Converters::LabelSize, ignore_serialize: true, http: {location: :query, wire: "label-size"}

    # Specifies the language on the map labels using the BCP 47 language
    # tag, limited to ISO 639-1 two-letter language codes. If the specified
    # language data isn't available for the map image, the labels will
    # default to the regional primary language.
    #
    # Supported codes:
    #
    # - `ar`
    # - `as`
    # - `az`
    # - `be`
    # - `bg`
    # - `bn`
    # - `bs`
    # - `ca`
    # - `cs`
    # - `cy`
    # - `da`
    # - `de`
    # - `el`
    # - `en`
    # - `es`
    # - `et`
    # - `eu`
    # - `fi`
    # - `fo`
    # - `fr`
    # - `ga`
    # - `gl`
    # - `gn`
    # - `gu`
    # - `he`
    # - `hi`
    # - `hr`
    # - `hu`
    # - `hy`
    # - `id`
    # - `is`
    # - `it`
    # - `ja`
    # - `ka`
    # - `kk`
    # - `km`
    # - `kn`
    # - `ko`
    # - `ky`
    # - `lt`
    # - `lv`
    # - `mk`
    # - `ml`
    # - `mr`
    # - `ms`
    # - `mt`
    # - `my`
    # - `nl`
    # - `no`
    # - `or`
    # - `pa`
    # - `pl`
    # - `pt`
    # - `ro`
    # - `ru`
    # - `sk`
    # - `sl`
    # - `sq`
    # - `sr`
    # - `sv`
    # - `ta`
    # - `te`
    # - `th`
    # - `tr`
    # - `uk`
    # - `uz`
    # - `vi`
    # - `zh`
    member language : ::String, "Language", ignore_serialize: true, http: {location: :query, wire: "lang"}

    # Applies additional space (in pixels) around overlay feature to prevent
    # them from being cut or obscured.
    #
    # **Note:**
    #
    # Value for max and min is determined by:
    #
    # Min: `1`
    #
    # Max: `min(height, width)/4`
    #
    # Example: `100`
    member padding : ::Int32, "Padding", ignore_serialize: true, http: {location: :query, wire: "padding"}

    # Specifies the political view, using ISO 3166-2 or ISO 3166-3 country
    # code format.
    #
    # The following political views are currently supported:
    #
    # - `ARG`: Argentina's view on the Southern Patagonian Ice Field and
    #   Tierra Del Fuego, including the Falkland Islands, South Georgia, and
    #   South Sandwich Islands
    # - `EGY`: Egypt's view on Bir Tawil
    # - `IND`: India's view on Gilgit-Baltistan
    # - `KEN`: Kenya's view on the Ilemi Triangle
    # - `MAR`: Morocco's view on Western Sahara
    # - `RUS`: Russia's view on Crimea
    # - `SDN`: Sudan's view on the Halaib Triangle
    # - `SRB`: Serbia's view on Kosovo, Vukovar, and Sarengrad Islands
    # - `SUR`: Suriname's view on the Courantyne Headwaters and Lawa
    #   Headwaters
    # - `SYR`: Syria's view on the Golan Heights
    # - `TUR`: Turkey's view on Cyprus and Northern Cyprus
    # - `TZA`: Tanzania's view on Lake Malawi
    # - `URY`: Uruguay's view on Rincon de Artigas
    # - `VNM`: Vietnam's view on the Paracel Islands and Spratly Islands
    member political_view : ::String, "PoliticalView", ignore_serialize: true, http: {location: :query, wire: "political-view"}

    # Determines if the result image will display icons representing points
    # of interest on the map.
    member points_of_interests : (AWS::GeoMaps::MapFeatureMode | ::String), "PointsOfInterests", converter: AWS::GeoMaps::Converters::MapFeatureMode, ignore_serialize: true, http: {location: :query, wire: "pois"}

    # Used with center parameter, it specifies the zoom of the image where
    # you can control it on a granular level. Takes in any value `>= 1`.
    #
    # Example: `1500`
    #
    # **Note:**
    #
    # Cannot be used with `Zoom`.
    #
    # **Unit**: `Meters`
    member radius : ::Int64, "Radius", ignore_serialize: true, http: {location: :query, wire: "radius"}

    # **Required.**
    # The map scaling parameter to size the image, icons, and labels. It
    # follows the pattern of `^map(@2x)?$`.
    #
    # Example: `map, map@2x`
    member file_name : ::String, "FileName", ignore_serialize: true, required: true, http: {location: :label, wire: "FileName"}

    # Displays a scale on the bottom right of the map image with the unit
    # specified in the input.
    #
    # Example: `KilometersMiles, Miles, Kilometers, MilesKilometers`
    member scale_bar_unit : (AWS::GeoMaps::ScaleBarUnit | ::String), "ScaleBarUnit", converter: AWS::GeoMaps::Converters::ScaleBarUnit, ignore_serialize: true, http: {location: :query, wire: "scale-unit"}

    # `Style` specifies the desired map style.
    member style : (AWS::GeoMaps::StaticMapStyle | ::String), "Style", converter: AWS::GeoMaps::Converters::StaticMapStyle, ignore_serialize: true, http: {location: :query, wire: "style"}

    # **Required.**
    # Specifies the width of the map image.
    member width : ::Int32, "Width", ignore_serialize: true, required: true, http: {location: :query, wire: "width"}

    # Specifies the zoom level of the map image.
    #
    # **Note:**
    #
    # Cannot be used with `Radius`.
    member zoom : ::Float32, "Zoom", converter: AWS::JSON::Float32Converter, ignore_serialize: true, http: {location: :query, wire: "zoom"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", bounded_positions="
      io << "[REDACTED]"
      io << ", center="
      io << "[REDACTED]"
      io << ", color_scheme="
      @color_scheme.inspect(io)
      io << ", compact_overlay="
      io << "[REDACTED]"
      io << ", crop_labels="
      @crop_labels.inspect(io)
      io << ", geo_json_overlay="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ", label_size="
      @label_size.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", padding="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", points_of_interests="
      @points_of_interests.inspect(io)
      io << ", radius="
      io << "[REDACTED]"
      io << ", file_name="
      @file_name.inspect(io)
      io << ", scale_bar_unit="
      @scale_bar_unit.inspect(io)
      io << ", style="
      @style.inspect(io)
      io << ", width="
      io << "[REDACTED]"
      io << ", zoom="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetStaticMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the request is charged at.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # The blob represents a map image as a `jpeg` for the `GetStaticMap`
    # API.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # Header that represents the format of the response. The response
    # returns the following as the HTTP body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # Header that instructs caching configuration for the client.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # The static map's Etag.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class GetStyleDescriptorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Style specifies the desired map style. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the `Standard` and `Monochrome` values.
    member style : (AWS::GeoMaps::MapStyle | ::String), "Style", converter: AWS::GeoMaps::Converters::MapStyle, ignore_serialize: true, required: true, http: {location: :label, wire: "Style"}

    # Sets the color tone for the map, such as dark and light.
    #
    # Example: `Light`
    #
    # Default value: `Light`
    #
    # **Note:**
    #
    # Valid values for ColorScheme are case sensitive.
    member color_scheme : (AWS::GeoMaps::ColorScheme | ::String), "ColorScheme", converter: AWS::GeoMaps::Converters::ColorScheme, ignore_serialize: true, http: {location: :query, wire: "color-scheme"}

    # Specifies the political view using ISO 3166-2 or ISO 3166-3 country
    # code format. Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # The following political views are currently supported:
    #
    # - `ARG`: Argentina's view on the Southern Patagonian Ice Field and
    #   Tierra Del Fuego, including the Falkland Islands, South Georgia, and
    #   South Sandwich Islands
    # - `EGY`: Egypt's view on Bir Tawil
    # - `IND`: India's view on Gilgit-Baltistan
    # - `KEN`: Kenya's view on the Ilemi Triangle
    # - `MAR`: Morocco's view on Western Sahara
    # - `RUS`: Russia's view on Crimea
    # - `SDN`: Sudan's view on the Halaib Triangle
    # - `SRB`: Serbia's view on Kosovo, Vukovar, and Sarengrad Islands
    # - `SUR`: Suriname's view on the Courantyne Headwaters and Lawa
    #   Headwaters
    # - `SYR`: Syria's view on the Golan Heights
    # - `TUR`: Turkey's view on Cyprus and Northern Cyprus
    # - `TZA`: Tanzania's view on Lake Malawi
    # - `URY`: Uruguay's view on Rincon de Artigas
    # - `VNM`: Vietnam's view on the Paracel Islands and Spratly Islands
    member political_view : ::String, "PoliticalView", ignore_serialize: true, http: {location: :query, wire: "political-view"}

    # Adjusts how physical terrain details are rendered on the map. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # The following terrain styles are currently supported:
    #
    # - `Hillshade`: Displays the physical terrain details through shading
    #   and highlighting of elevation change and geographic features.
    # - `Terrain3D`: Displays physical terrain details and elevations as a
    #   three-dimensional model.
    #
    # `Hillshade` is valid only for the `Standard` and `Monochrome` map
    # styles.
    member terrain : (AWS::GeoMaps::Terrain | ::String), "Terrain", converter: AWS::GeoMaps::Converters::Terrain, ignore_serialize: true, http: {location: :query, wire: "terrain"}

    # Displays the shape and steepness of terrain features using elevation
    # lines. The density value controls how densely the available contour
    # line information is rendered on the map. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # This parameter is valid for all map styles except `Satellite`.
    member contour_density : (AWS::GeoMaps::ContourDensity | ::String), "ContourDensity", converter: AWS::GeoMaps::Converters::ContourDensity, ignore_serialize: true, http: {location: :query, wire: "contour-density"}

    # Displays real-time traffic information overlay on map, such as
    # incident events and flow events. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # This parameter is valid for all map styles except `Satellite`.
    member traffic : (AWS::GeoMaps::Traffic | ::String), "Traffic", converter: AWS::GeoMaps::Converters::Traffic, ignore_serialize: true, http: {location: :query, wire: "traffic"}

    # Renders additional map information relevant to selected travel modes.
    # Information for multiple travel modes can be displayed simultaneously,
    # although this increases the overall information density rendered on
    # the map. Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # This parameter is valid for all map styles except `Satellite`.
    member travel_modes : ::Array((AWS::GeoMaps::TravelMode | ::String)), "TravelModes", converter: ::JSON::ArrayConverter(AWS::GeoMaps::Converters::TravelMode), ignore_serialize: true, http: {location: :query, wire: "travel-modes", list: true}

    # Adjusts how building details are rendered on the map.
    #
    # The following building styles are currently supported:
    #
    # - `Buildings3D`: Displays buildings as three-dimensional extrusions on
    #   the map.
    #
    # `Buildings3D` is valid only for the `Standard` and `Monochrome` map
    # styles.
    member buildings : (AWS::GeoMaps::Buildings | ::String), "Buildings", converter: AWS::GeoMaps::Converters::Buildings, ignore_serialize: true, http: {location: :query, wire: "buildings"}

    # Controls how densely points of interest are rendered on the map. The
    # density value controls the zoom level at which each category of points
    # of interest appears, and how quickly less prominent points of interest
    # are revealed as you zoom in. Denser values display more points of
    # interest at lower zoom levels.
    #
    # Use `Off` to hide all points of interest. When you omit this
    # parameter, the map renders at `Default` density.
    #
    # **Note:**
    #
    # The difference between density values is most noticeable at mid-range
    # zoom levels. At high zoom levels, all density values converge on
    # displaying every available point of interest.
    #
    # This parameter is valid only for the `Standard` and `Hybrid` map
    # styles. In `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, this parameter is valid only for the `Standard` map style.
    member poi_density : (AWS::GeoMaps::PoiDensity | ::String), "PoiDensity", converter: AWS::GeoMaps::Converters::PoiDensity, ignore_serialize: true, http: {location: :query, wire: "poi-density"}

    # Renders only the specified categories of points of interest. When you
    # omit this parameter, the map renders all categories.
    #
    # The following categories are currently supported:
    #
    # - `FoodAndDrink`
    # - `Entertainment`
    # - `SightsAndMuseums`
    # - `Transportation`
    # - `Accommodations`
    # - `LeisureAndOutdoor`
    # - `Shopping`
    # - `BusinessAndServices`
    # - `FacilitiesAndBuildings`
    #
    # Specify each category as a separate `poi-categories` query parameter.
    # Duplicate values are rejected.
    #
    # **Note:**
    #
    # This parameter has no effect when `poi-density` is set to `Off`, which
    # hides all points of interest regardless of category.
    #
    # This parameter is valid only for the `Standard` and `Hybrid` map
    # styles. In `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, this parameter is valid only for the `Standard` map style.
    member poi_categories : ::Array((AWS::GeoMaps::PoiCategory | ::String)), "PoiCategories", converter: ::JSON::ArrayConverter(AWS::GeoMaps::Converters::PoiCategory), ignore_serialize: true, http: {location: :query, wire: "poi-categories", list: true}

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " style="
      @style.inspect(io)
      io << ", color_scheme="
      @color_scheme.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", terrain="
      @terrain.inspect(io)
      io << ", contour_density="
      @contour_density.inspect(io)
      io << ", traffic="
      @traffic.inspect(io)
      io << ", travel_modes="
      @travel_modes.inspect(io)
      io << ", buildings="
      @buildings.inspect(io)
      io << ", poi_density="
      @poi_density.inspect(io)
      io << ", poi_categories="
      @poi_categories.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetStyleDescriptorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This Blob contains the body of the style descriptor which is in
    # application/json format.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # Header that represents the format of the response. The response
    # returns the following as the HTTP body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # Header that instructs caching configuration for the client.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # The style descriptor's Etag.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class GetTileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of optional additional parameters such as map styles that can
    # be requested for each result. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member additional_features : ::Array((AWS::GeoMaps::TileAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoMaps::Converters::TileAdditionalFeature), ignore_serialize: true, http: {location: :query, wire: "additional-features", list: true}

    # **Required.**
    # Specifies the desired tile set. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the `vector.basemap` value.
    #
    # Valid Values: `raster.satellite | vector.basemap | vector.traffic |
    # raster.dem`
    member tileset : ::String, "Tileset", ignore_serialize: true, required: true, http: {location: :label, wire: "Tileset"}

    # **Required.**
    # The zoom value for the map tile.
    member z : ::String, "Z", ignore_serialize: true, required: true, http: {location: :label, wire: "Z"}

    # **Required.**
    # The X axis value for the map tile.
    member x : ::String, "X", ignore_serialize: true, required: true, http: {location: :label, wire: "X"}

    # **Required.**
    # The Y axis value for the map tile.
    member y : ::String, "Y", ignore_serialize: true, required: true, http: {location: :label, wire: "Y"}

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " additional_features="
      @additional_features.inspect(io)
      io << ", tileset="
      @tileset.inspect(io)
      io << ", z="
      io << "[REDACTED]"
      io << ", x="
      io << "[REDACTED]"
      io << ", y="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the request is charged at.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # The blob represents a vector tile in `mvt` or a raster tile in an
    # image format.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # Header that represents the format of the response. The response
    # returns the following as the HTTP body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # Header that instructs caching configuration for the client.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # The pricing bucket for which the request is charged at.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::LabelSize, LabelSize,
    {Small, "Small", ""},
    {Large, "Large", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::MapFeatureMode, MapFeatureMode,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::MapStyle, MapStyle,
    {Standard, "Standard", ""},
    {Monochrome, "Monochrome", ""},
    {Hybrid, "Hybrid", ""},
    {Satellite, "Satellite", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::PoiCategory, PoiCategory,
    {FoodAndDrink, "FoodAndDrink", ""},
    {Entertainment, "Entertainment", ""},
    {SightsAndMuseums, "SightsAndMuseums", ""},
    {Transportation, "Transportation", ""},
    {Accommodations, "Accommodations", ""},
    {LeisureAndOutdoor, "LeisureAndOutdoor", ""},
    {Shopping, "Shopping", ""},
    {BusinessAndServices, "BusinessAndServices", ""},
    {FacilitiesAndBuildings, "FacilitiesAndBuildings", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::PoiDensity, PoiDensity,
    {Off, "Off", ""},
    {VerySparse, "VerySparse", ""},
    {Sparse, "Sparse", ""},
    {Default, "Default", ""},
    {Dense, "Dense", ""},
    {VeryDense, "VeryDense", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception thrown when the associated resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::ScaleBarUnit, ScaleBarUnit,
    {Kilometers, "Kilometers", ""},
    {KilometersMiles, "KilometersMiles", ""},
    {Miles, "Miles", ""},
    {MilesKilometers, "MilesKilometers", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::StaticMapStyle, StaticMapStyle,
    {Satellite, "Satellite", ""},
    {Standard, "Standard", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::Terrain, Terrain,
    {Hillshade, "Hillshade", ""},
    {Terrain3D, "Terrain3D", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::TileAdditionalFeature, TileAdditionalFeature,
    {ContourLines, "ContourLines", "Map elevation contour lines."},
    {Hillshade, "Hillshade", "Map hillshading details for shading elevation changes."},
    {Logistics, "Logistics", "Map logistics details, including advanced pois and road networks."},
    {Transit, "Transit", "Map transit details."},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::Traffic, Traffic,
    {All, "All", ""},
    {Congestion, "Congestion", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::TravelMode, TravelMode,
    {Transit, "Transit", ""},
    {Truck, "Truck", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The field where the invalid entry was detected.
    member reason : (AWS::GeoMaps::ValidationExceptionReason | ::String), "reason", converter: AWS::GeoMaps::Converters::ValidationExceptionReason

    # **Required.**
    # A message with the reason for the validation exception error.
    member field_list : ::Array(AWS::GeoMaps::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input fails to satisfy the constraints specified by the Amazon
  # Location service.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UnknownOperation", "No such operation is supported."},
    {Missing, "Missing", "The required input is missing."},
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {Other, "Other", "The input is invalid but no more specific reason is applicable."},
    {UnknownField, "UnknownField", "No such field is supported."},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoMaps::Variant, Variant,
    {Default, "Default", ""},
  )
end
