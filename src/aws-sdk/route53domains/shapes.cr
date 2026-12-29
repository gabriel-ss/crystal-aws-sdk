require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53Domains
  # The AcceptDomainTransferFromAnotherAwsAccount request includes the
  # following 			elements.
  class AcceptDomainTransferFromAnotherAwsAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that was specified when another Amazon Web
    # Services account 			submitted a
    # [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html)
    # request.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The password that was returned by the
    # [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html)
    # request.
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The AcceptDomainTransferFromAnotherAwsAccount response includes the
  # following 			element.
  class AcceptDomainTransferFromAnotherAwsAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class AssociateDelegationSignerToDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The information about a key, including the algorithm, public
    # key-value, and 			flags.
    member signing_attributes : AWS::Route53Domains::DnssecSigningAttributes, "SigningAttributes", required: true

    define_shape_methods
  end

  class AssociateDelegationSignerToDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier for tracking the progress of the request. To query the
    # operation 			status, use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # Information for one billing record.
  class BillingRecord
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the domain that the billing record applies to. If the
    # domain name contains 			characters other than a-z, 0-9, and -
    # (hyphen), such as an internationalized domain 			name, then this value
    # is in Punycode. For more information, see [DNS 				Domain Name
    # Format](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DomainNameFormat.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    member domain_name : ::String, "DomainName"

    # The operation that you were charged for.
    member operation : (AWS::Route53Domains::OperationType | ::String), "Operation", converter: AWS::Route53Domains::Converters::OperationType

    # Deprecated property. This field is retained in report structure for
    # backwards compatibility, but will appear blank.
    member invoice_id : ::String, "InvoiceId"

    # The date that the operation was billed, in Unix format.
    member bill_date : ::Time, "BillDate", converter: AWS::JSON::EpochSecondsConverter

    # The price that you were charged for the operation, in US dollars.
    #
    # Example value: 12.0
    member price : ::Float64, "Price", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The CancelDomainTransferToAnotherAwsAccount request includes the
  # following 			element.
  class CancelDomainTransferToAnotherAwsAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain for which you want to cancel the transfer to
    # another Amazon Web Services account.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The `CancelDomainTransferToAnotherAwsAccount` response includes the
  # 			following element.
  class CancelDomainTransferToAnotherAwsAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier that `TransferDomainToAnotherAwsAccount` returned to
    # track 			the progress of the request. Because the transfer request was
    # canceled, the value is no 			longer valid, and you can't use
    # `GetOperationDetail` to query the operation 			status.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # The CheckDomainAvailability request contains the following elements.
  class CheckDomainAvailabilityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to get availability for. The
    # top-level domain 			(TLD), such as .com, must be a TLD that Route 53
    # supports. For a list of supported TLDs, 			see [Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # The domain name can contain only the following characters:
    #
    # - Letters a through z. Domain names are not case sensitive.
    # - Numbers 0 through 9.
    # - Hyphen (-). You can't specify a hyphen at the beginning or end of a
    #   label.
    # - Period (.) to separate the labels in the name, such as the `.` in
    #   `example.com`.
    #
    # Internationalized domain names are not supported for some top-level
    # domains. To 			determine whether the TLD that you want to use supports
    # internationalized domain names, 			see [Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html).
    # For more information, see [Formatting Internationalized Domain
    # Names](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DomainNameFormat.html#domain-name-format-idns).
    member domain_name : ::String, "DomainName", required: true

    # Reserved for future use.
    member idn_lang_code : ::String, "IdnLangCode"

    define_shape_methods
  end

  # The CheckDomainAvailability response includes the following elements.
  class CheckDomainAvailabilityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Whether the domain name is available for registering.
    #
    # **Note:**
    #
    # You can register only domains designated as `AVAILABLE`.
    #
    # Valid values:
    #
    # AVAILABLE
    #
    # The domain name is available.
    #
    # AVAILABLE_RESERVED
    #
    # The domain name is reserved under specific conditions.
    #
    # AVAILABLE_PREORDER
    #
    # The domain name is available and can be preordered.
    #
    # DONT_KNOW
    #
    # The TLD registry didn't reply with a definitive answer about whether
    # the 						domain name is available. Route 53 can return this response
    # for a variety of 						reasons, for example, the registry is
    # performing maintenance. Try again 						later.
    #
    # INVALID_NAME_FOR_TLD
    #
    # The TLD isn't valid. For example, it can contain characters that
    # aren't allowed.
    #
    # PENDING
    #
    # The TLD registry didn't return a response in the expected amount of
    # time. 						When the response is delayed, it usually takes just a few
    # extra seconds. You 						can resubmit the request immediately.
    #
    # RESERVED
    #
    # The domain name has been reserved for another person or
    # 						organization.
    #
    # UNAVAILABLE
    #
    # The domain name is not available.
    #
    # UNAVAILABLE_PREMIUM
    #
    # The domain name is not available.
    #
    # UNAVAILABLE_RESTRICTED
    #
    # The domain name is forbidden.
    member availability : (AWS::Route53Domains::DomainAvailability | ::String), "Availability", converter: AWS::Route53Domains::Converters::DomainAvailability

    # The price to register the domain name, in the currency that `Currency`
    # 			specifies. If the domain has registry premium pricing, this price
    # is different from the 			standard rate for the TLD that `ListPrices`
    # returns. Use 				`PriceType` to determine which rate applies.
    #
    # This element is returned only when `Availability` is 				`AVAILABLE`.
    member price : AWS::Route53Domains::PriceWithCurrency, "Price"

    define_shape_methods
  end

  # The CheckDomainTransferability request contains the following elements.
  class CheckDomainTransferabilityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to transfer to Route 53. The
    # top-level domain 			(TLD), such as .com, must be a TLD that Route 53
    # supports. For a list of supported TLDs, 			see [Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # The domain name can contain only the following characters:
    #
    # - Letters a through z. Domain names are not case sensitive.
    # - Numbers 0 through 9.
    # - Hyphen (-). You can't specify a hyphen at the beginning or end of a
    #   label.
    # - Period (.) to separate the labels in the name, such as the `.` in
    #   `example.com`.
    member domain_name : ::String, "DomainName", required: true

    # If the registrar for the top-level domain (TLD) requires an
    # authorization code to 			transfer the domain, the code that you got
    # from the current registrar for the 			domain.
    member auth_code : ::String, "AuthCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", auth_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The CheckDomainTransferability response includes the following elements.
  class CheckDomainTransferabilityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains information about whether the specified
    # domain can be 			transferred to Route 53.
    member transferability : AWS::Route53Domains::DomainTransferability, "Transferability"

    # Provides an explanation for when a domain can't be transferred.
    member message : ::String, "Message"

    # The price to transfer the domain name to Route 53, in the currency
    # that 				`Currency` specifies. If the domain has registry premium
    # pricing, this 			price is different from the standard rate for the TLD
    # that `ListPrices` 			returns. Use `PriceType` to determine which rate
    # applies.
    #
    # This element is returned only when Route 53 can determine whether the
    # domain is 			transferable.
    member price : AWS::Route53Domains::PriceWithCurrency, "Price"

    define_shape_methods
  end

  # The maximum amount that you agree to pay for an operation, and the
  # 			currency for that amount.
  class Consent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The maximum amount that you agree to accept.
    member max_price : ::Float64, "MaxPrice", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The currency for the `MaxPrice`.
    member currency : ::String, "Currency", required: true

    define_shape_methods
  end

  # ContactDetail includes the following elements.
  class ContactDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # First name of contact.
    member first_name : ::String, "FirstName"

    # Last name of contact.
    member last_name : ::String, "LastName"

    # Indicates whether the contact is a person, company, association, or
    # public 			organization. Note the following:
    #
    # - If you specify a value other than `PERSON`, you must also specify a
    #   value for `OrganizationName`.
    # - For some TLDs, the privacy protection available depends on the value
    #   that you specify for `Contact Type`. For the privacy protection
    #   settings for your TLD, see [Domains that You Can Register with
    #   Amazon Route
    #   53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    #   in the *Amazon Route 53 Developer Guide*
    # - For .es domains, the value of `ContactType` must be `PERSON` for all
    #   three contacts.
    member contact_type : (AWS::Route53Domains::ContactType | ::String), "ContactType", converter: AWS::Route53Domains::Converters::ContactType

    # Name of the organization for contact types other than `PERSON`.
    member organization_name : ::String, "OrganizationName"

    # First line of the contact's address.
    member address_line1 : ::String, "AddressLine1"

    # Second line of contact's address, if any.
    member address_line2 : ::String, "AddressLine2"

    # The city of the contact's address.
    member city : ::String, "City"

    # The state or province of the contact's city.
    member state : ::String, "State"

    # Code for the country of the contact's address.
    member country_code : (AWS::Route53Domains::CountryCode | ::String), "CountryCode", converter: AWS::Route53Domains::Converters::CountryCode

    # The zip or postal code of the contact's address.
    member zip_code : ::String, "ZipCode"

    # The phone number of the contact.
    #
    # Constraints: Phone number must be specified in the format "+[country
    # dialing 			code].[number including any area code>]". For example, a US
    # phone number might appear 			as `"+1.1234567890"`.
    member phone_number : ::String, "PhoneNumber"

    # Email address of the contact.
    member email : ::String, "Email"

    # Fax number of the contact.
    #
    # Constraints: Phone number must be specified in the format "+[country
    # dialing 			code].[number including any area code]". For example, a US
    # phone number might appear as 				`"+1.1234567890"`.
    member fax : ::String, "Fax"

    # A list of name-value pairs for parameters required by certain
    # top-level 			domains.
    member extra_params : ::Array(AWS::Route53Domains::ExtraParam), "ExtraParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", contact_type="
      io << "[REDACTED]"
      io << ", organization_name="
      io << "[REDACTED]"
      io << ", address_line1="
      io << "[REDACTED]"
      io << ", address_line2="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", zip_code="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ", fax="
      io << "[REDACTED]"
      io << ", extra_params="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::ContactType, ContactType,
    {Person, "PERSON", ""},
    {Company, "COMPANY", ""},
    {Association, "ASSOCIATION", ""},
    {PublicBody, "PUBLIC_BODY", ""},
    {Reseller, "RESELLER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::CountryCode, CountryCode,
    {Ac, "AC", ""},
    {Ad, "AD", ""},
    {Ae, "AE", ""},
    {Af, "AF", ""},
    {Ag, "AG", ""},
    {Ai, "AI", ""},
    {Al, "AL", ""},
    {Am, "AM", ""},
    {An, "AN", ""},
    {Ao, "AO", ""},
    {Aq, "AQ", ""},
    {Ar, "AR", ""},
    {As, "AS", ""},
    {At, "AT", ""},
    {Au, "AU", ""},
    {Aw, "AW", ""},
    {Ax, "AX", ""},
    {Az, "AZ", ""},
    {Ba, "BA", ""},
    {Bb, "BB", ""},
    {Bd, "BD", ""},
    {Be, "BE", ""},
    {Bf, "BF", ""},
    {Bg, "BG", ""},
    {Bh, "BH", ""},
    {Bi, "BI", ""},
    {Bj, "BJ", ""},
    {Bl, "BL", ""},
    {Bm, "BM", ""},
    {Bn, "BN", ""},
    {Bo, "BO", ""},
    {Bq, "BQ", ""},
    {Br, "BR", ""},
    {Bs, "BS", ""},
    {Bt, "BT", ""},
    {Bv, "BV", ""},
    {Bw, "BW", ""},
    {By, "BY", ""},
    {Bz, "BZ", ""},
    {Ca, "CA", ""},
    {Cc, "CC", ""},
    {Cd, "CD", ""},
    {Cf, "CF", ""},
    {Cg, "CG", ""},
    {Ch, "CH", ""},
    {Ci, "CI", ""},
    {Ck, "CK", ""},
    {Cl, "CL", ""},
    {Cm, "CM", ""},
    {Cn, "CN", ""},
    {Co, "CO", ""},
    {Cr, "CR", ""},
    {Cu, "CU", ""},
    {Cv, "CV", ""},
    {Cw, "CW", ""},
    {Cx, "CX", ""},
    {Cy, "CY", ""},
    {Cz, "CZ", ""},
    {De, "DE", ""},
    {Dj, "DJ", ""},
    {Dk, "DK", ""},
    {Dm, "DM", ""},
    {Do, "DO", ""},
    {Dz, "DZ", ""},
    {Ec, "EC", ""},
    {Ee, "EE", ""},
    {Eg, "EG", ""},
    {Eh, "EH", ""},
    {Er, "ER", ""},
    {Es, "ES", ""},
    {Et, "ET", ""},
    {Fi, "FI", ""},
    {Fj, "FJ", ""},
    {Fk, "FK", ""},
    {Fm, "FM", ""},
    {Fo, "FO", ""},
    {Fr, "FR", ""},
    {Ga, "GA", ""},
    {Gb, "GB", ""},
    {Gd, "GD", ""},
    {Ge, "GE", ""},
    {Gf, "GF", ""},
    {Gg, "GG", ""},
    {Gh, "GH", ""},
    {Gi, "GI", ""},
    {Gl, "GL", ""},
    {Gm, "GM", ""},
    {Gn, "GN", ""},
    {Gp, "GP", ""},
    {Gq, "GQ", ""},
    {Gr, "GR", ""},
    {Gs, "GS", ""},
    {Gt, "GT", ""},
    {Gu, "GU", ""},
    {Gw, "GW", ""},
    {Gy, "GY", ""},
    {Hk, "HK", ""},
    {Hm, "HM", ""},
    {Hn, "HN", ""},
    {Hr, "HR", ""},
    {Ht, "HT", ""},
    {Hu, "HU", ""},
    {Id, "ID", ""},
    {Ie, "IE", ""},
    {Il, "IL", ""},
    {Im, "IM", ""},
    {In, "IN", ""},
    {Io, "IO", ""},
    {Iq, "IQ", ""},
    {Ir, "IR", ""},
    {Is, "IS", ""},
    {It, "IT", ""},
    {Je, "JE", ""},
    {Jm, "JM", ""},
    {Jo, "JO", ""},
    {Jp, "JP", ""},
    {Ke, "KE", ""},
    {Kg, "KG", ""},
    {Kh, "KH", ""},
    {Ki, "KI", ""},
    {Km, "KM", ""},
    {Kn, "KN", ""},
    {Kp, "KP", ""},
    {Kr, "KR", ""},
    {Kw, "KW", ""},
    {Ky, "KY", ""},
    {Kz, "KZ", ""},
    {La, "LA", ""},
    {Lb, "LB", ""},
    {Lc, "LC", ""},
    {Li, "LI", ""},
    {Lk, "LK", ""},
    {Lr, "LR", ""},
    {Ls, "LS", ""},
    {Lt, "LT", ""},
    {Lu, "LU", ""},
    {Lv, "LV", ""},
    {Ly, "LY", ""},
    {Ma, "MA", ""},
    {Mc, "MC", ""},
    {Md, "MD", ""},
    {Me, "ME", ""},
    {Mf, "MF", ""},
    {Mg, "MG", ""},
    {Mh, "MH", ""},
    {Mk, "MK", ""},
    {Ml, "ML", ""},
    {Mm, "MM", ""},
    {Mn, "MN", ""},
    {Mo, "MO", ""},
    {Mp, "MP", ""},
    {Mq, "MQ", ""},
    {Mr, "MR", ""},
    {Ms, "MS", ""},
    {Mt, "MT", ""},
    {Mu, "MU", ""},
    {Mv, "MV", ""},
    {Mw, "MW", ""},
    {Mx, "MX", ""},
    {My, "MY", ""},
    {Mz, "MZ", ""},
    {Na, "NA", ""},
    {Nc, "NC", ""},
    {Ne, "NE", ""},
    {Nf, "NF", ""},
    {Ng, "NG", ""},
    {Ni, "NI", ""},
    {Nl, "NL", ""},
    {No, "NO", ""},
    {Np, "NP", ""},
    {Nr, "NR", ""},
    {Nu, "NU", ""},
    {Nz, "NZ", ""},
    {Om, "OM", ""},
    {Pa, "PA", ""},
    {Pe, "PE", ""},
    {Pf, "PF", ""},
    {Pg, "PG", ""},
    {Ph, "PH", ""},
    {Pk, "PK", ""},
    {Pl, "PL", ""},
    {Pm, "PM", ""},
    {Pn, "PN", ""},
    {Pr, "PR", ""},
    {Ps, "PS", ""},
    {Pt, "PT", ""},
    {Pw, "PW", ""},
    {Py, "PY", ""},
    {Qa, "QA", ""},
    {Re, "RE", ""},
    {Ro, "RO", ""},
    {Rs, "RS", ""},
    {Ru, "RU", ""},
    {Rw, "RW", ""},
    {Sa, "SA", ""},
    {Sb, "SB", ""},
    {Sc, "SC", ""},
    {Sd, "SD", ""},
    {Se, "SE", ""},
    {Sg, "SG", ""},
    {Sh, "SH", ""},
    {Si, "SI", ""},
    {Sj, "SJ", ""},
    {Sk, "SK", ""},
    {Sl, "SL", ""},
    {Sm, "SM", ""},
    {Sn, "SN", ""},
    {So, "SO", ""},
    {Sr, "SR", ""},
    {Ss, "SS", ""},
    {St, "ST", ""},
    {Sv, "SV", ""},
    {Sx, "SX", ""},
    {Sy, "SY", ""},
    {Sz, "SZ", ""},
    {Tc, "TC", ""},
    {Td, "TD", ""},
    {Tf, "TF", ""},
    {Tg, "TG", ""},
    {Th, "TH", ""},
    {Tj, "TJ", ""},
    {Tk, "TK", ""},
    {Tl, "TL", ""},
    {Tm, "TM", ""},
    {Tn, "TN", ""},
    {To, "TO", ""},
    {Tp, "TP", ""},
    {Tr, "TR", ""},
    {Tt, "TT", ""},
    {Tv, "TV", ""},
    {Tw, "TW", ""},
    {Tz, "TZ", ""},
    {Ua, "UA", ""},
    {Ug, "UG", ""},
    {Us, "US", ""},
    {Uy, "UY", ""},
    {Uz, "UZ", ""},
    {Va, "VA", ""},
    {Vc, "VC", ""},
    {Ve, "VE", ""},
    {Vg, "VG", ""},
    {Vi, "VI", ""},
    {Vn, "VN", ""},
    {Vu, "VU", ""},
    {Wf, "WF", ""},
    {Ws, "WS", ""},
    {Ye, "YE", ""},
    {Yt, "YT", ""},
    {Za, "ZA", ""},
    {Zm, "ZM", ""},
    {Zw, "ZW", ""},
  )

  class DeleteDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of the domain to be deleted.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # The DeleteTagsForDomainRequest includes the following elements.
  class DeleteTagsForDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The domain for which you want to delete one or more tags.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # A list of tag keys to delete.
    member tags_to_delete : ::Array(::String), "TagsToDelete", required: true

    define_shape_methods
  end

  class DeleteTagsForDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableDomainAutoRenewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to disable automatic renewal for.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class DisableDomainAutoRenewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The DisableDomainTransferLock request includes the following element.
  class DisableDomainTransferLockRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to remove the transfer lock for.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The DisableDomainTransferLock response includes the following element.
  class DisableDomainTransferLockResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class DisassociateDelegationSignerFromDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # An internal identification number assigned to each DS record after
    # it’s created. You 			can retrieve it as part of DNSSEC information
    # returned by
    # [GetDomainDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetDomainDetail.html).
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DisassociateDelegationSignerFromDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # Information about the DNSSEC key.
  #
  # You get this from your DNS provider and then give it to Route 53 (by
  # using
  # 				[AssociateDelegationSignerToDomain](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_AssociateDelegationSignerToDomain.html))
  # to pass it to the registry to establish 			the chain of trust.
  class DnssecKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of the public key’s cryptographic algorithm according to
    # an
    # [IANA](https://www.iana.org/assignments/dns-sec-alg-numbers/dns-sec-alg-numbers.xml)
    # assignment.
    #
    # If Route 53 is your DNS service, set this to 13.
    #
    # For more information about enabling DNSSEC signing, see [Enabling
    # DNSSEC signing and establishing a chain of
    # trust](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-configuring-dnssec-enable-signing.html).
    member algorithm : ::Int32, "Algorithm"

    # **Deprecated since 2026-10-01.** The DnssecKey response no longer
    # returns the flags.
    #
    # The DNSKEY flags that indicate the key type. This field is deprecated;
    # the 			`DnssecKey` response no longer returns the flags.
    member flags : ::Int32, "Flags"

    # **Deprecated since 2026-10-01.** The DnssecKey response no longer
    # returns the public key.
    #
    # The base64-encoded public key of the key pair. This field is
    # deprecated; the 			`DnssecKey` response no longer returns the public
    # key.
    member public_key : ::String, "PublicKey"

    # The number of the DS digest algorithm according to an IANA assignment.
    #
    # For more information, see
    # [IANA](https://www.iana.org/assignments/ds-rr-types/ds-rr-types.xhtml)
    # 			for DNSSEC Delegation Signer (DS) Resource Record (RR) Type Digest
    # Algorithms.
    member digest_type : ::Int32, "DigestType"

    # The delegation signer digest.
    #
    # Digest is calculated from the public key provided using specified
    # digest algorithm and 			this digest is the actual value returned from
    # the registry nameservers as the value of 			DS records.
    member digest : ::String, "Digest"

    # A numeric identification of the DNSKEY record referred to by this DS
    # record.
    member key_tag : ::Int32, "KeyTag"

    # An ID assigned to each DS record created by
    # [AssociateDelegationSignerToDomain](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_AssociateDelegationSignerToDomain.html).
    member id : ::String, "Id"

    define_shape_methods
  end

  struct DnssecLimitExceededPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # This error is returned if you call `AssociateDelegationSignerToDomain`
  # 			when the specified domain has reached the maximum number of DS
  # records. You can't add 			any additional DS records unless you delete an
  # existing one first.
  class DnssecLimitExceeded < ServiceError
    cbor_error DnssecLimitExceededPayload, message: message
  end

  # Information about a delegation signer (DS) record that was created in
  # the registry by
  # 				[AssociateDelegationSignerToDomain](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_AssociateDelegationSignerToDomain.html).
  class DnssecSigningAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Algorithm which was used to generate the digest from the public key.
    member algorithm : ::Int32, "Algorithm"

    # Defines the type of key. It can be either a KSK (key-signing-key,
    # value 257) or ZSK 			(zone-signing-key, value 256). Using KSK is
    # always encouraged. Only use ZSK if your DNS 			provider isn't Route 53
    # and you don’t have KSK available.
    #
    # If you have KSK and ZSK keys, always use KSK to create a delegations
    # signer (DS) 			record. If you have ZSK keys only – use ZSK to create
    # a DS record.
    member flags : ::Int32, "Flags"

    # The base64-encoded public key part of the key pair that is passed to
    # the registry.
    member public_key : ::String, "PublicKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::DomainAvailability, DomainAvailability,
    {Available, "AVAILABLE", ""},
    {AvailableReserved, "AVAILABLE_RESERVED", ""},
    {AvailablePreorder, "AVAILABLE_PREORDER", ""},
    {Unavailable, "UNAVAILABLE", ""},
    {UnavailablePremium, "UNAVAILABLE_PREMIUM", ""},
    {UnavailableRestricted, "UNAVAILABLE_RESTRICTED", ""},
    {Reserved, "RESERVED", ""},
    {DontKnow, "DONT_KNOW", ""},
    {InvalidNameForTld, "INVALID_NAME_FOR_TLD", ""},
    {Pending, "PENDING", ""},
  )

  struct DomainLimitExceededPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of domains has exceeded the allowed threshold for the
    # account.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of domains has exceeded the allowed threshold for the
  # account.
  class DomainLimitExceeded < ServiceError
    cbor_error DomainLimitExceededPayload, message: message
  end

  # Information about the prices associated with a TLD or a domain name.
  class DomainPrice
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The TLD or domain name that the prices apply to.
    member name : ::String, "Name"

    # The price for domain registration with Route 53.
    member registration_price : AWS::Route53Domains::PriceWithCurrency, "RegistrationPrice"

    # The price for transferring the domain registration to Route 53.
    member transfer_price : AWS::Route53Domains::PriceWithCurrency, "TransferPrice"

    # The price for renewing domain registration with Route 53.
    member renewal_price : AWS::Route53Domains::PriceWithCurrency, "RenewalPrice"

    # The price for changing domain ownership.
    member change_ownership_price : AWS::Route53Domains::PriceWithCurrency, "ChangeOwnershipPrice"

    # The price for restoring the domain with Route 53.
    member restoration_price : AWS::Route53Domains::PriceWithCurrency, "RestorationPrice"

    define_shape_methods
  end

  # Information about one suggested domain name.
  class DomainSuggestion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A suggested domain name.
    member domain_name : ::String, "DomainName"

    # Specifies whether the domain name is available for registering. This
    # element is 			populated only if you specified `true` for
    # `OnlyAvailable` in the 			request.
    #
    # **Note:**
    #
    # You can register only the domains that are designated as
    # 				`AVAILABLE`.
    #
    # Valid values:
    #
    # AVAILABLE
    #
    # The domain name is available.
    #
    # AVAILABLE_RESERVED
    #
    # The domain name is reserved under specific conditions.
    #
    # AVAILABLE_PREORDER
    #
    # The domain name is available and can be preordered.
    #
    # DONT_KNOW
    #
    # The TLD registry didn't reply with a definitive answer about whether
    # the 						domain name is available. Route 53 can return this response
    # for a variety of 						reasons, for example, the registry is
    # performing maintenance. Try again 						later.
    #
    # PENDING
    #
    # The TLD registry didn't return a response in the expected amount of
    # time. 						When the response is delayed, it usually takes just a few
    # extra seconds. You 						can resubmit the request immediately.
    #
    # RESERVED
    #
    # The domain name has been reserved for another person or
    # 						organization.
    #
    # UNAVAILABLE
    #
    # The domain name is not available.
    #
    # UNAVAILABLE_PREMIUM
    #
    # The domain name is not available.
    #
    # UNAVAILABLE_RESTRICTED
    #
    # The domain name is forbidden.
    member availability : ::String, "Availability"

    # The price to register the suggested domain name, in the currency that
    # 			`Currency` specifies. This element is populated only if you
    # specified 			`true` for `OnlyAvailable` in the request.
    member price : AWS::Route53Domains::PriceWithCurrency, "Price"

    define_shape_methods
  end

  # Summary information about one domain.
  class DomainSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the domain that the summary information applies to.
    member domain_name : ::String, "DomainName"

    # Indicates whether the domain is automatically renewed upon expiration.
    member auto_renew : ::Bool, "AutoRenew"

    # Indicates whether a domain is locked from unauthorized transfer to
    # another 			party.
    member transfer_lock : ::Bool, "TransferLock"

    # Expiration date of the domain in Unix time format and Coordinated
    # Universal Time 			(UTC).
    member expiry : ::Time, "Expiry", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A complex type that contains information about whether the specified
  # domain can be 			transferred to Route 53.
  class DomainTransferability
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member transferable : (AWS::Route53Domains::Transferable | ::String), "Transferable", converter: AWS::Route53Domains::Converters::Transferable

    define_shape_methods
  end

  struct DuplicateRequestPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ID of the request operation.
    member request_id : ::String, "requestId"

    # The request is already in progress for the domain.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is already in progress for the domain.
  class DuplicateRequest < ServiceError
    cbor_error DuplicateRequestPayload, message: message
  end

  class EnableDomainAutoRenewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to enable automatic renewal for.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class EnableDomainAutoRenewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # A request to set the transfer lock for the specified domain.
  class EnableDomainTransferLockRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to set the transfer lock for.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The EnableDomainTransferLock response includes the following elements.
  class EnableDomainTransferLockResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To use this ID to
    # query the 			operation status, use GetOperationDetail.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # ExtraParam includes the following elements.
  class ExtraParam
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an additional parameter that is required by a top-level
    # domain. Here are 			the top-level domains that require additional
    # parameters and the names of the parameters 			that they require:
    #
    # .au, .com.au, and .net.au
    #
    # - `AU_REGISTRANT_NAME`
    # - `AU_ID_NUMBER`
    # - `AU_ID_TYPE` Valid values include the following: `ABN` (Australian
    #   business number)
    # - `ACN` (Australian company number)
    # - `TM` (Trademark number)
    #
    # `AU_ELIGIBILITY_TYPE`
    #
    # Valid values include the following:
    #
    # - CHARITABLE_TRUST (Charitable trust)
    # - CHARITY (Charity)
    # - CHILD_CARE_CENTRE (Child care centre)
    # - CLUB (Club)
    # - COMMERCIAL_STATUTORY_BODY (Commercial statutory body)
    # - COMMONWEALTH_ENTITY (Commonwealth entity)
    # - COMPANY (Company)
    # - COMPANY_LIMITED_BY_GUARANTEE (Company limited by guarantee)
    # - EDUCATIONAL_INSTITUTION (Educational institution)
    # - GOVERNMENT_SCHOOL (Government school)
    # - HIGHER_EDUCATION_INSTITUTION (Higher education institution)
    # - INCORPORATED_ASSOCIATION (Incorporated association)
    # - INDIGENOUS_CORPORATION (Indigenous corporation)
    # - INDUSTRY_BODY (Industry body)
    # - INDUSTRY_ORGANISATION (Industry association)
    # - NATIONAL_BODY (National body)
    # - NON_DISTRIBUTING_COOPERATIVE (Non-distributing cooperative)
    # - NON_GOVERNMENT_SCHOOL (Non-government school)
    # - NON_PROFIT_ORGANISATION (Non-profit organisation)
    # - NON_TRADING_COOPERATIVE (Non-trading cooperative)
    # - NOT_FOR_PROFIT_COMMUNITY_GROUP (Not-for-profit community group)
    # - PARTNERSHIP (Partnership)
    # - PEAK_STATE_TERRITORY_BODY (Peak state/territory body)
    # - PENDING_TM_OWNER (Pending TM owner)
    # - POLITICAL_PARTY (Political party)
    # - PRESCHOOL (Pre-school)
    # - PUBLIC_PRIVATE_ANCILLARY_FUND (Public/private ancillary fund)
    # - REGISTERED_BUSINESS (Registered business)
    # - REGISTERED_ORGANISATION (Registered organisation)
    # - REGISTRABLE_BODY (Registrable body)
    # - RESEARCH_ORGANISATION (Research organisation)
    # - STATUTORY_BODY (Statutory body)
    # - TRADE_UNION (Trade union)
    # - TRADEMARK_OWNER (Trademark owner)
    # - TRADING_COOPERATIVE (Trading cooperative)
    # - TRAINING_ORGANISATION (Training organisation)
    # - TRUST (Trust)
    # - UNINCORPORATED_ASSOCIATION (Unincorporated association)
    # - EDUCATION_AND_CARE_SERVICES_CHILDCARE (Education and care services
    #   (child care))
    # - GOVERNMENT_BODY (Government body)
    # - PROVIDER_OF_NON_ACCREDITED_TRAINING (Provider of non-accredited
    #   training)
    # - RELIGIOUS_CHURCH_GROUP (Religious/church group)
    # - SOLE_TRADER (Sole trader)
    #
    # `AU_POLICY_REASON`
    #
    # Valid values include the following:
    #
    # - `POLICY_REASON_1` `POLICY_REASON_2`
    #
    # .ca
    #
    # - `BRAND_NUMBER`
    # - `CA_BUSINESS_ENTITY_TYPE` Valid values include the following: `BANK`
    #   (Bank)
    # - `COMMERCIAL_COMPANY` (Commercial company)
    # - `COMPANY` (Company)
    # - `COOPERATION` (Cooperation)
    # - `COOPERATIVE` (Cooperative)
    # - `COOPRIX` (Cooprix)
    # - `CORP` (Corporation)
    # - `CREDIT_UNION` (Credit union)
    # - `FOMIA` (Federation of mutual insurance associations)
    # - `INC` (Incorporated)
    # - `LTD` (Limited)
    # - `LTEE` (Limitée)
    # - `LLC` (Limited liability corporation)
    # - `LLP` (Limited liability partnership)
    # - `LTE` (Lte.)
    # - `MBA` (Mutual benefit association)
    # - `MIC` (Mutual insurance company)
    # - `NFP` (Not-for-profit corporation)
    # - `SA` (S.A.)
    # - `SAVINGS_COMPANY` (Savings company)
    # - `SAVINGS_UNION` (Savings union)
    # - `SARL` (Société à responsabilité limitée)
    # - `TRUST` (Trust)
    # - `ULC` (Unlimited liability corporation)
    #
    # `CA_LEGAL_TYPE`
    #
    # When `ContactType` is `PERSON`, valid values 								include the
    # following:
    #
    # - `ABO` (Aboriginal Peoples indigenous to Canada)
    # - `CCT` (Canadian citizen)
    # - `LGR` (Legal Representative of a Canadian Citizen or Permanent
    #   Resident)
    # - `RES` (Permanent resident of Canada)
    #
    # When `ContactType` is a value other than 									`PERSON`, valid
    # values include the following:
    #
    # - `ASS` (Canadian unincorporated association)
    # - `CCO` (Canadian corporation)
    # - `EDU` (Canadian educational institution)
    # - `GOV` (Government or government entity in Canada)
    # - `HOP` (Canadian Hospital)
    # - `INB` (Indian Band recognized by the Indian Act of Canada)
    # - `LAM` (Canadian Library, Archive, or Museum)
    # - `MAJ` (Her/His Majesty the Queen/King)
    # - `OMK` (Official mark registered in Canada)
    # - `PLT` (Canadian Political Party)
    # - `PRT` (Partnership Registered in Canada)
    # - `TDM` (Trademark registered in Canada)
    # - `TRD` (Canadian Trade Union)
    # - `TRS` (Trust established in Canada)
    #
    # .es
    #
    # - `ES_IDENTIFICATION` The value of `ES_IDENTIFICATION` depends on the
    #   following values: The value of `ES_LEGAL_FORM`
    # - The value of `ES_IDENTIFICATION_TYPE`
    #
    # **If `ES_LEGAL_FORM` is any value 									other than `INDIVIDUAL`:**
    #
    # - Specify 1 letter + 8 numbers (CIF [Certificado de Identificación
    #   Fiscal])
    # - Example: B12345678
    #
    # **If `ES_LEGAL_FORM` is 										`INDIVIDUAL`, the value that you
    # specify for 										`ES_IDENTIFICATION` depends on the value of
    # 										`ES_IDENTIFICATION_TYPE`:**
    #
    # - If `ES_IDENTIFICATION_TYPE` is `DNI_AND_NIF` (for Spanish contacts):
    #   Specify 8 numbers + 1 letter (DNI [Documento Nacional de Identidad],
    #   NIF [Número de Identificación Fiscal])
    # - Example: 12345678M
    #
    # If `ES_IDENTIFICATION_TYPE` is `NIE` 										(for foreigners with
    # legal residence):
    #
    # - Specify 1 letter + 7 numbers + 1 letter ( NIE [Número de Identidad
    #   de Extranjero])
    # - Example: Y1234567X
    #
    # If `ES_IDENTIFICATION_TYPE` is 											`OTHER` (for contacts
    # outside of 										Spain):
    #
    # - Specify a passport number, drivers license number, or national
    #   identity card number
    #
    # `ES_IDENTIFICATION_TYPE`
    #
    # Valid values include the following:
    #
    # - `DNI_AND_NIF` (For Spanish contacts)
    # - `NIE` (For foreigners with legal residence)
    # - `OTHER` (For contacts outside of Spain)
    #
    # `ES_LEGAL_FORM`
    #
    # Valid values include the following:
    #
    # - `ASSOCIATION`
    # - `CENTRAL_GOVERNMENT_BODY`
    # - `CIVIL_SOCIETY`
    # - `COMMUNITY_OF_OWNERS`
    # - `COMMUNITY_PROPERTY`
    # - `CONSULATE`
    # - `COOPERATIVE`
    # - `DESIGNATION_OF_ORIGIN_SUPERVISORY_COUNCIL`
    # - `ECONOMIC_INTEREST_GROUP`
    # - `EMBASSY`
    # - `ENTITY_MANAGING_NATURAL_AREAS`
    # - `FARM_PARTNERSHIP`
    # - `FOUNDATION`
    # - `GENERAL_AND_LIMITED_PARTNERSHIP`
    # - `GENERAL_PARTNERSHIP`
    # - `INDIVIDUAL`
    # - `LIMITED_COMPANY`
    # - `LOCAL_AUTHORITY`
    # - `LOCAL_PUBLIC_ENTITY`
    # - `MUTUAL_INSURANCE_COMPANY`
    # - `NATIONAL_PUBLIC_ENTITY`
    # - `ORDER_OR_RELIGIOUS_INSTITUTION`
    # - `OTHERS (Only for contacts outside of Spain)`
    # - `POLITICAL_PARTY`
    # - `PROFESSIONAL_ASSOCIATION`
    # - `PUBLIC_LAW_ASSOCIATION`
    # - `PUBLIC_LIMITED_COMPANY`
    # - `REGIONAL_GOVERNMENT_BODY`
    # - `REGIONAL_PUBLIC_ENTITY`
    # - `SAVINGS_BANK`
    # - `SPANISH_OFFICE`
    # - `SPORTS_ASSOCIATION`
    # - `SPORTS_FEDERATION`
    # - `SPORTS_LIMITED_COMPANY`
    # - `TEMPORARY_ALLIANCE_OF_ENTERPRISES`
    # - `TRADE_UNION`
    # - `WORKER_OWNED_COMPANY`
    # - `WORKER_OWNED_LIMITED_COMPANY`
    #
    # .eu
    #
    # - `EU_COUNTRY_OF_CITIZENSHIP`
    #
    # .fi
    #
    # - `BIRTH_DATE_IN_YYYY_MM_DD`
    # - `FI_BUSINESS_NUMBER`
    # - `FI_ID_NUMBER`
    # - `FI_NATIONALITY` Valid values include the following: `FINNISH`
    # - `NOT_FINNISH`
    #
    # `FI_ORGANIZATION_TYPE`
    #
    # Valid values include the following:
    #
    # - `COMPANY`
    # - `CORPORATION`
    # - `GOVERNMENT`
    # - `INSTITUTION`
    # - `POLITICAL_PARTY`
    # - `PUBLIC_COMMUNITY`
    # - `TOWNSHIP`
    #
    # .it
    #
    # - `IT_NATIONALITY`
    # - `IT_PIN`
    # - `IT_REGISTRANT_ENTITY_TYPE` Valid values include the following:
    #   `FOREIGNERS`
    # - `FREELANCE_WORKERS` (Freelance workers and professionals)
    # - `ITALIAN_COMPANIES` (Italian companies and one-person companies)
    # - `NON_PROFIT_ORGANIZATIONS`
    # - `OTHER_SUBJECTS`
    # - `PUBLIC_ORGANIZATIONS`
    #
    # .ru
    #
    # - `BIRTH_DATE_IN_YYYY_MM_DD`
    # - `RU_PASSPORT_DATA`
    #
    # .se
    #
    # - `BIRTH_COUNTRY`
    # - `SE_ID_NUMBER`
    #
    # .sg
    #
    # - `SG_ID_NUMBER`
    #
    # .uk, .co.uk, .me.uk, and .org.uk
    #
    # - `UK_CONTACT_TYPE` Valid values include the following: `CRC` (UK
    #   Corporation by Royal Charter)
    # - `FCORP` (Non-UK Corporation)
    # - `FIND` (Non-UK Individual, representing self)
    # - `FOTHER` (Non-UK Entity that does not fit into any other category)
    # - `GOV` (UK Government Body)
    # - `IND` (UK Individual (representing self))
    # - `IP` (UK Industrial/Provident Registered Company)
    # - `LLP` (UK Limited Liability Partnership)
    # - `LTD` (UK Limited Company)
    # - `OTHER` (UK Entity that does not fit into any other category)
    # - `PLC` (UK Public Limited Company)
    # - `PTNR` (UK Partnership)
    # - `RCHAR` (UK Registered Charity)
    # - `SCH` (UK School)
    # - `STAT` (UK Statutory Body)
    # - `STRA` (UK Sole Trader)
    #
    # `UK_COMPANY_NUMBER`
    #
    # In addition, many TLDs require a `VAT_NUMBER`.
    member name : (AWS::Route53Domains::ExtraParamName | ::String), "Name", converter: AWS::Route53Domains::Converters::ExtraParamName, required: true

    # **Required.**
    # The value that corresponds with the name of an extra parameter.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::ExtraParamName, ExtraParamName,
    {DunsNumber, "DUNS_NUMBER", ""},
    {BrandNumber, "BRAND_NUMBER", ""},
    {BirthDepartment, "BIRTH_DEPARTMENT", ""},
    {BirthDateInYyyyMmDd, "BIRTH_DATE_IN_YYYY_MM_DD", ""},
    {BirthCountry, "BIRTH_COUNTRY", ""},
    {BirthCity, "BIRTH_CITY", ""},
    {DocumentNumber, "DOCUMENT_NUMBER", ""},
    {AuIdNumber, "AU_ID_NUMBER", ""},
    {AuIdType, "AU_ID_TYPE", ""},
    {CaLegalType, "CA_LEGAL_TYPE", ""},
    {CaBusinessEntityType, "CA_BUSINESS_ENTITY_TYPE", ""},
    {CaLegalRepresentative, "CA_LEGAL_REPRESENTATIVE", ""},
    {CaLegalRepresentativeCapacity, "CA_LEGAL_REPRESENTATIVE_CAPACITY", ""},
    {EsIdentification, "ES_IDENTIFICATION", ""},
    {EsIdentificationType, "ES_IDENTIFICATION_TYPE", ""},
    {EsLegalForm, "ES_LEGAL_FORM", ""},
    {FiBusinessNumber, "FI_BUSINESS_NUMBER", ""},
    {OnwerFiIdNumber, "FI_ID_NUMBER", ""},
    {FiNationality, "FI_NATIONALITY", ""},
    {FiOrganizationType, "FI_ORGANIZATION_TYPE", ""},
    {ItNationality, "IT_NATIONALITY", ""},
    {ItPin, "IT_PIN", ""},
    {ItRegistrantEntityType, "IT_REGISTRANT_ENTITY_TYPE", ""},
    {RuPassportData, "RU_PASSPORT_DATA", ""},
    {SeIdNumber, "SE_ID_NUMBER", ""},
    {SgIdNumber, "SG_ID_NUMBER", ""},
    {VatNumber, "VAT_NUMBER", ""},
    {UkContactType, "UK_CONTACT_TYPE", ""},
    {UkCompanyNumber, "UK_COMPANY_NUMBER", ""},
    {EuCountryOfCitizenship, "EU_COUNTRY_OF_CITIZENSHIP", ""},
    {AuPriorityToken, "AU_PRIORITY_TOKEN", ""},
    {AuEligibilityType, "AU_ELIGIBILITY_TYPE", ""},
    {AuPolicyReason, "AU_POLICY_REASON", ""},
    {AuRegistrantName, "AU_REGISTRANT_NAME", ""},
  )

  # Information for the filtering of a list of domains returned by
  # [ListDomains](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains__ListDomains.html).
  class FilterCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of the field which should be used for filtering the list of
    # domains.
    member name : (AWS::Route53Domains::ListDomainsAttributeName | ::String), "Name", converter: AWS::Route53Domains::Converters::ListDomainsAttributeName, required: true

    # **Required.**
    # The operator values for filtering domain names. The values can be:
    #
    # - `LE`: Less than, or equal to
    # - `GE`: Greater than, or equal to
    # - `BEGINS_WITH`: Begins with
    member operator : (AWS::Route53Domains::Operator | ::String), "Operator", converter: AWS::Route53Domains::Converters::Operator, required: true

    # **Required.**
    # An array of strings presenting values to compare. Only 1 item in the
    # list is 			currently supported.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  class GetContactReachabilityStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the domain for which you want to know whether the
    # registrant contact has 			confirmed that the email address is valid.
    member domain_name : ::String, "domainName"

    define_shape_methods
  end

  class GetContactReachabilityStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The domain name for which you requested the reachability status.
    member domain_name : ::String, "domainName"

    # Whether the registrant contact has responded. Values include the
    # following:
    #
    # PENDING
    #
    # We sent the confirmation email and haven't received a response yet.
    #
    # DONE
    #
    # We sent the email and got confirmation from the registrant contact.
    #
    # EXPIRED
    #
    # The time limit expired before the registrant contact responded.
    member status : (AWS::Route53Domains::ReachabilityStatus | ::String), "status", converter: AWS::Route53Domains::Converters::ReachabilityStatus

    define_shape_methods
  end

  # The GetDomainDetail request includes the following element.
  class GetDomainDetailRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to get detailed information
    # about.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The GetDomainDetail response includes the following elements.
  class GetDomainDetailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of a domain.
    member domain_name : ::String, "DomainName"

    # The name servers of the domain.
    member nameservers : ::Array(AWS::Route53Domains::Nameserver), "Nameservers"

    # Specifies whether the domain registration is set to renew
    # automatically.
    member auto_renew : ::Bool, "AutoRenew"

    # Provides details about the domain administrative contact.
    member admin_contact : AWS::Route53Domains::ContactDetail, "AdminContact"

    # Provides details about the domain registrant.
    member registrant_contact : AWS::Route53Domains::ContactDetail, "RegistrantContact"

    # Provides details about the domain technical contact.
    member tech_contact : AWS::Route53Domains::ContactDetail, "TechContact"

    # Specifies whether contact information is concealed from WHOIS queries.
    # If the value is 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If the value is `false`, WHOIS queries return the
    # 			information that you entered for the admin contact.
    member admin_privacy : ::Bool, "AdminPrivacy"

    # Specifies whether contact information is concealed from WHOIS queries.
    # If the value is 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If the value is `false`, WHOIS queries return the
    # 			information that you entered for the registrant contact (domain
    # owner).
    member registrant_privacy : ::Bool, "RegistrantPrivacy"

    # Specifies whether contact information is concealed from WHOIS queries.
    # If the value is 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If the value is `false`, WHOIS queries return the
    # 			information that you entered for the technical contact.
    member tech_privacy : ::Bool, "TechPrivacy"

    # Name of the registrar of the domain as identified in the registry.
    member registrar_name : ::String, "RegistrarName"

    # The fully qualified name of the WHOIS server that can answer the WHOIS
    # query for the 			domain.
    member who_is_server : ::String, "WhoIsServer"

    # Web address of the registrar.
    member registrar_url : ::String, "RegistrarUrl"

    # Email address to contact to report incorrect contact information for a
    # domain, to 			report that the domain is being used to send spam, to
    # report that someone is 			cybersquatting on a domain name, or report
    # some other type of abuse.
    member abuse_contact_email : ::String, "AbuseContactEmail"

    # Phone number for reporting abuse.
    member abuse_contact_phone : ::String, "AbuseContactPhone"

    # Reserved for future use.
    member registry_domain_id : ::String, "RegistryDomainId"

    # The date when the domain was created as found in the response to a
    # WHOIS query. The 			date and time is in Unix time format and
    # Coordinated Universal time (UTC).
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The last updated date of the domain as found in the response to a
    # WHOIS query. The 			date and time is in Unix time format and
    # Coordinated Universal time (UTC).
    member updated_date : ::Time, "UpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the registration for the domain is set to expire. The
    # date and time is 			in Unix time format and Coordinated Universal time
    # (UTC).
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Reserved for future use.
    member reseller : ::String, "Reseller"

    # Deprecated.
    member dns_sec : ::String, "DnsSec"

    # An array of domain name status codes, also known as Extensible
    # Provisioning Protocol 			(EPP) status codes.
    #
    # ICANN, the organization that maintains a central database of domain
    # names, has 			developed a set of domain name status codes that tell
    # you the status of a variety of 			operations on a domain name, for
    # example, registering a domain name, transferring a 			domain name to
    # another registrar, renewing the registration for a domain name, and so
    # 			on. All registrars use this same set of status codes.
    #
    # For a current list of domain name status codes and an explanation of
    # what each code 			means, go to the [ICANN
    # website](https://www.icann.org/) and search 			for `epp status codes`.
    # (Search on the ICANN website; web searches sometimes 			return an old
    # version of the document.)
    member status_list : ::Array(::String), "StatusList"

    # A complex type that contains information about the DNSSEC
    # configuration.
    member dnssec_keys : ::Array(AWS::Route53Domains::DnssecKey), "DnssecKeys"

    # Provides details about the domain billing contact.
    member billing_contact : AWS::Route53Domains::ContactDetail, "BillingContact"

    # Specifies whether contact information is concealed from WHOIS queries.
    # If the value is 		`true`, WHOIS ("who is") queries return contact
    # information either for 		Amazon Registrar or for our registrar
    # associate, 		Gandi. If the value is `false`, WHOIS queries return the
    # 		information that you entered for the billing contact.
    member billing_privacy : ::Bool, "BillingPrivacy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", nameservers="
      @nameservers.inspect(io)
      io << ", auto_renew="
      @auto_renew.inspect(io)
      io << ", admin_contact="
      io << "[REDACTED]"
      io << ", registrant_contact="
      io << "[REDACTED]"
      io << ", tech_contact="
      io << "[REDACTED]"
      io << ", admin_privacy="
      @admin_privacy.inspect(io)
      io << ", registrant_privacy="
      @registrant_privacy.inspect(io)
      io << ", tech_privacy="
      @tech_privacy.inspect(io)
      io << ", registrar_name="
      @registrar_name.inspect(io)
      io << ", who_is_server="
      @who_is_server.inspect(io)
      io << ", registrar_url="
      @registrar_url.inspect(io)
      io << ", abuse_contact_email="
      io << "[REDACTED]"
      io << ", abuse_contact_phone="
      io << "[REDACTED]"
      io << ", registry_domain_id="
      @registry_domain_id.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", updated_date="
      @updated_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", reseller="
      @reseller.inspect(io)
      io << ", dns_sec="
      @dns_sec.inspect(io)
      io << ", status_list="
      @status_list.inspect(io)
      io << ", dnssec_keys="
      @dnssec_keys.inspect(io)
      io << ", billing_contact="
      io << "[REDACTED]"
      io << ", billing_privacy="
      @billing_privacy.inspect(io)
      io << ">"
    end
  end

  # The GetDomainPrices request includes the following element.
  class GetDomainPricesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to get the prices for.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The GetDomainPrices response includes the following element.
  class GetDomainPricesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The registration, transfer, owner change, renewal, and restoration
    # prices for 			the specified domain.
    member domain_price : AWS::Route53Domains::DomainPrice, "DomainPrice"

    define_shape_methods
  end

  class GetDomainSuggestionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A domain name that you want to use as the basis for a list of possible
    # domain names. 			The top-level domain (TLD), such as .com, must be a
    # TLD that Route 53 supports. For a 			list of supported TLDs, see
    # [Domains that You Can 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # The domain name can contain only the following characters:
    #
    # - Letters a through z. Domain names are not case sensitive.
    # - Numbers 0 through 9.
    # - Hyphen (-). You can't specify a hyphen at the beginning or end of a
    #   label.
    # - Period (.) to separate the labels in the name, such as the `.` in
    #   `example.com`.
    #
    # Internationalized domain names are not supported for some top-level
    # domains. To 			determine whether the TLD that you want to use supports
    # internationalized domain names, 			see [Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html).
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The number of suggested domain names that you want Route 53 to return.
    # Specify a value 			between 1 and 50. Note that fewer than the
    # requested number might be returned.
    member suggestion_count : ::Int32, "SuggestionCount", required: true

    # **Required.**
    # If `OnlyAvailable` is `true`, Route 53 returns only domain names
    # 			that are available. If `OnlyAvailable` is `false`, Route 53
    # 			returns domain names without checking whether they're available to
    # be registered. To 			determine whether the domain is available, call
    # `checkDomainAvailability` for 			each suggestion.
    #
    # If `OnlyAvailable` is `false`, Route 53 does not return pricing
    # 			information for the suggested domain names.
    member only_available : ::Bool, "OnlyAvailable", required: true

    # If `true`, Route 53 returns only domain names that are priced at the
    # 			standard registration rate for their TLD. If `false`, Route 53
    # includes 			domain names with premium pricing in the suggestions list.
    # The default is 			`true`.
    member only_standard_prices : ::Bool, "OnlyStandardPrices"

    define_shape_methods
  end

  class GetDomainSuggestionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of possible domain names. If you specified `true` for
    # 				`OnlyAvailable` in the request, the list contains only domains
    # that are 			available for registration.
    member suggestions_list : ::Array(AWS::Route53Domains::DomainSuggestion), "SuggestionsList"

    define_shape_methods
  end

  # The
  # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
  # request includes the following element.
  class GetOperationDetailRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier for the operation for which you want to get the status.
    # Route 53 			returned the identifier in the response to the original
    # request.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods
  end

  # The GetOperationDetail response includes the following elements.
  class GetOperationDetailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier for the operation.
    member operation_id : ::String, "OperationId"

    # The current status of the requested operation in the system.
    member status : (AWS::Route53Domains::OperationStatus | ::String), "Status", converter: AWS::Route53Domains::Converters::OperationStatus

    # Detailed information on the status including possible errors.
    member message : ::String, "Message"

    # The name of a domain.
    member domain_name : ::String, "DomainName"

    # The type of operation that was requested.
    member type_ : (AWS::Route53Domains::OperationType | ::String), "Type", converter: AWS::Route53Domains::Converters::OperationType

    # The date when the request was submitted.
    member submitted_date : ::Time, "SubmittedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the operation was last updated.
    member last_updated_date : ::Time, "LastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # Lists any outstanding operations that require customer action. Valid
    # values 			are:
    #
    # - `PENDING_ACCEPTANCE`: The operation is waiting for acceptance from
    #   the account that is receiving the domain.
    # - `PENDING_CUSTOMER_ACTION`: The operation is waiting for customer
    #   action, for example, returning an email.
    # - `PENDING_AUTHORIZATION`: The operation is waiting for the form of
    #   authorization. For more information, see
    #   [ResendOperationAuthorization](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ResendOperationAuthorization.html).
    # - `PENDING_PAYMENT_VERIFICATION`: The operation is waiting for the
    #   payment method to validate.
    # - `PENDING_SUPPORT_CASE`: The operation includes a support case and is
    #   waiting for its resolution.
    member status_flag : (AWS::Route53Domains::StatusFlag | ::String), "StatusFlag", converter: AWS::Route53Domains::Converters::StatusFlag

    define_shape_methods
  end

  struct InvalidInputPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The requested item is not acceptable. For example, for an OperationId
    # it might refer 			to the ID of an operation that is already completed.
    # For a domain name, it might not be 			a valid domain name or belong to
    # the requester account.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested item is not acceptable. For example, for APIs that accept
  # a domain name, 			the request might specify a domain name that doesn't
  # belong to the account that 			submitted the request. For
  # `AcceptDomainTransferFromAnotherAwsAccount`, the 			password might be
  # invalid.
  class InvalidInput < ServiceError
    cbor_error InvalidInputPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::ListDomainsAttributeName, ListDomainsAttributeName,
    {DomainName, "DomainName", ""},
    {Expiry, "Expiry", ""},
  )

  # The ListDomains request includes the following elements.
  class ListDomainsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains information about the filters applied
    # during the 				`ListDomains` request. The filter conditions can
    # include domain name and 			domain expiration.
    member filter_conditions : ::Array(AWS::Route53Domains::FilterCondition), "FilterConditions"

    # A complex type that contains information about the requested ordering
    # of domains in 			the returned list.
    member sort_condition : AWS::Route53Domains::SortCondition, "SortCondition"

    # For an initial request for a list of domains, omit this element. If
    # the number of 			domains that are associated with the current Amazon
    # Web Services account is greater than 			the value that you specified
    # for `MaxItems`, you can use `Marker` 			to return additional domains.
    # Get the value of `NextPageMarker` from the 			previous response, and
    # submit another request that includes the value of 				`NextPageMarker`
    # in the `Marker` element.
    #
    # Constraints: The marker must match the value specified in the previous
    # request.
    member marker : ::String, "Marker"

    # Number of domains to be returned.
    #
    # Default: 20
    member max_items : ::Int32, "MaxItems"

    define_shape_methods
  end

  # The ListDomains response includes the following elements.
  class ListDomainsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of domains.
    member domains : ::Array(AWS::Route53Domains::DomainSummary), "Domains"

    # If there are more domains than you specified for `MaxItems` in the
    # request, 			submit another request and include the value of
    # `NextPageMarker` in the value 			of `Marker`.
    member next_page_marker : ::String, "NextPageMarker"

    define_shape_methods
  end

  # The ListOperations request includes the following elements.
  class ListOperationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional parameter that lets you get information about all the
    # operations that you 			submitted after a specified date and time.
    # Specify the date and time in Unix time format 			and Coordinated
    # Universal time (UTC).
    member submitted_since : ::Time, "SubmittedSince", converter: AWS::JSON::EpochSecondsConverter

    # For an initial request for a list of operations, omit this element. If
    # the number of 			operations that are not yet complete is greater than
    # the value that you specified for 				`MaxItems`, you can use `Marker`
    # to return additional 			operations. Get the value of `NextPageMarker`
    # from the previous response, and 			submit another request that
    # includes the value of `NextPageMarker` in the 				`Marker` element.
    member marker : ::String, "Marker"

    # Number of domains to be returned.
    #
    # Default: 20
    member max_items : ::Int32, "MaxItems"

    # The status of the operations.
    member status : ::Array((AWS::Route53Domains::OperationStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::Route53Domains::Converters::OperationStatus)

    # An arrays of the domains operation types.
    member type_ : ::Array((AWS::Route53Domains::OperationType | ::String)), "Type", converter: ::JSON::ArrayConverter(AWS::Route53Domains::Converters::OperationType)

    # The sort type for returned values.
    member sort_by : (AWS::Route53Domains::ListOperationsSortAttributeName | ::String), "SortBy", converter: AWS::Route53Domains::Converters::ListOperationsSortAttributeName

    # The sort order for returned values, either ascending or descending.
    member sort_order : (AWS::Route53Domains::SortOrder | ::String), "SortOrder", converter: AWS::Route53Domains::Converters::SortOrder

    define_shape_methods
  end

  # The ListOperations response includes the following elements.
  class ListOperationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists summaries of the operations.
    member operations : ::Array(AWS::Route53Domains::OperationSummary), "Operations"

    # If there are more operations than you specified for `MaxItems` in the
    # 			request, submit another request and include the value of
    # `NextPageMarker` in 			the value of `Marker`.
    member next_page_marker : ::String, "NextPageMarker"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::ListOperationsSortAttributeName, ListOperationsSortAttributeName,
    {SubmittedDate, "SubmittedDate", ""},
  )

  class ListPricesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The TLD for which you want to receive the pricing information. For
    # example. 				`.net`.
    #
    # If a `Tld` value is not provided, a list of prices for all TLDs
    # supported 			by Route 53 is returned.
    member tld : ::String, "Tld"

    # For an initial request for a list of prices, omit this element. If the
    # number of 			prices that are not yet complete is greater than the
    # value that you specified for 				`MaxItems`, you can use `Marker` to
    # return additional prices. 			Get the value of `NextPageMarker` from
    # the previous response, and submit 			another request that includes the
    # value of `NextPageMarker` in the 				`Marker` element.
    #
    # Used only for all TLDs. If you specify a TLD, don't specify a
    # 			`Marker`.
    member marker : ::String, "Marker"

    # Number of `Prices` to be returned.
    #
    # Used only for all TLDs. If you specify a TLD, don't specify a
    # 			`MaxItems`.
    member max_items : ::Int32, "MaxItems"

    define_shape_methods
  end

  class ListPricesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that includes all the pricing information. If you
    # specify a TLD, this 			array contains only the pricing for that TLD.
    member prices : ::Array(AWS::Route53Domains::DomainPrice), "Prices"

    # If there are more prices than you specified for `MaxItems` in the
    # request, 			submit another request and include the value of
    # `NextPageMarker` in the value 			of `Marker`.
    #
    # Used only for all TLDs. If you specify a TLD, don't specify a
    # 				`NextPageMarker`.
    member next_page_marker : ::String, "NextPageMarker"

    define_shape_methods
  end

  # The ListTagsForDomainRequest includes the following elements.
  class ListTagsForDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The domain for which you want to get a list of tags.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The ListTagsForDomain response includes the following elements.
  class ListTagsForDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of the tags that are associated with the specified domain.
    member tag_list : ::Array(AWS::Route53Domains::Tag), "TagList"

    define_shape_methods
  end

  # Name server includes the following elements.
  class Nameserver
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The fully qualified host name of the name server.
    #
    # Constraint: Maximum 255 characters
    member name : ::String, "Name", required: true

    # Glue IP address of a name server entry. Glue IP addresses are required
    # only when the 			name of the name server is a subdomain of the domain.
    # For example, if your domain is 			example.com and the name server for
    # the domain is ns.example.com, you need to specify 			the IP address
    # for ns.example.com.
    #
    # Constraints: The list can contain only one IPv4 and one IPv6 address.
    member glue_ips : ::Array(::String), "GlueIps"

    define_shape_methods
  end

  struct OperationLimitExceededPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of operations or jobs running exceeded the allowed
    # threshold for the 			account.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of operations or jobs running exceeded the allowed threshold
  # for the 			account.
  class OperationLimitExceeded < ServiceError
    cbor_error OperationLimitExceededPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::OperationStatus, OperationStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Error, "ERROR", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
  )

  # OperationSummary includes the following elements.
  class OperationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier returned to track the requested action.
    member operation_id : ::String, "OperationId"

    # The current status of the requested operation in the system.
    member status : (AWS::Route53Domains::OperationStatus | ::String), "Status", converter: AWS::Route53Domains::Converters::OperationStatus

    # Type of the action requested.
    member type_ : (AWS::Route53Domains::OperationType | ::String), "Type", converter: AWS::Route53Domains::Converters::OperationType

    # The date when the request was submitted.
    member submitted_date : ::Time, "SubmittedDate", converter: AWS::JSON::EpochSecondsConverter

    # Name of the domain.
    member domain_name : ::String, "DomainName"

    # Message about the operation.
    member message : ::String, "Message"

    # Automatically checks whether there are no outstanding operations on
    # domains that need 			customer attention.
    #
    # Valid values are:
    #
    # - `PENDING_ACCEPTANCE`: The operation is waiting for acceptance from
    #   the account that is receiving the domain.
    # - `PENDING_CUSTOMER_ACTION`: The operation is waiting for customer
    #   action, for example, returning an email.
    # - `PENDING_AUTHORIZATION`: The operation is waiting for the form of
    #   authorization. For more information, see
    #   [ResendOperationAuthorization](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ResendOperationAuthorization.html).
    # - `PENDING_PAYMENT_VERIFICATION`: The operation is waiting for the
    #   payment method to validate.
    # - `PENDING_SUPPORT_CASE`: The operation includes a support case and is
    #   waiting for its resolution.
    member status_flag : (AWS::Route53Domains::StatusFlag | ::String), "StatusFlag", converter: AWS::Route53Domains::Converters::StatusFlag

    # The date when the last change was made in Unix time format and
    # Coordinated Universal 			Time (UTC).
    member last_updated_date : ::Time, "LastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::OperationType, OperationType,
    {RegisterDomain, "REGISTER_DOMAIN", ""},
    {DeleteDomain, "DELETE_DOMAIN", ""},
    {TransferInDomain, "TRANSFER_IN_DOMAIN", ""},
    {UpdateDomainContact, "UPDATE_DOMAIN_CONTACT", ""},
    {UpdateNameserver, "UPDATE_NAMESERVER", ""},
    {ChangePrivacyProtection, "CHANGE_PRIVACY_PROTECTION", ""},
    {DomainLock, "DOMAIN_LOCK", ""},
    {EnableAutorenew, "ENABLE_AUTORENEW", ""},
    {DisableAutorenew, "DISABLE_AUTORENEW", ""},
    {AddDnssec, "ADD_DNSSEC", ""},
    {RemoveDnssec, "REMOVE_DNSSEC", ""},
    {ExpireDomain, "EXPIRE_DOMAIN", ""},
    {TransferOutDomain, "TRANSFER_OUT_DOMAIN", ""},
    {ChangeDomainOwner, "CHANGE_DOMAIN_OWNER", ""},
    {RenewDomain, "RENEW_DOMAIN", ""},
    {PushDomain, "PUSH_DOMAIN", ""},
    {InternalTransferOutDomain, "INTERNAL_TRANSFER_OUT_DOMAIN", ""},
    {InternalTransferInDomain, "INTERNAL_TRANSFER_IN_DOMAIN", ""},
    {ReleaseToGandi, "RELEASE_TO_GANDI", ""},
    {TransferOnRenew, "TRANSFER_ON_RENEW", ""},
    {RestoreDomain, "RESTORE_DOMAIN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::Operator, Operator,
    {Le, "LE", ""},
    {Ge, "GE", ""},
    {BeginsWith, "BEGINS_WITH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::PriceType, PriceType,
    {Standard, "STANDARD", ""},
    {RegistryPremium, "REGISTRY_PREMIUM", ""},
  )

  # Currency-specific price information.
  class PriceWithCurrency
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The price of a domain, in a specific currency.
    member price : ::Float64, "Price", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The currency specifier.
    member currency : ::String, "Currency", required: true

    # Indicates whether the domain has standard or premium pricing. A value
    # of 			`STANDARD` means the domain is priced at the regular rate for
    # its TLD. A 			value of `REGISTRY_PREMIUM` means the domain has
    # registry premium pricing, 			which may be different than the standard
    # rate.
    member price_type : (AWS::Route53Domains::PriceType | ::String), "PriceType", converter: AWS::Route53Domains::Converters::PriceType

    define_shape_methods
  end

  class PushDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # New IPS tag for the domain.
    member target : ::String, "Target", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::ReachabilityStatus, ReachabilityStatus,
    {Pending, "PENDING", ""},
    {Done, "DONE", ""},
    {Expired, "EXPIRED", ""},
  )

  # The RegisterDomain request includes the following elements.
  class RegisterDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The domain name that you want to register. The top-level domain (TLD),
    # such as .com, 			must be a TLD that Route 53 supports. For a list of
    # supported TLDs, see [Domains that You Can Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon 				Route 53 Developer Guide*.
    #
    # The domain name can contain only the following characters:
    #
    # - Letters a through z. Domain names are not case sensitive.
    # - Numbers 0 through 9.
    # - Hyphen (-). You can't specify a hyphen at the beginning or end of a
    #   label.
    # - Period (.) to separate the labels in the name, such as the `.` in
    #   `example.com`.
    #
    # Internationalized domain names are not supported for some top-level
    # domains. To 			determine whether the TLD that you want to use supports
    # internationalized domain names, 			see [Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html).
    # For more information, see [Formatting Internationalized Domain
    # Names](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DomainNameFormat.html#domain-name-format-idns).
    member domain_name : ::String, "DomainName", required: true

    # Reserved for future use.
    member idn_lang_code : ::String, "IdnLangCode"

    # **Required.**
    # The number of years that you want to register the domain for. Domains
    # are registered 			for a minimum of one year. The maximum period
    # depends on the top-level domain. For the 			range of valid values for
    # your domain, see [Domains that You Can 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # Default: 1
    member duration_in_years : ::Int32, "DurationInYears", required: true

    # Indicates whether the domain will be automatically renewed (`true`) or
    # not 				(`false`). Auto renewal only takes effect after the account is
    # 			charged.
    #
    # Default: `true`
    member auto_renew : ::Bool, "AutoRenew"

    # **Required.**
    # Provides detailed contact information. For information about the
    # values that you 			specify for each element, see
    # [ContactDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html).
    member admin_contact : AWS::Route53Domains::ContactDetail, "AdminContact", required: true

    # **Required.**
    # Provides detailed contact information. For information about the
    # values that you 			specify for each element, see
    # [ContactDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html).
    member registrant_contact : AWS::Route53Domains::ContactDetail, "RegistrantContact", required: true

    # **Required.**
    # Provides detailed contact information. For information about the
    # values that you 			specify for each element, see
    # [ContactDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html).
    member tech_contact : AWS::Route53Domains::ContactDetail, "TechContact", required: true

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the admin contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    #
    # Default: `true`
    member privacy_protect_admin_contact : ::Bool, "PrivacyProtectAdminContact"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the registrant contact (the domain
    # owner).
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    #
    # Default: `true`
    member privacy_protect_registrant_contact : ::Bool, "PrivacyProtectRegistrantContact"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the technical contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    #
    # Default: `true`
    member privacy_protect_tech_contact : ::Bool, "PrivacyProtectTechContact"

    # Provides detailed contact information. For information about the
    # values that you 			specify for each element, see
    # [ContactDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html).
    member billing_contact : AWS::Route53Domains::ContactDetail, "BillingContact"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 			`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the billing contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    member privacy_protect_billing_contact : ::Bool, "PrivacyProtectBillingContact"

    # Specifies the maximum price that you agree to pay to register the
    # domain name. This element is 			required if the domain has registry
    # premium pricing, and optional if the domain 			is priced at the
    # standard rate for its TLD. If you include it and the registration
    # 			price is more than `MaxPrice`, the request fails.
    member consent : AWS::Route53Domains::Consent, "Consent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", idn_lang_code="
      @idn_lang_code.inspect(io)
      io << ", duration_in_years="
      @duration_in_years.inspect(io)
      io << ", auto_renew="
      @auto_renew.inspect(io)
      io << ", admin_contact="
      io << "[REDACTED]"
      io << ", registrant_contact="
      io << "[REDACTED]"
      io << ", tech_contact="
      io << "[REDACTED]"
      io << ", privacy_protect_admin_contact="
      @privacy_protect_admin_contact.inspect(io)
      io << ", privacy_protect_registrant_contact="
      @privacy_protect_registrant_contact.inspect(io)
      io << ", privacy_protect_tech_contact="
      @privacy_protect_tech_contact.inspect(io)
      io << ", billing_contact="
      io << "[REDACTED]"
      io << ", privacy_protect_billing_contact="
      @privacy_protect_billing_contact.inspect(io)
      io << ", consent="
      @consent.inspect(io)
      io << ">"
    end
  end

  # The RegisterDomain response includes the following element.
  class RegisterDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # The RejectDomainTransferFromAnotherAwsAccount request includes the
  # following 			element.
  class RejectDomainTransferFromAnotherAwsAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that was specified when another Amazon Web
    # Services account 			submitted a
    # [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html)
    # request.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The RejectDomainTransferFromAnotherAwsAccount response includes the
  # following 			element.
  class RejectDomainTransferFromAnotherAwsAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier that `TransferDomainToAnotherAwsAccount` returned to
    # track 			the progress of the request. Because the transfer request was
    # rejected, the value is no 			longer valid, and you can't use
    # `GetOperationDetail` to query the operation 			status.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # A `RenewDomain` request includes the number of years that you want to
  # renew 			for and the current expiration year.
  class RenewDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to renew.
    member domain_name : ::String, "DomainName", required: true

    # The number of years that you want to renew the domain for. The maximum
    # number of years 			depends on the top-level domain. For the range of
    # valid values for your domain, see 				[Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # Default: 1
    member duration_in_years : ::Int32, "DurationInYears"

    # **Required.**
    # The year when the registration for the domain is set to expire. This
    # value must match 			the current expiration date for the domain.
    member current_expiry_year : ::Int32, "CurrentExpiryYear", required: true

    # Specifies the maximum price that you agree to pay to renew the domain
    # name. This element is 			required if the domain has registry premium
    # pricing, and optional if the domain 			is priced at the standard rate
    # for its TLD. If you include it and the renewal 			price is more than
    # `MaxPrice`, the request fails.
    member consent : AWS::Route53Domains::Consent, "Consent"

    define_shape_methods
  end

  class RenewDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class ResendContactReachabilityEmailRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the domain for which you want Route 53 to resend a
    # confirmation email to 			the registrant contact.
    member domain_name : ::String, "domainName"

    define_shape_methods
  end

  class ResendContactReachabilityEmailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The domain name for which you requested a confirmation email.
    member domain_name : ::String, "domainName"

    # The email address for the registrant contact at the time that we sent
    # the verification 			email.
    member email_address : ::String, "emailAddress"

    # `True` if the email address for the registrant contact has already
    # been 			verified, and `false` otherwise. If the email address has
    # already been 			verified, we don't send another confirmation email.
    member is_already_verified : ::Bool, "isAlreadyVerified"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", is_already_verified="
      @is_already_verified.inspect(io)
      io << ">"
    end
  end

  class ResendOperationAuthorizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Operation ID.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods
  end

  # A `RestoreDomain` request includes the name of the domain that you want
  # to 			restore and, optionally, the maximum price that you agree to pay.
  class RestoreDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to restore. The domain must have
    # been registered 			to the Amazon Web Services account that submits the
    # request.
    member domain_name : ::String, "DomainName", required: true

    # Specifies the maximum price that you agree to pay to restore the
    # domain name. This element is 			required if the domain has registry
    # premium pricing, and optional if the domain 			is priced at the
    # standard rate for its TLD. If you include it and the restoration
    # 			price is more than `MaxPrice`, the request fails.
    member consent : AWS::Route53Domains::Consent, "Consent"

    define_shape_methods
  end

  # The `RestoreDomain` response includes the following element.
  class RestoreDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # A request for the authorization code for the specified domain. To
  # transfer a domain to 			another registrar, you provide this value to the
  # new registrar.
  class RetrieveDomainAuthCodeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to get an authorization code for.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The RetrieveDomainAuthCode response includes the following element.
  class RetrieveDomainAuthCodeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The authorization code for the domain.
    member auth_code : ::String, "AuthCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information for sorting a list of domains.
  class SortCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Field to be used for sorting the list of domains. It can be either the
    # name or the 			expiration for a domain. Note that if `filterCondition`
    # is used in the same
    # 				[ListDomains](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains__ListDomains.html)
    # 			call, the field used for sorting has to be the same as the field
    # used for 			filtering.
    member name : (AWS::Route53Domains::ListDomainsAttributeName | ::String), "Name", converter: AWS::Route53Domains::Converters::ListDomainsAttributeName, required: true

    # **Required.**
    # The sort order for a list of domains. Either ascending (ASC) or
    # descending 			(DES).
    member sort_order : (AWS::Route53Domains::SortOrder | ::String), "SortOrder", converter: AWS::Route53Domains::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::StatusFlag, StatusFlag,
    {PendingAcceptance, "PENDING_ACCEPTANCE", ""},
    {PendingCustomerAction, "PENDING_CUSTOMER_ACTION", ""},
    {PendingAuthorization, "PENDING_AUTHORIZATION", ""},
    {PendingPaymentVerification, "PENDING_PAYMENT_VERIFICATION", ""},
    {PendingSupportCase, "PENDING_SUPPORT_CASE", ""},
  )

  struct TLDInMaintenancePayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The top-level domain is currently undergoing maintenance and the
    # request cannot be processed. Try again later.
    member message : ::String, "message"

    # The top-level domain that is currently undergoing maintenance.
    member tld : ::String, "tld"

    define_shape_methods
  end

  # The top-level domain is currently undergoing maintenance and the request
  # cannot be processed. Try again later.
  class TLDInMaintenance < ServiceError
    cbor_error TLDInMaintenancePayload, message: message
  end

  struct TLDRulesViolationPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The top-level domain does not support this operation.
    member message : ::String, "message"

    define_shape_methods
  end

  # The top-level domain does not support this operation.
  class TLDRulesViolation < ServiceError
    cbor_error TLDRulesViolationPayload, message: message
  end

  # Each tag includes the following elements.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The key (name) of a tag.
    #
    # Valid values: A-Z, a-z, 0-9, space, ".:/=+\-@"
    #
    # Constraints: Each key can be 1-128 characters long.
    member key : ::String, "Key"

    # The value of a tag.
    #
    # Valid values: A-Z, a-z, 0-9, space, ".:/=+\-@"
    #
    # Constraints: Each value can be 0-256 characters long.
    member value : ::String, "Value"

    define_shape_methods
  end

  # The TransferDomain request includes the following elements.
  class TransferDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to transfer to Route 53. The
    # top-level domain 			(TLD), such as .com, must be a TLD that Route 53
    # supports. For a list of supported TLDs, 			see [Domains that You Can
    # 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # The domain name can contain only the following characters:
    #
    # - Letters a through z. Domain names are not case sensitive.
    # - Numbers 0 through 9.
    # - Hyphen (-). You can't specify a hyphen at the beginning or end of a
    #   label.
    # - Period (.) to separate the labels in the name, such as the `.` in
    #   `example.com`.
    member domain_name : ::String, "DomainName", required: true

    # Reserved for future use.
    member idn_lang_code : ::String, "IdnLangCode"

    # Reserved for future use.
    #
    # Currently, the effect of a domain transfer on the registration period
    # varies by TLD. For information about how transferring a domain affects
    # the expiration date, see the Transfer Term column in the pricing
    # information at [Amazon Route 53
    # Pricing](http://aws.amazon.com/route53/pricing/).
    #
    # Default: 1
    member duration_in_years : ::Int32, "DurationInYears"

    # Contains details for the host and glue IP addresses.
    member nameservers : ::Array(AWS::Route53Domains::Nameserver), "Nameservers"

    # The authorization code for the domain. You get this value from the
    # current 			registrar.
    member auth_code : ::String, "AuthCode"

    # Indicates whether the domain will be automatically renewed (true) or
    # not (false). Auto 			renewal only takes effect after the account is
    # charged.
    #
    # Default: true
    member auto_renew : ::Bool, "AutoRenew"

    # **Required.**
    # Provides detailed contact information.
    member admin_contact : AWS::Route53Domains::ContactDetail, "AdminContact", required: true

    # **Required.**
    # Provides detailed contact information.
    member registrant_contact : AWS::Route53Domains::ContactDetail, "RegistrantContact", required: true

    # **Required.**
    # Provides detailed contact information.
    member tech_contact : AWS::Route53Domains::ContactDetail, "TechContact", required: true

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information for the 			registrar, the phrase "REDACTED FOR PRIVACY",
    # or "On behalf of 			owner.".
    #
    # **Note:**
    #
    # While some domains may allow different privacy settings per contact,
    # we recommend 				specifying the same privacy setting for all contacts.
    #
    # Default: `true`
    member privacy_protect_admin_contact : ::Bool, "PrivacyProtectAdminContact"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the registrant contact (domain
    # owner).
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    #
    # Default: `true`
    member privacy_protect_registrant_contact : ::Bool, "PrivacyProtectRegistrantContact"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the technical contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    #
    # Default: `true`
    member privacy_protect_tech_contact : ::Bool, "PrivacyProtectTechContact"

    # Provides detailed contact information.
    member billing_contact : AWS::Route53Domains::ContactDetail, "BillingContact"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 			`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the billing contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    member privacy_protect_billing_contact : ::Bool, "PrivacyProtectBillingContact"

    # Specifies the maximum price that you agree to pay to transfer the
    # domain name to Route 53. This element is 			required if the domain has
    # registry premium pricing, and optional if the domain 			is priced at
    # the standard rate for its TLD. If you include it and the transfer
    # 			price is more than `MaxPrice`, the request fails.
    member consent : AWS::Route53Domains::Consent, "Consent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", idn_lang_code="
      @idn_lang_code.inspect(io)
      io << ", duration_in_years="
      @duration_in_years.inspect(io)
      io << ", nameservers="
      @nameservers.inspect(io)
      io << ", auth_code="
      io << "[REDACTED]"
      io << ", auto_renew="
      @auto_renew.inspect(io)
      io << ", admin_contact="
      io << "[REDACTED]"
      io << ", registrant_contact="
      io << "[REDACTED]"
      io << ", tech_contact="
      io << "[REDACTED]"
      io << ", privacy_protect_admin_contact="
      @privacy_protect_admin_contact.inspect(io)
      io << ", privacy_protect_registrant_contact="
      @privacy_protect_registrant_contact.inspect(io)
      io << ", privacy_protect_tech_contact="
      @privacy_protect_tech_contact.inspect(io)
      io << ", billing_contact="
      io << "[REDACTED]"
      io << ", privacy_protect_billing_contact="
      @privacy_protect_billing_contact.inspect(io)
      io << ", consent="
      @consent.inspect(io)
      io << ">"
    end
  end

  # The TransferDomain response includes the following element.
  class TransferDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # The TransferDomainToAnotherAwsAccount request includes the following
  # elements.
  class TransferDomainToAnotherAwsAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to transfer from the current
    # Amazon Web Services account to another account.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The account ID of the Amazon Web Services account that you want to
    # transfer the domain 			to, for example, `111122223333`.
    member account_id : ::String, "AccountId", required: true

    define_shape_methods
  end

  # The `TransferDomainToAnotherAwsAccount` response includes the following
  # 			elements.
  class TransferDomainToAnotherAwsAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    # To finish transferring a domain to another Amazon Web Services
    # account, the account 			that the domain is being transferred to must
    # submit an
    # [AcceptDomainTransferFromAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_AcceptDomainTransferFromAnotherAwsAccount.html)
    # request. The request must include 			the value of the `Password`
    # element that was returned in the
    # 				`TransferDomainToAnotherAwsAccount` response.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " operation_id="
      @operation_id.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Whether the domain name can be transferred to Route 53.
  #
  # **Note:**
  #
  # You can transfer only domains that have a value of `TRANSFERABLE` or
  # 					`Transferable`.
  #
  # Valid values:
  #
  # TRANSFERABLE
  #
  # The domain name can be transferred to Route 53.
  #
  # UNTRANSFERRABLE
  #
  # The domain name can't be transferred to Route 53.
  #
  # DONT_KNOW
  #
  # The TLD registry didn't reply with a definitive answer about whether the
  # 						domain name can be transferred. Route 53 can return this response
  # for a 						variety of reasons, for example, the registry is performing
  # maintenance. Try 						again later.
  #
  # PENDING
  #
  # The TLD registry didn't return a response in the expected amount of
  # time. 						When the response is delayed, it usually takes just a few
  # extra seconds. You 						can resubmit the request immediately.
  #
  # DOMAIN_IN_OWN_ACCOUNT
  #
  # The domain already exists in the current Amazon Web Services account.
  #
  # DOMAIN_IN_ANOTHER_ACCOUNT
  #
  # The domain exists in another Amazon Web Services account.
  #
  # PREMIUM_DOMAIN
  #
  # Premium domain transfer is not supported.
  ::AWS::Core.define_aws_enum(::AWS::Route53Domains::Transferable, Transferable,
    {Transferable, "TRANSFERABLE", ""},
    {Untransferable, "UNTRANSFERABLE", ""},
    {DontKnow, "DONT_KNOW", ""},
    {DomainInOwnAccount, "DOMAIN_IN_OWN_ACCOUNT", ""},
    {DomainInAnotherAccount, "DOMAIN_IN_ANOTHER_ACCOUNT", ""},
    {PremiumDomain, "PREMIUM_DOMAIN", ""},
    {Pending, "PENDING", ""},
  )

  struct UnsupportedTLDPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Route 53 does not support this top-level domain (TLD).
    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon Route 53 does not support this top-level domain (TLD).
  class UnsupportedTLD < ServiceError
    cbor_error UnsupportedTLDPayload, message: message
  end

  # The UpdateDomainContactPrivacy request includes the following elements.
  class UpdateDomainContactPrivacyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to update the privacy setting
    # for.
    member domain_name : ::String, "DomainName", required: true

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 			`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the admin contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    member admin_privacy : ::Bool, "AdminPrivacy"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 			`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the registrant contact (domain
    # owner).
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    member registrant_privacy : ::Bool, "RegistrantPrivacy"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 				`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the technical contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    member tech_privacy : ::Bool, "TechPrivacy"

    # Whether you want to conceal contact information from WHOIS queries. If
    # you specify 			`true`, WHOIS ("who is") queries return contact
    # information either for 			Amazon Registrar or for our registrar
    # associate, 			Gandi. If you specify `false`, WHOIS queries return the
    # 			information that you entered for the billing contact.
    #
    # **Note:**
    #
    # You must specify the same privacy setting for the administrative,
    # billing, registrant, and 				technical contacts.
    member billing_privacy : ::Bool, "BillingPrivacy"

    define_shape_methods
  end

  # The UpdateDomainContactPrivacy response includes the following element.
  class UpdateDomainContactPrivacyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To use this ID to
    # query the 			operation status, use GetOperationDetail.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # The UpdateDomainContact request includes the following elements.
  class UpdateDomainContactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to update contact information
    # for.
    member domain_name : ::String, "DomainName", required: true

    # Provides detailed contact information.
    member admin_contact : AWS::Route53Domains::ContactDetail, "AdminContact"

    # Provides detailed contact information.
    member registrant_contact : AWS::Route53Domains::ContactDetail, "RegistrantContact"

    # Provides detailed contact information.
    member tech_contact : AWS::Route53Domains::ContactDetail, "TechContact"

    # The maximum amount that you agree to pay for the owner change.
    # Required if the domain is not free (consent price is more than USD
    # $0.00).
    member consent : AWS::Route53Domains::Consent, "Consent"

    # Provides detailed contact information.
    member billing_contact : AWS::Route53Domains::ContactDetail, "BillingContact"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", admin_contact="
      io << "[REDACTED]"
      io << ", registrant_contact="
      io << "[REDACTED]"
      io << ", tech_contact="
      io << "[REDACTED]"
      io << ", consent="
      @consent.inspect(io)
      io << ", billing_contact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The UpdateDomainContact response includes the following element.
  class UpdateDomainContactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # Replaces the current set of name servers for the domain with the
  # specified set of name 			servers. If you use Amazon Route 53 as your DNS
  # service, specify the four name servers 			in the delegation set for the
  # hosted zone for the domain.
  #
  # If successful, this operation returns an operation ID that you can use
  # to track the 			progress and completion of the action. If the request is
  # not completed successfully, the 			domain registrant will be notified by
  # email.
  class UpdateDomainNameserversRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain that you want to change name servers for.
    member domain_name : ::String, "DomainName", required: true

    # **Deprecated.**
    #
    # The authorization key for .fi domains
    member fi_auth_key : ::String, "FIAuthKey"

    # **Required.**
    # A list of new name servers for the domain.
    member nameservers : ::Array(AWS::Route53Domains::Nameserver), "Nameservers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", fi_auth_key="
      io << "[REDACTED]"
      io << ", nameservers="
      @nameservers.inspect(io)
      io << ">"
    end
  end

  # The UpdateDomainNameservers response includes the following element.
  class UpdateDomainNameserversResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier for tracking the progress of the request. To query the
    # operation status, 			use
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # The UpdateTagsForDomainRequest includes the following elements.
  class UpdateTagsForDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The domain for which you want to add or update tags.
    member domain_name : ::String, "DomainName", required: true

    # A list of the tag keys and values that you want to add or update. If
    # you specify a key 			that already exists, the corresponding value will
    # be replaced.
    member tags_to_update : ::Array(AWS::Route53Domains::Tag), "TagsToUpdate"

    define_shape_methods
  end

  class UpdateTagsForDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The ViewBilling request includes the following elements.
  class ViewBillingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The beginning date and time for the time period for which you want a
    # list of billing 			records. Specify the date and time in Unix time
    # format and Coordinated Universal time 			(UTC).
    member start : ::Time, "Start", converter: AWS::JSON::EpochSecondsConverter

    # The end date and time for the time period for which you want a list of
    # billing 			records. Specify the date and time in Unix time format and
    # Coordinated Universal time 			(UTC).
    member end_ : ::Time, "End", converter: AWS::JSON::EpochSecondsConverter

    # For an initial request for a list of billing records, omit this
    # element. If the number 			of billing records that are associated with
    # the current Amazon Web Services account 			during the specified period
    # is greater than the value that you specified for 				`MaxItems`, you
    # can use `Marker` to return additional billing 			records. Get the
    # value of `NextPageMarker` from the previous response, and 			submit
    # another request that includes the value of `NextPageMarker` in the
    # 				`Marker` element.
    #
    # Constraints: The marker must match the value of `NextPageMarker` that
    # was 			returned in the previous response.
    member marker : ::String, "Marker"

    # The number of billing records to be returned.
    #
    # Default: 20
    member max_items : ::Int32, "MaxItems"

    define_shape_methods
  end

  # The ViewBilling response includes the following elements.
  class ViewBillingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If there are more billing records than you specified for `MaxItems` in
    # the 			request, submit another request and include the value of
    # `NextPageMarker` in 			the value of `Marker`.
    member next_page_marker : ::String, "NextPageMarker"

    # A summary of billing records.
    member billing_records : ::Array(AWS::Route53Domains::BillingRecord), "BillingRecords"

    define_shape_methods
  end
end
