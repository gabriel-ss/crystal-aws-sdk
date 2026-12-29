require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GeoPlaces
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Position of the access point represented by longitude and latitude for a
  # vehicle.
  class AccessPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The type of access point, indicating its intended use. Only applies to
    # results of type place.
    member type_ : (AWS::GeoPlaces::AccessPointType | ::String), "Type", converter: AWS::GeoPlaces::Converters::AccessPointType

    # Set to `true` for the primary access position when the place has more
    # than one access point.
    member primary : ::Bool, "Primary"

    # A short textual description of the access point, such as `"North
    # Entrance"`.
    member label : ::String, "Label"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", primary="
      io << "[REDACTED]"
      io << ", label="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::AccessPointType, AccessPointType,
    {Delivery, "Delivery", ""},
    {Emergency, "Emergency", ""},
    {Entrance, "Entrance", ""},
    {Loading, "Loading", ""},
    {Other, "Other", ""},
    {Parking, "Parking", ""},
    {Taxi, "Taxi", ""},
  )

  # Indicates if the access location is restricted. Index correlates to that
  # of an access point and indicates if access through this point has some
  # form of restriction.
  class AccessRestriction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The restriction.
    member restricted : ::Bool, "Restricted"

    # Categories of results that results must belong too.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " restricted="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The place address.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Assembled address value built out of the address components, according
    # to the regional postal rules. This is the correctly formatted address.
    member label : ::String, "Label"

    # The country component of the address.
    member country : AWS::GeoPlaces::Country, "Country"

    # The region or state results should be present in.
    #
    # Example: `North Rhine-Westphalia`.
    member region : AWS::GeoPlaces::Region, "Region"

    # The sub-region or county for which results should be present in.
    member sub_region : AWS::GeoPlaces::SubRegion, "SubRegion"

    # The city or locality of the address.
    #
    # Example: `Vancouver`.
    member locality : ::String, "Locality"

    # The district or division of a locality associated with this address.
    member district : ::String, "District"

    # A subdivision of a district.
    #
    # Example: `Minden-Lübbecke`.
    member sub_district : ::String, "SubDistrict"

    # An alphanumeric string included in a postal address to facilitate mail
    # sorting, such as post code, postcode, or ZIP code, for which the
    # result should possess.
    member postal_code : ::String, "PostalCode"

    # Name of the block. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Example: `Sunny Mansion 203 block: 2 Chome`
    member block : ::String, "Block"

    # Name of sub-block. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Example: `Sunny Mansion 203 sub-block: 4`
    member sub_block : ::String, "SubBlock"

    # Name of the streets in the intersection. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Example: `["Friedrichstraße","Unter den Linden"]`
    member intersection : ::Array(::String), "Intersection"

    # The name of the street results should be present in.
    member street : ::String, "Street"

    # Components of the street. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Example: Yonge from "Yonge street".
    member street_components : ::Array(AWS::GeoPlaces::StreetComponents), "StreetComponents"

    # The number that identifies an address within a street.
    member address_number : ::String, "AddressNumber"

    # The name of the building at the address. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member building : ::String, "Building"

    # Components that correspond to secondary identifiers on an Address.
    # Secondary address components include information such as Suite or Unit
    # Number, Building, or Floor. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # Coverage for `Address.SecondaryAddressComponents` is available in the
    # following countries:
    #
    # AUS, CAN, NZL, USA, PRI
    member secondary_address_components : ::Array(AWS::GeoPlaces::SecondaryAddressComponent), "SecondaryAddressComponents"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " label="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ", locality="
      io << "[REDACTED]"
      io << ", district="
      io << "[REDACTED]"
      io << ", sub_district="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", block="
      io << "[REDACTED]"
      io << ", sub_block="
      io << "[REDACTED]"
      io << ", intersection="
      @intersection.inspect(io)
      io << ", street="
      io << "[REDACTED]"
      io << ", street_components="
      io << "[REDACTED]"
      io << ", address_number="
      io << "[REDACTED]"
      io << ", building="
      io << "[REDACTED]"
      io << ", secondary_address_components="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates how well the entire input matches the returned. It is equal to
  # 1 if all input tokens are recognized and matched.
  class AddressComponentMatchScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alpha-2 or alpha-3 character code for the country that the results
    # will be present in.
    member country : ::Float64, "Country", default: 0.0, converter: AWS::JSON::Float64Converter

    # The region or state results should be to be present in.
    #
    # Example: `North Rhine-Westphalia`.
    member region : ::Float64, "Region", default: 0.0, converter: AWS::JSON::Float64Converter

    # The sub-region or county for which results should be present in.
    member sub_region : ::Float64, "SubRegion", default: 0.0, converter: AWS::JSON::Float64Converter

    # The city or locality results should be present in.
    #
    # Example: `Vancouver`.
    member locality : ::Float64, "Locality", default: 0.0, converter: AWS::JSON::Float64Converter

    # The district or division of a city the results should be present in.
    member district : ::Float64, "District", default: 0.0, converter: AWS::JSON::Float64Converter

    # A subdivision of a district.
    #
    # Example: `Minden-Lübbecke`
    member sub_district : ::Float64, "SubDistrict", default: 0.0, converter: AWS::JSON::Float64Converter

    # An alphanumeric string included in a postal address to facilitate mail
    # sorting, such as post code, postcode, or ZIP code, for which the
    # result should possess.
    member postal_code : ::Float64, "PostalCode", default: 0.0, converter: AWS::JSON::Float64Converter

    # Name of the block.
    #
    # Example: `Sunny Mansion 203 block: 2 Chome`
    member block : ::Float64, "Block", default: 0.0, converter: AWS::JSON::Float64Converter

    # Name of sub-block.
    #
    # Example: `Sunny Mansion 203 sub-block: 4`
    member sub_block : ::Float64, "SubBlock", default: 0.0, converter: AWS::JSON::Float64Converter

    # Name of the streets in the intersection.
    #
    # Example: `["Friedrichstraße","Unter den Linden"]`
    member intersection : ::Array(::Float64), "Intersection", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The house number or address results should have.
    member address_number : ::Float64, "AddressNumber", default: 0.0, converter: AWS::JSON::Float64Converter

    # The name of the building at the address.
    member building : ::Float64, "Building", default: 0.0, converter: AWS::JSON::Float64Converter

    # Match scores for the secondary address components in the result.
    #
    # **Note:**
    #
    # Coverage for this functionality is available in the following
    # countries: AUS, AUT, BRA, CAN, ESP, FRA, GBR, IDN, IND, NZL, TUR, TWN,
    # USA.
    member secondary_address_components : ::Array(AWS::GeoPlaces::SecondaryAddressComponentMatchScore), "SecondaryAddressComponents"

    define_shape_methods
  end

  # How to pronounce the various components of the address or place.
  class AddressComponentPhonemes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alpha-2 or alpha-3 character code for the country that the results
    # will be present in.
    member country : ::Array(AWS::GeoPlaces::PhonemeTranscription), "Country"

    # How to pronounce the region or state results should be to be present
    # in.
    member region : ::Array(AWS::GeoPlaces::PhonemeTranscription), "Region"

    # How to pronounce the sub-region or county for which results should be
    # present in.
    member sub_region : ::Array(AWS::GeoPlaces::PhonemeTranscription), "SubRegion"

    # How to pronounce the city or locality results should be present in.
    #
    # Example: `Vancouver`.
    member locality : ::Array(AWS::GeoPlaces::PhonemeTranscription), "Locality"

    # How to pronounce the district or division of a city results should be
    # present in.
    member district : ::Array(AWS::GeoPlaces::PhonemeTranscription), "District"

    # How to pronounce the sub-district or division of a city results should
    # be present in.
    member sub_district : ::Array(AWS::GeoPlaces::PhonemeTranscription), "SubDistrict"

    # How to pronounce the name of the block.
    member block : ::Array(AWS::GeoPlaces::PhonemeTranscription), "Block"

    # How to pronounce the name of the sub-block.
    member sub_block : ::Array(AWS::GeoPlaces::PhonemeTranscription), "SubBlock"

    # How to pronounce the name of the street results should be present in.
    member street : ::Array(AWS::GeoPlaces::PhonemeTranscription), "Street"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ", locality="
      io << "[REDACTED]"
      io << ", district="
      io << "[REDACTED]"
      io << ", sub_district="
      io << "[REDACTED]"
      io << ", block="
      io << "[REDACTED]"
      io << ", sub_block="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::AddressTranslationComponent, AddressTranslationComponent,
    {District, "District", ""},
    {Locality, "Locality", ""},
    {Region, "Region", ""},
    {SubRegion, "SubRegion", ""},
  )

  # The official administrative names for an address component, returned
  # when `AddressNamesMode` is set to `Administrative`.
  class AdminNames
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of translation names for the administrative address component,
    # including name variants and translations in available languages.
    member names : ::Array(AWS::GeoPlaces::TranslationName), "Names", required: true

    # Indicates the preference level of the administrative name. Valid
    # values are `Primary` and `Alternative`.
    member preference : (AWS::GeoPlaces::AdminNamesPreference | ::String), "Preference", converter: AWS::GeoPlaces::Converters::AdminNamesPreference

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " names="
      io << "[REDACTED]"
      io << ", preference="
      @preference.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::AdminNamesPreference, AdminNamesPreference,
    {Alternative, "Alternative", ""},
    {Primary, "Primary", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::AutocompleteAdditionalFeature, AutocompleteAdditionalFeature,
    {Core, "Core", ""},
  )

  # Describes how the parts of the response element matched the input query
  # by returning the sections of the response which matched to input query
  # terms.
  class AutocompleteAddressHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the starting and ending indexes for result items where they
    # are identified to match the input query. This should be used to
    # provide emphasis to output display to make selecting the correct
    # result from a list easier for end users.
    member label : ::Array(AWS::GeoPlaces::Highlight), "Label"

    # The alpha-2 or alpha-3 character code for the country that the results
    # will be present in.
    member country : AWS::GeoPlaces::CountryHighlights, "Country"

    # The region or state results should be to be present in.
    #
    # Example: `North Rhine-Westphalia`.
    member region : AWS::GeoPlaces::RegionHighlights, "Region"

    # The sub-region or county for which results should be present in.
    member sub_region : AWS::GeoPlaces::SubRegionHighlights, "SubRegion"

    # The city or locality results should be present in.
    #
    # Example: `Vancouver`.
    member locality : ::Array(AWS::GeoPlaces::Highlight), "Locality"

    # The district or division of a city the results should be present in.
    member district : ::Array(AWS::GeoPlaces::Highlight), "District"

    # Indicates the starting and ending index of the title in the text query
    # that match the found title.
    member sub_district : ::Array(AWS::GeoPlaces::Highlight), "SubDistrict"

    # The name of the street results should be present in.
    member street : ::Array(AWS::GeoPlaces::Highlight), "Street"

    # Name of the block.
    #
    # Example: `Sunny Mansion 203 block: 2 Chome`
    member block : ::Array(AWS::GeoPlaces::Highlight), "Block"

    # Name of sub-block.
    #
    # Example: `Sunny Mansion 203 sub-block: 4`
    member sub_block : ::Array(AWS::GeoPlaces::Highlight), "SubBlock"

    # Name of the streets in the intersection. For example: e.g.
    # ["Friedrichstraße","Unter den Linden"]
    member intersection : ::Array(::Array(AWS::GeoPlaces::Highlight)), "Intersection"

    # An alphanumeric string included in a postal address to facilitate mail
    # sorting, such as post code, postcode, or ZIP code for which the result
    # should possess.
    member postal_code : ::Array(AWS::GeoPlaces::Highlight), "PostalCode"

    # The house number or address results should have.
    member address_number : ::Array(AWS::GeoPlaces::Highlight), "AddressNumber"

    # The name of the building at the address.
    member building : ::Array(AWS::GeoPlaces::Highlight), "Building"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " label="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ", locality="
      io << "[REDACTED]"
      io << ", district="
      io << "[REDACTED]"
      io << ", sub_district="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ", block="
      io << "[REDACTED]"
      io << ", sub_block="
      io << "[REDACTED]"
      io << ", intersection="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", address_number="
      io << "[REDACTED]"
      io << ", building="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Autocomplete structure which contains a set of inclusion/exclusion
  # properties that results must possess in order to be returned as a
  # result.
  class AutocompleteFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    member circle : AWS::GeoPlaces::FilterCircle, "Circle"

    # A list of countries that all results must be in. Countries are
    # represented by either their alpha-2 or alpha-3 character codes.
    member include_countries : ::Array(::String), "IncludeCountries"

    # The included place types.
    member include_place_types : ::Array((AWS::GeoPlaces::AutocompleteFilterPlaceType | ::String)), "IncludePlaceTypes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::AutocompleteFilterPlaceType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", circle="
      io << "[REDACTED]"
      io << ", include_countries="
      io << "[REDACTED]"
      io << ", include_place_types="
      @include_place_types.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::AutocompleteFilterPlaceType, AutocompleteFilterPlaceType,
    {Locality, "Locality", ""},
    {PostalCode, "PostalCode", ""},
    {Street, "Street", ""},
    {Intersection, "Intersection", ""},
    {PointAddress, "PointAddress", ""},
    {InterpolatedAddress, "InterpolatedAddress", ""},
    {Country, "Country", ""},
    {Region, "Region", ""},
  )

  # Describes how the parts of the response element matched the input query
  # by returning the sections of the response which matched to input query
  # terms.
  class AutocompleteHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates where the title field in the result matches the input query.
    member title : ::Array(AWS::GeoPlaces::Highlight), "Title"

    # Describes how part of the result address match the input query.
    member address : AWS::GeoPlaces::AutocompleteAddressHighlights, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::AutocompleteIntendedUse, AutocompleteIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
  )

  class AutocompleteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The free-form text query to match addresses against. This is usually a
    # partially typed address from an end user in an address box or form.
    #
    # **Note:**
    #
    # The fields `QueryText`, and `QueryID` are mutually exclusive.
    member query_text : ::String, "QueryText", required: true

    # An optional limit for the number of results returned in a single call.
    #
    # Default value: 5
    member max_results : ::Int32, "MaxResults"

    # The position in longitude and latitude that the results should be
    # close to. Typically, place results returned are ranked higher the
    # closer they are to this position. Stored in `[lng, lat]` and in the
    # WGS 84 format.
    #
    # **Note:**
    #
    # The fields `BiasPosition`, `FilterBoundingBox`, and `FilterCircle` are
    # mutually exclusive.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # A structure which contains a set of inclusion/exclusion properties
    # that results must possess in order to be returned as a result.
    member filter : AWS::GeoPlaces::AutocompleteFilter, "Filter"

    # The `PostalCodeMode` affects how postal code results are returned. If
    # a postal code spans multiple localities and this value is empty,
    # partial district or locality information may be returned under a
    # single postal code result entry. If it's populated with the value
    # `EnumerateSpannedLocalities`, all cities in that postal code are
    # returned. If it's populated with the value
    # `EnumerateSpannedDistricts`, all combinations of the postal code with
    # the corresponding district and city names are returned.
    member postal_code_mode : (AWS::GeoPlaces::PostalCodeMode | ::String), "PostalCodeMode", converter: AWS::GeoPlaces::Converters::PostalCodeMode

    # A list of optional additional parameters that can be requested for
    # each result.
    member additional_features : ::Array((AWS::GeoPlaces::AutocompleteAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::AutocompleteAdditionalFeature)

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry.
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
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
    member political_view : ::String, "PoliticalView"

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored). Currently,
    # `Autocomplete` does not support storage of results.
    member intended_use : (AWS::GeoPlaces::AutocompleteIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::AutocompleteIntendedUse

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_text="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", postal_code_mode="
      @postal_code_mode.inspect(io)
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AutocompleteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the query is charged at.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # List of places or results returned for a query.
    member result_items : ::Array(AWS::GeoPlaces::AutocompleteResultItem), "ResultItems"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", result_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A result matching the input query text.
  class AutocompleteResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The PlaceId of the place associated with this result. This can be used
    # to look up additional details about the result via GetPlace.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # PlaceType describes the type of result entry returned.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # A formatted string for display when presenting this result to an end
    # user.
    member title : ::String, "Title", required: true

    # The address associated with this result.
    member address : AWS::GeoPlaces::Address, "Address"

    # The distance in meters between the center of the search area and this
    # result. Useful to evaluate how far away from the original bias
    # position the result is.
    member distance : ::Int64, "Distance", default: 0_i64

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry.
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
    member political_view : ::String, "PoliticalView"

    # Indicates the starting and ending index of the place in the text query
    # that match the found title.
    member highlights : AWS::GeoPlaces::AutocompleteHighlights, "Highlights"

    # If `true`, indicates that the coordinates of the position and access
    # points of the point address are estimated.
    member estimated_point_address : ::Bool, "EstimatedPointAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", highlights="
      io << "[REDACTED]"
      io << ", estimated_point_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A businesschain is a chain of businesses that belong to the same brand.
  # For example `7-11`.
  class BusinessChain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The business chain name.
    member name : ::String, "Name"

    # The Business Chain Id.
    member id : ::String, "Id"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Category of the `Place` returned.
  class Category
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category ID.
    member id : ::String, "Id", required: true

    # **Required.**
    # The category name.
    member name : ::String, "Name", required: true

    # Localized name of the category type.
    member localized_name : ::String, "LocalizedName"

    # Boolean which indicates if this category is the primary offered by the
    # place.
    member primary : ::Bool, "Primary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", localized_name="
      io << "[REDACTED]"
      io << ", primary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates how well the returned title and address components matches the
  # input TextQuery. For each component a score is provied with 1 indicating
  # all tokens were matched and 0 indicating no tokens were matched.
  class ComponentMatchScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the match score of the title in the text query that match
    # the found title.
    member title : ::Float64, "Title", default: 0.0, converter: AWS::JSON::Float64Converter

    # The place's address.
    member address : AWS::GeoPlaces::AddressComponentMatchScores, "Address"

    define_shape_methods
  end

  # Details related to contacts.
  class ContactDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contact's label.
    member label : ::String, "Label"

    # The contact's value.
    member value : ::String, "Value"

    # Categories of results that results must belong too.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " label="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A list of potential contact methods for the result/place.
  class Contacts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of phone numbers for the results contact.
    member phones : ::Array(AWS::GeoPlaces::ContactDetails), "Phones"

    # List of fax addresses for the result contact.
    member faxes : ::Array(AWS::GeoPlaces::ContactDetails), "Faxes"

    # List of website URLs that belong to the result.
    member websites : ::Array(AWS::GeoPlaces::ContactDetails), "Websites"

    # List of emails for contacts of the result.
    member emails : ::Array(AWS::GeoPlaces::ContactDetails), "Emails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phones="
      io << "[REDACTED]"
      io << ", faxes="
      io << "[REDACTED]"
      io << ", websites="
      io << "[REDACTED]"
      io << ", emails="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The alpha-2 or alpha-3 character code for the country that the results
  # will be present in.
  class Country
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Country, represented by its alpha 2-character code.
    member code2 : ::String, "Code2"

    # Country, represented by its alpha t-character code.
    member code3 : ::String, "Code3"

    # Name of the country.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code2="
      io << "[REDACTED]"
      io << ", code3="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates the starting and ending index of the country in the text query
  # that match the found title.
  class CountryHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the starting and ending index of the country code in the
    # text query that match the found title.
    member code : ::Array(AWS::GeoPlaces::Highlight), "Code"

    # Indicates the starting and ending index of the country code in the
    # text query that match the found title.
    member name : ::Array(AWS::GeoPlaces::Highlight), "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A reference to a third-party supplier's identifier for a place, enabling
  # correlation of places across external systems.
  class CrossReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the third-party data supplier (for example, `Yelp` or
    # `TripAdvisor`).
    member source : ::String, "Source", required: true

    # **Required.**
    # The place identifier assigned by the third-party supplier.
    member source_place_id : ::String, "SourcePlaceId", required: true

    # The list of place category identifiers this supplier reference relates
    # to.
    member source_categories : ::Array(AWS::GeoPlaces::Category), "SourceCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ", source_place_id="
      io << "[REDACTED]"
      io << ", source_categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The `Circle` that all results must be in.
  class FilterCircle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The center position in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    member center : ::Array(::Float64), "Center", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The radius, in meters, of the `FilterCircle`. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers,`ap-southeast-1` and `ap-southeast-5` regions support only
    # up to a maximum value of 300,000.
    member radius : ::Int64, "Radius", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " center="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # List of `Food` types offered by this result.
  class FoodType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Localized name of the food type.
    member localized_name : ::String, "LocalizedName", required: true

    # The Food Type Id.
    member id : ::String, "Id"

    # Boolean which indicates if this food type is the primary offered by
    # the place. For example, if a location serves fast food, but also
    # dessert, he primary would likely be fast food.
    member primary : ::Bool, "Primary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " localized_name="
      io << "[REDACTED]"
      io << ", id="
      io << "[REDACTED]"
      io << ", primary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GeocodeAdditionalFeature, GeocodeAdditionalFeature,
    {TimeZone, "TimeZone", ""},
    {Access, "Access", ""},
    {SecondaryAddresses, "SecondaryAddresses", ""},
    {Intersections, "Intersections", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GeocodeAddressNamesMode, GeocodeAddressNamesMode,
    {Matched, "Matched", ""},
    {Administrative, "Administrative", ""},
  )

  # Geocode structure which contains a set of inclusion/exclusion properties
  # that results must possess in order to be returned as a result.
  class GeocodeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of countries that all results must be in. Countries are
    # represented by either their alpha-2 or alpha-3 character codes.
    member include_countries : ::Array(::String), "IncludeCountries"

    # The included place types.
    member include_place_types : ::Array((AWS::GeoPlaces::GeocodeFilterPlaceType | ::String)), "IncludePlaceTypes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::GeocodeFilterPlaceType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " include_countries="
      io << "[REDACTED]"
      io << ", include_place_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GeocodeFilterPlaceType, GeocodeFilterPlaceType,
    {Locality, "Locality", ""},
    {PostalCode, "PostalCode", ""},
    {Intersection, "Intersection", ""},
    {Street, "Street", ""},
    {PointAddress, "PointAddress", ""},
    {InterpolatedAddress, "InterpolatedAddress", ""},
    {SecondaryAddress, "SecondaryAddress", ""},
    {PointOfInterest, "PointOfInterest", ""},
    {Country, "Country", ""},
    {Region, "Region", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GeocodeIntendedUse, GeocodeIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
    {Storage, "Storage", "Indicates that results of the operation may be stored locally."},
  )

  # Parsed components in the provided QueryText.
  class GeocodeParsedQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The localized display name of this result item based on request
    # parameter `language`.
    member title : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Title"

    # The place address.
    member address : AWS::GeoPlaces::GeocodeParsedQueryAddressComponents, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parsed address components in the provided QueryText.
  class GeocodeParsedQueryAddressComponents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alpha-2 or alpha-3 character code for the country that the results
    # will be present in.
    member country : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Country"

    # The region or state results should be present in.
    #
    # Example: `North Rhine-Westphalia`.
    member region : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Region"

    # The sub-region or county for which results should be present in.
    member sub_region : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "SubRegion"

    # The city or locality of the address.
    #
    # Example: `Vancouver`.
    member locality : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Locality"

    # The district or division of a city the results should be present in.
    member district : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "District"

    # A subdivision of a district.
    #
    # Example: `Minden-Lübbecke`.
    member sub_district : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "SubDistrict"

    # An alphanumeric string included in a postal address to facilitate mail
    # sorting, such as post code, postcode, or ZIP code, for which the
    # result should possess.
    member postal_code : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "PostalCode"

    # Name of the block.
    #
    # Example: `Sunny Mansion 203 block: 2 Chome`
    member block : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Block"

    # Name of sub-block.
    #
    # Example: `Sunny Mansion 203 sub-block: 4`
    member sub_block : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "SubBlock"

    # The name of the street results should be present in.
    member street : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Street"

    # The number that identifies an address within a street.
    member address_number : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "AddressNumber"

    # The name of the building at the address.
    member building : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "Building"

    # Parsed secondary address components from the provided query text.
    #
    # **Note:**
    #
    # Coverage for `ParsedQuery.Address.SecondaryAddressComponents` is
    # available in the following countries:
    #
    # AUS, AUT, BRA, CAN, ESP, FRA, GBR, HKG, IDN, IND, NZL, TUR, TWN, USA
    member secondary_address_components : ::Array(AWS::GeoPlaces::ParsedQuerySecondaryAddressComponent), "SecondaryAddressComponents"

    # Additional information extracted from the query that does not
    # correspond to standard address components.
    member other_components : ::Array(AWS::GeoPlaces::ParsedQueryComponent), "OtherComponents"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ", locality="
      io << "[REDACTED]"
      io << ", district="
      io << "[REDACTED]"
      io << ", sub_district="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", block="
      io << "[REDACTED]"
      io << ", sub_block="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ", address_number="
      io << "[REDACTED]"
      io << ", building="
      io << "[REDACTED]"
      io << ", secondary_address_components="
      io << "[REDACTED]"
      io << ", other_components="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structured free text query allows you to search for places by the name
  # or text representation of specific properties of the place.
  class GeocodeQueryComponents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The alpha-2 or alpha-3 character code for the country that the results
    # will be present in.
    member country : ::String, "Country"

    # The region or state results should be to be present in.
    #
    # Example: `North Rhine-Westphalia`.
    member region : ::String, "Region"

    # The sub-region or county for which results should be present in.
    member sub_region : ::String, "SubRegion"

    # The city or locality results should be present in.
    #
    # Example: `Vancouver`.
    member locality : ::String, "Locality"

    # The district or division of a city the results should be present in.
    member district : ::String, "District"

    # The name of the street results should be present in.
    member street : ::String, "Street"

    # The house number or address results should have.
    member address_number : ::String, "AddressNumber"

    # An alphanumeric string included in a postal address to facilitate mail
    # sorting, such as post code, postcode, or ZIP code for which the result
    # should possess.
    member postal_code : ::String, "PostalCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ", locality="
      io << "[REDACTED]"
      io << ", district="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ", address_number="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GeocodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The free-form text query to match addresses against. This is usually a
    # partially typed address from an end user in an address box or form.
    member query_text : ::String, "QueryText"

    member query_components : AWS::GeoPlaces::GeocodeQueryComponents, "QueryComponents"

    # An optional limit for the number of results returned in a single call.
    #
    # Default value: 20
    member max_results : ::Int32, "MaxResults"

    # The position, in longitude and latitude, that the results should be
    # close to. Typically, place results returned are ranked higher the
    # closer they are to this position. Stored in `[lng, lat]` and in the
    # WGS 84 format.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # A structure which contains a set of inclusion/exclusion properties
    # that results must possess in order to be returned as a result.
    member filter : AWS::GeoPlaces::GeocodeFilter, "Filter"

    # A list of optional additional parameters, such as time zone, that can
    # be requested for each result.
    member additional_features : ::Array((AWS::GeoPlaces::GeocodeAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::GeocodeAdditionalFeature)

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry.
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
    member political_view : ::String, "PoliticalView"

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored). Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # When storing `Geocode` responses, you *must* set this field to
    # `Storage` to comply with the terms of service. These requests will be
    # charged at a higher rate. Please review the [user
    # agreement](https://aws.amazon.com/location/sla/) and [service pricing
    # structure](https://aws.amazon.com/location/pricing/) to determine the
    # correct setting for your use case.
    member intended_use : (AWS::GeoPlaces::GeocodeIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::GeocodeIntendedUse

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # The `PostalCodeMode` affects how postal code results are returned. If
    # a postal code spans multiple localities and this value is empty,
    # partial district or locality information may be returned under a
    # single postal code result entry. If it's populated with the value
    # `EnumerateSpannedLocalities`, all cities in that postal code are
    # returned. If it's populated with the value
    # `EnumerateSpannedDistricts`, all combinations of the postal code with
    # the corresponding district and city names are returned.
    member postal_code_mode : (AWS::GeoPlaces::PostalCodeMode | ::String), "PostalCodeMode", converter: AWS::GeoPlaces::Converters::PostalCodeMode

    # Specifies which address components to include translations for.
    # Translations include all name variants and alternative names for the
    # requested fields in all available languages. Valid values are
    # `District`, `Locality`, `Region`, and `SubRegion`.
    member address_translations : ::Array((AWS::GeoPlaces::AddressTranslationComponent | ::String)), "AddressTranslations", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::AddressTranslationComponent)

    # Specifies how address names are returned. If not set, the service
    # returns normalized (official) names by default. When set to `Matched`,
    # address names in the response are based on the input query rather than
    # official names. When set to `Administrative`, the service returns the
    # official administrative names for address components. `Administrative`
    # currently applies only to addresses in the United States.
    member address_names_mode : (AWS::GeoPlaces::GeocodeAddressNamesMode | ::String), "AddressNamesMode", converter: AWS::GeoPlaces::Converters::GeocodeAddressNamesMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_text="
      io << "[REDACTED]"
      io << ", query_components="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ", postal_code_mode="
      @postal_code_mode.inspect(io)
      io << ", address_translations="
      @address_translations.inspect(io)
      io << ", address_names_mode="
      @address_names_mode.inspect(io)
      io << ">"
    end
  end

  class GeocodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the query is charged at, or the maximum
    # pricing bucket when the query is charged per item within the query.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # List of places or results returned for a query.
    member result_items : ::Array(AWS::GeoPlaces::GeocodeResultItem), "ResultItems"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", result_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Geocoded result.
  class GeocodeResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `PlaceId` of the place result.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # The localized display name of this result item based on request
    # parameter `language`.
    member title : ::String, "Title", required: true

    # The place's address.
    member address : AWS::GeoPlaces::Address, "Address"

    # Boolean indicating if the address provided has been corrected.
    member address_number_corrected : ::Bool, "AddressNumberCorrected"

    # Contains details about the postal code of the place/result.
    member postal_code_details : ::Array(AWS::GeoPlaces::PostalCodeDetails), "PostalCodeDetails"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The distance in meters from the QueryPosition.
    member distance : ::Int64, "Distance", default: 0_i64

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Categories of results that results must belong to.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    # List of food types offered by this result.
    member food_types : ::Array(AWS::GeoPlaces::FoodType), "FoodTypes"

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    # The time zone in which the place is located.
    member time_zone : AWS::GeoPlaces::TimeZone, "TimeZone"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
    member political_view : ::String, "PoliticalView"

    # Indicates how well the entire input matches the returned. It is equal
    # to 1 if all input tokens are recognized and matched.
    member match_scores : AWS::GeoPlaces::MatchScoreDetails, "MatchScores"

    # Free-form text query.
    member parsed_query : AWS::GeoPlaces::GeocodeParsedQuery, "ParsedQuery"

    # All Intersections that are near the provided address.
    member intersections : ::Array(AWS::GeoPlaces::Intersection), "Intersections"

    # The main address corresponding to a place of type Secondary Address.
    member main_address : AWS::GeoPlaces::RelatedPlace, "MainAddress"

    # All secondary addresses that are associated with a main address. A
    # secondary address is one that includes secondary designators, such as
    # a Suite or Unit Number, Building, or Floor information.
    #
    # **Note:**
    #
    # Coverage for this functionality is available in the following
    # countries: AUS, CAN, NZL, USA, PRI.
    member secondary_addresses : ::Array(AWS::GeoPlaces::RelatedPlace), "SecondaryAddresses"

    # All name translations and alternative names for the requested address
    # fields in all available languages.
    member translations : AWS::GeoPlaces::TranslationDetails, "Translations"

    # If `true`, indicates that the coordinates of the position and access
    # points of the point address are estimated.
    member estimated_point_address : ::Bool, "EstimatedPointAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", address_number_corrected="
      io << "[REDACTED]"
      io << ", postal_code_details="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", food_types="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", match_scores="
      @match_scores.inspect(io)
      io << ", parsed_query="
      io << "[REDACTED]"
      io << ", intersections="
      io << "[REDACTED]"
      io << ", main_address="
      io << "[REDACTED]"
      io << ", secondary_addresses="
      io << "[REDACTED]"
      io << ", translations="
      io << "[REDACTED]"
      io << ", estimated_point_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GetPlaceAdditionalFeature, GetPlaceAdditionalFeature,
    {TimeZone, "TimeZone", ""},
    {Phonemes, "Phonemes", ""},
    {Access, "Access", ""},
    {Contact, "Contact", ""},
    {SecondaryAddresses, "SecondaryAddresses", ""},
    {CrossReferences, "CrossReferences", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GetPlaceAddressNamesMode, GetPlaceAddressNamesMode,
    {Administrative, "Administrative", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::GetPlaceIntendedUse, GetPlaceIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
    {Storage, "Storage", "Indicates that results of the operation may be stored locally."},
  )

  class GetPlaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `PlaceId` of the place you wish to receive the information for.
    member place_id : ::String, "PlaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "PlaceId"}

    # A list of optional additional parameters such as time zone that can be
    # requested for each result. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the `TimeZone` value.
    member additional_features : ::Array((AWS::GeoPlaces::GetPlaceAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::GetPlaceAdditionalFeature), ignore_serialize: true, http: {location: :query, wire: "additional-features", list: true}

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the following codes: `en, id, km, lo, ms, my, pt, th, tl, vi, zh`
    member language : ::String, "Language", ignore_serialize: true, http: {location: :query, wire: "language"}

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView", ignore_serialize: true, http: {location: :query, wire: "political-view"}

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored). Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # When storing `GetPlace` responses, you *must* set this field to
    # `Storage` to comply with the terms of service. These requests will be
    # charged at a higher rate. Please review the [user
    # agreement](https://aws.amazon.com/location/sla/) and [service pricing
    # structure](https://aws.amazon.com/location/pricing/) to determine the
    # correct setting for your use case.
    member intended_use : (AWS::GeoPlaces::GetPlaceIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::GetPlaceIntendedUse, ignore_serialize: true, http: {location: :query, wire: "intended-use"}

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # Specifies how address names are returned. When set to
    # `Administrative`, the service returns the official administrative
    # names for address components. `Administrative` currently applies only
    # to addresses in the United States.
    member address_names_mode : (AWS::GeoPlaces::GetPlaceAddressNamesMode | ::String), "AddressNamesMode", converter: AWS::GeoPlaces::Converters::GetPlaceAddressNamesMode, ignore_serialize: true, http: {location: :query, wire: "address-names-mode"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ", address_names_mode="
      @address_names_mode.inspect(io)
      io << ">"
    end
  end

  class GetPlaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `PlaceId` of the place you wish to receive the information for.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # The localized display name of this result item based on request
    # parameter `language`.
    member title : ::String, "Title", required: true

    # **Required.**
    # The pricing bucket for which the query is charged at.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # The place's address.
    member address : AWS::GeoPlaces::Address, "Address"

    # Boolean indicating if the address provided has been corrected. Not
    # available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member address_number_corrected : ::Bool, "AddressNumberCorrected"

    # Contains details about the postal code of the place/result. Not
    # available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member postal_code_details : ::Array(AWS::GeoPlaces::PostalCodeDetails), "PostalCodeDetails"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set of four coordinates:
    # `[{westward lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Categories of results that results must belong to.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    # List of food types offered by this result. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member food_types : ::Array(AWS::GeoPlaces::FoodType), "FoodTypes"

    # The Business Chains associated with the place.
    member business_chains : ::Array(AWS::GeoPlaces::BusinessChain), "BusinessChains"

    # List of potential contact methods for the result/place. Not available
    # in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member contacts : AWS::GeoPlaces::Contacts, "Contacts"

    # List of opening hours objects. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member opening_hours : ::Array(AWS::GeoPlaces::OpeningHours), "OpeningHours"

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude]. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    # Indicates known access restrictions on a vehicle access point. The
    # index correlates to an access point and indicates if access through
    # this point has some form of restriction. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member access_restrictions : ::Array(AWS::GeoPlaces::AccessRestriction), "AccessRestrictions"

    # The time zone in which the place is located.
    member time_zone : AWS::GeoPlaces::TimeZone, "TimeZone"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView"

    # How the various components of the result's address are pronounced in
    # various languages. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member phonemes : AWS::GeoPlaces::PhonemeDetails, "Phonemes"

    # The main address corresponding to a place of type Secondary Address.
    # Not available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member main_address : AWS::GeoPlaces::RelatedPlace, "MainAddress"

    # All secondary addresses that are associated with a main address. A
    # secondary address is one that includes secondary designators, such as
    # a Suite or Unit Number, Building, or Floor information. Not available
    # in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # Coverage for this functionality is available in the following
    # countries: AUS, CAN, NZL, USA, PRI.
    member secondary_addresses : ::Array(AWS::GeoPlaces::RelatedPlace), "SecondaryAddresses"

    # A list of place attributes for the result, such as whether the
    # business offers drive-through service.
    member place_attributes : ::Array((AWS::GeoPlaces::PlaceAttribute | ::String)), "PlaceAttributes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::PlaceAttribute)

    # If `true`, indicates that the coordinates of the position and access
    # points of the point address are estimated.
    member estimated_point_address : ::Bool, "EstimatedPointAddress"

    # The list of supplier references available for this place. Requires the
    # `CrossReferences` additional feature to be enabled.
    member cross_references : ::Array(AWS::GeoPlaces::CrossReference), "CrossReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ", address_number_corrected="
      io << "[REDACTED]"
      io << ", postal_code_details="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", food_types="
      io << "[REDACTED]"
      io << ", business_chains="
      io << "[REDACTED]"
      io << ", contacts="
      io << "[REDACTED]"
      io << ", opening_hours="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ", access_restrictions="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", phonemes="
      io << "[REDACTED]"
      io << ", main_address="
      io << "[REDACTED]"
      io << ", secondary_addresses="
      io << "[REDACTED]"
      io << ", place_attributes="
      io << "[REDACTED]"
      io << ", estimated_point_address="
      io << "[REDACTED]"
      io << ", cross_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates the starting and ending index of the text query that match the
  # found title.
  class Highlight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start index of the highlight.
    member start_index : ::Int32, "StartIndex"

    # End index of the highlight.
    member end_index : ::Int32, "EndIndex"

    # The highlight's value.
    member value : ::String, "Value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_index="
      @start_index.inspect(io)
      io << ", end_index="
      @end_index.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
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

  # All Intersections that are near the provided address.
  class Intersection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `PlaceId` of the place result.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # The localized display name of this result item based on request
    # parameter `language`.
    member title : ::String, "Title", required: true

    member address : AWS::GeoPlaces::Address, "Address"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The distance in meters from the QueryPosition.
    member distance : ::Int64, "Distance"

    # The distance from the routing position of the nearby address to the
    # street result.
    member route_distance : ::Int64, "RouteDistance"

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set of four coordinates:
    # `[{westward lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", route_distance="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details related to the match score.
  class MatchScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates how well the entire input matches the returned. It is equal
    # to 1 if all input tokens are recognized and matched.
    member overall : ::Float64, "Overall", default: 0.0, converter: AWS::JSON::Float64Converter

    # Indicates how well the component input matches the returned. It is
    # equal to 1 if all input tokens are recognized and matched.
    member components : AWS::GeoPlaces::ComponentMatchScores, "Components"

    define_shape_methods
  end

  # List of opening hours objects.
  class OpeningHours
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of opening hours in the format they are displayed in. This can
    # vary by result and in most cases represents how the result uniquely
    # formats their opening hours.
    member display : ::Array(::String), "Display"

    # Boolean which indicates if the result/place is currently open.
    member open_now : ::Bool, "OpenNow"

    # Components of the opening hours object.
    member components : ::Array(AWS::GeoPlaces::OpeningHoursComponents), "Components"

    # Categories of results that results must belong too.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display="
      io << "[REDACTED]"
      io << ", open_now="
      io << "[REDACTED]"
      io << ", components="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Components of the opening hours object.
  class OpeningHoursComponents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # String which represents the opening hours, such as `"T070000"`.
    member open_time : ::String, "OpenTime"

    # String which represents the duration of the opening period, such as
    # `"PT12H00M"`.
    member open_duration : ::String, "OpenDuration"

    # Days or periods when the provided opening hours are in affect.
    #
    # Example: `FREQ:DAILY;BYDAY:MO,TU,WE,TH,SU`
    member recurrence : ::String, "Recurrence"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " open_time="
      io << "[REDACTED]"
      io << ", open_duration="
      io << "[REDACTED]"
      io << ", recurrence="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parsed components in the provided QueryText.
  class ParsedQueryComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start index of the parsed query component.
    member start_index : ::Int32, "StartIndex"

    # End index of the parsed query component.
    member end_index : ::Int32, "EndIndex"

    # Value of the parsed query component.
    member value : ::String, "Value"

    # The address component that the parsed query component corresponds to.
    member query_component : ::String, "QueryComponent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_index="
      @start_index.inspect(io)
      io << ", end_index="
      @end_index.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", query_component="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about a secondary address component parsed from the query
  # text.
  class ParsedQuerySecondaryAddressComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Start index of the parsed secondary address component in the query
    # text.
    member start_index : ::Int32, "StartIndex", required: true

    # **Required.**
    # End index of the parsed secondary address component in the query text.
    member end_index : ::Int32, "EndIndex", required: true

    # **Required.**
    # Value of the parsed secondary address component.
    member value : ::String, "Value", required: true

    # **Required.**
    # Secondary address number provided in the query.
    member number : ::String, "Number", required: true

    # **Required.**
    # Secondary address designator provided in the query.
    member designator : ::String, "Designator", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_index="
      @start_index.inspect(io)
      io << ", end_index="
      @end_index.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", number="
      io << "[REDACTED]"
      io << ", designator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The phoneme details.
  class PhonemeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of `PhonemeTranscription`. See `PhonemeTranscription` for fields.
    member title : ::Array(AWS::GeoPlaces::PhonemeTranscription), "Title"

    # How to pronounce the address.
    member address : AWS::GeoPlaces::AddressComponentPhonemes, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How to pronounce the various components of the address or place.
  class PhonemeTranscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Value which indicates how to pronounce the value.
    member value : ::String, "Value"

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry.
    member language : ::String, "Language"

    # Boolean which indicates if it the preferred pronunciation.
    member preferred : ::Bool, "Preferred"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", preferred="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::PlaceAttribute, PlaceAttribute,
    {DriveThrough, "DriveThrough", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::PlaceType, PlaceType,
    {Country, "Country", ""},
    {Region, "Region", ""},
    {SubRegion, "SubRegion", ""},
    {Locality, "Locality", ""},
    {District, "District", ""},
    {SubDistrict, "SubDistrict", ""},
    {PostalCode, "PostalCode", ""},
    {Block, "Block", ""},
    {SubBlock, "SubBlock", ""},
    {Intersection, "Intersection", ""},
    {Street, "Street", ""},
    {PointOfInterest, "PointOfInterest", ""},
    {PointAddress, "PointAddress", ""},
    {InterpolatedAddress, "InterpolatedAddress", ""},
    {SecondaryAddress, "SecondaryAddress", ""},
    {InferredSecondaryAddress, "InferredSecondaryAddress", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::PostalAuthority, PostalAuthority,
    {Usps, "Usps", ""},
  )

  # Contains details about the postal code of the place or result.
  class PostalCodeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An alphanumeric string included in a postal address to facilitate mail
    # sorting, such as post code, postcode, or ZIP code for which the result
    # should possess.
    member postal_code : ::String, "PostalCode"

    # The postal authority or entity. This could be a governmental
    # authority, a regulatory authority, or a designated postal operator.
    member postal_authority : (AWS::GeoPlaces::PostalAuthority | ::String), "PostalAuthority", converter: AWS::GeoPlaces::Converters::PostalAuthority

    # The postal code type.
    member postal_code_type : (AWS::GeoPlaces::PostalCodeType | ::String), "PostalCodeType", converter: AWS::GeoPlaces::Converters::PostalCodeType

    # The ZIP Classification Code, or in other words what type of postal
    # code is it.
    member usps_zip : AWS::GeoPlaces::UspsZip, "UspsZip"

    # The USPS ZIP+4 Record Type Code.
    member usps_zip_plus4 : AWS::GeoPlaces::UspsZipPlus4, "UspsZipPlus4"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " postal_code="
      io << "[REDACTED]"
      io << ", postal_authority="
      io << "[REDACTED]"
      io << ", postal_code_type="
      io << "[REDACTED]"
      io << ", usps_zip="
      io << "[REDACTED]"
      io << ", usps_zip_plus4="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::PostalCodeMode, PostalCodeMode,
    {MergeAllSpannedLocalities, "MergeAllSpannedLocalities", ""},
    {EnumerateSpannedLocalities, "EnumerateSpannedLocalities", ""},
    {EnumerateSpannedDistricts, "EnumerateSpannedDistricts", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::PostalCodeType, PostalCodeType,
    {UspsZip, "UspsZip", ""},
    {UspsZipPlus4, "UspsZipPlus4", ""},
  )

  # Suggestions for refining individual query terms. Suggestions are
  # returned as objects which note the term, suggested replacement, and its
  # index in the query.
  class QueryRefinement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The term that will be suggested to the user.
    member refined_term : ::String, "RefinedTerm", required: true

    # **Required.**
    # The sub-string of the original query that is replaced by this query
    # term.
    member original_term : ::String, "OriginalTerm", required: true

    # **Required.**
    # Start index of the parsed component.
    member start_index : ::Int32, "StartIndex", required: true

    # **Required.**
    # End index of the parsed query.
    member end_index : ::Int32, "EndIndex", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " refined_term="
      io << "[REDACTED]"
      io << ", original_term="
      io << "[REDACTED]"
      io << ", start_index="
      @start_index.inspect(io)
      io << ", end_index="
      @end_index.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::QueryType, QueryType,
    {Category, "Category", ""},
    {BusinessChain, "BusinessChain", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::RecordTypeCode, RecordTypeCode,
    {Firm, "Firm", ""},
    {General, "General", ""},
    {HighRise, "HighRise", ""},
    {PostOfficeBox, "PostOfficeBox", ""},
    {Rural, "Rural", ""},
    {Street, "Street", ""},
  )

  # The region or state results should be to be present in.
  #
  # Example: `North Rhine-Westphalia`.
  class Region
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Abbreviated code for a the state, province or region of the country.
    # Not available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Example: `BC`.
    member code : ::String, "Code"

    # Name for a the state, province, or region of the country.
    #
    # Example: `British Columbia`.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates the starting and ending index of the region in the text query
  # that match the found title.
  class RegionHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the starting and ending index of the region in the text
    # query that match the found title.
    member code : ::Array(AWS::GeoPlaces::Highlight), "Code"

    # Indicates the starting and ending index of the region name in the text
    # query that match the found title.
    member name : ::Array(AWS::GeoPlaces::Highlight), "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Place that is related to the result item.
  class RelatedPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `PlaceId` of the place result.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # The localized display name of this result item based on request
    # parameter `language`.
    member title : ::String, "Title", required: true

    member address : AWS::GeoPlaces::Address, "Address"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::ReverseGeocodeAdditionalFeature, ReverseGeocodeAdditionalFeature,
    {TimeZone, "TimeZone", ""},
    {Access, "Access", ""},
    {Intersections, "Intersections", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::ReverseGeocodeAddressNamesMode, ReverseGeocodeAddressNamesMode,
    {Administrative, "Administrative", ""},
  )

  # The included place types.
  class ReverseGeocodeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The included place types. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `Street` and `PointAddress` values.
    member include_place_types : ::Array((AWS::GeoPlaces::ReverseGeocodeFilterPlaceType | ::String)), "IncludePlaceTypes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::ReverseGeocodeFilterPlaceType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::ReverseGeocodeFilterPlaceType, ReverseGeocodeFilterPlaceType,
    {Locality, "Locality", ""},
    {Intersection, "Intersection", ""},
    {Street, "Street", ""},
    {PointAddress, "PointAddress", ""},
    {InterpolatedAddress, "InterpolatedAddress", ""},
    {SecondaryAddress, "SecondaryAddress", ""},
    {PointOfInterest, "PointOfInterest", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::ReverseGeocodeIntendedUse, ReverseGeocodeIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
    {Storage, "Storage", "Indicates that results of the operation may be stored locally."},
  )

  class ReverseGeocodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude] for which you are querying nearby results for. Results
    # closer to the position will be ranked higher then results further away
    # from the position
    member query_position : ::Array(::Float64), "QueryPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The maximum distance in meters from the QueryPosition from which a
    # result will be returned. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # up to a maximum value of 100,000.
    member query_radius : ::Int64, "QueryRadius"

    # An optional limit for the number of results returned in a single call.
    #
    # Default value: 1
    member max_results : ::Int32, "MaxResults"

    # A structure which contains a set of inclusion/exclusion properties
    # that results must possess in order to be returned as a result.
    member filter : AWS::GeoPlaces::ReverseGeocodeFilter, "Filter"

    # A list of optional additional parameters, such as time zone that can
    # be requested for each result. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the `TimeZone` value.
    member additional_features : ::Array((AWS::GeoPlaces::ReverseGeocodeAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::ReverseGeocodeAdditionalFeature)

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the following codes: `en, id, km, lo, ms, my, pt, th, tl, vi, zh`
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView"

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored).
    #
    # **Note:**
    #
    # When storing `ReverseGeocode` responses, you *must* set this field to
    # `Storage` to comply with the terms of service. These requests will be
    # charged at a higher rate. Please review the [user
    # agreement](https://aws.amazon.com/location/sla/) and [service pricing
    # structure](https://aws.amazon.com/location/pricing/) to determine the
    # correct setting for your use case.
    member intended_use : (AWS::GeoPlaces::ReverseGeocodeIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::ReverseGeocodeIntendedUse

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # The heading in degrees from true north in a navigation context. The
    # heading is measured as the angle clockwise from the North direction.
    #
    # Example: North is `0` degrees, East is `90` degrees, South is `180`
    # degrees, and West is `270` degrees.
    member heading : ::Float64, "Heading", converter: AWS::JSON::Float64Converter

    # Specifies how address names are returned. When set to
    # `Administrative`, the service returns the official administrative
    # names for address components. `Administrative` currently applies only
    # to addresses in the United States.
    member address_names_mode : (AWS::GeoPlaces::ReverseGeocodeAddressNamesMode | ::String), "AddressNamesMode", converter: AWS::GeoPlaces::Converters::ReverseGeocodeAddressNamesMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_position="
      io << "[REDACTED]"
      io << ", query_radius="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", filter="
      @filter.inspect(io)
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", address_names_mode="
      @address_names_mode.inspect(io)
      io << ">"
    end
  end

  class ReverseGeocodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the query is charged at.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # List of places or results returned for a query.
    member result_items : ::Array(AWS::GeoPlaces::ReverseGeocodeResultItem), "ResultItems"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", result_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The returned location from the `Reverse Geocode` action.
  class ReverseGeocodeResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `PlaceId` of the place you wish to receive the information for.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # The localized display name of this result item based on request
    # parameter `language`.
    member title : ::String, "Title", required: true

    # The place's address.
    member address : AWS::GeoPlaces::Address, "Address"

    # Boolean indicating if the address provided has been corrected. Not
    # available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member address_number_corrected : ::Bool, "AddressNumberCorrected"

    # Contains details about the postal code of the place/result. Not
    # available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member postal_code_details : ::Array(AWS::GeoPlaces::PostalCodeDetails), "PostalCodeDetails"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The distance in meters from the QueryPosition.
    member distance : ::Int64, "Distance", default: 0_i64

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Categories of results that results must belong to.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    # List of food types offered by this result. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member food_types : ::Array(AWS::GeoPlaces::FoodType), "FoodTypes"

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude]. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    # The time zone in which the place is located.
    member time_zone : AWS::GeoPlaces::TimeZone, "TimeZone"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView"

    # All Intersections that are near the provided address. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member intersections : ::Array(AWS::GeoPlaces::Intersection), "Intersections"

    # The main address corresponding to a place of type Secondary Address.
    member main_address : AWS::GeoPlaces::RelatedPlace, "MainAddress"

    # If `true`, indicates that the coordinates of the position and access
    # points of the point address are estimated.
    member estimated_point_address : ::Bool, "EstimatedPointAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", address_number_corrected="
      io << "[REDACTED]"
      io << ", postal_code_details="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", food_types="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intersections="
      io << "[REDACTED]"
      io << ", main_address="
      io << "[REDACTED]"
      io << ", estimated_point_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SearchNearbyAdditionalFeature, SearchNearbyAdditionalFeature,
    {TimeZone, "TimeZone", ""},
    {Phonemes, "Phonemes", ""},
    {Access, "Access", ""},
    {Contact, "Contact", ""},
    {CrossReferences, "CrossReferences", ""},
  )

  # SearchNearby structure which contains a set of inclusion/exclusion
  # properties that results must possess in order to be returned as a
  # result.
  class SearchNearbyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # A list of countries that all results must be in. Countries are
    # represented by either their alpha-2 or alpha-3 character codes.
    member include_countries : ::Array(::String), "IncludeCountries"

    # Categories of results that results must belong too.
    member include_categories : ::Array(::String), "IncludeCategories"

    # Categories of results that results are excluded from.
    member exclude_categories : ::Array(::String), "ExcludeCategories"

    # The Business Chains associated with the place.
    member include_business_chains : ::Array(::String), "IncludeBusinessChains"

    # The Business Chains associated with the place.
    member exclude_business_chains : ::Array(::String), "ExcludeBusinessChains"

    # Food types that results are included from.
    member include_food_types : ::Array(::String), "IncludeFoodTypes"

    # Food types that results are excluded from.
    member exclude_food_types : ::Array(::String), "ExcludeFoodTypes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", include_countries="
      io << "[REDACTED]"
      io << ", include_categories="
      io << "[REDACTED]"
      io << ", exclude_categories="
      io << "[REDACTED]"
      io << ", include_business_chains="
      io << "[REDACTED]"
      io << ", exclude_business_chains="
      io << "[REDACTED]"
      io << ", include_food_types="
      io << "[REDACTED]"
      io << ", exclude_food_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SearchNearbyIntendedUse, SearchNearbyIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
    {Storage, "Storage", "Indicates that results of the operation may be stored locally."},
  )

  class SearchNearbyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude] for which you are querying nearby results for. Results
    # closer to the position will be ranked higher then results further away
    # from the position
    member query_position : ::Array(::Float64), "QueryPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The maximum distance in meters from the QueryPosition from which a
    # result will be returned.
    #
    # **Note:**
    #
    # The fields `QueryText`, and `QueryID` are mutually exclusive.
    member query_radius : ::Int64, "QueryRadius"

    # An optional limit for the number of results returned in a single call.
    #
    # Default value: 20
    member max_results : ::Int32, "MaxResults"

    # A structure which contains a set of inclusion/exclusion properties
    # that results must possess in order to be returned as a result.
    member filter : AWS::GeoPlaces::SearchNearbyFilter, "Filter"

    # A list of optional additional parameters, such as time zone, that can
    # be requested for each result.
    member additional_features : ::Array((AWS::GeoPlaces::SearchNearbyAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::SearchNearbyAdditionalFeature)

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry.
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
    member political_view : ::String, "PoliticalView"

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored). Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # When storing `SearchNearby` responses, you *must* set this field to
    # `Storage` to comply with the terms of service. These requests will be
    # charged at a higher rate. Please review the [user
    # agreement](https://aws.amazon.com/location/sla/) and [service pricing
    # structure](https://aws.amazon.com/location/pricing/) to determine the
    # correct setting for your use case.
    member intended_use : (AWS::GeoPlaces::SearchNearbyIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::SearchNearbyIntendedUse

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page.
    member next_token : ::String, "NextToken"

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_position="
      io << "[REDACTED]"
      io << ", query_radius="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchNearbyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the query is charged at.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # List of places or results returned for a query.
    member result_items : ::Array(AWS::GeoPlaces::SearchNearbyResultItem), "ResultItems"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", result_items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The search results of nearby places.
  class SearchNearbyResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `PlaceId` of the place you wish to receive the information for.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # The item's title.
    member title : ::String, "Title", required: true

    # The place's address.
    member address : AWS::GeoPlaces::Address, "Address"

    # Boolean indicating if the address provided has been corrected.
    member address_number_corrected : ::Bool, "AddressNumberCorrected"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The distance in meters from the QueryPosition.
    member distance : ::Int64, "Distance", default: 0_i64

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Categories of results that results must belong to.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    # List of food types offered by this result.
    member food_types : ::Array(AWS::GeoPlaces::FoodType), "FoodTypes"

    # The Business Chains associated with the place.
    member business_chains : ::Array(AWS::GeoPlaces::BusinessChain), "BusinessChains"

    # List of potential contact methods for the result/place.
    member contacts : AWS::GeoPlaces::Contacts, "Contacts"

    # List of opening hours objects.
    member opening_hours : ::Array(AWS::GeoPlaces::OpeningHours), "OpeningHours"

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    # Indicates known access restrictions on a vehicle access point. The
    # index correlates to an access point and indicates if access through
    # this point has some form of restriction.
    member access_restrictions : ::Array(AWS::GeoPlaces::AccessRestriction), "AccessRestrictions"

    # The time zone in which the place is located.
    member time_zone : AWS::GeoPlaces::TimeZone, "TimeZone"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
    member political_view : ::String, "PoliticalView"

    # How the various components of the result's address are pronounced in
    # various languages.
    member phonemes : AWS::GeoPlaces::PhonemeDetails, "Phonemes"

    # A list of place attributes for the result, such as whether the
    # business offers drive-through service.
    member place_attributes : ::Array((AWS::GeoPlaces::PlaceAttribute | ::String)), "PlaceAttributes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::PlaceAttribute)

    # The list of supplier references available for this place. Requires the
    # `CrossReferences` additional feature to be enabled.
    member cross_references : ::Array(AWS::GeoPlaces::CrossReference), "CrossReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", address_number_corrected="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", food_types="
      io << "[REDACTED]"
      io << ", business_chains="
      io << "[REDACTED]"
      io << ", contacts="
      io << "[REDACTED]"
      io << ", opening_hours="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ", access_restrictions="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", phonemes="
      io << "[REDACTED]"
      io << ", place_attributes="
      io << "[REDACTED]"
      io << ", cross_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SearchTextAdditionalFeature, SearchTextAdditionalFeature,
    {TimeZone, "TimeZone", ""},
    {Phonemes, "Phonemes", ""},
    {Access, "Access", ""},
    {Contact, "Contact", ""},
    {CrossReferences, "CrossReferences", ""},
  )

  # SearchText structure which contains a set of inclusion/exclusion
  # properties that results must possess in order to be returned as a
  # result.
  class SearchTextFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    member circle : AWS::GeoPlaces::FilterCircle, "Circle"

    # A list of countries that all results must be in. Countries are
    # represented by either their alpha-2 or alpha-3 character codes.
    member include_countries : ::Array(::String), "IncludeCountries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", circle="
      io << "[REDACTED]"
      io << ", include_countries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SearchTextIntendedUse, SearchTextIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
    {Storage, "Storage", "Indicates that results of the operation may be stored locally."},
  )

  class SearchTextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The free-form text query to match addresses against. This is usually a
    # partially typed address from an end user in an address box or form.
    #
    # **Note:**
    #
    # Exactly one of the following fields must be set: `QueryText` or
    # `QueryId`.
    member query_text : ::String, "QueryText"

    # The query Id returned by the suggest API. If passed in the request,
    # the SearchText API will preform a SearchText query with the improved
    # query terms for the original query made to the suggest API. Not
    # available in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # Exactly one of the following fields must be set: `QueryText` or
    # `QueryId`.
    member query_id : ::String, "QueryId"

    # An optional limit for the number of results returned in a single call.
    #
    # Default value: 20
    member max_results : ::Int32, "MaxResults"

    # The position, in longitude and latitude, that the results should be
    # close to. Typically, place results returned are ranked higher the
    # closer they are to this position. Stored in `[lng, lat]` and in the
    # WGS 84 format.
    #
    # **Note:**
    #
    # Exactly one of the following fields must be set: `BiasPosition`,
    # `Filter.BoundingBox`, or `Filter.Circle`.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # A structure which contains a set of inclusion/exclusion properties
    # that results must possess in order to be returned as a result.
    member filter : AWS::GeoPlaces::SearchTextFilter, "Filter"

    # A list of optional additional parameters, such as time zone, that can
    # be requested for each result. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the `TimeZone` value.
    member additional_features : ::Array((AWS::GeoPlaces::SearchTextAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::SearchTextAdditionalFeature)

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the following codes: `en, id, km, lo, ms, my, pt, th, tl, vi, zh`
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView"

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored).
    #
    # **Note:**
    #
    # When storing `SearchText` responses, you *must* set this field to
    # `Storage` to comply with the terms of service. These requests will be
    # charged at a higher rate. Please review the [user
    # agreement](https://aws.amazon.com/location/sla/) and [service pricing
    # structure](https://aws.amazon.com/location/pricing/) to determine the
    # correct setting for your use case.
    member intended_use : (AWS::GeoPlaces::SearchTextIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::SearchTextIntendedUse

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page.
    member next_token : ::String, "NextToken"

    # Indicates the mode of mobility used by the end user. This is used to
    # improve the relevance of search results. Valid values are `Car`,
    # `Scooter`, and `Truck`.
    member travel_mode : (AWS::GeoPlaces::SearchTextTravelMode | ::String), "TravelMode", converter: AWS::GeoPlaces::Converters::SearchTextTravelMode

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_text="
      io << "[REDACTED]"
      io << ", query_id="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchTextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the query is charged at.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # List of places or results returned for a query.
    member result_items : ::Array(AWS::GeoPlaces::SearchTextResultItem), "ResultItems"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", result_items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The text search result.
  class SearchTextResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `PlaceId` of the place you wish to receive the information for.
    member place_id : ::String, "PlaceId", required: true

    # **Required.**
    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType, required: true

    # **Required.**
    # The item's title.
    member title : ::String, "Title", required: true

    # The place's address.
    member address : AWS::GeoPlaces::Address, "Address"

    # Boolean indicating if the address provided has been corrected.
    member address_number_corrected : ::Bool, "AddressNumberCorrected"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The distance in meters from the QueryPosition.
    member distance : ::Int64, "Distance", default: 0_i64

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Categories of results that results must belong to.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    # List of food types offered by this result.
    member food_types : ::Array(AWS::GeoPlaces::FoodType), "FoodTypes"

    # The Business Chains associated with the place.
    member business_chains : ::Array(AWS::GeoPlaces::BusinessChain), "BusinessChains"

    # List of potential contact methods for the result/place.
    member contacts : AWS::GeoPlaces::Contacts, "Contacts"

    # List of opening hours objects. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member opening_hours : ::Array(AWS::GeoPlaces::OpeningHours), "OpeningHours"

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    # Indicates known access restrictions on a vehicle access point. The
    # index correlates to an access point and indicates if access through
    # this point has some form of restriction.
    member access_restrictions : ::Array(AWS::GeoPlaces::AccessRestriction), "AccessRestrictions"

    # The time zone in which the place is located.
    member time_zone : AWS::GeoPlaces::TimeZone, "TimeZone"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country.
    member political_view : ::String, "PoliticalView"

    # How the various components of the result's address are pronounced in
    # various languages.
    member phonemes : AWS::GeoPlaces::PhonemeDetails, "Phonemes"

    # A list of place attributes for the result, such as whether the
    # business offers drive-through service.
    member place_attributes : ::Array((AWS::GeoPlaces::PlaceAttribute | ::String)), "PlaceAttributes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::PlaceAttribute)

    # The list of supplier references available for this place. Requires the
    # `CrossReferences` additional feature to be enabled.
    member cross_references : ::Array(AWS::GeoPlaces::CrossReference), "CrossReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", address_number_corrected="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", food_types="
      io << "[REDACTED]"
      io << ", business_chains="
      io << "[REDACTED]"
      io << ", contacts="
      io << "[REDACTED]"
      io << ", opening_hours="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ", access_restrictions="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", phonemes="
      io << "[REDACTED]"
      io << ", place_attributes="
      io << "[REDACTED]"
      io << ", cross_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SearchTextTravelMode, SearchTextTravelMode,
    {Car, "Car", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
  )

  # Components that correspond to secondary identifiers on an address. The
  # only component type supported currently is Unit.
  class SecondaryAddressComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Number that uniquely identifies a secondary address.
    member number : ::String, "Number", required: true

    # The designator of the secondary address component.
    #
    # Example: `Apt`.
    member designator : ::String, "Designator"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number="
      io << "[REDACTED]"
      io << ", designator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Match score for a secondary address component in the result.
  class SecondaryAddressComponentMatchScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Match score for the secondary address number.
    member number : ::Float64, "Number", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Components of a street.
  class StreetComponents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Base name part of the street name.
    #
    # Example: Younge from the "Younge street".
    member base_name : ::String, "BaseName"

    # Street type part of the street name.
    #
    # Example: `"avenue"`.
    member type_ : ::String, "Type"

    # Defines if the street type is before or after the base name.
    member type_placement : (AWS::GeoPlaces::TypePlacement | ::String), "TypePlacement", converter: AWS::GeoPlaces::Converters::TypePlacement

    # Defines a separator character such as `""` or `" "` between the base
    # name and type.
    member type_separator : ::String, "TypeSeparator"

    # A prefix is a directional identifier that precedes, but is not
    # included in, the base name of a road.
    #
    # Example: E for East.
    member prefix : ::String, "Prefix"

    # A suffix is a directional identifier that follows, but is not included
    # in, the base name of a road.
    #
    # Example W for West.
    member suffix : ::String, "Suffix"

    # Indicates the official directional identifiers assigned to highways.
    member direction : ::String, "Direction"

    # A [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry.
    member language : ::String, "Language"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " base_name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", type_placement="
      @type_placement.inspect(io)
      io << ", type_separator="
      @type_separator.inspect(io)
      io << ", prefix="
      io << "[REDACTED]"
      io << ", suffix="
      io << "[REDACTED]"
      io << ", direction="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  # The sub-region.
  class SubRegion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Abbreviated code for the county or sub-region. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member code : ::String, "Code"

    # Name for the county or sub-region.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates the starting and ending index of the sub-region in the text
  # query that match the found title.
  class SubRegionHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the starting and ending index of the sub-region in the text
    # query that match the found title.
    member code : ::Array(AWS::GeoPlaces::Highlight), "Code"

    # Indicates the starting and ending index of the name in the text query
    # that match the found title.
    member name : ::Array(AWS::GeoPlaces::Highlight), "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SuggestAdditionalFeature, SuggestAdditionalFeature,
    {Core, "Core", ""},
    {TimeZone, "TimeZone", ""},
    {Phonemes, "Phonemes", ""},
    {Access, "Access", ""},
    {CrossReferences, "CrossReferences", ""},
  )

  # Describes how the parts of the textQuery matched the input query by
  # returning the sections of the response which matched to textQuery terms.
  class SuggestAddressHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the starting and ending indexes of the places in the result
    # which were identified to match the textQuery. This result is useful
    # for providing emphasis to results where the user query directly
    # matched to make selecting the correct result from a list easier for an
    # end user.
    member label : ::Array(AWS::GeoPlaces::Highlight), "Label"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " label="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # SuggestFilter structure which contains a set of inclusion/exclusion
  # properties that results must possess in order to be returned as a
  # result.
  class SuggestFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    member circle : AWS::GeoPlaces::FilterCircle, "Circle"

    # A list of countries that all results must be in. Countries are
    # represented by either their alpha-2 or alpha-3 character codes.
    member include_countries : ::Array(::String), "IncludeCountries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", circle="
      io << "[REDACTED]"
      io << ", include_countries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes how the parts of the textQuery matched the input query by
  # returning the sections of the response which matched to textQuery terms.
  class SuggestHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the starting and ending index of the title in the text query
    # that match the found title.
    member title : ::Array(AWS::GeoPlaces::Highlight), "Title"

    # The place's address.
    member address : AWS::GeoPlaces::SuggestAddressHighlights, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SuggestIntendedUse, SuggestIntendedUse,
    {SingleUse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
  )

  # The suggested place results.
  class SuggestPlaceResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `PlaceId` of the place you wish to receive the information for.
    member place_id : ::String, "PlaceId"

    # A `PlaceType` is a category that the result place must belong to.
    member place_type : (AWS::GeoPlaces::PlaceType | ::String), "PlaceType", converter: AWS::GeoPlaces::Converters::PlaceType

    # The place's address.
    member address : AWS::GeoPlaces::Address, "Address"

    # The position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The distance in meters from the QueryPosition.
    member distance : ::Int64, "Distance", default: 0_i64

    # The bounding box enclosing the geometric shape (area or line) that an
    # individual result covers.
    #
    # The bounding box formed is defined as a set 4 coordinates: `[{westward
    # lng}, {southern lat}, {eastward lng}, {northern lat}]`
    member map_view : ::Array(::Float64), "MapView", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Categories of results that results must belong to.
    member categories : ::Array(AWS::GeoPlaces::Category), "Categories"

    # List of food types offered by this result. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member food_types : ::Array(AWS::GeoPlaces::FoodType), "FoodTypes"

    # The Business Chains associated with the place. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member business_chains : ::Array(AWS::GeoPlaces::BusinessChain), "BusinessChains"

    # Position of the access point in World Geodetic System (WGS 84) format:
    # [longitude, latitude]. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member access_points : ::Array(AWS::GeoPlaces::AccessPoint), "AccessPoints"

    # Indicates known access restrictions on a vehicle access point. The
    # index correlates to an access point and indicates if access through
    # this point has some form of restriction. Not available in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member access_restrictions : ::Array(AWS::GeoPlaces::AccessRestriction), "AccessRestrictions"

    # The time zone in which the place is located.
    member time_zone : AWS::GeoPlaces::TimeZone, "TimeZone"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView"

    # How the various components of the result's address are pronounced in
    # various languages. Not available in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member phonemes : AWS::GeoPlaces::PhonemeDetails, "Phonemes"

    # A list of place attributes for the result, such as whether the
    # business offers drive-through service.
    member place_attributes : ::Array((AWS::GeoPlaces::PlaceAttribute | ::String)), "PlaceAttributes", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::PlaceAttribute)

    # The list of supplier references available for this place. Requires the
    # `CrossReferences` additional feature to be enabled.
    member cross_references : ::Array(AWS::GeoPlaces::CrossReference), "CrossReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place_id="
      io << "[REDACTED]"
      io << ", place_type="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", map_view="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", food_types="
      io << "[REDACTED]"
      io << ", business_chains="
      io << "[REDACTED]"
      io << ", access_points="
      io << "[REDACTED]"
      io << ", access_restrictions="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", political_view="
      io << "[REDACTED]"
      io << ", phonemes="
      io << "[REDACTED]"
      io << ", place_attributes="
      io << "[REDACTED]"
      io << ", cross_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The suggested query results.
  class SuggestQueryResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # QueryId can be used to complete a follow up query through the
    # SearchText API. The QueryId retains context from the original Suggest
    # request such as filters, political view and language. See the
    # SearchText API documentation for more details [SearchText API
    # docs](https://docs.aws.amazon.com/location/latest/APIReference/API_geoplaces_SearchText.html).
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # The fields `QueryText`, and `QueryID` are mutually exclusive.
    member query_id : ::String, "QueryId"

    # The query type. Category queries will search for places which have an
    # entry matching the given category, for example "doctor office".
    # BusinessChain queries will search for instances of a given business.
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member query_type : (AWS::GeoPlaces::QueryType | ::String), "QueryType", converter: AWS::GeoPlaces::Converters::QueryType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_id="
      io << "[REDACTED]"
      io << ", query_type="
      @query_type.inspect(io)
      io << ">"
    end
  end

  class SuggestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The free-form text query to match addresses against. This is usually a
    # partially typed address from an end user in an address box or form.
    #
    # **Note:**
    #
    # The fields `QueryText` and `QueryID` are mutually exclusive.
    member query_text : ::String, "QueryText", required: true

    # An optional limit for the number of results returned in a single call.
    #
    # Default value: 20
    member max_results : ::Int32, "MaxResults"

    # Maximum number of query terms to be returned for use with a search
    # text query. Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member max_query_refinements : ::Int32, "MaxQueryRefinements"

    # The position, in longitude and latitude, that the results should be
    # close to. Typically, place results returned are ranked higher the
    # closer they are to this position. Stored in `[lng, lat]` and in the
    # WGS 84 format.
    #
    # **Note:**
    #
    # The fields `BiasPosition`, `FilterBoundingBox`, and `FilterCircle` are
    # mutually exclusive.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # A structure which contains a set of inclusion/exclusion properties
    # that results must possess in order to be returned as a result.
    member filter : AWS::GeoPlaces::SuggestFilter, "Filter"

    # A list of optional additional parameters, such as time zone, that can
    # be requested for each result. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the `Core` and `TimeZone` values.
    member additional_features : ::Array((AWS::GeoPlaces::SuggestAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoPlaces::Converters::SuggestAdditionalFeature)

    # A list of [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language codes for the results to be rendered in. If there
    # is no data for the result in the requested language, data will be
    # returned in the default language for the entry. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # the following codes: `en, id, km, lo, ms, my, pt, th, tl, vi, zh`
    member language : ::String, "Language"

    # The alpha-2 or alpha-3 character code for the political view of a
    # country. The political view applies to the results of the request to
    # represent unresolved territorial claims through the point of view of
    # the specified country. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member political_view : ::String, "PoliticalView"

    # Indicates if the query results will be persisted in customer
    # infrastructure. Defaults to `SingleUse` (not stored). Currently,
    # `Suggest` does not support storage of results.
    member intended_use : (AWS::GeoPlaces::SuggestIntendedUse | ::String), "IntendedUse", converter: AWS::GeoPlaces::Converters::SuggestIntendedUse

    # Indicates the mode of mobility used by the end user. This is used to
    # improve the relevance of search results. Valid values are `Car`,
    # `Scooter`, and `Truck`.
    member travel_mode : (AWS::GeoPlaces::SuggestTravelMode | ::String), "TravelMode", converter: AWS::GeoPlaces::Converters::SuggestTravelMode

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_text="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", max_query_refinements="
      @max_query_refinements.inspect(io)
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", additional_features="
      @additional_features.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", intended_use="
      @intended_use.inspect(io)
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SuggestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing bucket for which the query is charged at.
    #
    # For more information on pricing, please visit [Amazon Location Service
    # Pricing](https://aws.amazon.com/location/pricing/).
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # List of places or results returned for a query.
    member result_items : ::Array(AWS::GeoPlaces::SuggestResultItem), "ResultItems"

    # Maximum number of query terms to be returned for use with a search
    # text query. Not available in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member query_refinements : ::Array(AWS::GeoPlaces::QueryRefinement), "QueryRefinements"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", result_items="
      io << "[REDACTED]"
      io << ", query_refinements="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The resulting item from the suggested query.
  class SuggestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display title that should be used when presenting this option to
    # the end user.
    member title : ::String, "Title", required: true

    # **Required.**
    # The result type. Place results represent the final result for a point
    # of interest, Query results represent a follow up query which can be
    # completed through the SearchText operation.
    member suggest_result_item_type : (AWS::GeoPlaces::SuggestResultItemType | ::String), "SuggestResultItemType", converter: AWS::GeoPlaces::Converters::SuggestResultItemType, required: true

    # The suggested place by its unique ID.
    member place : AWS::GeoPlaces::SuggestPlaceResult, "Place"

    member query : AWS::GeoPlaces::SuggestQueryResult, "Query"

    # Describes how the parts of the response element matched the input
    # query by returning the sections of the response which matched to input
    # query terms.
    member highlights : AWS::GeoPlaces::SuggestHighlights, "Highlights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", suggest_result_item_type="
      @suggest_result_item_type.inspect(io)
      io << ", place="
      io << "[REDACTED]"
      io << ", query="
      io << "[REDACTED]"
      io << ", highlights="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SuggestResultItemType, SuggestResultItemType,
    {Place, "Place", ""},
    {Query, "Query", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::SuggestTravelMode, SuggestTravelMode,
    {Car, "Car", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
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

  # The time zone in which the place is located.
  class TimeZone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time zone name.
    member name : ::String, "Name", required: true

    # Time zone offset of the timezone from UTC.
    member offset : ::String, "Offset"

    # The offset of the time zone from UTC, in seconds.
    member offset_seconds : ::Int64, "OffsetSeconds", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", offset="
      io << "[REDACTED]"
      io << ", offset_seconds="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Translation details for the address, including alternative names and
  # translations in available languages.
  class TranslationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of administrative names and translations for the locality
    # address component.
    member locality : ::Array(AWS::GeoPlaces::AdminNames), "Locality"

    # A list of administrative names and translations for the region address
    # component.
    member region : ::Array(AWS::GeoPlaces::AdminNames), "Region"

    # A list of administrative names and translations for the district
    # address component.
    member district : ::Array(AWS::GeoPlaces::AdminNames), "District"

    # A list of administrative names and translations for the sub-region
    # address component.
    member sub_region : ::Array(AWS::GeoPlaces::AdminNames), "SubRegion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " locality="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", district="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A translation or alternative name for an address component.
  class TranslationName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The translated or alternative name value.
    member value : ::String, "Value", required: true

    # **Required.**
    # The type of translation name. Valid values are `Abbreviation`,
    # `AreaCode`, `BaseName`, `Exonym`, `Shortened`, and `Synonym`.
    member type_ : (AWS::GeoPlaces::TranslationNameType | ::String), "Type", converter: AWS::GeoPlaces::Converters::TranslationNameType, required: true

    # A [BCP
    # 47](https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry)
    # compliant language code for the translation name.
    member language : ::String, "Language"

    # If `true`, indicates this is the primary name variant for the given
    # language.
    member primary : ::Bool, "Primary"

    # If `true`, indicates this name is a transliterated version rather than
    # a native script translation.
    member transliterated : ::Bool, "Transliterated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", primary="
      io << "[REDACTED]"
      io << ", transliterated="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::TranslationNameType, TranslationNameType,
    {Abbreviation, "Abbreviation", ""},
    {AreaCode, "AreaCode", ""},
    {BaseName, "BaseName", ""},
    {Exonym, "Exonym", ""},
    {Shortened, "Shortened", ""},
    {Synonym, "Synonym", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::TypePlacement, TypePlacement,
    {BeforeBaseName, "BeforeBaseName", ""},
    {AfterBaseName, "AfterBaseName", ""},
  )

  # The USPS zip code.
  class UspsZip
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ZIP Classification Code, or in other words what type of postal
    # code is it.
    member zip_classification_code : (AWS::GeoPlaces::ZipClassificationCode | ::String), "ZipClassificationCode", converter: AWS::GeoPlaces::Converters::ZipClassificationCode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " zip_classification_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The USPS zip+4 code.
  class UspsZipPlus4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The USPS ZIP+4 Record Type Code.
    member record_type_code : (AWS::GeoPlaces::RecordTypeCode | ::String), "RecordTypeCode", converter: AWS::GeoPlaces::Converters::RecordTypeCode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_type_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Test stub for reason
    member reason : (AWS::GeoPlaces::ValidationExceptionReason | ::String), "reason", converter: AWS::GeoPlaces::Converters::ValidationExceptionReason

    # **Required.**
    # Test stub for FieldList.
    member field_list : ::Array(AWS::GeoPlaces::ValidationExceptionField), "fieldList"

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

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UnknownOperation", "No such operation is supported."},
    {Missing, "Missing", "The required input is missing."},
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {Other, "Other", "The input is invalid but no more specific reason is applicable."},
    {UnknownField, "UnknownField", "No such field is supported."},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoPlaces::ZipClassificationCode, ZipClassificationCode,
    {Military, "Military", ""},
    {PostOfficeBoxes, "PostOfficeBoxes", ""},
    {Unique, "Unique", ""},
  )
end
