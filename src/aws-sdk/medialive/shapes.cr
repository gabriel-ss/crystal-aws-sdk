require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaLive
  # Aac Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacCodingMode, AacCodingMode,
    {AdReceiverMix, "AD_RECEIVER_MIX", ""},
    {CodingMode10, "CODING_MODE_1_0", ""},
    {CodingMode11, "CODING_MODE_1_1", ""},
    {CodingMode20, "CODING_MODE_2_0", ""},
    {CodingMode51, "CODING_MODE_5_1", ""},
  )

  # Aac Input Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacInputType, AacInputType,
    {BroadcasterMixedAd, "BROADCASTER_MIXED_AD", ""},
    {Normal, "NORMAL", ""},
  )

  # Aac Profile
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacProfile, AacProfile,
    {Hev1, "HEV1", ""},
    {Hev2, "HEV2", ""},
    {Lc, "LC", ""},
  )

  # Aac Rate Control Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacRateControlMode, AacRateControlMode,
    {Cbr, "CBR", ""},
    {Vbr, "VBR", ""},
  )

  # Aac Raw Format
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacRawFormat, AacRawFormat,
    {LatmLoas, "LATM_LOAS", ""},
    {None, "NONE", ""},
  )

  # Aac Settings
  class AacSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Average bitrate in bits/second. Valid values depend on rate control
    # mode and profile.
    member bitrate : ::Float64, "bitrate", converter: AWS::JSON::Float64Converter

    # Mono, Stereo, or 5.1 channel layout. Valid values depend on rate
    # control mode and profile. The adReceiverMix setting receives a stereo
    # description plus control track and emits a mono AAC encode of the
    # description track, with control data emitted in the PES header as per
    # ETSI TS 101 154 Annex E.
    member coding_mode : (AWS::MediaLive::AacCodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::AacCodingMode

    # Set to "broadcasterMixedAd" when input contains pre-mixed main audio +
    # AD (narration) as a stereo pair. The Audio Type field (audioType) will
    # be set to 3, which signals to downstream systems that this stream
    # contains "broadcaster mixed AD". Note that the input received by the
    # encoder must contain pre-mixed audio; the encoder does not perform the
    # mixing. The values in audioTypeControl and audioType (in
    # AudioDescription) are ignored when set to broadcasterMixedAd.
    #
    # Leave set to "normal" when input does not contain pre-mixed audio +
    # AD.
    member input_type : (AWS::MediaLive::AacInputType | ::String), "inputType", converter: AWS::MediaLive::Converters::AacInputType

    # AAC Profile.
    member profile : (AWS::MediaLive::AacProfile | ::String), "profile", converter: AWS::MediaLive::Converters::AacProfile

    # Rate Control Mode.
    member rate_control_mode : (AWS::MediaLive::AacRateControlMode | ::String), "rateControlMode", converter: AWS::MediaLive::Converters::AacRateControlMode

    # Sets LATM / LOAS AAC output for raw containers.
    member raw_format : (AWS::MediaLive::AacRawFormat | ::String), "rawFormat", converter: AWS::MediaLive::Converters::AacRawFormat

    # Sample rate in Hz. Valid values depend on rate control mode and
    # profile.
    member sample_rate : ::Float64, "sampleRate", converter: AWS::JSON::Float64Converter

    # Use MPEG-2 AAC audio instead of MPEG-4 AAC audio for raw or MPEG-2
    # Transport Stream containers.
    member spec : (AWS::MediaLive::AacSpec | ::String), "spec", converter: AWS::MediaLive::Converters::AacSpec

    # VBR Quality Level - Only used if rateControlMode is VBR.
    member vbr_quality : (AWS::MediaLive::AacVbrQuality | ::String), "vbrQuality", converter: AWS::MediaLive::Converters::AacVbrQuality

    define_shape_methods
  end

  # Aac Spec
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacSpec, AacSpec,
    {Mpeg2, "MPEG2", ""},
    {Mpeg4, "MPEG4", ""},
  )

  # Aac Vbr Quality
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AacVbrQuality, AacVbrQuality,
    {High, "HIGH", ""},
    {Low, "LOW", ""},
    {MediumHigh, "MEDIUM_HIGH", ""},
    {MediumLow, "MEDIUM_LOW", ""},
  )

  # Ab Watermarker Id Length
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AbWatermarkerIdLength, AbWatermarkerIdLength,
    {Id2048, "ID_2048", ""},
    {Id512, "ID_512", ""},
  )

  # Choose this profile when watermark robustness and detectability are your
  # top priority. Provides direct control over embedding strength (PSNR) and
  # frequency.
  class AbWatermarkingCustomProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The frequency at which watermarks will be embedded When frequencyMode
    # is milliseconds, this field represents milliseconds When frequencyMode
    # is frames or periodical, this field represents a frame count When
    # frequencyMode is none, watermarking is disabled and this field will
    # have no effect See the documentation for frequencyMode for more detail
    # about how these values are used. It is recommended that this setting
    # results in at least one watermarked frame per GOP.
    member embedding_frequency : ::Float64, "embeddingFrequency", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The number of frames after scene-cut to embed the watermark. Set to -1
    # to disable watermarking by scene-cut detection.
    member scene_cut : ::Float64, "sceneCut", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The target PSNR of the watermarked frame
    member target_psnr : ::Float64, "targetPsnr", converter: AWS::JSON::Float64Converter, required: true

    # The frequency mode to use with the embeddingFrequency and
    # initialOffset parameters. Default is milliseconds. 'none' - Periodic
    # watermarking is disabled 'periodical' - The embeddingFrequency
    # parameter specifies a regular distance (in frames) between embedded
    # watermarks. It guarantees that each Nth frame is watermarked 'frames'
    # - The embeddingFrequency parameter specifies the maximum interval
    # between embedded watermarks in frames. At least one frame will be
    # watermarked during the specified period. 'milliseconds' - The
    # embeddingFrequency parameter specifies the maximum interval between
    # embedded watermarks in milliseconds. At least one frame will be
    # watermarked during the specified period.
    member frequency_mode : (AWS::MediaLive::AbWatermarkingFrequencyMode | ::String), "frequencyMode", converter: AWS::MediaLive::Converters::AbWatermarkingFrequencyMode

    # The initial offset for the first embedded watermark (in frames). This
    # parameter is used for periodic watermarking only when frequencyMode is
    # either "periodical" or "frames". The offset value cannot exceed the
    # value of the embeddingFrequency parameter. Set this parameter to -1 if
    # there are no particular preferences.
    member initial_offset : ::Int32, "initialOffset"

    define_shape_methods
  end

  # The frequency mode for watermark embedding. Controls how
  # embedding_frequency and initial_offset parameters are interpreted.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AbWatermarkingFrequencyMode, AbWatermarkingFrequencyMode,
    {Frames, "FRAMES", ""},
    {Milliseconds, "MILLISECONDS", ""},
    {None, "NONE", ""},
    {Periodical, "PERIODICAL", ""},
  )

  # Ab Watermarking Profile
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AbWatermarkingProfile, AbWatermarkingProfile,
    {Camcording, "CAMCORDING", ""},
    {Custom, "CUSTOM", ""},
    {Default, "DEFAULT", ""},
    {Hq, "HQ", ""},
    {Mezzanine, "MEZZANINE", ""},
    {Robust, "ROBUST", ""},
    {Vmask, "VMASK", ""},
  )

  # Preset for the visibility mask mode.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AbWatermarkingVmaskPreset, AbWatermarkingVmaskPreset,
    {Custom, "CUSTOM", ""},
    {Light, "LIGHT", ""},
    {Medium, "MEDIUM", ""},
    {Strong, "STRONG", ""},
  )

  # Choose this profile when preserving video fidelity is your top priority.
  # Offers content-aware watermark placement with fine-grained control over
  # visibility.
  class AbWatermarkingVmaskProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The frequency at which watermarks will be embedded When frequencyMode
    # is milliseconds, this field represents milliseconds When frequencyMode
    # is frames or periodical, this field represents a frame count When
    # frequencyMode is none, watermarking is disabled and this field will
    # have no effect See the documentation for frequencyMode for more detail
    # about how these values are used. It is recommended that this setting
    # results in at least one watermarked frame per GOP.
    member embedding_frequency : ::Float64, "embeddingFrequency", converter: AWS::JSON::Float64Converter, required: true

    # The frequency mode to use with the embeddingFrequency and
    # initialOffset parameters. Default is milliseconds. 'none' - Periodic
    # watermarking is disabled 'periodical' - The embeddingFrequency
    # parameter specifies a regular distance (in frames) between embedded
    # watermarks. It guarantees that each Nth frame is watermarked 'frames'
    # - The embeddingFrequency parameter specifies the maximum interval
    # between embedded watermarks in frames. At least one frame will be
    # watermarked during the specified period. 'milliseconds' - The
    # embeddingFrequency parameter specifies the maximum interval between
    # embedded watermarks in milliseconds. At least one frame will be
    # watermarked during the specified period.
    member frequency_mode : (AWS::MediaLive::AbWatermarkingFrequencyMode | ::String), "frequencyMode", converter: AWS::MediaLive::Converters::AbWatermarkingFrequencyMode

    # The initial offset for the first embedded watermark (in frames). This
    # parameter is used for periodic watermarking only when frequencyMode is
    # either "periodical" or "frames". The offset value cannot exceed the
    # value of the embeddingFrequency parameter. Set this parameter to -1 if
    # there are no particular preferences.
    member initial_offset : ::Int32, "initialOffset"

    # **Required.**
    # The visibility mask preset. When set to "custom", the psnrLf, psnrHf,
    # and strength values are used directly. Other presets use predefined
    # PSNR and strength values.
    member preset : (AWS::MediaLive::AbWatermarkingVmaskPreset | ::String), "preset", converter: AWS::MediaLive::Converters::AbWatermarkingVmaskPreset, required: true

    # The base PSNR value for high-frequency embedding. Controls watermark
    # strength in textured/detailed areas of the frame. This value is
    # required when preset is set to "custom"
    member psnr_hf : ::Float64, "psnrHf", converter: AWS::JSON::Float64Converter

    # The base PSNR value for low-frequency embedding. Controls watermark
    # strength in smooth/flat areas of the frame. This value is required
    # when preset is set to "custom"
    member psnr_lf : ::Float64, "psnrLf", converter: AWS::JSON::Float64Converter

    # **Required.**
    # The number of frames after scene-cut to embed the watermark. Set to -1
    # to disable watermarking by scene-cut detection.
    member scene_cut : ::Float64, "sceneCut", converter: AWS::JSON::Float64Converter, required: true

    # The visibility mask strength. Higher values provide stronger masking
    # of the watermark in visually sensitive regions. This value is required
    # when preset is set to "custom"
    member strength : ::Float64, "strength", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Ac3 Attenuation Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac3AttenuationControl, Ac3AttenuationControl,
    {Attenuate3Db, "ATTENUATE_3_DB", ""},
    {None, "NONE", ""},
  )

  # Ac3 Bitstream Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac3BitstreamMode, Ac3BitstreamMode,
    {Commentary, "COMMENTARY", ""},
    {CompleteMain, "COMPLETE_MAIN", ""},
    {Dialogue, "DIALOGUE", ""},
    {Emergency, "EMERGENCY", ""},
    {HearingImpaired, "HEARING_IMPAIRED", ""},
    {MusicAndEffects, "MUSIC_AND_EFFECTS", ""},
    {VisuallyImpaired, "VISUALLY_IMPAIRED", ""},
    {VoiceOver, "VOICE_OVER", ""},
  )

  # Ac3 Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac3CodingMode, Ac3CodingMode,
    {CodingMode10, "CODING_MODE_1_0", ""},
    {CodingMode11, "CODING_MODE_1_1", ""},
    {CodingMode20, "CODING_MODE_2_0", ""},
    {CodingMode32Lfe, "CODING_MODE_3_2_LFE", ""},
  )

  # Ac3 Drc Profile
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac3DrcProfile, Ac3DrcProfile,
    {FilmStandard, "FILM_STANDARD", ""},
    {None, "NONE", ""},
  )

  # Ac3 Lfe Filter
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac3LfeFilter, Ac3LfeFilter,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Ac3 Metadata Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac3MetadataControl, Ac3MetadataControl,
    {FollowInput, "FOLLOW_INPUT", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
  )

  # Ac3 Settings
  class Ac3Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Average bitrate in bits/second. Valid bitrates depend on the coding
    # mode.
    member bitrate : ::Float64, "bitrate", converter: AWS::JSON::Float64Converter

    # Specifies the bitstream mode (bsmod) for the emitted AC-3 stream. See
    # ATSC A/52-2012 for background on these values.
    member bitstream_mode : (AWS::MediaLive::Ac3BitstreamMode | ::String), "bitstreamMode", converter: AWS::MediaLive::Converters::Ac3BitstreamMode

    # Dolby Digital coding mode. Determines number of channels.
    member coding_mode : (AWS::MediaLive::Ac3CodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::Ac3CodingMode

    # Sets the dialnorm for the output. If excluded and input audio is Dolby
    # Digital, dialnorm will be passed through.
    member dialnorm : ::Int32, "dialnorm"

    # If set to filmStandard, adds dynamic range compression signaling to
    # the output bitstream as defined in the Dolby Digital specification.
    member drc_profile : (AWS::MediaLive::Ac3DrcProfile | ::String), "drcProfile", converter: AWS::MediaLive::Converters::Ac3DrcProfile

    # When set to enabled, applies a 120Hz lowpass filter to the LFE channel
    # prior to encoding. Only valid in codingMode32Lfe mode.
    member lfe_filter : (AWS::MediaLive::Ac3LfeFilter | ::String), "lfeFilter", converter: AWS::MediaLive::Converters::Ac3LfeFilter

    # When set to "followInput", encoder metadata will be sourced from the
    # DD, DD+, or DolbyE decoder that supplied this audio data. If audio was
    # not supplied from one of these streams, then the static metadata
    # settings will be used.
    member metadata_control : (AWS::MediaLive::Ac3MetadataControl | ::String), "metadataControl", converter: AWS::MediaLive::Converters::Ac3MetadataControl

    # Applies a 3 dB attenuation to the surround channels. Applies only when
    # the coding mode parameter is CODING_MODE_3_2_LFE.
    member attenuation_control : (AWS::MediaLive::Ac3AttenuationControl | ::String), "attenuationControl", converter: AWS::MediaLive::Converters::Ac3AttenuationControl

    define_shape_methods
  end

  # The bed of an AC-4 presentation: the channel-based audio the program is
  # built on. Its coding mode sets the number and arrangement of channels,
  # and its bitstream mode indicates the audio service the program carries.
  class Ac4Bed
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bitstream mode, which indicates the audio service the program
    # carries, such as a complete main program.
    member bitstream_mode : (AWS::MediaLive::Ac4BitstreamMode | ::String), "bitstreamMode", converter: AWS::MediaLive::Converters::Ac4BitstreamMode

    # AC-4 coding mode. Determines the number of output channels.
    member coding_mode : (AWS::MediaLive::Ac4CodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::Ac4CodingMode

    define_shape_methods
  end

  # Ac4 Bitstream Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4BitstreamMode, Ac4BitstreamMode,
    {CompleteMain, "COMPLETE_MAIN", ""},
    {Emergency, "EMERGENCY", ""},
  )

  # Ac4 Center Mix Level
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4CenterMixLevel, Ac4CenterMixLevel,
    {Auto, "AUTO", ""},
    {Level00, "LEVEL_0_0", ""},
    {LevelMinus15, "LEVEL_MINUS_1_5", ""},
    {LevelMinus30, "LEVEL_MINUS_3_0", ""},
    {LevelMinus45, "LEVEL_MINUS_4_5", ""},
    {LevelMinus60, "LEVEL_MINUS_6_0", ""},
    {LevelPlus15, "LEVEL_PLUS_1_5", ""},
    {LevelPlus30, "LEVEL_PLUS_3_0", ""},
  )

  # Ac4 Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4CodingMode, Ac4CodingMode,
    {CodingMode20, "CODING_MODE_2_0", ""},
    {CodingMode51, "CODING_MODE_5_1", ""},
    {CodingMode514, "CODING_MODE_5_1_4", ""},
  )

  # Ac4 Drc Profile
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4DrcProfile, Ac4DrcProfile,
    {Auto, "AUTO", ""},
    {FilmLight, "FILM_LIGHT", ""},
    {FilmStandard, "FILM_STANDARD", ""},
    {MusicLight, "MUSIC_LIGHT", ""},
    {MusicStandard, "MUSIC_STANDARD", ""},
    {None, "NONE", ""},
    {Speech, "SPEECH", ""},
  )

  # Ac4 Height Downmix Gain
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4HeightDownmixGain, Ac4HeightDownmixGain,
    {Auto, "AUTO", ""},
    {Gain00, "GAIN_0_0", ""},
    {GainMinus120, "GAIN_MINUS_12_0", ""},
    {GainMinus15, "GAIN_MINUS_1_5", ""},
    {GainMinus30, "GAIN_MINUS_3_0", ""},
    {GainMinus45, "GAIN_MINUS_4_5", ""},
    {GainMinus60, "GAIN_MINUS_6_0", ""},
    {GainMinus90, "GAIN_MINUS_9_0", ""},
    {GainMinusInf, "GAIN_MINUS_INF", ""},
  )

  # Ac4 Height Downmix Target
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4HeightDownmixTarget, Ac4HeightDownmixTarget,
    {Auto, "AUTO", ""},
    {Front, "FRONT", ""},
    {FrontAndSurround, "FRONT_AND_SURROUND", ""},
    {Surround, "SURROUND", ""},
  )

  # A single AC-4 presentation: a complete audio program that a playback
  # device renders, built on a bed.
  class Ac4Presentation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bed (channel program) this presentation selects for playback.
    member bed : AWS::MediaLive::Ac4Bed, "bed"

    # The presentation name.
    member name : ::String, "name"

    define_shape_methods
  end

  # Ac4 Settings
  class Ac4Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Average bitrate in bits/second. A single bitrate is shared across all
    # presentations and must be valid for each presentation's coding mode.
    # Leave blank to use the default bitrate for your configuration.
    member bitrate : ::Float64, "bitrate", converter: AWS::JSON::Float64Converter

    # Maximum gain that a decoder may apply for dialogue enhancement, in dB.
    member dialogue_enhancement_max_gain : ::Float64, "dialogueEnhancementMaxGain", converter: AWS::JSON::Float64Converter

    # Dolby dynamic range compression profile presented to flat-panel-TV
    # playback devices.
    member dynamic_range_compression_flat_panel_tv : (AWS::MediaLive::Ac4DrcProfile | ::String), "dynamicRangeCompressionFlatPanelTv", converter: AWS::MediaLive::Converters::Ac4DrcProfile

    # Dolby dynamic range compression profile presented to home-theater
    # playback devices.
    member dynamic_range_compression_home_theater : (AWS::MediaLive::Ac4DrcProfile | ::String), "dynamicRangeCompressionHomeTheater", converter: AWS::MediaLive::Converters::Ac4DrcProfile

    # Dolby dynamic range compression profile presented to
    # portable-headphone playback devices.
    member dynamic_range_compression_portable_headphones : (AWS::MediaLive::Ac4DrcProfile | ::String), "dynamicRangeCompressionPortableHeadphones", converter: AWS::MediaLive::Converters::Ac4DrcProfile

    # Dolby dynamic range compression profile presented to portable-speaker
    # playback devices.
    member dynamic_range_compression_portable_speakers : (AWS::MediaLive::Ac4DrcProfile | ::String), "dynamicRangeCompressionPortableSpeakers", converter: AWS::MediaLive::Converters::Ac4DrcProfile

    # Attenuation applied to the height channels when they are folded down,
    # in dB.
    member height_downmix_gain : (AWS::MediaLive::Ac4HeightDownmixGain | ::String), "heightDownmixGain", converter: AWS::MediaLive::Converters::Ac4HeightDownmixGain

    # Selects which channels the height content is folded into when
    # downmixing.
    member height_downmix_target : (AWS::MediaLive::Ac4HeightDownmixTarget | ::String), "heightDownmixTarget", converter: AWS::MediaLive::Converters::Ac4HeightDownmixTarget

    # Left only/Right only center mix level, in dB.
    member lo_ro_center_mix_level : (AWS::MediaLive::Ac4CenterMixLevel | ::String), "loRoCenterMixLevel", converter: AWS::MediaLive::Converters::Ac4CenterMixLevel

    # Left only/Right only surround mix level, in dB.
    member lo_ro_surround_mix_level : (AWS::MediaLive::Ac4SurroundMixLevel | ::String), "loRoSurroundMixLevel", converter: AWS::MediaLive::Converters::Ac4SurroundMixLevel

    # Left total/Right total center mix level, in dB.
    member lt_rt_center_mix_level : (AWS::MediaLive::Ac4CenterMixLevel | ::String), "ltRtCenterMixLevel", converter: AWS::MediaLive::Converters::Ac4CenterMixLevel

    # Left total/Right total surround mix level, in dB.
    member lt_rt_surround_mix_level : (AWS::MediaLive::Ac4SurroundMixLevel | ::String), "ltRtSurroundMixLevel", converter: AWS::MediaLive::Converters::Ac4SurroundMixLevel

    # The AC-4 presentations. A presentation is the complete audio program
    # that playback devices render; it is built on a bed, the program's
    # channel-based audio whose coding mode determines the number and
    # arrangement of channels. Exactly one presentation is supported.
    member presentations : ::Array(AWS::MediaLive::Ac4Presentation), "presentations"

    # Preferred stereo downmix mode.
    member stereo_downmix : (AWS::MediaLive::Ac4StereoDownmix | ::String), "stereoDownmix", converter: AWS::MediaLive::Converters::Ac4StereoDownmix

    define_shape_methods
  end

  # Ac4 Stereo Downmix
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4StereoDownmix, Ac4StereoDownmix,
    {Auto, "AUTO", ""},
    {LoRo, "LO_RO", ""},
    {LtRt, "LT_RT", ""},
  )

  # Ac4 Surround Mix Level
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Ac4SurroundMixLevel, Ac4SurroundMixLevel,
    {Auto, "AUTO", ""},
    {Level00, "LEVEL_0_0", ""},
    {LevelMinus15, "LEVEL_MINUS_1_5", ""},
    {LevelMinus30, "LEVEL_MINUS_3_0", ""},
    {LevelMinus45, "LEVEL_MINUS_4_5", ""},
    {LevelMinus60, "LEVEL_MINUS_6_0", ""},
    {LevelMinusInf, "LEVEL_MINUS_INF", ""},
  )

  # The HTTP Accept header. Indicates the requested type fothe thumbnail.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AcceptHeader, AcceptHeader,
    {ImageJpeg, "image/jpeg", ""},
  )

  # Placeholder documentation for AcceptInputDeviceTransferRequest
  class AcceptInputDeviceTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the input device to accept. For example,
    # hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for AcceptInputDeviceTransferResponse
  class AcceptInputDeviceTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Accessibility Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AccessibilityType, AccessibilityType,
    {DoesNotImplementAccessibilityFeatures, "DOES_NOT_IMPLEMENT_ACCESSIBILITY_FEATURES", ""},
    {ImplementsAccessibilityFeatures, "IMPLEMENTS_ACCESSIBILITY_FEATURES", ""},
  )

  # Placeholder documentation for AccountConfiguration
  class AccountConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the KMS key to use for all features that use key encryption.
    # Specify the ARN of a KMS key that you have created. Or leave blank to
    # use the key that MediaLive creates and manages for you.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Additional output destinations for a CMAF Ingest output group
  class AdditionalDestinations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination location
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    define_shape_methods
  end

  # Afd Signaling
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AfdSignaling, AfdSignaling,
    {Auto, "AUTO", ""},
    {Fixed, "FIXED", ""},
    {None, "NONE", ""},
  )

  # Placeholder documentation for Algorithm
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Algorithm, Algorithm,
    {Aes128, "AES128", ""},
    {Aes192, "AES192", ""},
    {Aes256, "AES256", ""},
  )

  # Ancillary Source Settings
  class AncillarySourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the number (1 to 4) of the captions channel you want to
    # extract from the ancillary captions. If you plan to convert the
    # ancillary captions to another format, complete this field. If you plan
    # to choose Embedded as the captions destination in the output (to pass
    # through all the channels in the ancillary captions), leave this field
    # blank because MediaLive ignores the field.
    member source_ancillary_channel_number : ::Int32, "sourceAncillaryChannelNumber"

    define_shape_methods
  end

  # Elemental anywhere settings
  class AnywhereSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the channel placement group for the channel.
    member channel_placement_group_id : ::String, "channelPlacementGroupId"

    # The ID of the cluster for the channel.
    member cluster_id : ::String, "clusterId"

    define_shape_methods
  end

  # Archive Cdn Settings
  class ArchiveCdnSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member archive_s3_settings : AWS::MediaLive::ArchiveS3Settings, "archiveS3Settings"

    define_shape_methods
  end

  # Archive Container Settings
  class ArchiveContainerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member m2ts_settings : AWS::MediaLive::M2tsSettings, "m2tsSettings"

    member raw_settings : AWS::MediaLive::RawSettings, "rawSettings"

    define_shape_methods
  end

  # Archive Group Settings
  class ArchiveGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Parameters that control interactions with the CDN.
    member archive_cdn_settings : AWS::MediaLive::ArchiveCdnSettings, "archiveCdnSettings"

    # **Required.**
    # A directory and base filename where archive files should be written.
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # Number of seconds to write to archive file before closing and starting
    # a new one.
    member rollover_interval : ::Int32, "rolloverInterval"

    define_shape_methods
  end

  # Archive Output Settings
  class ArchiveOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Container for this output. Can be auto-detected from extension field.
    member container_settings : AWS::MediaLive::ArchiveContainerSettings, "containerSettings", required: true

    # Output file extension. If excluded, this will be auto-selected from
    # the container type.
    member extension : ::String, "extension"

    # String concatenated to the end of the destination filename. Required
    # for multiple outputs of the same type.
    member name_modifier : ::String, "nameModifier"

    define_shape_methods
  end

  # Archive S3 Settings
  class ArchiveS3Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify the canned ACL to apply to each S3 request. Defaults to none.
    member canned_acl : (AWS::MediaLive::S3CannedAcl | ::String), "cannedAcl", converter: AWS::MediaLive::Converters::S3CannedAcl

    define_shape_methods
  end

  # Arib Destination Settings
  class AribDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Arib Source Settings
  class AribSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Audio Channel Mapping
  class AudioChannelMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indices and gain values for each input channel that should be remixed
    # into this output channel.
    member input_channel_levels : ::Array(AWS::MediaLive::InputChannelLevel), "inputChannelLevels", required: true

    # **Required.**
    # The index of the output channel being produced.
    member output_channel : ::Int32, "outputChannel", required: true

    define_shape_methods
  end

  # Audio Codec Settings
  class AudioCodecSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member aac_settings : AWS::MediaLive::AacSettings, "aacSettings"

    member ac3_settings : AWS::MediaLive::Ac3Settings, "ac3Settings"

    member eac3_atmos_settings : AWS::MediaLive::Eac3AtmosSettings, "eac3AtmosSettings"

    member eac3_settings : AWS::MediaLive::Eac3Settings, "eac3Settings"

    member mp2_settings : AWS::MediaLive::Mp2Settings, "mp2Settings"

    member pass_through_settings : AWS::MediaLive::PassThroughSettings, "passThroughSettings"

    member wav_settings : AWS::MediaLive::WavSettings, "wavSettings"

    member ac4_settings : AWS::MediaLive::Ac4Settings, "ac4Settings"

    define_shape_methods
  end

  # Audio Description
  class AudioDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Advanced audio normalization settings.
    member audio_normalization_settings : AWS::MediaLive::AudioNormalizationSettings, "audioNormalizationSettings"

    # **Required.**
    # The name of the AudioSelector used as the source for this
    # AudioDescription.
    member audio_selector_name : ::String, "audioSelectorName", required: true

    # Applies only if audioTypeControl is useConfigured. The values for
    # audioType are defined in ISO-IEC 13818-1.
    member audio_type : (AWS::MediaLive::AudioType | ::String), "audioType", converter: AWS::MediaLive::Converters::AudioType

    # Determines how audio type is determined. followInput: If the input
    # contains an ISO 639 audioType, then that value is passed through to
    # the output. If the input contains no ISO 639 audioType, the value in
    # Audio Type is included in the output. useConfigured: The value in
    # Audio Type is included in the output. Note that this field and
    # audioType are both ignored if inputType is broadcasterMixedAd.
    member audio_type_control : (AWS::MediaLive::AudioDescriptionAudioTypeControl | ::String), "audioTypeControl", converter: AWS::MediaLive::Converters::AudioDescriptionAudioTypeControl

    # Settings to configure one or more solutions that insert audio
    # watermarks in the audio encode
    member audio_watermarking_settings : AWS::MediaLive::AudioWatermarkSettings, "audioWatermarkingSettings"

    # Audio codec settings.
    member codec_settings : AWS::MediaLive::AudioCodecSettings, "codecSettings"

    # RFC 5646 language code representing the language of the audio output
    # track. Only used if languageControlMode is useConfigured, or there is
    # no ISO 639 language code specified in the input.
    member language_code : ::String, "languageCode"

    # Choosing followInput will cause the ISO 639 language code of the
    # output to follow the ISO 639 language code of the input. The
    # languageCode will be used when useConfigured is set, or when
    # followInput is selected but there is no ISO 639 language code
    # specified by the input.
    member language_code_control : (AWS::MediaLive::AudioDescriptionLanguageCodeControl | ::String), "languageCodeControl", converter: AWS::MediaLive::Converters::AudioDescriptionLanguageCodeControl

    # **Required.**
    # The name of this AudioDescription. Outputs will use this name to
    # uniquely identify this AudioDescription. Description names should be
    # unique within this Live Event.
    member name : ::String, "name", required: true

    # Settings that control how input audio channels are remixed into the
    # output audio channels.
    member remix_settings : AWS::MediaLive::RemixSettings, "remixSettings"

    # Used for MS Smooth and Apple HLS outputs. Indicates the name displayed
    # by the player (eg. English, or Director Commentary).
    member stream_name : ::String, "streamName"

    # Identifies the DASH roles to assign to this audio output. Applies only
    # when the audio output is configured for DVB DASH accessibility
    # signaling.
    member audio_dash_roles : ::Array((AWS::MediaLive::DashRoleAudio | ::String)), "audioDashRoles", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::DashRoleAudio)

    # Identifies DVB DASH accessibility signaling in this audio output. Used
    # in Microsoft Smooth Streaming outputs to signal accessibility
    # information to packagers.
    member dvb_dash_accessibility : (AWS::MediaLive::DvbDashAccessibility | ::String), "dvbDashAccessibility", converter: AWS::MediaLive::Converters::DvbDashAccessibility

    # When set to a non-zero value, input audio channel selection and AAC
    # settings will be dynamically updated based on the encoding of 'audio
    # mode' found in ARIB STD B-39 VANC. 0 = disabled, 1 = Track 1, 2 =
    # Track 2, 3 = Forced Stereo.
    member arib_dynamic_audio_track : ::Int32, "aribDynamicAudioTrack"

    define_shape_methods
  end

  # Audio Description Audio Type Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioDescriptionAudioTypeControl, AudioDescriptionAudioTypeControl,
    {FollowInput, "FOLLOW_INPUT", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
  )

  # Audio Description Language Code Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioDescriptionLanguageCodeControl, AudioDescriptionLanguageCodeControl,
    {FollowInput, "FOLLOW_INPUT", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
  )

  # Audio Dolby EDecode
  class AudioDolbyEDecode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Applies only to Dolby E. Enter the program ID (according to the
    # metadata in the audio) of the Dolby E program to extract from the
    # specified track. One program extracted per audio selector. To select
    # multiple programs, create multiple selectors with the same Track and
    # different Program numbers. “All channels” means to ignore the
    # program IDs and include all the channels in this selector; useful if
    # metadata is known to be incorrect.
    member program_selection : (AWS::MediaLive::DolbyEProgramSelection | ::String), "programSelection", converter: AWS::MediaLive::Converters::DolbyEProgramSelection, required: true

    define_shape_methods
  end

  # Maps an audio selector in the channel to a feed input on the associated
  # Elemental Inference feed.
  class AudioFeedInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the audio selector in the channel that will be sent to the
    # Elemental Inference feed input.
    member audio_selector_name : ::String, "audioSelectorName"

    # The name of the feed input on the Elemental Inference feed that will
    # receive the audio from the specified audio selector.
    member feed_input : ::String, "feedInput"

    define_shape_methods
  end

  # Audio Hls Rendition Selection
  class AudioHlsRenditionSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the GROUP-ID in the #EXT-X-MEDIA tag of the target HLS audio
    # rendition.
    member group_id : ::String, "groupId", required: true

    # **Required.**
    # Specifies the NAME in the #EXT-X-MEDIA tag of the target HLS audio
    # rendition.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Audio Language Selection
  class AudioLanguageSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Selects a specific three-letter language code from within an audio
    # source.
    member language_code : ::String, "languageCode", required: true

    # When set to "strict", the transport stream demux strictly identifies
    # audio streams by their language descriptor. If a PMT update occurs
    # such that an audio stream matching the initially selected language is
    # no longer present then mute will be encoded until the language
    # returns. If "loose", then on a PMT update the demux will choose
    # another audio stream in the program with the same stream type if it
    # can't find one with the same language.
    member language_selection_policy : (AWS::MediaLive::AudioLanguageSelectionPolicy | ::String), "languageSelectionPolicy", converter: AWS::MediaLive::Converters::AudioLanguageSelectionPolicy

    define_shape_methods
  end

  # Audio Language Selection Policy
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioLanguageSelectionPolicy, AudioLanguageSelectionPolicy,
    {Loose, "LOOSE", ""},
    {Strict, "STRICT", ""},
  )

  # Audio Normalization Algorithm
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioNormalizationAlgorithm, AudioNormalizationAlgorithm,
    {Itu17701, "ITU_1770_1", ""},
    {Itu17702, "ITU_1770_2", ""},
    {Itu17703, "ITU_1770_3", ""},
    {Itu17704, "ITU_1770_4", ""},
  )

  # Audio Normalization Algorithm Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioNormalizationAlgorithmControl, AudioNormalizationAlgorithmControl,
    {CorrectAudio, "CORRECT_AUDIO", ""},
  )

  # Audio Normalization Peak Calculation
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioNormalizationPeakCalculation, AudioNormalizationPeakCalculation,
    {None, "NONE", ""},
    {TruePeak, "TRUE_PEAK", ""},
  )

  # Audio Normalization Settings
  class AudioNormalizationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose one of the following audio normalization algorithms:
    #
    # ITU-R BS.1770-1: Ungated loudness. A measurement of ungated average
    # loudness for an entire piece of content, suitable for measurement of
    # short-form content under ATSC recommendation A/85. Supports up to 5.1
    # audio channels.
    #
    # ITU-R BS.1770-2: Gated loudness. A measurement of gated average
    # loudness compliant with the requirements of EBU-R128. Supports up to
    # 5.1 audio channels.
    #
    # ITU-R BS.1770-3: Modified peak. The same loudness measurement
    # algorithm as 1770-2, with an updated true peak measurement.
    #
    # ITU-R BS.1770-4: Higher channel count. Allows for more audio channels
    # than the other algorithms, including configurations such as 7.1.
    member algorithm : (AWS::MediaLive::AudioNormalizationAlgorithm | ::String), "algorithm", converter: AWS::MediaLive::Converters::AudioNormalizationAlgorithm

    # When set to correctAudio the output audio is corrected using the
    # chosen algorithm. If set to measureOnly, the audio will be measured
    # but not adjusted.
    member algorithm_control : (AWS::MediaLive::AudioNormalizationAlgorithmControl | ::String), "algorithmControl", converter: AWS::MediaLive::Converters::AudioNormalizationAlgorithmControl

    # Target LKFS(loudness) to adjust volume to. If no value is entered, a
    # default value will be used according to the chosen algorithm. The CALM
    # Act recommends a target of -24 LKFS. The EBU R-128 specification
    # recommends a target of -23 LKFS.
    member target_lkfs : ::Float64, "targetLkfs", converter: AWS::JSON::Float64Converter

    # If set to TRUE_PEAK, calculate the TruePeak for each output's audio
    # track loudness.
    member peak_calculation : (AWS::MediaLive::AudioNormalizationPeakCalculation | ::String), "peakCalculation", converter: AWS::MediaLive::Converters::AudioNormalizationPeakCalculation

    # Peak limiter threshold in decibels relative to true peak (dBTP) if
    # TRUE_PEAK is enabled. If TRUE_PEAK is not enabled a full scale (dbFS)
    # value is used. The peak inter-audio sample loudness in your output
    # will be limited to the value that you specify, without affecting the
    # overall target LKFS. Leave blank to use the default value 0.
    member peak_limiter_threshold : ::Float64, "peakLimiterThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Audio Only Hls Segment Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioOnlyHlsSegmentType, AudioOnlyHlsSegmentType,
    {Aac, "AAC", ""},
    {Fmp4, "FMP4", ""},
  )

  # Audio Only Hls Settings
  class AudioOnlyHlsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the group to which the audio Rendition belongs.
    member audio_group_id : ::String, "audioGroupId"

    # Optional. Specifies the .jpg or .png image to use as the cover art for
    # an audio-only output. We recommend a low bit-size file because the
    # image increases the output audio bandwidth.
    #
    # The image is attached to the audio as an ID3 tag, frame type APIC,
    # picture type 0x10, as per the "ID3 tag version 2.4.0 - Native Frames"
    # standard.
    member audio_only_image : AWS::MediaLive::InputLocation, "audioOnlyImage"

    # Four types of audio-only tracks are supported:
    #
    # Audio-Only Variant Stream The client can play back this audio-only
    # stream instead of video in low-bandwidth scenarios. Represented as an
    # EXT-X-STREAM-INF in the HLS manifest.
    #
    # Alternate Audio, Auto Select, Default Alternate rendition that the
    # client should try to play back by default. Represented as an
    # EXT-X-MEDIA in the HLS manifest with DEFAULT=YES, AUTOSELECT=YES
    #
    # Alternate Audio, Auto Select, Not Default Alternate rendition that the
    # client may try to play back by default. Represented as an EXT-X-MEDIA
    # in the HLS manifest with DEFAULT=NO, AUTOSELECT=YES
    #
    # Alternate Audio, not Auto Select Alternate rendition that the client
    # will not try to play back by default. Represented as an EXT-X-MEDIA in
    # the HLS manifest with DEFAULT=NO, AUTOSELECT=NO
    member audio_track_type : (AWS::MediaLive::AudioOnlyHlsTrackType | ::String), "audioTrackType", converter: AWS::MediaLive::Converters::AudioOnlyHlsTrackType

    # Specifies the segment type.
    member segment_type : (AWS::MediaLive::AudioOnlyHlsSegmentType | ::String), "segmentType", converter: AWS::MediaLive::Converters::AudioOnlyHlsSegmentType

    define_shape_methods
  end

  # Audio Only Hls Track Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioOnlyHlsTrackType, AudioOnlyHlsTrackType,
    {AlternateAudioAutoSelect, "ALTERNATE_AUDIO_AUTO_SELECT", ""},
    {AlternateAudioAutoSelectDefault, "ALTERNATE_AUDIO_AUTO_SELECT_DEFAULT", ""},
    {AlternateAudioNotAutoSelect, "ALTERNATE_AUDIO_NOT_AUTO_SELECT", ""},
    {AudioOnlyVariantStream, "AUDIO_ONLY_VARIANT_STREAM", ""},
  )

  # Represents a single PID value for audio selection with optional
  # pre-mixer settings
  class AudioPid
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configure decoding options for Dolby E streams - these should be Dolby
    # E frames carried in PCM streams tagged with SMPTE-337. When using the
    # 'pids' array, if this field is not specified and Dolby E content is
    # present, the decoder will extract the specified program. To maintain
    # legacy behavior (allPrograms), explicitly set programSelection to
    # "allChannels".
    member dolby_e_decode : AWS::MediaLive::AudioDolbyEDecode, "dolbyEDecode"

    # **Required.**
    # PID value from within a source.
    member pid : ::Int32, "pid", required: true

    # Optional audio pre-mixer settings for this PID. When specified, allows
    # per-PID audio processing including channel remixing, gain adjustment,
    # and loudness normalization before interleaving.
    member premix_settings : AWS::MediaLive::AudioPreMixerSettings, "premixSettings"

    define_shape_methods
  end

  # Audio Pid Selection
  class AudioPidSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Selects a specific PID from within a source.
    member pid : ::Int32, "pid", required: true

    # Selects one or more unique PIDs from within a source. When using
    # 'pids', you can specify per-PID audio pre-mixer settings.
    member pids : ::Array(AWS::MediaLive::AudioPid), "pids"

    define_shape_methods
  end

  # Audio pre-mixer settings for normalizing audio before interleaving.
  # These settings can be applied to individual PIDs or tracks before they
  # are combined.
  class AudioPreMixerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Audio normalization settings for loudness control. When specified,
    # audio loudness will be normalized according to the chosen algorithm.
    member audio_normalization_settings : AWS::MediaLive::AudioNormalizationSettings, "audioNormalizationSettings"

    # Number of audio channels. If specified, the audio will be remixed to
    # match this channel count. Ignored if remixSettings is specified.
    member channels : ::Int32, "channels"

    # Gain adjustment in dB to apply. Range: -60 to +60 dB
    member gain_db : ::Float64, "gainDb", converter: AWS::JSON::Float64Converter

    # Settings that control how input audio channels are remixed. When
    # specified, allows fine-grained control over channel mapping and gain
    # levels. Takes precedence over the 'channels' setting.
    member remix_settings : AWS::MediaLive::RemixSettings, "remixSettings"

    define_shape_methods
  end

  # Audio Selector
  class AudioSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of this AudioSelector. AudioDescriptions will use this name
    # to uniquely identify this Selector. Selector names should be unique
    # per input.
    member name : ::String, "name", required: true

    # The audio selector settings.
    member selector_settings : AWS::MediaLive::AudioSelectorSettings, "selectorSettings"

    define_shape_methods
  end

  # Audio Selector Settings
  class AudioSelectorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member audio_hls_rendition_selection : AWS::MediaLive::AudioHlsRenditionSelection, "audioHlsRenditionSelection"

    member audio_language_selection : AWS::MediaLive::AudioLanguageSelection, "audioLanguageSelection"

    member audio_pid_selection : AWS::MediaLive::AudioPidSelection, "audioPidSelection"

    member audio_track_selection : AWS::MediaLive::AudioTrackSelection, "audioTrackSelection"

    define_shape_methods
  end

  # Placeholder documentation for AudioSilenceFailoverSettings
  class AudioSilenceFailoverSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the audio selector in the input that MediaLive should
    # monitor to detect silence. Select your most important rendition. If
    # you didn't create an audio selector in this input, leave blank.
    member audio_selector_name : ::String, "audioSelectorName", required: true

    # The amount of time (in milliseconds) that the active input must be
    # silent before automatic input failover occurs. Silence is defined as
    # audio loss or audio quieter than -50 dBFS.
    member audio_silence_threshold_msec : ::Int32, "audioSilenceThresholdMsec"

    define_shape_methods
  end

  # Represents a single audio track for selection with optional pre-mixer
  # settings
  class AudioTrack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # 1-based integer value that maps to a specific audio track
    member track : ::Int32, "track", required: true

    # Optional audio pre-mixer settings for this track. When specified,
    # allows per-track audio processing including channel remixing, gain
    # adjustment, and loudness normalization before interleaving.
    member premix_settings : AWS::MediaLive::AudioPreMixerSettings, "premixSettings"

    define_shape_methods
  end

  # Audio Track Selection
  class AudioTrackSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Selects one or more unique audio tracks from within a source.
    member tracks : ::Array(AWS::MediaLive::AudioTrack), "tracks", required: true

    # Configure decoding options for Dolby E streams - these should be Dolby
    # E frames carried in PCM streams tagged with SMPTE-337
    member dolby_e_decode : AWS::MediaLive::AudioDolbyEDecode, "dolbyEDecode"

    define_shape_methods
  end

  # Audio Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AudioType, AudioType,
    {CleanEffects, "CLEAN_EFFECTS", ""},
    {HearingImpaired, "HEARING_IMPAIRED", ""},
    {Undefined, "UNDEFINED", ""},
    {VisualImpairedCommentary, "VISUAL_IMPAIRED_COMMENTARY", ""},
  )

  # Audio Watermark Settings
  class AudioWatermarkSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Settings to configure Nielsen Watermarks in the audio encode
    member nielsen_watermarks_settings : AWS::MediaLive::NielsenWatermarksSettings, "nielsenWatermarksSettings"

    define_shape_methods
  end

  # Authentication Scheme
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AuthenticationScheme, AuthenticationScheme,
    {Akamai, "AKAMAI", ""},
    {Common, "COMMON", ""},
  )

  # System-managed filter selection. Resolves to the perceptual filter at
  # strength 1 where the codec is eligible (AV1 and H.265 unconditionally;
  # H.264 only at enhanced_quality), and to no filter otherwise. An empty /
  # undefined filter_settings_choice is treated as "auto".
  #
  # Carries no body (extends EmptySettings, which sets additionalProperties:
  # false), mirroring the ColorSpacePassthroughSettings empty-settings
  # pattern.
  class AutoFilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The settings for Automatic Input Failover.
  class AutomaticInputFailoverSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This clear time defines the requirement a recovered input must meet to
    # be considered healthy. The input must have no failover conditions for
    # this length of time. Enter a time in milliseconds. This value is
    # particularly important if the input_preference for the failover pair
    # is set to PRIMARY_INPUT_PREFERRED, because after this time, MediaLive
    # will switch back to the primary input.
    member error_clear_time_msec : ::Int32, "errorClearTimeMsec"

    # A list of failover conditions. If any of these conditions occur,
    # MediaLive will perform a failover to the other input.
    member failover_conditions : ::Array(AWS::MediaLive::FailoverCondition), "failoverConditions"

    # Input preference when deciding which input to make active when a
    # previously failed input has recovered.
    member input_preference : (AWS::MediaLive::InputPreference | ::String), "inputPreference", converter: AWS::MediaLive::Converters::InputPreference

    # **Required.**
    # The input ID of the secondary input in the automatic input failover
    # pair.
    member secondary_input_id : ::String, "secondaryInputId", required: true

    define_shape_methods
  end

  # Av1 Bit Depth
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1BitDepth, Av1BitDepth,
    {Depth10, "DEPTH_10", ""},
    {Depth8, "DEPTH_8", ""},
  )

  # Av1 Color Space Settings
  class Av1ColorSpaceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member color_space_passthrough_settings : AWS::MediaLive::ColorSpacePassthroughSettings, "colorSpacePassthroughSettings"

    member hdr10_settings : AWS::MediaLive::Hdr10Settings, "hdr10Settings"

    member rec601_settings : AWS::MediaLive::Rec601Settings, "rec601Settings"

    member rec709_settings : AWS::MediaLive::Rec709Settings, "rec709Settings"

    member hlg2020_settings : AWS::MediaLive::Hlg2020Settings, "hlg2020Settings"

    define_shape_methods
  end

  # Av1 Filter Settings
  class Av1FilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member auto_filter_settings : AWS::MediaLive::AutoFilterSettings, "autoFilterSettings"

    member none_filter_settings : AWS::MediaLive::NoneFilterSettings, "noneFilterSettings"

    member perceptual_filter_settings : AWS::MediaLive::PerceptualFilterSettings, "perceptualFilterSettings"

    define_shape_methods
  end

  # Av1 Gop Size Units
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1GopSizeUnits, Av1GopSizeUnits,
    {Frames, "FRAMES", ""},
    {Seconds, "SECONDS", ""},
  )

  # Av1 Level
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1Level, Av1Level,
    {Av1Level2, "AV1_LEVEL_2", ""},
    {Av1Level21, "AV1_LEVEL_2_1", ""},
    {Av1Level3, "AV1_LEVEL_3", ""},
    {Av1Level31, "AV1_LEVEL_3_1", ""},
    {Av1Level4, "AV1_LEVEL_4", ""},
    {Av1Level41, "AV1_LEVEL_4_1", ""},
    {Av1Level5, "AV1_LEVEL_5", ""},
    {Av1Level51, "AV1_LEVEL_5_1", ""},
    {Av1Level52, "AV1_LEVEL_5_2", ""},
    {Av1Level53, "AV1_LEVEL_5_3", ""},
    {Av1Level6, "AV1_LEVEL_6", ""},
    {Av1Level61, "AV1_LEVEL_6_1", ""},
    {Av1Level62, "AV1_LEVEL_6_2", ""},
    {Av1Level63, "AV1_LEVEL_6_3", ""},
    {Av1LevelAuto, "AV1_LEVEL_AUTO", ""},
  )

  # Av1 Look Ahead Rate Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1LookAheadRateControl, Av1LookAheadRateControl,
    {High, "HIGH", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
  )

  # Av1 Rate Control Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1RateControlMode, Av1RateControlMode,
    {Cbr, "CBR", ""},
    {Qvbr, "QVBR", ""},
  )

  # Av1 Scene Change Detect
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1SceneChangeDetect, Av1SceneChangeDetect,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Av1 Settings
  class Av1Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configures whether MediaLive will write AFD values into the video.
    # AUTO: MediaLive will try to preserve the input AFD value (in cases
    # where multiple AFD values are valid). FIXED: the AFD value will be the
    # value configured in the fixedAfd parameter. NONE: MediaLive won't
    # write AFD into the video
    member afd_signaling : (AWS::MediaLive::AfdSignaling | ::String), "afdSignaling", converter: AWS::MediaLive::Converters::AfdSignaling

    # The size of the buffer (HRD buffer model) in bits.
    member buf_size : ::Int32, "bufSize"

    # Specify the type of color space to apply or choose to pass through.
    # The default is to pass through the color space that is in the source.
    member color_space_settings : AWS::MediaLive::Av1ColorSpaceSettings, "colorSpaceSettings"

    # Complete this property only if you set the afdSignaling property to
    # FIXED. Choose the AFD value (4 bits) to write on all frames of the
    # video encode.
    member fixed_afd : (AWS::MediaLive::FixedAfd | ::String), "fixedAfd", converter: AWS::MediaLive::Converters::FixedAfd

    # **Required.**
    # The denominator for the framerate. Framerate is a fraction, for
    # example, 24000 / 1001.
    member framerate_denominator : ::Int32, "framerateDenominator", required: true

    # **Required.**
    # The numerator for the framerate. Framerate is a fraction, for example,
    # 24000 / 1001.
    member framerate_numerator : ::Int32, "framerateNumerator", required: true

    # The GOP size (keyframe interval). If GopSizeUnits is frames, GopSize
    # must be a whole number and must be greater than or equal to 1. If
    # GopSizeUnits is seconds, GopSize must be greater than 0, but it can be
    # a decimal.
    member gop_size : ::Float64, "gopSize", converter: AWS::JSON::Float64Converter

    # Choose the units for the GOP size: FRAMES or SECONDS. For SECONDS,
    # MediaLive converts the size into a frame count at run time.
    member gop_size_units : (AWS::MediaLive::Av1GopSizeUnits | ::String), "gopSizeUnits", converter: AWS::MediaLive::Converters::Av1GopSizeUnits

    # Sets the level. This parameter is one of the properties of the
    # encoding scheme for AV1.
    member level : (AWS::MediaLive::Av1Level | ::String), "level", converter: AWS::MediaLive::Converters::Av1Level

    # Sets the amount of lookahead. A value of LOW can decrease latency and
    # memory usage. A value of HIGH can produce better quality for certain
    # content.
    member look_ahead_rate_control : (AWS::MediaLive::Av1LookAheadRateControl | ::String), "lookAheadRateControl", converter: AWS::MediaLive::Converters::Av1LookAheadRateControl

    # The maximum bitrate to assign. For recommendations, see the
    # description for qvbrQualityLevel.
    member max_bitrate : ::Int32, "maxBitrate"

    # Applies only if you enable SceneChangeDetect. Sets the interval
    # between frames. This property ensures a minimum separation between
    # repeated (cadence) I-frames and any I-frames inserted by scene change
    # detection (SCD frames). Enter a number for the interval, measured in
    # number of frames. If an SCD frame and a cadence frame are closer than
    # the specified number of frames, MediaLive shrinks or stretches the GOP
    # to include the SCD frame. Then normal cadence resumes in the next GOP.
    # For GOP stretch to succeed, you must enable LookAheadRateControl. Note
    # that the maximum GOP stretch = (GOP size) + (Minimum I-interval) - 1
    member min_i_interval : ::Int32, "minIInterval"

    # The denominator for the output pixel aspect ratio (PAR).
    member par_denominator : ::Int32, "parDenominator"

    # The numerator for the output pixel aspect ratio (PAR).
    member par_numerator : ::Int32, "parNumerator"

    # Controls the target quality for the video encode. With QVBR rate
    # control mode, the final quality is the target quality, constrained by
    # the maxBitrate. Set values for the qvbrQualityLevel property and
    # maxBitrate property that suit your most important viewing devices. To
    # let MediaLive set the quality level (AUTO mode), leave the
    # qvbrQualityLevel field empty. In this case, MediaLive uses the maximum
    # bitrate, and the quality follows from that: more complex content might
    # have a lower quality. Or set a target quality level and a maximum
    # bitrate. With more complex content, MediaLive will try to achieve the
    # target quality, but it won't exceed the maximum bitrate. With less
    # complex content, This option will use only the bitrate needed to reach
    # the target quality. Recommended values are: Primary screen:
    # qvbrQualityLevel: Leave empty. maxBitrate: 4,000,000 PC or tablet:
    # qvbrQualityLevel: Leave empty. maxBitrate: 1,500,000 to 3,000,000
    # Smartphone: qvbrQualityLevel: Leave empty. maxBitrate: 1,000,000 to
    # 1,500,000
    member qvbr_quality_level : ::Int32, "qvbrQualityLevel"

    # Controls whether MediaLive inserts I-frames when it detects a scene
    # change. ENABLED or DISABLED.
    member scene_change_detect : (AWS::MediaLive::Av1SceneChangeDetect | ::String), "sceneChangeDetect", converter: AWS::MediaLive::Converters::Av1SceneChangeDetect

    # Configures the timecode burn-in feature. If you enable this feature,
    # the timecode will become part of the video.
    member timecode_burnin_settings : AWS::MediaLive::TimecodeBurninSettings, "timecodeBurninSettings"

    # Average bitrate in bits/second. Required when the rate control mode is
    # CBR. Not used for QVBR.
    member bitrate : ::Int32, "bitrate"

    # Rate control mode.
    #
    # QVBR: Quality will match the specified quality level except when it is
    # constrained by the maximum bitrate. Recommended if you or your viewers
    # pay for bandwidth.
    #
    # CBR: Quality varies, depending on the video complexity. Recommended
    # only if you distribute your assets to devices that cannot handle
    # variable bitrates.
    member rate_control_mode : (AWS::MediaLive::Av1RateControlMode | ::String), "rateControlMode", converter: AWS::MediaLive::Converters::Av1RateControlMode

    # Used for QVBR rate control mode only. Optional. Enter a minimum
    # bitrate if you want to keep the output bitrate about a threshold, in
    # order to prevent the downstream system from de-allocating network
    # bandwidth for this output.
    member min_bitrate : ::Int32, "minBitrate"

    # Spatial AQ makes adjustments within each frame based on spatial
    # variation of content complexity. Enabled: MediaLive will determine the
    # appropriate level of spatial AQ to apply. Disabled: No spatial AQ. For
    # more information, see the topic about video adaptive quantization in
    # the MediaLive user guide.
    member spatial_aq : (AWS::MediaLive::Av1SpatialAq | ::String), "spatialAq", converter: AWS::MediaLive::Converters::Av1SpatialAq

    # Temporal AQ makes adjustments within each frame based on variations in
    # content complexity over time. Enabled: MediaLive will determine the
    # appropriate level of temporal AQ to apply. Disabled: No temporal AQ.
    # For more information, see the topic about video adaptive quantization
    # in the MediaLive user guide.
    member temporal_aq : (AWS::MediaLive::Av1TemporalAq | ::String), "temporalAq", converter: AWS::MediaLive::Converters::Av1TemporalAq

    # Controls how MediaLive inserts timecodes into the video output encode.
    # DISABLED: Do not insert timecodes. METADATA_OBU: Include timecodes.
    # MediaLive inserts timecode metadata based on the timecode from the
    # source specified in the Timecode Config property. The timecode
    # metadata is a metadata OBU (Open Bitstream Unit) of type
    # METADATA_TYPE_TIMECODE, in accordance with
    # https://aomediacodec.github.io/av1-spec/#metadata-timecode-syntax.
    member timecode_insertion : (AWS::MediaLive::Av1TimecodeInsertionBehavior | ::String), "timecodeInsertion", converter: AWS::MediaLive::Converters::Av1TimecodeInsertionBehavior

    # Specifies the bit depth for the output encode. Choose a value. Or
    # leave the field empty to use the default, which is 8 bit.
    member bit_depth : (AWS::MediaLive::Av1BitDepth | ::String), "bitDepth", converter: AWS::MediaLive::Converters::Av1BitDepth

    # Optional filters that you can apply to an encode.
    member filter_settings : AWS::MediaLive::Av1FilterSettings, "filterSettings"

    define_shape_methods
  end

  # Av1 Spatial Aq
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1SpatialAq, Av1SpatialAq,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Av1 Temporal Aq
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1TemporalAq, Av1TemporalAq,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Av1 Timecode Insertion Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Av1TimecodeInsertionBehavior, Av1TimecodeInsertionBehavior,
    {Disabled, "DISABLED", ""},
    {MetadataObu, "METADATA_OBU", ""},
  )

  # Avail Blanking
  class AvailBlanking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Blanking image to be used. Leave empty for solid black. Only bmp and
    # png images are supported.
    member avail_blanking_image : AWS::MediaLive::InputLocation, "availBlankingImage"

    # When set to enabled, causes video, audio and captions to be blanked
    # when insertion metadata is added.
    member state : (AWS::MediaLive::AvailBlankingState | ::String), "state", converter: AWS::MediaLive::Converters::AvailBlankingState

    define_shape_methods
  end

  # Avail Blanking State
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::AvailBlankingState, AvailBlankingState,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Avail Configuration
  class AvailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls how SCTE-35 messages create cues. Splice Insert mode treats
    # all segmentation signals traditionally. With Time Signal APOS mode
    # only Time Signal Placement Opportunity and Break messages create
    # segment breaks. With ESAM mode, signals are forwarded to an ESAM
    # server for possible update.
    member avail_settings : AWS::MediaLive::AvailSettings, "availSettings"

    # Configures whether SCTE 35 passthrough triggers segment breaks in all
    # output groups that use segmented outputs. Insertion of a SCTE 35
    # message typically results in a segment break, in addition to the
    # regular cadence of breaks. The segment breaks appear in video outputs,
    # audio outputs, and captions outputs (if any).
    #
    # ALL_OUTPUT_GROUPS: Default. Insert the segment break in in all output
    # groups that have segmented outputs. This is the legacy behavior.
    # SCTE35_ENABLED_OUTPUT_GROUPS: Insert the segment break only in output
    # groups that have SCTE 35 passthrough enabled. This is the recommended
    # value, because it reduces unnecessary segment breaks.
    member scte35_segmentation_scope : (AWS::MediaLive::Scte35SegmentationScope | ::String), "scte35SegmentationScope", converter: AWS::MediaLive::Converters::Scte35SegmentationScope

    define_shape_methods
  end

  # Avail Settings
  class AvailSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member esam : AWS::MediaLive::Esam, "esam"

    member scte35_splice_insert : AWS::MediaLive::Scte35SpliceInsert, "scte35SpliceInsert"

    member scte35_time_signal_apos : AWS::MediaLive::Scte35TimeSignalApos, "scte35TimeSignalApos"

    define_shape_methods
  end

  struct BadGatewayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for BadGatewayException
  class BadGatewayException < ServiceError
    json_error BadGatewayExceptionPayload, message: message, message_key: "message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for BadRequestException
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Bandwidth Reduction Filter Settings
  class BandwidthReductionFilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configures the sharpening control, which is available when the
    # bandwidth reduction filter is enabled. This control sharpens edges and
    # contours, which produces a specific artistic effect that you might
    # want.
    #
    # We recommend that you test each of the values (including DISABLED) to
    # observe the sharpening effect on the content.
    member post_filter_sharpening : (AWS::MediaLive::BandwidthReductionPostFilterSharpening | ::String), "postFilterSharpening", converter: AWS::MediaLive::Converters::BandwidthReductionPostFilterSharpening

    # Enables the bandwidth reduction filter. The filter strengths range
    # from 1 to 4. We recommend that you always enable this filter and use
    # AUTO, to let MediaLive apply the optimum filtering for the context.
    member strength : (AWS::MediaLive::BandwidthReductionFilterStrength | ::String), "strength", converter: AWS::MediaLive::Converters::BandwidthReductionFilterStrength

    define_shape_methods
  end

  # Bandwidth Reduction Filter Strength
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BandwidthReductionFilterStrength, BandwidthReductionFilterStrength,
    {Auto, "AUTO", ""},
    {Strength1, "STRENGTH_1", ""},
    {Strength2, "STRENGTH_2", ""},
    {Strength3, "STRENGTH_3", ""},
    {Strength4, "STRENGTH_4", ""},
  )

  # Bandwidth Reduction Post Filter Sharpening
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BandwidthReductionPostFilterSharpening, BandwidthReductionPostFilterSharpening,
    {Disabled, "DISABLED", ""},
    {Sharpening1, "SHARPENING_1", ""},
    {Sharpening2, "SHARPENING_2", ""},
    {Sharpening3, "SHARPENING_3", ""},
  )

  # A request to delete resources
  class BatchDeleteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of channel IDs
    member channel_ids : ::Array(::String), "channelIds"

    # List of input IDs
    member input_ids : ::Array(::String), "inputIds"

    # List of input security group IDs
    member input_security_group_ids : ::Array(::String), "inputSecurityGroupIds"

    # List of multiplex IDs
    member multiplex_ids : ::Array(::String), "multiplexIds"

    define_shape_methods
  end

  # Placeholder documentation for BatchDeleteResponse
  class BatchDeleteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of failed operations
    member failed : ::Array(AWS::MediaLive::BatchFailedResultModel), "failed"

    # List of successful operations
    member successful : ::Array(AWS::MediaLive::BatchSuccessfulResultModel), "successful"

    define_shape_methods
  end

  # Details from a failed operation
  class BatchFailedResultModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the resource
    member arn : ::String, "arn"

    # Error code for the failed operation
    member code : ::String, "code"

    # ID of the resource
    member id : ::String, "id"

    # Error message for the failed operation
    member message : ::String, "message"

    define_shape_methods
  end

  # A list of schedule actions to create (in a request) or that have been
  # created (in a response).
  class BatchScheduleActionCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of schedule actions to create.
    member schedule_actions : ::Array(AWS::MediaLive::ScheduleAction), "scheduleActions", required: true

    define_shape_methods
  end

  # List of actions that have been created in the schedule.
  class BatchScheduleActionCreateResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of actions that have been created in the schedule.
    member schedule_actions : ::Array(AWS::MediaLive::ScheduleAction), "scheduleActions", required: true

    define_shape_methods
  end

  # A list of schedule actions to delete.
  class BatchScheduleActionDeleteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of schedule actions to delete.
    member action_names : ::Array(::String), "actionNames", required: true

    define_shape_methods
  end

  # List of actions that have been deleted from the schedule.
  class BatchScheduleActionDeleteResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of actions that have been deleted from the schedule.
    member schedule_actions : ::Array(AWS::MediaLive::ScheduleAction), "scheduleActions", required: true

    define_shape_methods
  end

  # A request to start resources
  class BatchStartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of channel IDs
    member channel_ids : ::Array(::String), "channelIds"

    # List of multiplex IDs
    member multiplex_ids : ::Array(::String), "multiplexIds"

    define_shape_methods
  end

  # Placeholder documentation for BatchStartResponse
  class BatchStartResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of failed operations
    member failed : ::Array(AWS::MediaLive::BatchFailedResultModel), "failed"

    # List of successful operations
    member successful : ::Array(AWS::MediaLive::BatchSuccessfulResultModel), "successful"

    define_shape_methods
  end

  # A request to stop resources
  class BatchStopRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of channel IDs
    member channel_ids : ::Array(::String), "channelIds"

    # List of multiplex IDs
    member multiplex_ids : ::Array(::String), "multiplexIds"

    define_shape_methods
  end

  # Placeholder documentation for BatchStopResponse
  class BatchStopResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of failed operations
    member failed : ::Array(AWS::MediaLive::BatchFailedResultModel), "failed"

    # List of successful operations
    member successful : ::Array(AWS::MediaLive::BatchSuccessfulResultModel), "successful"

    define_shape_methods
  end

  # Details from a successful operation
  class BatchSuccessfulResultModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the resource
    member arn : ::String, "arn"

    # ID of the resource
    member id : ::String, "id"

    # Current state of the resource
    member state : ::String, "state"

    define_shape_methods
  end

  # List of actions to create and list of actions to delete.
  class BatchUpdateScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Id of the channel whose schedule is being updated.
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    # Schedule actions to create in the schedule.
    member creates : AWS::MediaLive::BatchScheduleActionCreateRequest, "creates"

    # Schedule actions to delete from the schedule.
    member deletes : AWS::MediaLive::BatchScheduleActionDeleteRequest, "deletes"

    define_shape_methods
  end

  # Placeholder documentation for BatchUpdateScheduleResponse
  class BatchUpdateScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Schedule actions created in the schedule.
    member creates : AWS::MediaLive::BatchScheduleActionCreateResult, "creates"

    # Schedule actions deleted from the schedule.
    member deletes : AWS::MediaLive::BatchScheduleActionDeleteResult, "deletes"

    define_shape_methods
  end

  # Blackout Slate
  class BlackoutSlate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Blackout slate image to be used. Leave empty for solid black. Only bmp
    # and png images are supported.
    member blackout_slate_image : AWS::MediaLive::InputLocation, "blackoutSlateImage"

    # Setting to enabled causes the encoder to blackout the video, audio,
    # and captions, and raise the "Network Blackout Image" slate when an
    # SCTE104/35 Network End Segmentation Descriptor is encountered. The
    # blackout will be lifted when the Network Start Segmentation Descriptor
    # is encountered. The Network End and Network Start descriptors must
    # contain a network ID that matches the value entered in "Network ID".
    member network_end_blackout : (AWS::MediaLive::BlackoutSlateNetworkEndBlackout | ::String), "networkEndBlackout", converter: AWS::MediaLive::Converters::BlackoutSlateNetworkEndBlackout

    # Path to local file to use as Network End Blackout image. Image will be
    # scaled to fill the entire output raster.
    member network_end_blackout_image : AWS::MediaLive::InputLocation, "networkEndBlackoutImage"

    # Provides Network ID that matches EIDR ID format (e.g.,
    # "10.XXXX/XXXX-XXXX-XXXX-XXXX-XXXX-C").
    member network_id : ::String, "networkId"

    # When set to enabled, causes video, audio and captions to be blanked
    # when indicated by program metadata.
    member state : (AWS::MediaLive::BlackoutSlateState | ::String), "state", converter: AWS::MediaLive::Converters::BlackoutSlateState

    define_shape_methods
  end

  # Blackout Slate Network End Blackout
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BlackoutSlateNetworkEndBlackout, BlackoutSlateNetworkEndBlackout,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Blackout Slate State
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BlackoutSlateState, BlackoutSlateState,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Burn In Alignment
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInAlignment, BurnInAlignment,
    {Centered, "CENTERED", ""},
    {Left, "LEFT", ""},
    {Smart, "SMART", ""},
  )

  # Burn In Background Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInBackgroundColor, BurnInBackgroundColor,
    {Black, "BLACK", ""},
    {None, "NONE", ""},
    {White, "WHITE", ""},
  )

  # Burn In Destination Settings
  class BurnInDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If no explicit xPosition or yPosition is provided, setting alignment
    # to centered will place the captions at the bottom center of the
    # output. Similarly, setting a left alignment will align captions to the
    # bottom left of the output. If x and y positions are given in
    # conjunction with the alignment parameter, the font will be justified
    # (either left or centered) relative to those coordinates. Selecting
    # "smart" justification will left-justify live subtitles and
    # center-justify pre-recorded subtitles. All burn-in and DVB-Sub font
    # settings must match.
    member alignment : (AWS::MediaLive::BurnInAlignment | ::String), "alignment", converter: AWS::MediaLive::Converters::BurnInAlignment

    # Specifies the color of the rectangle behind the captions. All burn-in
    # and DVB-Sub font settings must match.
    member background_color : (AWS::MediaLive::BurnInBackgroundColor | ::String), "backgroundColor", converter: AWS::MediaLive::Converters::BurnInBackgroundColor

    # Specifies the opacity of the background rectangle. 255 is opaque; 0 is
    # transparent. Leaving this parameter out is equivalent to setting it to
    # 0 (transparent). All burn-in and DVB-Sub font settings must match.
    member background_opacity : ::Int32, "backgroundOpacity"

    # External font file used for caption burn-in. File extension must be
    # 'ttf' or 'tte'. Although the user can select output fonts for many
    # different types of input captions, embedded, STL and teletext sources
    # use a strict grid system. Using external fonts with these caption
    # sources could cause unexpected display of proportional fonts. All
    # burn-in and DVB-Sub font settings must match.
    member font : AWS::MediaLive::InputLocation, "font"

    # Specifies the color of the burned-in captions. This option is not
    # valid for source captions that are STL, 608/embedded or teletext.
    # These source settings are already pre-defined by the caption stream.
    # All burn-in and DVB-Sub font settings must match.
    member font_color : (AWS::MediaLive::BurnInFontColor | ::String), "fontColor", converter: AWS::MediaLive::Converters::BurnInFontColor

    # Specifies the opacity of the burned-in captions. 255 is opaque; 0 is
    # transparent. All burn-in and DVB-Sub font settings must match.
    member font_opacity : ::Int32, "fontOpacity"

    # Font resolution in DPI (dots per inch); default is 96 dpi. All burn-in
    # and DVB-Sub font settings must match.
    member font_resolution : ::Int32, "fontResolution"

    # When set to 'auto' fontSize will scale depending on the size of the
    # output. Giving a positive integer will specify the exact font size in
    # points. All burn-in and DVB-Sub font settings must match.
    member font_size : ::String, "fontSize"

    # Specifies font outline color. This option is not valid for source
    # captions that are either 608/embedded or teletext. These source
    # settings are already pre-defined by the caption stream. All burn-in
    # and DVB-Sub font settings must match.
    member outline_color : (AWS::MediaLive::BurnInOutlineColor | ::String), "outlineColor", converter: AWS::MediaLive::Converters::BurnInOutlineColor

    # Specifies font outline size in pixels. This option is not valid for
    # source captions that are either 608/embedded or teletext. These source
    # settings are already pre-defined by the caption stream. All burn-in
    # and DVB-Sub font settings must match.
    member outline_size : ::Int32, "outlineSize"

    # Specifies the color of the shadow cast by the captions. All burn-in
    # and DVB-Sub font settings must match.
    member shadow_color : (AWS::MediaLive::BurnInShadowColor | ::String), "shadowColor", converter: AWS::MediaLive::Converters::BurnInShadowColor

    # Specifies the opacity of the shadow. 255 is opaque; 0 is transparent.
    # Leaving this parameter out is equivalent to setting it to 0
    # (transparent). All burn-in and DVB-Sub font settings must match.
    member shadow_opacity : ::Int32, "shadowOpacity"

    # Specifies the horizontal offset of the shadow relative to the captions
    # in pixels. A value of -2 would result in a shadow offset 2 pixels to
    # the left. All burn-in and DVB-Sub font settings must match.
    member shadow_x_offset : ::Int32, "shadowXOffset"

    # Specifies the vertical offset of the shadow relative to the captions
    # in pixels. A value of -2 would result in a shadow offset 2 pixels
    # above the text. All burn-in and DVB-Sub font settings must match.
    member shadow_y_offset : ::Int32, "shadowYOffset"

    # Controls whether a fixed grid size will be used to generate the output
    # subtitles bitmap. Only applicable for Teletext inputs and
    # DVB-Sub/Burn-in outputs.
    member teletext_grid_control : (AWS::MediaLive::BurnInTeletextGridControl | ::String), "teletextGridControl", converter: AWS::MediaLive::Converters::BurnInTeletextGridControl

    # Specifies the horizontal position of the caption relative to the left
    # side of the output in pixels. A value of 10 would result in the
    # captions starting 10 pixels from the left of the output. If no
    # explicit xPosition is provided, the horizontal caption position will
    # be determined by the alignment parameter. All burn-in and DVB-Sub font
    # settings must match.
    member x_position : ::Int32, "xPosition"

    # Specifies the vertical position of the caption relative to the top of
    # the output in pixels. A value of 10 would result in the captions
    # starting 10 pixels from the top of the output. If no explicit
    # yPosition is provided, the caption will be positioned towards the
    # bottom of the output. All burn-in and DVB-Sub font settings must
    # match.
    member y_position : ::Int32, "yPosition"

    # Applies only when the input captions are Teletext and the output
    # captions are DVB-Sub or Burn-In. Choose the number of lines for the
    # captions bitmap. The captions bitmap is 700 wide × 576 high and will
    # be laid over the video. For example, a value of 16 divides the bitmap
    # into 16 lines, with each line 36 pixels high (16 × 36 = 576). The
    # default is 24 (24 pixels high). Enter the same number in every encode
    # in every output that converts the same Teletext source to DVB-Sub or
    # Burn-in.
    member subtitle_rows : (AWS::MediaLive::BurnInDestinationSubtitleRows | ::String), "subtitleRows", converter: AWS::MediaLive::Converters::BurnInDestinationSubtitleRows

    define_shape_methods
  end

  # Burn In Destination Subtitle Rows
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInDestinationSubtitleRows, BurnInDestinationSubtitleRows,
    {Rows16, "ROWS_16", ""},
    {Rows20, "ROWS_20", ""},
    {Rows24, "ROWS_24", ""},
  )

  # Burn In Font Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInFontColor, BurnInFontColor,
    {Black, "BLACK", ""},
    {Blue, "BLUE", ""},
    {Green, "GREEN", ""},
    {Red, "RED", ""},
    {White, "WHITE", ""},
    {Yellow, "YELLOW", ""},
  )

  # Burn In Outline Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInOutlineColor, BurnInOutlineColor,
    {Black, "BLACK", ""},
    {Blue, "BLUE", ""},
    {Green, "GREEN", ""},
    {Red, "RED", ""},
    {White, "WHITE", ""},
    {Yellow, "YELLOW", ""},
  )

  # Burn In Shadow Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInShadowColor, BurnInShadowColor,
    {Black, "BLACK", ""},
    {None, "NONE", ""},
    {White, "WHITE", ""},
  )

  # Burn In Teletext Grid Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::BurnInTeletextGridControl, BurnInTeletextGridControl,
    {Fixed, "FIXED", ""},
    {Scaled, "SCALED", ""},
  )

  # Placeholder documentation for CancelInputDeviceTransferRequest
  class CancelInputDeviceTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the input device to cancel. For example,
    # hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for CancelInputDeviceTransferResponse
  class CancelInputDeviceTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Caption Description
  class CaptionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the caption track implements accessibility features
    # such as written descriptions of spoken dialog, music, and sounds. This
    # signaling is added to HLS output group and MediaPackage output group.
    member accessibility : (AWS::MediaLive::AccessibilityType | ::String), "accessibility", converter: AWS::MediaLive::Converters::AccessibilityType

    # **Required.**
    # Specifies which input caption selector to use as a caption source when
    # generating output captions. This field should match a captionSelector
    # name.
    member caption_selector_name : ::String, "captionSelectorName", required: true

    # Additional settings for captions destination that depend on the
    # destination type.
    member destination_settings : AWS::MediaLive::CaptionDestinationSettings, "destinationSettings"

    # ISO 639-2 three-digit code: http://www.loc.gov/standards/iso639-2/
    member language_code : ::String, "languageCode"

    # Human readable information to indicate captions available for players
    # (eg. English, or Spanish).
    member language_description : ::String, "languageDescription"

    # **Required.**
    # Name of the caption description. Used to associate a caption
    # description with an output. Names must be unique within an event.
    member name : ::String, "name", required: true

    # Identifies the DASH roles to assign to this captions output. Applies
    # only when the captions output is configured for DVB DASH accessibility
    # signaling.
    member caption_dash_roles : ::Array((AWS::MediaLive::DashRoleCaption | ::String)), "captionDashRoles", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::DashRoleCaption)

    # Identifies DVB DASH accessibility signaling in this captions output.
    # Used in Microsoft Smooth Streaming outputs to signal accessibility
    # information to packagers.
    member dvb_dash_accessibility : (AWS::MediaLive::DvbDashAccessibility | ::String), "dvbDashAccessibility", converter: AWS::MediaLive::Converters::DvbDashAccessibility

    define_shape_methods
  end

  # Caption Destination Settings
  class CaptionDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member arib_destination_settings : AWS::MediaLive::AribDestinationSettings, "aribDestinationSettings"

    member burn_in_destination_settings : AWS::MediaLive::BurnInDestinationSettings, "burnInDestinationSettings"

    member dvb_sub_destination_settings : AWS::MediaLive::DvbSubDestinationSettings, "dvbSubDestinationSettings"

    member ebu_tt_d_destination_settings : AWS::MediaLive::EbuTtDDestinationSettings, "ebuTtDDestinationSettings"

    member embedded_destination_settings : AWS::MediaLive::EmbeddedDestinationSettings, "embeddedDestinationSettings"

    member embedded_plus_scte20_destination_settings : AWS::MediaLive::EmbeddedPlusScte20DestinationSettings, "embeddedPlusScte20DestinationSettings"

    member rtmp_caption_info_destination_settings : AWS::MediaLive::RtmpCaptionInfoDestinationSettings, "rtmpCaptionInfoDestinationSettings"

    member scte20_plus_embedded_destination_settings : AWS::MediaLive::Scte20PlusEmbeddedDestinationSettings, "scte20PlusEmbeddedDestinationSettings"

    member scte27_destination_settings : AWS::MediaLive::Scte27DestinationSettings, "scte27DestinationSettings"

    member smpte_tt_destination_settings : AWS::MediaLive::SmpteTtDestinationSettings, "smpteTtDestinationSettings"

    member teletext_destination_settings : AWS::MediaLive::TeletextDestinationSettings, "teletextDestinationSettings"

    member ttml_destination_settings : AWS::MediaLive::TtmlDestinationSettings, "ttmlDestinationSettings"

    member webvtt_destination_settings : AWS::MediaLive::WebvttDestinationSettings, "webvttDestinationSettings"

    define_shape_methods
  end

  # Maps a caption channel to an ISO 693-2 language code
  # (http://www.loc.gov/standards/iso639-2), with an optional description.
  class CaptionLanguageMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The closed caption channel being described by this
    # CaptionLanguageMapping. Each channel mapping must have a unique
    # channel number (maximum of 4)
    member caption_channel : ::Int32, "captionChannel", required: true

    # **Required.**
    # Three character ISO 639-2 language code (see
    # http://www.loc.gov/standards/iso639-2)
    member language_code : ::String, "languageCode", required: true

    # **Required.**
    # Textual description of language
    member language_description : ::String, "languageDescription", required: true

    define_shape_methods
  end

  # Caption Rectangle
  class CaptionRectangle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # See the description in leftOffset. For height, specify the entire
    # height of the rectangle as a percentage of the underlying frame
    # height. For example, \"80\" means the rectangle height is 80% of the
    # underlying frame height. The topOffset and rectangleHeight must add up
    # to 100% or less. This field corresponds to tts:extent - Y in the TTML
    # standard.
    member height : ::Float64, "height", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Applies only if you plan to convert these source captions to EBU-TT-D
    # or TTML in an output. (Make sure to leave the default if you don't
    # have either of these formats in the output.) You can define a display
    # rectangle for the captions that is smaller than the underlying video
    # frame. You define the rectangle by specifying the position of the left
    # edge, top edge, bottom edge, and right edge of the rectangle, all
    # within the underlying video frame. The units for the measurements are
    # percentages. If you specify a value for one of these fields, you must
    # specify a value for all of them. For leftOffset, specify the position
    # of the left edge of the rectangle, as a percentage of the underlying
    # frame width, and relative to the left edge of the frame. For example,
    # \"10\" means the measurement is 10% of the underlying frame width. The
    # rectangle left edge starts at that position from the left edge of the
    # frame. This field corresponds to tts:origin - X in the TTML standard.
    member left_offset : ::Float64, "leftOffset", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # See the description in leftOffset. For topOffset, specify the position
    # of the top edge of the rectangle, as a percentage of the underlying
    # frame height, and relative to the top edge of the frame. For example,
    # \"10\" means the measurement is 10% of the underlying frame height.
    # The rectangle top edge starts at that position from the top edge of
    # the frame. This field corresponds to tts:origin - Y in the TTML
    # standard.
    member top_offset : ::Float64, "topOffset", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # See the description in leftOffset. For width, specify the entire width
    # of the rectangle as a percentage of the underlying frame width. For
    # example, \"80\" means the rectangle width is 80% of the underlying
    # frame width. The leftOffset and rectangleWidth must add up to 100% or
    # less. This field corresponds to tts:extent - X in the TTML standard.
    member width : ::Float64, "width", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Caption Selector
  class CaptionSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When specified this field indicates the three letter language code of
    # the caption track to extract from the source.
    member language_code : ::String, "languageCode"

    # **Required.**
    # Name identifier for a caption selector. This name is used to associate
    # this caption selector with one or more caption descriptions. Names
    # must be unique within an event.
    member name : ::String, "name", required: true

    # Caption selector settings.
    member selector_settings : AWS::MediaLive::CaptionSelectorSettings, "selectorSettings"

    define_shape_methods
  end

  # Caption Selector Settings
  class CaptionSelectorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member ancillary_source_settings : AWS::MediaLive::AncillarySourceSettings, "ancillarySourceSettings"

    member arib_source_settings : AWS::MediaLive::AribSourceSettings, "aribSourceSettings"

    member dvb_sub_source_settings : AWS::MediaLive::DvbSubSourceSettings, "dvbSubSourceSettings"

    member embedded_source_settings : AWS::MediaLive::EmbeddedSourceSettings, "embeddedSourceSettings"

    member scte20_source_settings : AWS::MediaLive::Scte20SourceSettings, "scte20SourceSettings"

    member scte27_source_settings : AWS::MediaLive::Scte27SourceSettings, "scte27SourceSettings"

    member teletext_source_settings : AWS::MediaLive::TeletextSourceSettings, "teletextSourceSettings"

    member smart_subtitle_source_settings : AWS::MediaLive::SmartSubtitleSourceSettings, "smartSubtitleSourceSettings"

    member webvtt_source_settings : AWS::MediaLive::WebvttSourceSettings, "webvttSourceSettings"

    define_shape_methods
  end

  # Controls how MediaLive synchronizes Elemental Inference generated
  # subtitles with video output.
  #
  # video_aligned_captions - MediaLive delays video to ensure captions are
  # synchronized with audio and video. no_video_delay - MediaLive does not
  # delay video for caption alignment. Captions output timing is adjusted to
  # align with video as captions become available.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CaptionSynchronizationMode, CaptionSynchronizationMode,
    {NoVideoDelay, "NO_VIDEO_DELAY", ""},
    {VideoAlignedCaptions, "VIDEO_ALIGNED_CAPTIONS", ""},
  )

  # Maximum CDI input resolution; SD is 480i and 576i up to 30
  # frames-per-second (fps), HD is 720p up to 60 fps / 1080i up to 30 fps,
  # FHD is 1080p up to 60 fps, UHD is 2160p up to 60 fps
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CdiInputResolution, CdiInputResolution,
    {Sd, "SD", ""},
    {Hd, "HD", ""},
    {Fhd, "FHD", ""},
    {Uhd, "UHD", ""},
  )

  # Placeholder documentation for CdiInputSpecification
  class CdiInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum CDI input resolution
    member resolution : (AWS::MediaLive::CdiInputResolution | ::String), "resolution", converter: AWS::MediaLive::Converters::CdiInputResolution

    define_shape_methods
  end

  # Placeholder documentation for Channel
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # Runtime details for the pipelines of a running channel.
    member pipeline_details : ::Array(AWS::MediaLive::PipelineDetail), "pipelineDetails"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for VPC output
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # Requested engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video in an
    # MPEG-2 transport stream. Such a channel uses this specification
    # instead of inputSpecification, and every input attached to it is a
    # MEDIACONNECT or MEDIACONNECT_ROUTER input.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # An alert on a channel
  class ChannelAlert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the alert
    member alert_type : ::String, "alertType"

    # The time when the alert was cleared
    member cleared_timestamp : ::Time, "clearedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The unique ID for this alert instance
    member id : ::String, "id"

    # The user facing alert message which can have more context
    member message : ::String, "message"

    # The ID of the pipeline this alert is associated with
    member pipeline_id : ::String, "pipelineId"

    # The time when the alert was set
    member set_timestamp : ::Time, "setTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The state of the alert
    member state : (AWS::MediaLive::ChannelAlertState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelAlertState

    define_shape_methods
  end

  # The possible states of a channel alert. SET - The alert is actively
  # happening. CLEARED - The alert is no longer happening.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ChannelAlertState, ChannelAlertState,
    {Set, "SET", ""},
    {Cleared, "CLEARED", ""},
  )

  # A standard channel has two encoding pipelines and a single pipeline
  # channel only has one.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ChannelClass, ChannelClass,
    {Standard, "STANDARD", ""},
    {SinglePipeline, "SINGLE_PIPELINE", ""},
  )

  # Placeholder documentation for ChannelEgressEndpoint
  class ChannelEgressEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Public IP of where a channel's output comes from
    member source_ip : ::String, "sourceIp"

    define_shape_methods
  end

  # Placeholder documentation for ChannelEngineVersionRequest
  class ChannelEngineVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The build identifier of the engine version to use for this channel.
    # Specify 'DEFAULT' to reset to the default version.
    member version : ::String, "version"

    define_shape_methods
  end

  # Placeholder documentation for ChannelEngineVersionResponse
  class ChannelEngineVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The UTC time when the version expires.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::DateTimeStringConverter

    # The build identifier for this version of the channel version.
    member version : ::String, "version"

    define_shape_methods
  end

  # Property of RestartChannelPipelinesRequest
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ChannelPipelineIdToRestart, ChannelPipelineIdToRestart,
    {Pipeline0, "PIPELINE_0", ""},
    {Pipeline1, "PIPELINE_1", ""},
  )

  # Used in DescribeChannelPlacementGroupResult
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ChannelPlacementGroupState, ChannelPlacementGroupState,
    {Unassigned, "UNASSIGNED", ""},
    {Assigning, "ASSIGNING", ""},
    {Assigned, "ASSIGNED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {Unassigning, "UNASSIGNING", ""},
  )

  # Placeholder documentation for ChannelState
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ChannelState, ChannelState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Idle, "IDLE", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Recovering, "RECOVERING", ""},
    {Stopping, "STOPPING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Placeholder documentation for ChannelSummary
  class ChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for any VPC outputs.
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # AnywhereSettings settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # The engine version that you requested for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # The engine version that the running pipelines are using.
    member used_channel_engine_versions : ::Array(AWS::MediaLive::ChannelEngineVersionResponse), "usedChannelEngineVersions"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video. Such a
    # channel uses this specification instead of inputSpecification.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # A request to claim an AWS Elemental device that you have purchased from
  # a third-party vendor.
  class ClaimDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The id of the device you want to claim.
    member id : ::String, "id"

    define_shape_methods
  end

  # Placeholder documentation for ClaimDeviceResponse
  class ClaimDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The comparison operator used to compare the specified statistic and the
  # threshold.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator, CloudWatchAlarmTemplateComparisonOperator,
    {GreaterThanOrEqualToThreshold, "GreaterThanOrEqualToThreshold", ""},
    {GreaterThanThreshold, "GreaterThanThreshold", ""},
    {LessThanThreshold, "LessThanThreshold", ""},
    {LessThanOrEqualToThreshold, "LessThanOrEqualToThreshold", ""},
  )

  # Placeholder documentation for CloudWatchAlarmTemplateGroupSummary
  class CloudWatchAlarmTemplateGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A cloudwatch alarm template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn", required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id", required: true

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The number of templates in a group.
    member template_count : ::Int32, "templateCount", required: true

    define_shape_methods
  end

  # The statistic to apply to the alarm's metric data.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CloudWatchAlarmTemplateStatistic, CloudWatchAlarmTemplateStatistic,
    {SampleCount, "SampleCount", ""},
    {Average, "Average", ""},
    {Sum, "Sum", ""},
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
  )

  # Placeholder documentation for CloudWatchAlarmTemplateSummary
  class CloudWatchAlarmTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A cloudwatch alarm template's ARN (Amazon Resource Name)
    member arn : ::String, "arn", required: true

    # **Required.**
    member comparison_operator : (AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator | ::String), "comparisonOperator", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateComparisonOperator, required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The number of datapoints within the evaluation period that must be
    # breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods", required: true

    # **Required.**
    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId", required: true

    # **Required.**
    # A cloudwatch alarm template's id. AWS provided templates have ids that
    # start with `aws-`
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the metric associated with the alarm. Must be compatible
    # with targetResourceType.
    member metric_name : ::String, "metricName", required: true

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    # **Required.**
    # The period, in seconds, over which the specified statistic is applied.
    member period : ::Int32, "period", required: true

    # **Required.**
    member statistic : (AWS::MediaLive::CloudWatchAlarmTemplateStatistic | ::String), "statistic", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateStatistic, required: true

    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    member target_resource_type : (AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType | ::String), "targetResourceType", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTargetResourceType, required: true

    # **Required.**
    # The threshold value to compare with the specified statistic.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member treat_missing_data : (AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData | ::String), "treatMissingData", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTreatMissingData, required: true

    define_shape_methods
  end

  # The resource type this template should dynamically generate cloudwatch
  # metric alarms for.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType, CloudWatchAlarmTemplateTargetResourceType,
    {CloudfrontDistribution, "CLOUDFRONT_DISTRIBUTION", ""},
    {MedialiveMultiplex, "MEDIALIVE_MULTIPLEX", ""},
    {MedialiveChannel, "MEDIALIVE_CHANNEL", ""},
    {MedialiveInputDevice, "MEDIALIVE_INPUT_DEVICE", ""},
    {MediapackageChannel, "MEDIAPACKAGE_CHANNEL", ""},
    {MediapackageOriginEndpoint, "MEDIAPACKAGE_ORIGIN_ENDPOINT", ""},
    {MediaconnectFlow, "MEDIACONNECT_FLOW", ""},
    {S3Bucket, "S3_BUCKET", ""},
    {MediatailorPlaybackConfiguration, "MEDIATAILOR_PLAYBACK_CONFIGURATION", ""},
    {ElementalInferenceFeed, "ELEMENTAL_INFERENCE_FEED", ""},
  )

  # Specifies how missing data points are treated when evaluating the
  # alarm's condition.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData, CloudWatchAlarmTemplateTreatMissingData,
    {NotBreaching, "notBreaching", ""},
    {Breaching, "breaching", ""},
    {Ignore, "ignore", ""},
    {Missing, "missing", ""},
  )

  # An alert on a cluster
  class ClusterAlert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the alert
    member alert_type : ::String, "alertType"

    # The ID of the channel this alert is associated with
    member channel_id : ::String, "channelId"

    # The time when the alert was cleared
    member cleared_timestamp : ::Time, "clearedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The further subtype of this alert
    member id : ::String, "id"

    # The user facing alert message which can have more context
    member message : ::String, "message"

    # The ID of the node this alert is associated with
    member node_id : ::String, "nodeId"

    # The time when the alert was set
    member set_timestamp : ::Time, "setTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The state of the alert
    member state : (AWS::MediaLive::ClusterAlertState | ::String), "state", converter: AWS::MediaLive::Converters::ClusterAlertState

    define_shape_methods
  end

  # The possible states of a cluster alert. SET - The alert is actively
  # happening. CLEARED - The alert is no longer happening.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ClusterAlertState, ClusterAlertState,
    {Set, "SET", ""},
    {Cleared, "CLEARED", ""},
  )

  # Used in DescribeClusterResult, DescribeClusterSummary,
  # UpdateClusterResult.
  class ClusterNetworkSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network interface that is the default route for traffic to and
    # from the node. MediaLive Anywhere uses this default when the
    # destination for the traffic isn't covered by the route table for any
    # of the networks. Specify the value of the appropriate
    # logicalInterfaceName parameter that you create in the
    # interfaceMappings.
    member default_route : ::String, "defaultRoute"

    # An array of interfaceMapping objects for this Cluster. Each mapping
    # logically connects one interface on the nodes with one Network. You
    # need only one mapping for each interface because all the Nodes share
    # the mapping.
    member interface_mappings : ::Array(AWS::MediaLive::InterfaceMapping), "interfaceMappings"

    define_shape_methods
  end

  # Used in a CreateClusterRequest.
  class ClusterNetworkSettingsCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify one network interface as the default route for traffic to and
    # from the Node. MediaLive Anywhere uses this default when the
    # destination for the traffic isn't covered by the route table for any
    # of the networks. Specify the value of the appropriate
    # logicalInterfaceName parameter that you create in the
    # interfaceMappings.
    member default_route : ::String, "defaultRoute"

    # An array of interfaceMapping objects for this Cluster. You must create
    # a mapping for node interfaces that you plan to use for encoding
    # traffic. You typically don't create a mapping for the management
    # interface. You define this mapping in the Cluster so that the mapping
    # can be used by all the Nodes. Each mapping logically connects one
    # interface on the nodes with one Network. Each mapping consists of a
    # pair of parameters. The logicalInterfaceName parameter creates a
    # logical name for the Node interface that handles a specific type of
    # traffic. For example, my-Inputs-Interface. The networkID parameter
    # refers to the ID of the network. When you create the Nodes in this
    # Cluster, you will associate the logicalInterfaceName with the
    # appropriate physical interface.
    member interface_mappings : ::Array(AWS::MediaLive::InterfaceMappingCreateRequest), "interfaceMappings"

    define_shape_methods
  end

  # Placeholder documentation for ClusterNetworkSettingsUpdateRequest
  class ClusterNetworkSettingsUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include this parameter only if you want to change the default route
    # for the Cluster. Specify one network interface as the default route
    # for traffic to and from the node. MediaLive Anywhere uses this default
    # when the destination for the traffic isn't covered by the route table
    # for any of the networks. Specify the value of the appropriate
    # logicalInterfaceName parameter that you create in the
    # interfaceMappings.
    member default_route : ::String, "defaultRoute"

    # An array of interfaceMapping objects for this Cluster. Include this
    # parameter only if you want to change the interface mappings for the
    # Cluster. Typically, you change the interface mappings only to fix an
    # error you made when creating the mapping. In an update request, make
    # sure that you enter the entire set of mappings again, not just the
    # mappings that you want to add or change. You define this mapping so
    # that the mapping can be used by all the Nodes. Each mapping logically
    # connects one interface on the nodes with one Network. Each mapping
    # consists of a pair of parameters. The logicalInterfaceName parameter
    # creates a logical name for the Node interface that handles a specific
    # type of traffic. For example, my-Inputs-Interface. The networkID
    # parameter refers to the ID of the network. When you create the Nodes
    # in this Cluster, you will associate the logicalInterfaceName with the
    # appropriate physical interface.
    member interface_mappings : ::Array(AWS::MediaLive::InterfaceMappingUpdateRequest), "interfaceMappings"

    define_shape_methods
  end

  # Used in DescribeClusterSummary, DescribeClusterResult,
  # UpdateClusterResult.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ClusterState, ClusterState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Used in CreateClusterSummary, DescribeClusterSummary,
  # DescribeClusterResult, UpdateClusterResult.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ClusterType, ClusterType,
    {OnPremises, "ON_PREMISES", ""},
  )

  # Cmaf Id3 Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CmafId3Behavior, CmafId3Behavior,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # A/B Watermarker settings for CMAF Ingest output groups.
  class CmafIngestAbWatermarkerIrdetoSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The "B" pipeline renditions for the additional destinations.
    member additional_destinations_alternate_destinations : ::Array(AWS::MediaLive::OutputLocationRef), "additionalDestinationsAlternateDestinations"

    # **Required.**
    # The "B" pipeline renditions for the main destination.
    member alternate_destination : AWS::MediaLive::OutputLocationRef, "alternateDestination", required: true

    # The vendor-provided custom profile values.
    member custom_profile : AWS::MediaLive::AbWatermarkingCustomProfile, "customProfile"

    # The name of the Secrets Manager secret containing the license file.
    member license : ::String, "license"

    # **Required.**
    # The vendor-provided Operator ID.
    member operator_id : ::Int32, "operatorId", required: true

    # The number of segments per watermarking bit. The total duration of the
    # watermarking bit should be the LCM (least common multiple) of all
    # segments sizes emitted by the downstream packager.
    member poly_period : ::Int32, "polyPeriod"

    # **Required.**
    # The vendor-provided profile choice.
    member profile : (AWS::MediaLive::AbWatermarkingProfile | ::String), "profile", converter: AWS::MediaLive::Converters::AbWatermarkingProfile, required: true

    # The number of bits that compose the watermarking identifier to be
    # embedded.
    member watermark_id_length : (AWS::MediaLive::AbWatermarkerIdLength | ::String), "watermarkIdLength", converter: AWS::MediaLive::Converters::AbWatermarkerIdLength

    # The vendor-provided visibility mask profile values. Used when profile
    # is set to "vmask". Vmask provides content-adaptive embedding that
    # masks out frame areas where the watermark may become visible.
    member vmask_profile : AWS::MediaLive::AbWatermarkingVmaskProfile, "vmaskProfile"

    define_shape_methods
  end

  # Add an array item for each language. Follow the order of the caption
  # descriptions. For example, if the first caption description is for
  # German, then the first array item must be for German, and its caption
  # channel must be set to 1. The second array item must be 2, and so on.
  class CmafIngestCaptionLanguageMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A number for the channel for this caption, 1 to 4.
    member caption_channel : ::Int32, "captionChannel", required: true

    # **Required.**
    # Language code for the language of the caption in this channel. For
    # example, ger/deu. See http://www.loc.gov/standards/iso639-2
    member language_code : ::String, "languageCode", required: true

    define_shape_methods
  end

  # Cmaf Ingest Group Settings
  class CmafIngestGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A HTTP destination for the tracks
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # If set to passthrough, Nielsen inaudible tones for media tracking will
    # be detected in the input audio and an equivalent ID3 tag will be
    # inserted in the output.
    member nielsen_id3_behavior : (AWS::MediaLive::CmafNielsenId3Behavior | ::String), "nielsenId3Behavior", converter: AWS::MediaLive::Converters::CmafNielsenId3Behavior

    # SCTE-35 insertion type. Option "none" indicates that a SCTE-35 marker
    # will not be inserted, nor will an IDR be inserted at the SCTE-35 cue
    # point, nor will the segment be segmented. Option "scte35WithoutIdr"
    # indicates that a SCTE-35 marker will be inserted to indicate the cue
    # point, but MediaLive will not insert an IDR on that frame nor will it
    # introduce a new segment boundary there if it wasn't already going to
    # be one (this option is required for use with downstream multiview
    # bitstream stitching workflows). Option "scte35WithoutSegmentation"
    # indicates that a SCTE-35 marker will be inserted to indicate the cue
    # point, and an IDR will be inserted on that frame so that a downstream
    # re-packager might split the segment there, but MediaLive itself will
    # not introduce a new segment boundary there.
    member scte35_type : (AWS::MediaLive::Scte35Type | ::String), "scte35Type", converter: AWS::MediaLive::Converters::Scte35Type

    # The nominal duration of segments. The units are specified in
    # SegmentLengthUnits. The segments will end on the next keyframe after
    # the specified duration, so the actual segment length might be longer,
    # and it might be a fraction of the units.
    member segment_length : ::Int32, "segmentLength"

    # Time unit for segment length parameter.
    member segment_length_units : (AWS::MediaLive::CmafIngestSegmentLengthUnits | ::String), "segmentLengthUnits", converter: AWS::MediaLive::Converters::CmafIngestSegmentLengthUnits

    # Number of milliseconds to delay the output from the second pipeline.
    member send_delay_ms : ::Int32, "sendDelayMs"

    # If set to passthrough, passes any KLV data from the input source to
    # this output.
    member klv_behavior : (AWS::MediaLive::CmafKLVBehavior | ::String), "klvBehavior", converter: AWS::MediaLive::Converters::CmafKLVBehavior

    # Change the modifier that MediaLive automatically adds to the Streams()
    # name that identifies a KLV track. The default is "klv", which means
    # the default name will be Streams(klv.cmfm). Any string you enter here
    # will replace the "klv" string.\nThe modifier can only contain:
    # numbers, letters, plus (+), minus (-), underscore (_) and period (.)
    # and has a maximum length of 100 characters.
    member klv_name_modifier : ::String, "klvNameModifier"

    # Change the modifier that MediaLive automatically adds to the Streams()
    # name that identifies a Nielsen ID3 track. The default is "nid3", which
    # means the default name will be Streams(nid3.cmfm). Any string you
    # enter here will replace the "nid3" string.\nThe modifier can only
    # contain: numbers, letters, plus (+), minus (-), underscore (_) and
    # period (.) and has a maximum length of 100 characters.
    member nielsen_id3_name_modifier : ::String, "nielsenId3NameModifier"

    # Change the modifier that MediaLive automatically adds to the Streams()
    # name for a SCTE 35 track. The default is "scte", which means the
    # default name will be Streams(scte.cmfm). Any string you enter here
    # will replace the "scte" string.\nThe modifier can only contain:
    # numbers, letters, plus (+), minus (-), underscore (_) and period (.)
    # and has a maximum length of 100 characters.
    member scte35_name_modifier : ::String, "scte35NameModifier"

    # Set to ENABLED to enable ID3 metadata insertion. To include metadata,
    # you configure other parameters in the output group, or you add an ID3
    # action to the channel schedule.
    member id3_behavior : (AWS::MediaLive::CmafId3Behavior | ::String), "id3Behavior", converter: AWS::MediaLive::Converters::CmafId3Behavior

    # Change the modifier that MediaLive automatically adds to the Streams()
    # name that identifies an ID3 track. The default is "id3", which means
    # the default name will be Streams(id3.cmfm). Any string you enter here
    # will replace the "id3" string.\nThe modifier can only contain:
    # numbers, letters, plus (+), minus (-), underscore (_) and period (.)
    # and has a maximum length of 100 characters.
    member id3_name_modifier : ::String, "id3NameModifier"

    # An array that identifies the languages in the four caption channels in
    # the embedded captions.
    member caption_language_mappings : ::Array(AWS::MediaLive::CmafIngestCaptionLanguageMapping), "captionLanguageMappings"

    # Set to none if you don't want to insert a timecode in the output.
    # Otherwise choose the frame type for the timecode.
    member timed_metadata_id3_frame : (AWS::MediaLive::CmafTimedMetadataId3Frame | ::String), "timedMetadataId3Frame", converter: AWS::MediaLive::Converters::CmafTimedMetadataId3Frame

    # If you set up to insert a timecode in the output, specify the
    # frequency for the frame, in seconds.
    member timed_metadata_id3_period : ::Int32, "timedMetadataId3Period"

    # Set to enabled to pass through ID3 metadata from the input sources.
    member timed_metadata_passthrough : (AWS::MediaLive::CmafTimedMetadataPassthrough | ::String), "timedMetadataPassthrough", converter: AWS::MediaLive::Converters::CmafTimedMetadataPassthrough

    # Optional an array of additional destinational HTTP destinations for
    # the OutputGroup outputs
    member additional_destinations : ::Array(AWS::MediaLive::AdditionalDestinations), "additionalDestinations"

    # Specifies the type of watermarking technology to use.
    member watermarking_settings : AWS::MediaLive::CmafIngestWatermarkingSettings, "watermarkingSettings"

    define_shape_methods
  end

  # Cmaf Ingest Output Settings
  class CmafIngestOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # String concatenated to the end of the destination filename. Required
    # for multiple outputs of the same type.
    member name_modifier : ::String, "nameModifier"

    # Identifies the switching set (alternative encodings of the same
    # content) that this output belongs to. Outputs that share an ID must
    # conform to the CMAF switching set constraints.
    member switching_set_id : ::String, "switchingSetId"

    define_shape_methods
  end

  # Cmaf Ingest Segment Length Units
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CmafIngestSegmentLengthUnits, CmafIngestSegmentLengthUnits,
    {Milliseconds, "MILLISECONDS", ""},
    {Seconds, "SECONDS", ""},
  )

  # A/B Watermarker settings for CMAF Ingest output groups.
  class CmafIngestWatermarkingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cmaf_ingest_ab_watermarker_irdeto_settings : AWS::MediaLive::CmafIngestAbWatermarkerIrdetoSettings, "cmafIngestAbWatermarkerIrdetoSettings"

    define_shape_methods
  end

  # Cmaf KLVBehavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CmafKLVBehavior, CmafKLVBehavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Cmaf Nielsen Id3 Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CmafNielsenId3Behavior, CmafNielsenId3Behavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Cmaf Timed Metadata Id3 Frame
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CmafTimedMetadataId3Frame, CmafTimedMetadataId3Frame,
    {None, "NONE", ""},
    {Priv, "PRIV", ""},
    {Tdrl, "TDRL", ""},
  )

  # Cmaf Timed Metadata Passthrough
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::CmafTimedMetadataPassthrough, CmafTimedMetadataPassthrough,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Property of ColorCorrectionSettings. Used for custom color space
  # conversion. The object identifies one 3D LUT file and specifies the
  # input/output color space combination that the file will be used for.
  class ColorCorrection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The color space of the input.
    member input_color_space : (AWS::MediaLive::ColorSpace | ::String), "inputColorSpace", converter: AWS::MediaLive::Converters::ColorSpace, required: true

    # **Required.**
    # The color space of the output.
    member output_color_space : (AWS::MediaLive::ColorSpace | ::String), "outputColorSpace", converter: AWS::MediaLive::Converters::ColorSpace, required: true

    # **Required.**
    # The URI of the 3D LUT file. The protocol must be 's3:' or 's3ssl:':.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # Property of encoderSettings. Controls color conversion when you are
  # using 3D LUT files to perform color conversion on video.
  class ColorCorrectionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of colorCorrections that applies when you are using 3D LUT
    # files to perform color conversion on video. Each colorCorrection
    # contains one 3D LUT file (that defines the color mapping for
    # converting an input color space to an output color space), and the
    # input/output combination that this 3D LUT file applies to. MediaLive
    # reads the color space in the input metadata, determines the color
    # space that you have specified for the output, and finds and uses the
    # LUT file that applies to this combination.
    member global_color_corrections : ::Array(AWS::MediaLive::ColorCorrection), "globalColorCorrections", required: true

    define_shape_methods
  end

  # Property of colorCorrections. When you are using 3D LUT files to perform
  # color conversion on video, these are the supported color spaces.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ColorSpace, ColorSpace,
    {Hdr10, "HDR10", ""},
    {Hlg2020, "HLG_2020", ""},
    {Rec601, "REC_601", ""},
    {Rec709, "REC_709", ""},
  )

  # Passthrough applies no color space conversion to the output
  class ColorSpacePassthroughSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for ConflictException
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Placeholder documentation for ConnectionMode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ConnectionMode, ConnectionMode,
    {Caller, "CALLER", ""},
    {Listener, "LISTENER", ""},
  )

  # Specifies the media type of the thumbnail.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ContentType, ContentType,
    {ImageJpeg, "image/jpeg", ""},
  )

  # A request to create a channel placement group.
  class CreateChannelPlacementGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # Specify a name that is unique in the Cluster. You can't change the
    # name. Names are case-sensitive.
    member name : ::String, "name"

    # An array of one ID for the Node that you want to associate with the
    # ChannelPlacementGroup. (You can't associate more than one Node with
    # the ChannelPlacementGroup.) The Node and the ChannelPlacementGroup
    # must be in the same Cluster.
    member nodes : ::Array(::String), "nodes"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources. the request.
    member request_id : ::String, "requestId"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateChannelPlacementGroupResponse
  class CreateChannelPlacementGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this ChannelPlacementGroup. It is automatically assigned
    # when the ChannelPlacementGroup is created.
    member arn : ::String, "arn"

    # Used in ListChannelPlacementGroupsResult
    member channels : ::Array(::String), "channels"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The ID of the ChannelPlacementGroup. Unique in the AWS account. The ID
    # is the resource-id portion of the ARN.
    member id : ::String, "id"

    # The name that you specified for the ChannelPlacementGroup.
    member name : ::String, "name"

    # An array with one item, which is the single Node that is associated
    # with the ChannelPlacementGroup.
    member nodes : ::Array(::String), "nodes"

    # The current state of the ChannelPlacementGroup.
    member state : (AWS::MediaLive::ChannelPlacementGroupState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelPlacementGroupState

    define_shape_methods
  end

  # A request to create a channel
  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level to write to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceCreateSettings, "maintenance"

    # Name of channel.
    member name : ::String, "name"

    # Unique request ID to be specified. This is needed to prevent retries
    # from creating multiple resources.
    member request_id : ::String, "requestId"

    # **Deprecated.**
    #
    # Deprecated field that's only usable by whitelisted customers.
    member reserved : ::String, "reserved"

    # An optional Amazon Resource Name (ARN) of the role to assume when
    # running the Channel.
    member role_arn : ::String, "roleArn"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for the VPC outputs
    member vpc : AWS::MediaLive::VpcOutputSettings, "vpc"

    # The Elemental Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::AnywhereSettings, "anywhereSettings"

    # The desired engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionRequest, "channelEngineVersion"

    member dry_run : ::Bool, "dryRun"

    # The linked channel settings for the channel.
    member linked_channel_settings : AWS::MediaLive::LinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::InferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. Set this
    # field instead of inputSpecification when the channel ingests JPEG XS
    # video in an MPEG-2 transport stream. Every input attached to the
    # channel must be a MEDIACONNECT or MEDIACONNECT_ROUTER input. You can't
    # set this field together with inputSpecification or
    # cdiInputSpecification, on a MediaLive Anywhere channel, or on a
    # channel that has a multiplex output destination.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateChannelResponse
  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member channel : AWS::MediaLive::Channel, "channel"

    define_shape_methods
  end

  # Placeholder documentation for CreateCloudWatchAlarmTemplateGroupRequest
  class CreateCloudWatchAlarmTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateCloudWatchAlarmTemplateGroupResponse
  class CreateCloudWatchAlarmTemplateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cloudwatch alarm template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for CreateCloudWatchAlarmTemplateRequest
  class CreateCloudWatchAlarmTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member comparison_operator : (AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator | ::String), "comparisonOperator", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateComparisonOperator, required: true

    # The number of datapoints within the evaluation period that must be
    # breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods", required: true

    # **Required.**
    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member group_identifier : ::String, "groupIdentifier", required: true

    # **Required.**
    # The name of the metric associated with the alarm. Must be compatible
    # with targetResourceType.
    member metric_name : ::String, "metricName", required: true

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    # **Required.**
    # The period, in seconds, over which the specified statistic is applied.
    member period : ::Int32, "period", required: true

    # **Required.**
    member statistic : (AWS::MediaLive::CloudWatchAlarmTemplateStatistic | ::String), "statistic", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateStatistic, required: true

    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    member target_resource_type : (AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType | ::String), "targetResourceType", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTargetResourceType, required: true

    # **Required.**
    # The threshold value to compare with the specified statistic.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member treat_missing_data : (AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData | ::String), "treatMissingData", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTreatMissingData, required: true

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateCloudWatchAlarmTemplateResponse
  class CreateCloudWatchAlarmTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cloudwatch alarm template's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member comparison_operator : (AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator | ::String), "comparisonOperator", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateComparisonOperator

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of datapoints within the evaluation period that must be
    # breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # A resource's optional description.
    member description : ::String, "description"

    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods"

    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId"

    # A cloudwatch alarm template's id. AWS provided templates have ids that
    # start with `aws-`
    member id : ::String, "id"

    # The name of the metric associated with the alarm. Must be compatible
    # with targetResourceType.
    member metric_name : ::String, "metricName"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    # The period, in seconds, over which the specified statistic is applied.
    member period : ::Int32, "period"

    member statistic : (AWS::MediaLive::CloudWatchAlarmTemplateStatistic | ::String), "statistic", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateStatistic

    member tags : ::Hash(::String, ::String), "tags"

    member target_resource_type : (AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType | ::String), "targetResourceType", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTargetResourceType

    # The threshold value to compare with the specified statistic.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter

    member treat_missing_data : (AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData | ::String), "treatMissingData", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTreatMissingData

    define_shape_methods
  end

  # Create as many Clusters as you want, but create at least one. Each
  # Cluster groups together Nodes that you want to treat as a collection.
  # Within the Cluster, you will set up some Nodes as active Nodes, and some
  # as backup Nodes, for Node failover purposes. Each Node can belong to
  # only one Cluster.
  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify a type. All the Nodes that you later add to this Cluster must
    # be this type of hardware. One Cluster instance can't contain different
    # hardware types. You won't be able to change this parameter after you
    # create the Cluster.
    member cluster_type : (AWS::MediaLive::ClusterType | ::String), "clusterType", converter: AWS::MediaLive::Converters::ClusterType

    # The ARN of the IAM role for the Node in this Cluster. The role must
    # include all the operations that you expect these Node to perform. If
    # necessary, create a role in IAM, then attach it here.
    member instance_role_arn : ::String, "instanceRoleArn"

    # Specify a name that is unique in the AWS account. We recommend that
    # you assign a name that hints at the types of Nodes in the Cluster.
    # Names are case-sensitive.
    member name : ::String, "name"

    # Network settings that connect the Nodes in the Cluster to one or more
    # of the Networks that the Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettingsCreateRequest, "networkSettings"

    # The unique ID of the request.
    member request_id : ::String, "requestId"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateClusterResponse
  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Cluster. It is automatically assigned when the Cluster
    # is created.
    member arn : ::String, "arn"

    member channel_ids : ::Array(::String), "channelIds"

    # The hardware type for the Cluster
    member cluster_type : (AWS::MediaLive::ClusterType | ::String), "clusterType", converter: AWS::MediaLive::Converters::ClusterType

    # The ID of the Cluster. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the IAM role for the Node in this Cluster. Any Nodes that
    # are associated with this Cluster assume this role. The role gives
    # permissions to the operations that you expect these Node to perform.
    member instance_role_arn : ::String, "instanceRoleArn"

    # The name that you specified for the Cluster.
    member name : ::String, "name"

    # Network settings that connect the Nodes in the Cluster to one or more
    # of the Networks that the Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettings, "networkSettings"

    # The current state of the Cluster.
    member state : (AWS::MediaLive::ClusterState | ::String), "state", converter: AWS::MediaLive::Converters::ClusterState

    define_shape_methods
  end

  # Placeholder documentation for CreateEventBridgeRuleTemplateGroupRequest
  class CreateEventBridgeRuleTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateEventBridgeRuleTemplateGroupResponse
  class CreateEventBridgeRuleTemplateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An eventbridge rule template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for CreateEventBridgeRuleTemplateRequest
  class CreateEventBridgeRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A resource's optional description.
    member description : ::String, "description"

    member event_targets : ::Array(AWS::MediaLive::EventBridgeRuleTemplateTarget), "eventTargets"

    # **Required.**
    member event_type : (AWS::MediaLive::EventBridgeRuleTemplateEventType | ::String), "eventType", converter: AWS::MediaLive::Converters::EventBridgeRuleTemplateEventType, required: true

    # **Required.**
    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member group_identifier : ::String, "groupIdentifier", required: true

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateEventBridgeRuleTemplateResponse
  class CreateEventBridgeRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An eventbridge rule template's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    member event_targets : ::Array(AWS::MediaLive::EventBridgeRuleTemplateTarget), "eventTargets"

    member event_type : (AWS::MediaLive::EventBridgeRuleTemplateEventType | ::String), "eventType", converter: AWS::MediaLive::Converters::EventBridgeRuleTemplateEventType

    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId"

    # An eventbridge rule template's id. AWS provided templates have ids
    # that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The name of the input
  class CreateInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Destination settings for PUSH type inputs.
    member destinations : ::Array(AWS::MediaLive::InputDestinationRequest), "destinations"

    # Settings for the devices.
    member input_devices : ::Array(AWS::MediaLive::InputDeviceSettings), "inputDevices"

    # A list of security groups referenced by IDs to attach to the input.
    member input_security_groups : ::Array(::String), "inputSecurityGroups"

    # A list of the MediaConnect Flows that you want to use in this input.
    # You can specify as few as one Flow and presently, as many as two. The
    # only requirement is when you have more than one is that each Flow is
    # in a separate Availability Zone as this ensures your EML input is
    # redundant to AZ issues.
    member media_connect_flows : ::Array(AWS::MediaLive::MediaConnectFlowRequest), "mediaConnectFlows"

    # Name of the input.
    member name : ::String, "name"

    # Unique identifier of the request to ensure the request is handled
    # exactly once in case of retries.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the role this input assumes during
    # and after creation.
    member role_arn : ::String, "roleArn"

    # The source URLs for a PULL-type input. Every PULL type input needs
    # exactly two source URLs for redundancy. Only specify sources for PULL
    # type Inputs. Leave Destinations empty.
    member sources : ::Array(AWS::MediaLive::InputSourceRequest), "sources"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    member type_ : (AWS::MediaLive::InputType | ::String), "type", converter: AWS::MediaLive::Converters::InputType

    member vpc : AWS::MediaLive::InputVpcRequest, "vpc"

    # The settings associated with an SRT input.
    member srt_settings : AWS::MediaLive::SrtSettingsRequest, "srtSettings"

    # The location of this input. AWS, for an input existing in the AWS
    # Cloud, On-Prem for an input in a customer network.
    member input_network_location : (AWS::MediaLive::InputNetworkLocation | ::String), "inputNetworkLocation", converter: AWS::MediaLive::Converters::InputNetworkLocation

    # Multicast Input settings.
    member multicast_settings : AWS::MediaLive::MulticastSettingsCreateRequest, "multicastSettings"

    # Include this parameter if the input is a SMPTE 2110 input, to identify
    # the stream sources for this input.
    member smpte2110_receiver_group_settings : AWS::MediaLive::Smpte2110ReceiverGroupSettings, "smpte2110ReceiverGroupSettings"

    member sdi_sources : ::Array(::String), "sdiSources"

    member router_settings : AWS::MediaLive::RouterSettings, "routerSettings"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateInputResponse
  class CreateInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member input : AWS::MediaLive::Input, "input"

    define_shape_methods
  end

  # The IPv4 CIDRs to whitelist for this Input Security Group
  class CreateInputSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # List of IPv4 CIDR addresses to whitelist
    member whitelist_rules : ::Array(AWS::MediaLive::InputWhitelistRuleCidr), "whitelistRules"

    define_shape_methods
  end

  # Placeholder documentation for CreateInputSecurityGroupResponse
  class CreateInputSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member security_group : AWS::MediaLive::InputSecurityGroup, "securityGroup"

    define_shape_methods
  end

  # A request to create a program in a multiplex.
  class CreateMultiplexProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the multiplex where the program is to be created.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # **Required.**
    # The settings for this multiplex program.
    member multiplex_program_settings : AWS::MediaLive::MultiplexProgramSettings, "multiplexProgramSettings", required: true

    # **Required.**
    # Name of multiplex program.
    member program_name : ::String, "programName", required: true

    # **Required.**
    # Unique request ID. This prevents retries from creating multiple
    # resources.
    member request_id : ::String, "requestId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateMultiplexProgramResponse
  class CreateMultiplexProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The newly created multiplex program.
    member multiplex_program : AWS::MediaLive::MultiplexProgram, "multiplexProgram"

    define_shape_methods
  end

  # A request to create a multiplex.
  class CreateMultiplexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of availability zones for the multiplex. You must specify
    # exactly two.
    member availability_zones : ::Array(::String), "availabilityZones", required: true

    # **Required.**
    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings", required: true

    # **Required.**
    # Name of multiplex.
    member name : ::String, "name", required: true

    # **Required.**
    # Unique request ID. This prevents retries from creating multiple
    # resources.
    member request_id : ::String, "requestId", required: true

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateMultiplexResponse
  class CreateMultiplexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The newly created multiplex.
    member multiplex : AWS::MediaLive::Multiplex, "multiplex"

    define_shape_methods
  end

  # A request to create a Network.
  class CreateNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of IpPoolCreateRequests that identify a collection of IP
    # addresses in your network that you want to reserve for use in
    # MediaLive Anywhere. MediaLiveAnywhere uses these IP addresses for Push
    # inputs (in both Bridge and NATnetworks) and for output destinations
    # (only in Bridge networks). EachIpPoolUpdateRequest specifies one CIDR
    # block.
    member ip_pools : ::Array(AWS::MediaLive::IpPoolCreateRequest), "ipPools"

    # Specify a name that is unique in the AWS account. We recommend that
    # you assign a name that hints at the type of traffic on the network.
    # Names are case-sensitive.
    member name : ::String, "name"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    # An array of routes that MediaLive Anywhere needs to know about in
    # order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::RouteCreateRequest), "routes"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateNetworkResponse
  class CreateNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Network. It is automatically assigned when the Network
    # is created.
    member arn : ::String, "arn"

    member associated_cluster_ids : ::Array(::String), "associatedClusterIds"

    # The ID of the Network. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # An array of IpPools in your organization's network that identify a
    # collection of IP addresses in this network that are reserved for use
    # in MediaLive Anywhere. MediaLive Anywhere uses these IP addresses for
    # Push inputs (in both Bridge and NAT networks) and for output
    # destinations (only in Bridge networks). Each IpPool specifies one CIDR
    # block.
    member ip_pools : ::Array(AWS::MediaLive::IpPool), "ipPools"

    # The name that you specified for the Network.
    member name : ::String, "name"

    # An array of routes that MediaLive Anywhere needs to know about in
    # order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::Route), "routes"

    # The current state of the Network. Only MediaLive Anywhere can change
    # the state.
    member state : (AWS::MediaLive::NetworkState | ::String), "state", converter: AWS::MediaLive::Converters::NetworkState

    define_shape_methods
  end

  # A request to create a new node registration script.
  class CreateNodeRegistrationScriptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # If you're generating a re-registration script for an already existing
    # node, this is where you provide the id.
    member id : ::String, "id"

    # Specify a pattern for MediaLive Anywhere to use to assign a name to
    # each Node in the Cluster. The pattern can include the variables $hn
    # (hostname of the node hardware) and $ts for the date and time that the
    # Node is created, in UTC (for example, 2024-08-20T23:35:12Z).
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    # The initial role of the Node in the Cluster. ACTIVE means the Node is
    # available for encoding. BACKUP means the Node is a redundant Node and
    # might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateNodeRegistrationScriptResponse
  class CreateNodeRegistrationScriptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A script that can be run on a Bring Your Own Device Elemental Anywhere
    # system to create a node in a cluster.
    member node_registration_script : ::String, "nodeRegistrationScript"

    define_shape_methods
  end

  # A request to create a node
  class CreateNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # The user-specified name of the Node to be created.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMappingCreateRequest), "nodeInterfaceMappings"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    # The initial role of the Node in the Cluster. ACTIVE means the Node is
    # available for encoding. BACKUP means the Node is a redundant Node and
    # might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateNodeResponse
  class CreateNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Node. It is automatically assigned when the Node is
    # created.
    member arn : ::String, "arn"

    # An array of IDs. Each ID is one ChannelPlacementGroup that is
    # associated with this Node. Empty if the Node is not yet associated
    # with any groups.
    member channel_placement_groups : ::Array(::String), "channelPlacementGroups"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The current connection state of the Node.
    member connection_state : (AWS::MediaLive::NodeConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::NodeConnectionState

    # The unique ID of the Node. Unique in the Cluster. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the EC2 instance hosting the Node.
    member instance_arn : ::String, "instanceArn"

    # The name that you specified for the Node.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # The initial role current role of the Node in the Cluster. ACTIVE means
    # the Node is available for encoding. BACKUP means the Node is a
    # redundant Node and might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The current state of the Node.
    member state : (AWS::MediaLive::NodeState | ::String), "state", converter: AWS::MediaLive::Converters::NodeState

    # An array of SDI source mappings. Each mapping connects one logical
    # SdiSource to the physical SDI card and port that the physical SDI
    # source uses.
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMapping), "sdiSourceMappings"

    define_shape_methods
  end

  # A request to create a partner input
  class CreatePartnerInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ID of the input.
    member input_id : ::String, "InputId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputId"}

    # Unique identifier of the request to ensure the request is handled
    # exactly once in case of retries.
    member request_id : ::String, "requestId"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreatePartnerInputResponse
  class CreatePartnerInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member input : AWS::MediaLive::Input, "input"

    define_shape_methods
  end

  # A request to create a SdiSource.
  class CreateSdiSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Applies only if the type is QUAD. Specify the mode for handling the
    # quad-link signal: QUADRANT or INTERLEAVE.
    member mode : (AWS::MediaLive::SdiSourceMode | ::String), "mode", converter: AWS::MediaLive::Converters::SdiSourceMode

    # Specify a name that is unique in the AWS account. We recommend you
    # assign a name that describes the source, for example curling-cameraA.
    # Names are case-sensitive.
    member name : ::String, "name"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Specify the type of the SDI source: SINGLE: The source is a
    # single-link source. QUAD: The source is one part of a quad-link
    # source.
    member type_ : (AWS::MediaLive::SdiSourceType | ::String), "type", converter: AWS::MediaLive::Converters::SdiSourceType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateSdiSourceResponse
  class CreateSdiSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for the SDI source.
    member sdi_source : AWS::MediaLive::SdiSource, "sdiSource"

    define_shape_methods
  end

  # Placeholder documentation for CreateSignalMapRequest
  class CreateSignalMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cloud_watch_alarm_template_group_identifiers : ::Array(::String), "cloudWatchAlarmTemplateGroupIdentifiers"

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn", required: true

    member event_bridge_rule_template_group_identifiers : ::Array(::String), "eventBridgeRuleTemplateGroupIdentifiers"

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    # An ID that you assign to a create request. This ID ensures idempotency
    # when creating resources.
    member request_id : ::String, "requestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for CreateSignalMapResponse
  class CreateSignalMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A signal map's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member cloud_watch_alarm_template_group_ids : ::Array(::String), "cloudWatchAlarmTemplateGroupIds"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn"

    # Error message associated with a failed creation or failed update
    # attempt of a signal map.
    member error_message : ::String, "errorMessage"

    member event_bridge_rule_template_group_ids : ::Array(::String), "eventBridgeRuleTemplateGroupIds"

    member failed_media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "failedMediaResourceMap"

    # A signal map's id.
    member id : ::String, "id"

    member last_discovered_at : ::Time, "lastDiscoveredAt", converter: AWS::JSON::DateTimeStringConverter

    member last_successful_monitor_deployment : AWS::MediaLive::SuccessfulMonitorDeployment, "lastSuccessfulMonitorDeployment"

    member media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "mediaResourceMap"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # If true, there are pending monitor changes for this signal map that
    # can be deployed.
    member monitor_changes_pending_deployment : ::Bool, "monitorChangesPendingDeployment"

    member monitor_deployment : AWS::MediaLive::MonitorDeployment, "monitorDeployment"

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member status : (AWS::MediaLive::SignalMapStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapStatus

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for CreateTagsRequest
  class CreateTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Dash Role Audio
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DashRoleAudio, DashRoleAudio,
    {Alternate, "ALTERNATE", ""},
    {Commentary, "COMMENTARY", ""},
    {Description, "DESCRIPTION", ""},
    {Dub, "DUB", ""},
    {Emergency, "EMERGENCY", ""},
    {EnhancedAudioIntelligibility, "ENHANCED-AUDIO-INTELLIGIBILITY", ""},
    {Karaoke, "KARAOKE", ""},
    {Main, "MAIN", ""},
    {Supplementary, "SUPPLEMENTARY", ""},
  )

  # Dash Role Caption
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DashRoleCaption, DashRoleCaption,
    {Alternate, "ALTERNATE", ""},
    {Caption, "CAPTION", ""},
    {Commentary, "COMMENTARY", ""},
    {Description, "DESCRIPTION", ""},
    {Dub, "DUB", ""},
    {Easyreader, "EASYREADER", ""},
    {Emergency, "EMERGENCY", ""},
    {ForcedSubtitle, "FORCED-SUBTITLE", ""},
    {Karaoke, "KARAOKE", ""},
    {Main, "MAIN", ""},
    {Metadata, "METADATA", ""},
    {Subtitle, "SUBTITLE", ""},
    {Supplementary, "SUPPLEMENTARY", ""},
  )

  # Placeholder documentation for DeleteChannelPlacementGroupRequest
  class DeleteChannelPlacementGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the channel placement group.
    member channel_placement_group_id : ::String, "ChannelPlacementGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelPlacementGroupId"}

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteChannelPlacementGroupResponse
  class DeleteChannelPlacementGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this ChannelPlacementGroup. It is automatically assigned
    # when the ChannelPlacementGroup is created.
    member arn : ::String, "arn"

    # Used in ListChannelPlacementGroupsResult
    member channels : ::Array(::String), "channels"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The ID of the ChannelPlacementGroup. Unique in the AWS account. The ID
    # is the resource-id portion of the ARN.
    member id : ::String, "id"

    # The name that you specified for the ChannelPlacementGroup.
    member name : ::String, "name"

    # An array with one item, which is the single Node that is associated
    # with the ChannelPlacementGroup.
    member nodes : ::Array(::String), "nodes"

    # The current state of the ChannelPlacementGroup.
    member state : (AWS::MediaLive::ChannelPlacementGroupState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelPlacementGroupState

    define_shape_methods
  end

  # Placeholder documentation for DeleteChannelRequest
  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ID of the channel.
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteChannelResponse
  class DeleteChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # Runtime details for the pipelines of a running channel.
    member pipeline_details : ::Array(AWS::MediaLive::PipelineDetail), "pipelineDetails"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for VPC output
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # Requested engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video in an
    # MPEG-2 transport stream. Such a channel uses this specification
    # instead of inputSpecification, and every input attached to it is a
    # MEDIACONNECT or MEDIACONNECT_ROUTER input.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # Placeholder documentation for DeleteCloudWatchAlarmTemplateGroupRequest
  class DeleteCloudWatchAlarmTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteCloudWatchAlarmTemplateRequest
  class DeleteCloudWatchAlarmTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A cloudwatch alarm template's identifier. Can be either be its id or
    # current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteClusterRequest
  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteClusterResponse
  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Cluster. It is automatically assigned when the Cluster
    # is created.
    member arn : ::String, "arn"

    member channel_ids : ::Array(::String), "channelIds"

    # The hardware type for the Cluster
    member cluster_type : (AWS::MediaLive::ClusterType | ::String), "clusterType", converter: AWS::MediaLive::Converters::ClusterType

    # The ID of the Cluster. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the IAM role for the Node in this Cluster. Any Nodes that
    # are associated with this Cluster assume this role. The role gives
    # permissions to the operations that you expect these Node to perform.
    member instance_role_arn : ::String, "instanceRoleArn"

    # The name that you specified for the Cluster.
    member name : ::String, "name"

    # Network settings that connect the Nodes in the Cluster to one or more
    # of the Networks that the Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettings, "networkSettings"

    # The current state of the Cluster.
    member state : (AWS::MediaLive::ClusterState | ::String), "state", converter: AWS::MediaLive::Converters::ClusterState

    define_shape_methods
  end

  # Placeholder documentation for DeleteEventBridgeRuleTemplateGroupRequest
  class DeleteEventBridgeRuleTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteEventBridgeRuleTemplateRequest
  class DeleteEventBridgeRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An eventbridge rule template's identifier. Can be either be its id or
    # current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteInputRequest
  class DeleteInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ID of the input
    member input_id : ::String, "InputId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteInputResponse
  class DeleteInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Placeholder documentation for DeleteInputSecurityGroupRequest
  class DeleteInputSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Input Security Group to delete
    member input_security_group_id : ::String, "InputSecurityGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputSecurityGroupId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteInputSecurityGroupResponse
  class DeleteInputSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Placeholder documentation for DeleteMultiplexProgramRequest
  class DeleteMultiplexProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex that the program belongs to.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # **Required.**
    # The multiplex program name.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteMultiplexProgramResponse
  class DeleteMultiplexProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MediaLive channel associated with the program.
    member channel_id : ::String, "channelId"

    # The settings for this multiplex program.
    member multiplex_program_settings : AWS::MediaLive::MultiplexProgramSettings, "multiplexProgramSettings"

    # The packet identifier map for this multiplex program.
    member packet_identifiers_map : AWS::MediaLive::MultiplexProgramPacketIdentifiersMap, "packetIdentifiersMap"

    # Contains information about the current sources for the specified
    # program in the specified multiplex. Keep in mind that each multiplex
    # pipeline connects to both pipelines in a given source channel (the
    # channel identified by the program). But only one of those channel
    # pipelines is ever active at one time.
    member pipeline_details : ::Array(AWS::MediaLive::MultiplexProgramPipelineDetail), "pipelineDetails"

    # The name of the multiplex program.
    member program_name : ::String, "programName"

    define_shape_methods
  end

  # Placeholder documentation for DeleteMultiplexRequest
  class DeleteMultiplexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteMultiplexResponse
  class DeleteMultiplexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the multiplex.
    member arn : ::String, "arn"

    # A list of availability zones for the multiplex.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of the multiplex output destinations.
    member destinations : ::Array(AWS::MediaLive::MultiplexOutputDestination), "destinations"

    # The unique id of the multiplex.
    member id : ::String, "id"

    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings"

    # The name of the multiplex.
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The number of programs in the multiplex.
    member program_count : ::Int32, "programCount"

    # The current state of the multiplex.
    member state : (AWS::MediaLive::MultiplexState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for DeleteNetworkRequest
  class DeleteNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteNetworkResponse
  class DeleteNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Network. It is automatically assigned when the Network
    # is created.
    member arn : ::String, "arn"

    member associated_cluster_ids : ::Array(::String), "associatedClusterIds"

    # The ID of the Network. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # An array of IpPools in your organization's network that identify a
    # collection of IP addresses in this network that are reserved for use
    # in MediaLive Anywhere. MediaLive Anywhere uses these IP addresses for
    # Push inputs (in both Bridge and NAT networks) and for output
    # destinations (only in Bridge networks). Each IpPool specifies one CIDR
    # block.
    member ip_pools : ::Array(AWS::MediaLive::IpPool), "ipPools"

    # The name that you specified for the Network.
    member name : ::String, "name"

    # An array of routes that MediaLive Anywhere needs to know about in
    # order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::Route), "routes"

    # The current state of the Network. Only MediaLive Anywhere can change
    # the state.
    member state : (AWS::MediaLive::NetworkState | ::String), "state", converter: AWS::MediaLive::Converters::NetworkState

    define_shape_methods
  end

  # Placeholder documentation for DeleteNodeRequest
  class DeleteNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # **Required.**
    # The ID of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteNodeResponse
  class DeleteNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Node. It is automatically assigned when the Node is
    # created.
    member arn : ::String, "arn"

    # An array of IDs. Each ID is one ChannelPlacementGroup that is
    # associated with this Node. Empty if the Node is not yet associated
    # with any groups.
    member channel_placement_groups : ::Array(::String), "channelPlacementGroups"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The current connection state of the Node.
    member connection_state : (AWS::MediaLive::NodeConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::NodeConnectionState

    # The unique ID of the Node. Unique in the Cluster. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the EC2 instance hosting the Node.
    member instance_arn : ::String, "instanceArn"

    # The name that you specified for the Node.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # The initial role current role of the Node in the Cluster. ACTIVE means
    # the Node is available for encoding. BACKUP means the Node is a
    # redundant Node and might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The current state of the Node.
    member state : (AWS::MediaLive::NodeState | ::String), "state", converter: AWS::MediaLive::Converters::NodeState

    # An array of SDI source mappings. Each mapping connects one logical
    # SdiSource to the physical SDI card and port that the physical SDI
    # source uses.
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMapping), "sdiSourceMappings"

    define_shape_methods
  end

  # Placeholder documentation for DeleteReservationRequest
  class DeleteReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique reservation ID, e.g. '1234567'
    member reservation_id : ::String, "ReservationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ReservationId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteReservationResponse
  class DeleteReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique reservation ARN, e.g.
    # 'arn:aws:medialive:us-west-2:123456789012:reservation:1234567'
    member arn : ::String, "arn"

    # Number of reserved resources
    member count : ::Int32, "count"

    # Currency code for usagePrice and fixedPrice in ISO-4217 format, e.g.
    # 'USD'
    member currency_code : ::String, "currencyCode"

    # Lease duration, e.g. '12'
    member duration : ::Int32, "duration"

    # Units for duration, e.g. 'MONTHS'
    member duration_units : (AWS::MediaLive::OfferingDurationUnits | ::String), "durationUnits", converter: AWS::MediaLive::Converters::OfferingDurationUnits

    # Reservation UTC end date and time in ISO-8601 format, e.g.
    # '2019-03-01T00:00:00'
    member end_ : ::String, "end"

    # One-time charge for each reserved resource, e.g. '0.0' for a
    # NO_UPFRONT offering
    member fixed_price : ::Float64, "fixedPrice", converter: AWS::JSON::Float64Converter

    # User specified reservation name
    member name : ::String, "name"

    # Offering description, e.g. 'HD AVC output at 10-20 Mbps, 30 fps, and
    # standard VQ in US West (Oregon)'
    member offering_description : ::String, "offeringDescription"

    # Unique offering ID, e.g. '87654321'
    member offering_id : ::String, "offeringId"

    # Offering type, e.g. 'NO_UPFRONT'
    member offering_type : (AWS::MediaLive::OfferingType | ::String), "offeringType", converter: AWS::MediaLive::Converters::OfferingType

    # AWS region, e.g. 'us-west-2'
    member region : ::String, "region"

    # Renewal settings for the reservation
    member renewal_settings : AWS::MediaLive::RenewalSettings, "renewalSettings"

    # Unique reservation ID, e.g. '1234567'
    member reservation_id : ::String, "reservationId"

    # Resource configuration details
    member resource_specification : AWS::MediaLive::ReservationResourceSpecification, "resourceSpecification"

    # Reservation UTC start date and time in ISO-8601 format, e.g.
    # '2018-03-01T00:00:00'
    member start : ::String, "start"

    # Current state of reservation, e.g. 'ACTIVE'
    member state : (AWS::MediaLive::ReservationState | ::String), "state", converter: AWS::MediaLive::Converters::ReservationState

    # A collection of key-value pairs
    member tags : ::Hash(::String, ::String), "tags"

    # Recurring usage charge for each reserved resource, e.g. '157.0'
    member usage_price : ::Float64, "usagePrice", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Placeholder documentation for DeleteScheduleRequest
  class DeleteScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Id of the channel whose schedule is being deleted.
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteScheduleResponse
  class DeleteScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Placeholder documentation for DeleteSdiSourceRequest
  class DeleteSdiSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SdiSource.
    member sdi_source_id : ::String, "SdiSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "SdiSourceId"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteSdiSourceResponse
  class DeleteSdiSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for the SDI source.
    member sdi_source : AWS::MediaLive::SdiSource, "sdiSource"

    define_shape_methods
  end

  # Placeholder documentation for DeleteSignalMapRequest
  class DeleteSignalMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A signal map's identifier. Can be either be its id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for DeleteTagsRequest
  class DeleteTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # An array of tag keys to delete
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Placeholder documentation for DescribeAccountConfigurationRequest
  class DescribeAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Placeholder documentation for DescribeAccountConfigurationResponse
  class DescribeAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member account_configuration : AWS::MediaLive::AccountConfiguration, "accountConfiguration"

    define_shape_methods
  end

  # Elemental anywhere settings
  class DescribeAnywhereSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the channel placement group for the channel.
    member channel_placement_group_id : ::String, "channelPlacementGroupId"

    # The ID of the cluster for the channel.
    member cluster_id : ::String, "clusterId"

    define_shape_methods
  end

  # Placeholder documentation for DescribeChannelPlacementGroupRequest
  class DescribeChannelPlacementGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the channel placement group.
    member channel_placement_group_id : ::String, "ChannelPlacementGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelPlacementGroupId"}

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeChannelPlacementGroupResponse
  class DescribeChannelPlacementGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this ChannelPlacementGroup. It is automatically assigned
    # when the ChannelPlacementGroup is created.
    member arn : ::String, "arn"

    # Used in ListChannelPlacementGroupsResult
    member channels : ::Array(::String), "channels"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The ID of the ChannelPlacementGroup. Unique in the AWS account. The ID
    # is the resource-id portion of the ARN.
    member id : ::String, "id"

    # The name that you specified for the ChannelPlacementGroup.
    member name : ::String, "name"

    # An array with one item, which is the single Node that is associated
    # with the ChannelPlacementGroup.
    member nodes : ::Array(::String), "nodes"

    # The current state of the ChannelPlacementGroup.
    member state : (AWS::MediaLive::ChannelPlacementGroupState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelPlacementGroupState

    define_shape_methods
  end

  # Contains the response for ListChannelPlacementGroups
  class DescribeChannelPlacementGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this ChannelPlacementGroup. It is automatically assigned
    # when the ChannelPlacementGroup is created.
    member arn : ::String, "arn"

    # Used in ListChannelPlacementGroupsResult
    member channels : ::Array(::String), "channels"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The ID of the ChannelPlacementGroup. Unique in the AWS account. The ID
    # is the resource-id portion of the ARN.
    member id : ::String, "id"

    # The name that you specified for the ChannelPlacementGroup.
    member name : ::String, "name"

    # An array with one item, which is the single Node that is associated
    # with the ChannelPlacementGroup.
    member nodes : ::Array(::String), "nodes"

    # The current state of the ChannelPlacementGroup.
    member state : (AWS::MediaLive::ChannelPlacementGroupState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelPlacementGroupState

    define_shape_methods
  end

  # Placeholder documentation for DescribeChannelRequest
  class DescribeChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # channel ID
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeChannelResponse
  class DescribeChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # Runtime details for the pipelines of a running channel.
    member pipeline_details : ::Array(AWS::MediaLive::PipelineDetail), "pipelineDetails"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for VPC output
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # Requested engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video in an
    # MPEG-2 transport stream. Such a channel uses this specification
    # instead of inputSpecification, and every input attached to it is a
    # MEDIACONNECT or MEDIACONNECT_ROUTER input.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # Placeholder documentation for DescribeClusterRequest
  class DescribeClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeClusterResponse
  class DescribeClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Cluster. It is automatically assigned when the Cluster
    # is created.
    member arn : ::String, "arn"

    member channel_ids : ::Array(::String), "channelIds"

    # The hardware type for the Cluster
    member cluster_type : (AWS::MediaLive::ClusterType | ::String), "clusterType", converter: AWS::MediaLive::Converters::ClusterType

    # The ID of the Cluster. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the IAM role for the Node in this Cluster. Any Nodes that
    # are associated with this Cluster assume this role. The role gives
    # permissions to the operations that you expect these Node to perform.
    member instance_role_arn : ::String, "instanceRoleArn"

    # The name that you specified for the Cluster.
    member name : ::String, "name"

    # Network settings that connect the Nodes in the Cluster to one or more
    # of the Networks that the Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettings, "networkSettings"

    # The current state of the Cluster.
    member state : (AWS::MediaLive::ClusterState | ::String), "state", converter: AWS::MediaLive::Converters::ClusterState

    define_shape_methods
  end

  # Used in ListClustersResult.
  class DescribeClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Cluster. It is automatically assigned when the Cluster
    # is created.
    member arn : ::String, "arn"

    # An array of the IDs of the Channels that are associated with this
    # Cluster. One Channel is associated with the Cluster as follows: A
    # Channel belongs to a ChannelPlacementGroup. A ChannelPlacementGroup is
    # attached to a Node. A Node belongs to a Cluster.
    member channel_ids : ::Array(::String), "channelIds"

    # The hardware type for the Cluster.
    member cluster_type : (AWS::MediaLive::ClusterType | ::String), "clusterType", converter: AWS::MediaLive::Converters::ClusterType

    # The ID of the Cluster. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the IAM role for the Node in this Cluster. Any Nodes that
    # are associated with this Cluster assume this role. The role gives
    # permissions to the operations that you expect these Node to perform.
    member instance_role_arn : ::String, "instanceRoleArn"

    # The name that you specified for the Cluster.
    member name : ::String, "name"

    # Network settings that connect the Nodes in the Cluster to one or more
    # of the Networks that the Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettings, "networkSettings"

    # The current state of the Cluster.
    member state : (AWS::MediaLive::ClusterState | ::String), "state", converter: AWS::MediaLive::Converters::ClusterState

    define_shape_methods
  end

  # Details of a follower channel in a linked pair
  class DescribeFollowerChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies this as a follower channel
    member linked_channel_type : (AWS::MediaLive::LinkedChannelType | ::String), "linkedChannelType", converter: AWS::MediaLive::Converters::LinkedChannelType

    # The ARN of the primary channel this channel follows
    member primary_channel_arn : ::String, "primaryChannelArn"

    define_shape_methods
  end

  # Configures Elemental Inference features in a channel.
  class DescribeInferenceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the feed resource that is associated with this channel. The
    # feed is a resource in the Elemental Inference service.
    member feed_arn : ::String, "feedArn"

    # A list of audio feed inputs that map audio selectors in the channel to
    # feed inputs on the associated Elemental Inference feed.
    member audio_feed_inputs : ::Array(AWS::MediaLive::AudioFeedInput), "audioFeedInputs"

    # The set of Contextual Metadata Enrichment methods enabled for this
    # channel. Each method represents a specific way the channel uses the
    # inference feed to augment its output with contextual metadata.
    member enrichment_methods : ::Array((AWS::MediaLive::EnrichmentMethod | ::String)), "enrichmentMethods", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::EnrichmentMethod)

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputDeviceRequest
  class DescribeInputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of this input device. For example, hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputDeviceResponse
  class DescribeInputDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ARN of the input device.
    member arn : ::String, "arn"

    # The state of the connection between the input device and AWS.
    member connection_state : (AWS::MediaLive::InputDeviceConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::InputDeviceConnectionState

    # The status of the action to synchronize the device configuration. If
    # you change the configuration of the input device (for example, the
    # maximum bitrate), MediaLive sends the new data to the device. The
    # device might not update itself immediately. SYNCED means the device
    # has updated its configuration. SYNCING means that it has not updated
    # its configuration.
    member device_settings_sync_state : (AWS::MediaLive::DeviceSettingsSyncState | ::String), "deviceSettingsSyncState", converter: AWS::MediaLive::Converters::DeviceSettingsSyncState

    # The status of software on the input device.
    member device_update_status : (AWS::MediaLive::DeviceUpdateStatus | ::String), "deviceUpdateStatus", converter: AWS::MediaLive::Converters::DeviceUpdateStatus

    # Settings that describe an input device that is type HD.
    member hd_device_settings : AWS::MediaLive::InputDeviceHdSettings, "hdDeviceSettings"

    # The unique ID of the input device.
    member id : ::String, "id"

    # The network MAC address of the input device.
    member mac_address : ::String, "macAddress"

    # A name that you specify for the input device.
    member name : ::String, "name"

    # The network settings for the input device.
    member network_settings : AWS::MediaLive::InputDeviceNetworkSettings, "networkSettings"

    # The unique serial number of the input device.
    member serial_number : ::String, "serialNumber"

    # The type of the input device.
    member type_ : (AWS::MediaLive::InputDeviceType | ::String), "type", converter: AWS::MediaLive::Converters::InputDeviceType

    # Settings that describe an input device that is type UHD.
    member uhd_device_settings : AWS::MediaLive::InputDeviceUhdSettings, "uhdDeviceSettings"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # The Availability Zone associated with this input device.
    member availability_zone : ::String, "availabilityZone"

    # An array of the ARNs for the MediaLive inputs attached to the device.
    # Returned only if the outputType is MEDIALIVE_INPUT.
    member medialive_input_arns : ::Array(::String), "medialiveInputArns"

    # The output attachment type of the input device. Specifies
    # MEDIACONNECT_FLOW if this device is the source for a MediaConnect
    # flow. Specifies MEDIALIVE_INPUT if this device is the source for a
    # MediaLive input.
    member output_type : (AWS::MediaLive::InputDeviceOutputType | ::String), "outputType", converter: AWS::MediaLive::Converters::InputDeviceOutputType

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputDeviceThumbnailRequest
  class DescribeInputDeviceThumbnailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of this input device. For example, hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    # **Required.**
    # The HTTP Accept header. Indicates the requested type for the
    # thumbnail.
    member accept : (AWS::MediaLive::AcceptHeader | ::String), "Accept", converter: AWS::MediaLive::Converters::AcceptHeader, ignore_serialize: true, required: true, http: {location: :header, wire: "accept"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputDeviceThumbnailResponse
  class DescribeInputDeviceThumbnailResponse
    include ::JSON::Serializable

    # The binary data for the thumbnail that the Link device has most
    # recently sent to MediaLive.
    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # Specifies the media type of the thumbnail.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true, converter: AWS::MediaLive::Converters::ContentType)]
    @content_type : (AWS::MediaLive::ContentType | ::String)? = nil
    define_field_accessors(content_type, (AWS::MediaLive::ContentType | ::String))

    # The length of the content.
    @[::JSON::Field(key: "ContentLength", ignore_serialize: true)]
    @content_length : ::Int64? = nil
    define_field_accessors(content_length, ::Int64)

    # The unique, cacheable version of this thumbnail.
    @[::JSON::Field(key: "ETag", ignore_serialize: true)]
    @e_tag : ::String? = nil
    define_field_accessors(e_tag, ::String)

    # The date and time the thumbnail was last updated at the device.
    @[::JSON::Field(key: "LastModified", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @last_modified : ::Time? = nil
    define_field_accessors(last_modified, ::Time)

    def initialize(
      @body : ::IO? = nil,
      @content_type : (AWS::MediaLive::ContentType | ::String)? = nil,
      @content_length : ::Int64? = nil,
      @e_tag : ::String? = nil,
      @last_modified : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, (AWS::MediaLive::ContentType | ::String))
      result.content_length = AWS::Core::HttpField.from_header(response.headers["Content-Length"]?, ::Int64)
      result.e_tag = AWS::Core::HttpField.from_header(response.headers["ETag"]?, ::String)
      result.last_modified = AWS::Core::HttpField.from_header(response.headers["Last-Modified"]?, ::Time)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, (AWS::MediaLive::ContentType | ::String))
      result.content_length = AWS::Core::HttpField.from_header(response.headers["Content-Length"]?, ::Int64)
      result.e_tag = AWS::Core::HttpField.from_header(response.headers["ETag"]?, ::String)
      result.last_modified = AWS::Core::HttpField.from_header(response.headers["Last-Modified"]?, ::Time)
      result
    end
  end

  # Placeholder documentation for DescribeInputRequest
  class DescribeInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ID of the input
    member input_id : ::String, "InputId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputResponse
  class DescribeInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unique ARN of the input (generated, immutable).
    member arn : ::String, "arn"

    # A list of channel IDs that that input is attached to (currently an
    # input can only be attached to one channel).
    member attached_channels : ::Array(::String), "attachedChannels"

    # A list of the destinations of the input (PUSH-type).
    member destinations : ::Array(AWS::MediaLive::InputDestination), "destinations"

    # The generated ID of the input (unique for user account, immutable).
    member id : ::String, "id"

    # STANDARD - MediaLive expects two sources to be connected to this
    # input. If the channel is also STANDARD, both sources will be ingested.
    # If the channel is SINGLE_PIPELINE, only the first source will be
    # ingested; the second source will always be ignored, even if the first
    # source fails. SINGLE_PIPELINE - You can connect only one source to
    # this input. If the ChannelClass is also SINGLE_PIPELINE, this value is
    # valid. If the ChannelClass is STANDARD, this value is not valid
    # because the channel requires two sources in the input.
    member input_class : (AWS::MediaLive::InputClass | ::String), "inputClass", converter: AWS::MediaLive::Converters::InputClass

    # Settings for the input devices.
    member input_devices : ::Array(AWS::MediaLive::InputDeviceSettings), "inputDevices"

    # A list of IDs for all Inputs which are partners of this one.
    member input_partner_ids : ::Array(::String), "inputPartnerIds"

    # Certain pull input sources can be dynamic, meaning that they can have
    # their URL's dynamically changes during input switch actions.
    # Presently, this functionality only works with MP4_FILE and TS_FILE
    # inputs.
    member input_source_type : (AWS::MediaLive::InputSourceType | ::String), "inputSourceType", converter: AWS::MediaLive::Converters::InputSourceType

    # A list of MediaConnect Flows for this input.
    member media_connect_flows : ::Array(AWS::MediaLive::MediaConnectFlow), "mediaConnectFlows"

    # The user-assigned name (This is a mutable value).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the role this input assumes during
    # and after creation.
    member role_arn : ::String, "roleArn"

    # A list of IDs for all the Input Security Groups attached to the input.
    member security_groups : ::Array(::String), "securityGroups"

    # A list of the sources of the input (PULL-type).
    member sources : ::Array(AWS::MediaLive::InputSource), "sources"

    member state : (AWS::MediaLive::InputState | ::String), "state", converter: AWS::MediaLive::Converters::InputState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    member type_ : (AWS::MediaLive::InputType | ::String), "type", converter: AWS::MediaLive::Converters::InputType

    # The settings associated with an SRT input.
    member srt_settings : AWS::MediaLive::SrtSettings, "srtSettings"

    # The location of this input. AWS, for an input existing in the AWS
    # Cloud, On-Prem for an input in a customer network.
    member input_network_location : (AWS::MediaLive::InputNetworkLocation | ::String), "inputNetworkLocation", converter: AWS::MediaLive::Converters::InputNetworkLocation

    # Multicast Input settings.
    member multicast_settings : AWS::MediaLive::MulticastSettings, "multicastSettings"

    # Include this parameter if the input is a SMPTE 2110 input, to identify
    # the stream sources for this input.
    member smpte2110_receiver_group_settings : AWS::MediaLive::Smpte2110ReceiverGroupSettings, "smpte2110ReceiverGroupSettings"

    member sdi_sources : ::Array(::String), "sdiSources"

    # Information about any MediaConnect router association with this input.
    member router_settings : AWS::MediaLive::RouterInputSettings, "routerSettings"

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputSecurityGroupRequest
  class DescribeInputSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the Input Security Group to describe
    member input_security_group_id : ::String, "InputSecurityGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputSecurityGroupId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeInputSecurityGroupResponse
  class DescribeInputSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ARN of Input Security Group
    member arn : ::String, "arn"

    # The Id of the Input Security Group
    member id : ::String, "id"

    # The list of inputs currently using this Input Security Group.
    member inputs : ::Array(::String), "inputs"

    # The current state of the Input Security Group.
    member state : (AWS::MediaLive::InputSecurityGroupState | ::String), "state", converter: AWS::MediaLive::Converters::InputSecurityGroupState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Whitelist rules and their sync status
    member whitelist_rules : ::Array(AWS::MediaLive::InputWhitelistRule), "whitelistRules"

    # The list of channels currently using this Input Security Group as
    # their channel security group.
    member channels : ::Array(::String), "channels"

    define_shape_methods
  end

  # Linked channel configuration details
  class DescribeLinkedChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member follower_channel_settings : AWS::MediaLive::DescribeFollowerChannelSettings, "followerChannelSettings"

    member primary_channel_settings : AWS::MediaLive::DescribePrimaryChannelSettings, "primaryChannelSettings"

    define_shape_methods
  end

  # Placeholder documentation for DescribeMultiplexProgramRequest
  class DescribeMultiplexProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex that the program belongs to.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # **Required.**
    # The name of the program.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeMultiplexProgramResponse
  class DescribeMultiplexProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MediaLive channel associated with the program.
    member channel_id : ::String, "channelId"

    # The settings for this multiplex program.
    member multiplex_program_settings : AWS::MediaLive::MultiplexProgramSettings, "multiplexProgramSettings"

    # The packet identifier map for this multiplex program.
    member packet_identifiers_map : AWS::MediaLive::MultiplexProgramPacketIdentifiersMap, "packetIdentifiersMap"

    # Contains information about the current sources for the specified
    # program in the specified multiplex. Keep in mind that each multiplex
    # pipeline connects to both pipelines in a given source channel (the
    # channel identified by the program). But only one of those channel
    # pipelines is ever active at one time.
    member pipeline_details : ::Array(AWS::MediaLive::MultiplexProgramPipelineDetail), "pipelineDetails"

    # The name of the multiplex program.
    member program_name : ::String, "programName"

    define_shape_methods
  end

  # Placeholder documentation for DescribeMultiplexRequest
  class DescribeMultiplexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeMultiplexResponse
  class DescribeMultiplexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the multiplex.
    member arn : ::String, "arn"

    # A list of availability zones for the multiplex.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of the multiplex output destinations.
    member destinations : ::Array(AWS::MediaLive::MultiplexOutputDestination), "destinations"

    # The unique id of the multiplex.
    member id : ::String, "id"

    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings"

    # The name of the multiplex.
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The number of programs in the multiplex.
    member program_count : ::Int32, "programCount"

    # The current state of the multiplex.
    member state : (AWS::MediaLive::MultiplexState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for DescribeNetworkRequest
  class DescribeNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the network.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeNetworkResponse
  class DescribeNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Network. It is automatically assigned when the Network
    # is created.
    member arn : ::String, "arn"

    member associated_cluster_ids : ::Array(::String), "associatedClusterIds"

    # The ID of the Network. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # An array of IpPools in your organization's network that identify a
    # collection of IP addresses in this network that are reserved for use
    # in MediaLive Anywhere. MediaLive Anywhere uses these IP addresses for
    # Push inputs (in both Bridge and NAT networks) and for output
    # destinations (only in Bridge networks). Each IpPool specifies one CIDR
    # block.
    member ip_pools : ::Array(AWS::MediaLive::IpPool), "ipPools"

    # The name that you specified for the Network.
    member name : ::String, "name"

    # An array of routes that MediaLive Anywhere needs to know about in
    # order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::Route), "routes"

    # The current state of the Network. Only MediaLive Anywhere can change
    # the state.
    member state : (AWS::MediaLive::NetworkState | ::String), "state", converter: AWS::MediaLive::Converters::NetworkState

    define_shape_methods
  end

  # Used in ListNetworksResult.
  class DescribeNetworkSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Network. It is automatically assigned when the Network
    # is created.
    member arn : ::String, "arn"

    member associated_cluster_ids : ::Array(::String), "associatedClusterIds"

    # The ID of the Network. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # An array of IpPools in your organization's network that identify a
    # collection of IP addresses in your organization's network that are
    # reserved for use in MediaLive Anywhere. MediaLive Anywhere uses these
    # IP addresses for Push inputs (in both Bridge and NAT networks) and for
    # output destinations (only in Bridge networks). Each IpPool specifies
    # one CIDR block.
    member ip_pools : ::Array(AWS::MediaLive::IpPool), "ipPools"

    # The name that you specified for this Network.
    member name : ::String, "name"

    # An array of routes that MediaLive Anywhere needs to know about in
    # order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::Route), "routes"

    # The current state of the Network. Only MediaLive Anywhere can change
    # the state.
    member state : (AWS::MediaLive::NetworkState | ::String), "state", converter: AWS::MediaLive::Converters::NetworkState

    define_shape_methods
  end

  # Placeholder documentation for DescribeNodeRequest
  class DescribeNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # **Required.**
    # The ID of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeNodeResponse
  class DescribeNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Node. It is automatically assigned when the Node is
    # created.
    member arn : ::String, "arn"

    # An array of IDs. Each ID is one ChannelPlacementGroup that is
    # associated with this Node. Empty if the Node is not yet associated
    # with any groups.
    member channel_placement_groups : ::Array(::String), "channelPlacementGroups"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The current connection state of the Node.
    member connection_state : (AWS::MediaLive::NodeConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::NodeConnectionState

    # The unique ID of the Node. Unique in the Cluster. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the EC2 instance hosting the Node.
    member instance_arn : ::String, "instanceArn"

    # The name that you specified for the Node.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # The initial role current role of the Node in the Cluster. ACTIVE means
    # the Node is available for encoding. BACKUP means the Node is a
    # redundant Node and might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The current state of the Node.
    member state : (AWS::MediaLive::NodeState | ::String), "state", converter: AWS::MediaLive::Converters::NodeState

    # An array of SDI source mappings. Each mapping connects one logical
    # SdiSource to the physical SDI card and port that the physical SDI
    # source uses.
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMapping), "sdiSourceMappings"

    define_shape_methods
  end

  # Placeholder documentation for DescribeNodeSummary
  class DescribeNodeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Node. It is automatically assigned when the Node is
    # created.
    member arn : ::String, "arn"

    # An array of IDs. Each ID is one ChannelPlacementGroup that is
    # associated with this Node. Empty if the Node is not yet associated
    # with any groups.
    member channel_placement_groups : ::Array(::String), "channelPlacementGroups"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The current connection state of the Node.
    member connection_state : (AWS::MediaLive::NodeConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::NodeConnectionState

    # The unique ID of the Node. Unique in the Cluster. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The EC2 ARN of the Instance associated with the Node.
    member instance_arn : ::String, "instanceArn"

    # At the routing layer will get it from the callerId/context for use
    # with bring your own device.
    member managed_instance_id : ::String, "managedInstanceId"

    # The name that you specified for the Node.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # The initial role current role of the Node in the Cluster. ACTIVE means
    # the Node is available for encoding. BACKUP means the Node is a
    # redundant Node and might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The current state of the Node.
    member state : (AWS::MediaLive::NodeState | ::String), "state", converter: AWS::MediaLive::Converters::NodeState

    # An array of SDI source mappings. Each mapping connects one logical
    # SdiSource to the physical SDI card and port that the physical SDI
    # source uses.
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMapping), "sdiSourceMappings"

    define_shape_methods
  end

  # Placeholder documentation for DescribeOfferingRequest
  class DescribeOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique offering ID, e.g. '87654321'
    member offering_id : ::String, "OfferingId", ignore_serialize: true, required: true, http: {location: :label, wire: "OfferingId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeOfferingResponse
  class DescribeOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique offering ARN, e.g.
    # 'arn:aws:medialive:us-west-2:123456789012:offering:87654321'
    member arn : ::String, "arn"

    # Currency code for usagePrice and fixedPrice in ISO-4217 format, e.g.
    # 'USD'
    member currency_code : ::String, "currencyCode"

    # Lease duration, e.g. '12'
    member duration : ::Int32, "duration"

    # Units for duration, e.g. 'MONTHS'
    member duration_units : (AWS::MediaLive::OfferingDurationUnits | ::String), "durationUnits", converter: AWS::MediaLive::Converters::OfferingDurationUnits

    # One-time charge for each reserved resource, e.g. '0.0' for a
    # NO_UPFRONT offering
    member fixed_price : ::Float64, "fixedPrice", converter: AWS::JSON::Float64Converter

    # Offering description, e.g. 'HD AVC output at 10-20 Mbps, 30 fps, and
    # standard VQ in US West (Oregon)'
    member offering_description : ::String, "offeringDescription"

    # Unique offering ID, e.g. '87654321'
    member offering_id : ::String, "offeringId"

    # Offering type, e.g. 'NO_UPFRONT'
    member offering_type : (AWS::MediaLive::OfferingType | ::String), "offeringType", converter: AWS::MediaLive::Converters::OfferingType

    # AWS region, e.g. 'us-west-2'
    member region : ::String, "region"

    # Resource configuration details
    member resource_specification : AWS::MediaLive::ReservationResourceSpecification, "resourceSpecification"

    # Recurring usage charge for each reserved resource, e.g. '157.0'
    member usage_price : ::Float64, "usagePrice", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Details of a primary (leader) channel in a linked pair
  class DescribePrimaryChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs of the following channels for this primary channel
    member following_channel_arns : ::Array(::String), "followingChannelArns"

    # Specifies this as a primary channel
    member linked_channel_type : (AWS::MediaLive::LinkedChannelType | ::String), "linkedChannelType", converter: AWS::MediaLive::Converters::LinkedChannelType

    define_shape_methods
  end

  # Placeholder documentation for DescribeReservationRequest
  class DescribeReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique reservation ID, e.g. '1234567'
    member reservation_id : ::String, "ReservationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ReservationId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeReservationResponse
  class DescribeReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique reservation ARN, e.g.
    # 'arn:aws:medialive:us-west-2:123456789012:reservation:1234567'
    member arn : ::String, "arn"

    # Number of reserved resources
    member count : ::Int32, "count"

    # Currency code for usagePrice and fixedPrice in ISO-4217 format, e.g.
    # 'USD'
    member currency_code : ::String, "currencyCode"

    # Lease duration, e.g. '12'
    member duration : ::Int32, "duration"

    # Units for duration, e.g. 'MONTHS'
    member duration_units : (AWS::MediaLive::OfferingDurationUnits | ::String), "durationUnits", converter: AWS::MediaLive::Converters::OfferingDurationUnits

    # Reservation UTC end date and time in ISO-8601 format, e.g.
    # '2019-03-01T00:00:00'
    member end_ : ::String, "end"

    # One-time charge for each reserved resource, e.g. '0.0' for a
    # NO_UPFRONT offering
    member fixed_price : ::Float64, "fixedPrice", converter: AWS::JSON::Float64Converter

    # User specified reservation name
    member name : ::String, "name"

    # Offering description, e.g. 'HD AVC output at 10-20 Mbps, 30 fps, and
    # standard VQ in US West (Oregon)'
    member offering_description : ::String, "offeringDescription"

    # Unique offering ID, e.g. '87654321'
    member offering_id : ::String, "offeringId"

    # Offering type, e.g. 'NO_UPFRONT'
    member offering_type : (AWS::MediaLive::OfferingType | ::String), "offeringType", converter: AWS::MediaLive::Converters::OfferingType

    # AWS region, e.g. 'us-west-2'
    member region : ::String, "region"

    # Renewal settings for the reservation
    member renewal_settings : AWS::MediaLive::RenewalSettings, "renewalSettings"

    # Unique reservation ID, e.g. '1234567'
    member reservation_id : ::String, "reservationId"

    # Resource configuration details
    member resource_specification : AWS::MediaLive::ReservationResourceSpecification, "resourceSpecification"

    # Reservation UTC start date and time in ISO-8601 format, e.g.
    # '2018-03-01T00:00:00'
    member start : ::String, "start"

    # Current state of reservation, e.g. 'ACTIVE'
    member state : (AWS::MediaLive::ReservationState | ::String), "state", converter: AWS::MediaLive::Converters::ReservationState

    # A collection of key-value pairs
    member tags : ::Hash(::String, ::String), "tags"

    # Recurring usage charge for each reserved resource, e.g. '157.0'
    member usage_price : ::Float64, "usagePrice", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Placeholder documentation for DescribeScheduleRequest
  class DescribeScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Id of the channel whose schedule is being updated.
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeScheduleResponse
  class DescribeScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next token; for use in pagination.
    member next_token : ::String, "nextToken"

    # The list of actions in the schedule.
    member schedule_actions : ::Array(AWS::MediaLive::ScheduleAction), "scheduleActions"

    define_shape_methods
  end

  # Placeholder documentation for DescribeSdiSourceRequest
  class DescribeSdiSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Get details about an SdiSource.
    member sdi_source_id : ::String, "SdiSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "SdiSourceId"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeSdiSourceResponse
  class DescribeSdiSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for the SDI source.
    member sdi_source : AWS::MediaLive::SdiSource, "sdiSource"

    define_shape_methods
  end

  # Placeholder documentation for DescribeThumbnailsRequest
  class DescribeThumbnailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ID of the channel
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    # **Required.**
    # Pipeline ID ("0" or "1")
    member pipeline_id : ::String, "PipelineId", ignore_serialize: true, required: true, http: {location: :query, wire: "pipelineId"}

    # **Required.**
    # thumbnail type
    member thumbnail_type : ::String, "ThumbnailType", ignore_serialize: true, required: true, http: {location: :query, wire: "thumbnailType"}

    define_shape_methods
  end

  # Placeholder documentation for DescribeThumbnailsResponse
  class DescribeThumbnailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member thumbnail_details : ::Array(AWS::MediaLive::ThumbnailDetail), "thumbnailDetails"

    define_shape_methods
  end

  # The status of the action to synchronize the device configuration. If you
  # change the configuration of the input device (for example, the maximum
  # bitrate), MediaLive sends the new data to the device. The device might
  # not update itself immediately. SYNCED means the device has updated its
  # configuration. SYNCING means that it has not updated its configuration.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DeviceSettingsSyncState, DeviceSettingsSyncState,
    {Synced, "SYNCED", ""},
    {Syncing, "SYNCING", ""},
  )

  # The status of software on the input device.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DeviceUpdateStatus, DeviceUpdateStatus,
    {UpToDate, "UP_TO_DATE", ""},
    {NotUpToDate, "NOT_UP_TO_DATE", ""},
    {Updating, "UPDATING", ""},
  )

  # Disabled Locking Settings
  class DisabledLockingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. Only applies to CMAF Ingest Output Group and MediaPackage V2
    # Output Group. Enter a value here to use a custom epoch, instead of the
    # standard epoch (which started at 1970-01-01T00:00:00 UTC). Specify the
    # start time of the custom epoch, in YYYY-MM-DDTHH:MM:SS in UTC. The
    # time must be 2000-01-01T00:00:00 or later. Always set the MM:SS
    # portion to 00:00.
    member custom_epoch : ::String, "customEpoch"

    define_shape_methods
  end

  # Dolby EProgram Selection
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DolbyEProgramSelection, DolbyEProgramSelection,
    {AllChannels, "ALL_CHANNELS", ""},
    {Program1, "PROGRAM_1", ""},
    {Program2, "PROGRAM_2", ""},
    {Program3, "PROGRAM_3", ""},
    {Program4, "PROGRAM_4", ""},
    {Program5, "PROGRAM_5", ""},
    {Program6, "PROGRAM_6", ""},
    {Program7, "PROGRAM_7", ""},
    {Program8, "PROGRAM_8", ""},
  )

  # Dolby Vision81 Settings
  class DolbyVision81Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Dolby Vision Profile 8.4 is the HLG-based variant of Dolby Vision
  # Profile 8. Two signaling forms exist, depending on whether or not to
  # support SDR backward compatibility, selected by the
  # `alternative_transfer_function` field in H265Settings.
  class DolbyVision84Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Dvb Dash Accessibility
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbDashAccessibility, DvbDashAccessibility,
    {Dvbdash1VisuallyImpaired, "DVBDASH_1_VISUALLY_IMPAIRED", ""},
    {Dvbdash2HardOfHearing, "DVBDASH_2_HARD_OF_HEARING", ""},
    {Dvbdash3SupplementalCommentary, "DVBDASH_3_SUPPLEMENTAL_COMMENTARY", ""},
    {Dvbdash4DirectorsCommentary, "DVBDASH_4_DIRECTORS_COMMENTARY", ""},
    {Dvbdash5EducationalNotes, "DVBDASH_5_EDUCATIONAL_NOTES", ""},
    {Dvbdash6MainProgram, "DVBDASH_6_MAIN_PROGRAM", ""},
    {Dvbdash7CleanFeed, "DVBDASH_7_CLEAN_FEED", ""},
  )

  # DVB Network Information Table (NIT)
  class DvbNitSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The numeric value placed in the Network Information Table (NIT).
    member network_id : ::Int32, "networkId", required: true

    # **Required.**
    # The network name text placed in the networkNameDescriptor inside the
    # Network Information Table. Maximum length is 256 characters.
    member network_name : ::String, "networkName", required: true

    # The number of milliseconds between instances of this table in the
    # output transport stream.
    member rep_interval : ::Int32, "repInterval"

    define_shape_methods
  end

  # Dvb Sdt Output Sdt
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSdtOutputSdt, DvbSdtOutputSdt,
    {SdtFollow, "SDT_FOLLOW", ""},
    {SdtFollowIfPresent, "SDT_FOLLOW_IF_PRESENT", ""},
    {SdtManual, "SDT_MANUAL", ""},
    {SdtNone, "SDT_NONE", ""},
  )

  # DVB Service Description Table (SDT)
  class DvbSdtSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Selects method of inserting SDT information into output stream. The
    # sdtFollow setting copies SDT information from input stream to output
    # stream. The sdtFollowIfPresent setting copies SDT information from
    # input stream to output stream if SDT information is present in the
    # input, otherwise it will fall back on the user-defined values. The
    # sdtManual setting means user will enter the SDT information. The
    # sdtNone setting means output stream will not contain SDT information.
    member output_sdt : (AWS::MediaLive::DvbSdtOutputSdt | ::String), "outputSdt", converter: AWS::MediaLive::Converters::DvbSdtOutputSdt

    # The number of milliseconds between instances of this table in the
    # output transport stream.
    member rep_interval : ::Int32, "repInterval"

    # The service name placed in the serviceDescriptor in the Service
    # Description Table. Maximum length is 256 characters.
    member service_name : ::String, "serviceName"

    # The service provider name placed in the serviceDescriptor in the
    # Service Description Table. Maximum length is 256 characters.
    member service_provider_name : ::String, "serviceProviderName"

    define_shape_methods
  end

  # Dvb Sub Destination Alignment
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationAlignment, DvbSubDestinationAlignment,
    {Centered, "CENTERED", ""},
    {Left, "LEFT", ""},
    {Smart, "SMART", ""},
  )

  # Dvb Sub Destination Background Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationBackgroundColor, DvbSubDestinationBackgroundColor,
    {Black, "BLACK", ""},
    {None, "NONE", ""},
    {White, "WHITE", ""},
  )

  # Dvb Sub Destination Font Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationFontColor, DvbSubDestinationFontColor,
    {Black, "BLACK", ""},
    {Blue, "BLUE", ""},
    {Green, "GREEN", ""},
    {Red, "RED", ""},
    {White, "WHITE", ""},
    {Yellow, "YELLOW", ""},
  )

  # Dvb Sub Destination Outline Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationOutlineColor, DvbSubDestinationOutlineColor,
    {Black, "BLACK", ""},
    {Blue, "BLUE", ""},
    {Green, "GREEN", ""},
    {Red, "RED", ""},
    {White, "WHITE", ""},
    {Yellow, "YELLOW", ""},
  )

  # Dvb Sub Destination Settings
  class DvbSubDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If no explicit xPosition or yPosition is provided, setting alignment
    # to centered will place the captions at the bottom center of the
    # output. Similarly, setting a left alignment will align captions to the
    # bottom left of the output. If x and y positions are given in
    # conjunction with the alignment parameter, the font will be justified
    # (either left or centered) relative to those coordinates. Selecting
    # "smart" justification will left-justify live subtitles and
    # center-justify pre-recorded subtitles. This option is not valid for
    # source captions that are STL or 608/embedded. These source settings
    # are already pre-defined by the caption stream. All burn-in and DVB-Sub
    # font settings must match.
    member alignment : (AWS::MediaLive::DvbSubDestinationAlignment | ::String), "alignment", converter: AWS::MediaLive::Converters::DvbSubDestinationAlignment

    # Specifies the color of the rectangle behind the captions. All burn-in
    # and DVB-Sub font settings must match.
    member background_color : (AWS::MediaLive::DvbSubDestinationBackgroundColor | ::String), "backgroundColor", converter: AWS::MediaLive::Converters::DvbSubDestinationBackgroundColor

    # Specifies the opacity of the background rectangle. 255 is opaque; 0 is
    # transparent. Leaving this parameter blank is equivalent to setting it
    # to 0 (transparent). All burn-in and DVB-Sub font settings must match.
    member background_opacity : ::Int32, "backgroundOpacity"

    # External font file used for caption burn-in. File extension must be
    # 'ttf' or 'tte'. Although the user can select output fonts for many
    # different types of input captions, embedded, STL and teletext sources
    # use a strict grid system. Using external fonts with these caption
    # sources could cause unexpected display of proportional fonts. All
    # burn-in and DVB-Sub font settings must match.
    member font : AWS::MediaLive::InputLocation, "font"

    # Specifies the color of the burned-in captions. This option is not
    # valid for source captions that are STL, 608/embedded or teletext.
    # These source settings are already pre-defined by the caption stream.
    # All burn-in and DVB-Sub font settings must match.
    member font_color : (AWS::MediaLive::DvbSubDestinationFontColor | ::String), "fontColor", converter: AWS::MediaLive::Converters::DvbSubDestinationFontColor

    # Specifies the opacity of the burned-in captions. 255 is opaque; 0 is
    # transparent. All burn-in and DVB-Sub font settings must match.
    member font_opacity : ::Int32, "fontOpacity"

    # Font resolution in DPI (dots per inch); default is 96 dpi. All burn-in
    # and DVB-Sub font settings must match.
    member font_resolution : ::Int32, "fontResolution"

    # When set to auto fontSize will scale depending on the size of the
    # output. Giving a positive integer will specify the exact font size in
    # points. All burn-in and DVB-Sub font settings must match.
    member font_size : ::String, "fontSize"

    # Specifies font outline color. This option is not valid for source
    # captions that are either 608/embedded or teletext. These source
    # settings are already pre-defined by the caption stream. All burn-in
    # and DVB-Sub font settings must match.
    member outline_color : (AWS::MediaLive::DvbSubDestinationOutlineColor | ::String), "outlineColor", converter: AWS::MediaLive::Converters::DvbSubDestinationOutlineColor

    # Specifies font outline size in pixels. This option is not valid for
    # source captions that are either 608/embedded or teletext. These source
    # settings are already pre-defined by the caption stream. All burn-in
    # and DVB-Sub font settings must match.
    member outline_size : ::Int32, "outlineSize"

    # Specifies the color of the shadow cast by the captions. All burn-in
    # and DVB-Sub font settings must match.
    member shadow_color : (AWS::MediaLive::DvbSubDestinationShadowColor | ::String), "shadowColor", converter: AWS::MediaLive::Converters::DvbSubDestinationShadowColor

    # Specifies the opacity of the shadow. 255 is opaque; 0 is transparent.
    # Leaving this parameter blank is equivalent to setting it to 0
    # (transparent). All burn-in and DVB-Sub font settings must match.
    member shadow_opacity : ::Int32, "shadowOpacity"

    # Specifies the horizontal offset of the shadow relative to the captions
    # in pixels. A value of -2 would result in a shadow offset 2 pixels to
    # the left. All burn-in and DVB-Sub font settings must match.
    member shadow_x_offset : ::Int32, "shadowXOffset"

    # Specifies the vertical offset of the shadow relative to the captions
    # in pixels. A value of -2 would result in a shadow offset 2 pixels
    # above the text. All burn-in and DVB-Sub font settings must match.
    member shadow_y_offset : ::Int32, "shadowYOffset"

    # Controls whether a fixed grid size will be used to generate the output
    # subtitles bitmap. Only applicable for Teletext inputs and
    # DVB-Sub/Burn-in outputs.
    member teletext_grid_control : (AWS::MediaLive::DvbSubDestinationTeletextGridControl | ::String), "teletextGridControl", converter: AWS::MediaLive::Converters::DvbSubDestinationTeletextGridControl

    # Specifies the horizontal position of the caption relative to the left
    # side of the output in pixels. A value of 10 would result in the
    # captions starting 10 pixels from the left of the output. If no
    # explicit xPosition is provided, the horizontal caption position will
    # be determined by the alignment parameter. This option is not valid for
    # source captions that are STL, 608/embedded or teletext. These source
    # settings are already pre-defined by the caption stream. All burn-in
    # and DVB-Sub font settings must match.
    member x_position : ::Int32, "xPosition"

    # Specifies the vertical position of the caption relative to the top of
    # the output in pixels. A value of 10 would result in the captions
    # starting 10 pixels from the top of the output. If no explicit
    # yPosition is provided, the caption will be positioned towards the
    # bottom of the output. This option is not valid for source captions
    # that are STL, 608/embedded or teletext. These source settings are
    # already pre-defined by the caption stream. All burn-in and DVB-Sub
    # font settings must match.
    member y_position : ::Int32, "yPosition"

    # Applies only when the input captions are Teletext and the output
    # captions are DVB-Sub or Burn-In. Choose the number of lines for the
    # captions bitmap. The captions bitmap is 700 wide × 576 high and will
    # be laid over the video. For example, a value of 16 divides the bitmap
    # into 16 lines, with each line 36 pixels high (16 × 36 = 576). The
    # default is 24 (24 pixels high). Enter the same number in every encode
    # in every output that converts the same Teletext source to DVB-Sub or
    # Burn-in.
    member subtitle_rows : (AWS::MediaLive::DvbSubDestinationSubtitleRows | ::String), "subtitleRows", converter: AWS::MediaLive::Converters::DvbSubDestinationSubtitleRows

    define_shape_methods
  end

  # Dvb Sub Destination Shadow Color
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationShadowColor, DvbSubDestinationShadowColor,
    {Black, "BLACK", ""},
    {None, "NONE", ""},
    {White, "WHITE", ""},
  )

  # Dvb Sub Destination Subtitle Rows
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationSubtitleRows, DvbSubDestinationSubtitleRows,
    {Rows16, "ROWS_16", ""},
    {Rows20, "ROWS_20", ""},
    {Rows24, "ROWS_24", ""},
  )

  # Dvb Sub Destination Teletext Grid Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubDestinationTeletextGridControl, DvbSubDestinationTeletextGridControl,
    {Fixed, "FIXED", ""},
    {Scaled, "SCALED", ""},
  )

  # Dvb Sub Ocr Language
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::DvbSubOcrLanguage, DvbSubOcrLanguage,
    {Deu, "DEU", ""},
    {Eng, "ENG", ""},
    {Fra, "FRA", ""},
    {Nld, "NLD", ""},
    {Por, "POR", ""},
    {Spa, "SPA", ""},
  )

  # Dvb Sub Source Settings
  class DvbSubSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you will configure a WebVTT caption description that references
    # this caption selector, use this field to provide the language to
    # consider when translating the image-based source to text.
    member ocr_language : (AWS::MediaLive::DvbSubOcrLanguage | ::String), "ocrLanguage", converter: AWS::MediaLive::Converters::DvbSubOcrLanguage

    # When using DVB-Sub with Burn-In or SMPTE-TT, use this PID for the
    # source content. Unused for DVB-Sub passthrough. All DVB-Sub content is
    # passed through, regardless of selectors.
    member pid : ::Int32, "pid"

    define_shape_methods
  end

  # DVB Time and Date Table (SDT)
  class DvbTdtSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of milliseconds between instances of this table in the
    # output transport stream.
    member rep_interval : ::Int32, "repInterval"

    define_shape_methods
  end

  # Eac3 Atmos Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3AtmosCodingMode, Eac3AtmosCodingMode,
    {CodingMode514, "CODING_MODE_5_1_4", ""},
    {CodingMode714, "CODING_MODE_7_1_4", ""},
    {CodingMode916, "CODING_MODE_9_1_6", ""},
  )

  # Eac3 Atmos Drc Line
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3AtmosDrcLine, Eac3AtmosDrcLine,
    {FilmLight, "FILM_LIGHT", ""},
    {FilmStandard, "FILM_STANDARD", ""},
    {MusicLight, "MUSIC_LIGHT", ""},
    {MusicStandard, "MUSIC_STANDARD", ""},
    {None, "NONE", ""},
    {Speech, "SPEECH", ""},
  )

  # Eac3 Atmos Drc Rf
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3AtmosDrcRf, Eac3AtmosDrcRf,
    {FilmLight, "FILM_LIGHT", ""},
    {FilmStandard, "FILM_STANDARD", ""},
    {MusicLight, "MUSIC_LIGHT", ""},
    {MusicStandard, "MUSIC_STANDARD", ""},
    {None, "NONE", ""},
    {Speech, "SPEECH", ""},
  )

  # Eac3 Atmos Settings
  class Eac3AtmosSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Average bitrate in bits/second. Valid bitrates depend on the coding
    # mode.
    member bitrate : ::Float64, "bitrate", converter: AWS::JSON::Float64Converter

    # Dolby Digital Plus with Dolby Atmos coding mode. Determines number of
    # channels.
    member coding_mode : (AWS::MediaLive::Eac3AtmosCodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::Eac3AtmosCodingMode

    # Sets the dialnorm for the output. Default 23.
    member dialnorm : ::Int32, "dialnorm"

    # Sets the Dolby dynamic range compression profile.
    member drc_line : (AWS::MediaLive::Eac3AtmosDrcLine | ::String), "drcLine", converter: AWS::MediaLive::Converters::Eac3AtmosDrcLine

    # Sets the profile for heavy Dolby dynamic range compression, ensures
    # that the instantaneous signal peaks do not exceed specified levels.
    member drc_rf : (AWS::MediaLive::Eac3AtmosDrcRf | ::String), "drcRf", converter: AWS::MediaLive::Converters::Eac3AtmosDrcRf

    # Height dimensional trim. Sets the maximum amount to attenuate the
    # height channels when the downstream player isn??t configured to handle
    # Dolby Digital Plus with Dolby Atmos and must remix the channels.
    member height_trim : ::Float64, "heightTrim", converter: AWS::JSON::Float64Converter

    # Surround dimensional trim. Sets the maximum amount to attenuate the
    # surround channels when the downstream player isn't configured to
    # handle Dolby Digital Plus with Dolby Atmos and must remix the
    # channels.
    member surround_trim : ::Float64, "surroundTrim", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Eac3 Attenuation Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3AttenuationControl, Eac3AttenuationControl,
    {Attenuate3Db, "ATTENUATE_3_DB", ""},
    {None, "NONE", ""},
  )

  # Eac3 Bitstream Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3BitstreamMode, Eac3BitstreamMode,
    {Commentary, "COMMENTARY", ""},
    {CompleteMain, "COMPLETE_MAIN", ""},
    {Emergency, "EMERGENCY", ""},
    {HearingImpaired, "HEARING_IMPAIRED", ""},
    {VisuallyImpaired, "VISUALLY_IMPAIRED", ""},
  )

  # Eac3 Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3CodingMode, Eac3CodingMode,
    {CodingMode10, "CODING_MODE_1_0", ""},
    {CodingMode20, "CODING_MODE_2_0", ""},
    {CodingMode32, "CODING_MODE_3_2", ""},
  )

  # Eac3 Dc Filter
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3DcFilter, Eac3DcFilter,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Eac3 Drc Line
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3DrcLine, Eac3DrcLine,
    {FilmLight, "FILM_LIGHT", ""},
    {FilmStandard, "FILM_STANDARD", ""},
    {MusicLight, "MUSIC_LIGHT", ""},
    {MusicStandard, "MUSIC_STANDARD", ""},
    {None, "NONE", ""},
    {Speech, "SPEECH", ""},
  )

  # Eac3 Drc Rf
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3DrcRf, Eac3DrcRf,
    {FilmLight, "FILM_LIGHT", ""},
    {FilmStandard, "FILM_STANDARD", ""},
    {MusicLight, "MUSIC_LIGHT", ""},
    {MusicStandard, "MUSIC_STANDARD", ""},
    {None, "NONE", ""},
    {Speech, "SPEECH", ""},
  )

  # Eac3 Lfe Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3LfeControl, Eac3LfeControl,
    {Lfe, "LFE", ""},
    {NoLfe, "NO_LFE", ""},
  )

  # Eac3 Lfe Filter
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3LfeFilter, Eac3LfeFilter,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Eac3 Metadata Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3MetadataControl, Eac3MetadataControl,
    {FollowInput, "FOLLOW_INPUT", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
  )

  # Eac3 Passthrough Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3PassthroughControl, Eac3PassthroughControl,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {WhenPossible, "WHEN_POSSIBLE", ""},
  )

  # Eac3 Phase Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3PhaseControl, Eac3PhaseControl,
    {NoShift, "NO_SHIFT", ""},
    {Shift90Degrees, "SHIFT_90_DEGREES", ""},
  )

  # Eac3 Settings
  class Eac3Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When set to attenuate3Db, applies a 3 dB attenuation to the surround
    # channels. Only used for 3/2 coding mode.
    member attenuation_control : (AWS::MediaLive::Eac3AttenuationControl | ::String), "attenuationControl", converter: AWS::MediaLive::Converters::Eac3AttenuationControl

    # Average bitrate in bits/second. Valid bitrates depend on the coding
    # mode.
    member bitrate : ::Float64, "bitrate", converter: AWS::JSON::Float64Converter

    # Specifies the bitstream mode (bsmod) for the emitted E-AC-3 stream.
    # See ATSC A/52-2012 (Annex E) for background on these values.
    member bitstream_mode : (AWS::MediaLive::Eac3BitstreamMode | ::String), "bitstreamMode", converter: AWS::MediaLive::Converters::Eac3BitstreamMode

    # Dolby Digital Plus coding mode. Determines number of channels.
    member coding_mode : (AWS::MediaLive::Eac3CodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::Eac3CodingMode

    # When set to enabled, activates a DC highpass filter for all input
    # channels.
    member dc_filter : (AWS::MediaLive::Eac3DcFilter | ::String), "dcFilter", converter: AWS::MediaLive::Converters::Eac3DcFilter

    # Sets the dialnorm for the output. If blank and input audio is Dolby
    # Digital Plus, dialnorm will be passed through.
    member dialnorm : ::Int32, "dialnorm"

    # Sets the Dolby dynamic range compression profile.
    member drc_line : (AWS::MediaLive::Eac3DrcLine | ::String), "drcLine", converter: AWS::MediaLive::Converters::Eac3DrcLine

    # Sets the profile for heavy Dolby dynamic range compression, ensures
    # that the instantaneous signal peaks do not exceed specified levels.
    member drc_rf : (AWS::MediaLive::Eac3DrcRf | ::String), "drcRf", converter: AWS::MediaLive::Converters::Eac3DrcRf

    # When encoding 3/2 audio, setting to lfe enables the LFE channel
    member lfe_control : (AWS::MediaLive::Eac3LfeControl | ::String), "lfeControl", converter: AWS::MediaLive::Converters::Eac3LfeControl

    # When set to enabled, applies a 120Hz lowpass filter to the LFE channel
    # prior to encoding. Only valid with codingMode32 coding mode.
    member lfe_filter : (AWS::MediaLive::Eac3LfeFilter | ::String), "lfeFilter", converter: AWS::MediaLive::Converters::Eac3LfeFilter

    # Left only/Right only center mix level. Only used for 3/2 coding mode.
    member lo_ro_center_mix_level : ::Float64, "loRoCenterMixLevel", converter: AWS::JSON::Float64Converter

    # Left only/Right only surround mix level. Only used for 3/2 coding
    # mode.
    member lo_ro_surround_mix_level : ::Float64, "loRoSurroundMixLevel", converter: AWS::JSON::Float64Converter

    # Left total/Right total center mix level. Only used for 3/2 coding
    # mode.
    member lt_rt_center_mix_level : ::Float64, "ltRtCenterMixLevel", converter: AWS::JSON::Float64Converter

    # Left total/Right total surround mix level. Only used for 3/2 coding
    # mode.
    member lt_rt_surround_mix_level : ::Float64, "ltRtSurroundMixLevel", converter: AWS::JSON::Float64Converter

    # When set to followInput, encoder metadata will be sourced from the DD,
    # DD+, or DolbyE decoder that supplied this audio data. If audio was not
    # supplied from one of these streams, then the static metadata settings
    # will be used.
    member metadata_control : (AWS::MediaLive::Eac3MetadataControl | ::String), "metadataControl", converter: AWS::MediaLive::Converters::Eac3MetadataControl

    # When set to whenPossible, input DD+ audio will be passed through if it
    # is present on the input. This detection is dynamic over the life of
    # the transcode. Inputs that alternate between DD+ and non-DD+ content
    # will have a consistent DD+ output as the system alternates between
    # passthrough and encoding.
    member passthrough_control : (AWS::MediaLive::Eac3PassthroughControl | ::String), "passthroughControl", converter: AWS::MediaLive::Converters::Eac3PassthroughControl

    # When set to shift90Degrees, applies a 90-degree phase shift to the
    # surround channels. Only used for 3/2 coding mode.
    member phase_control : (AWS::MediaLive::Eac3PhaseControl | ::String), "phaseControl", converter: AWS::MediaLive::Converters::Eac3PhaseControl

    # Stereo downmix preference. Only used for 3/2 coding mode.
    member stereo_downmix : (AWS::MediaLive::Eac3StereoDownmix | ::String), "stereoDownmix", converter: AWS::MediaLive::Converters::Eac3StereoDownmix

    # When encoding 3/2 audio, sets whether an extra center back surround
    # channel is matrix encoded into the left and right surround channels.
    member surround_ex_mode : (AWS::MediaLive::Eac3SurroundExMode | ::String), "surroundExMode", converter: AWS::MediaLive::Converters::Eac3SurroundExMode

    # When encoding 2/0 audio, sets whether Dolby Surround is matrix encoded
    # into the two channels.
    member surround_mode : (AWS::MediaLive::Eac3SurroundMode | ::String), "surroundMode", converter: AWS::MediaLive::Converters::Eac3SurroundMode

    define_shape_methods
  end

  # Eac3 Stereo Downmix
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3StereoDownmix, Eac3StereoDownmix,
    {Dpl2, "DPL2", ""},
    {LoRo, "LO_RO", ""},
    {LtRt, "LT_RT", ""},
    {NotIndicated, "NOT_INDICATED", ""},
  )

  # Eac3 Surround Ex Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3SurroundExMode, Eac3SurroundExMode,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {NotIndicated, "NOT_INDICATED", ""},
  )

  # Eac3 Surround Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Eac3SurroundMode, Eac3SurroundMode,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {NotIndicated, "NOT_INDICATED", ""},
  )

  # Ebu Tt DDestination Settings
  class EbuTtDDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Complete this field if you want to include the name of the copyright
    # holder in the copyright tag in the captions metadata.
    member copyright_holder : ::String, "copyrightHolder"

    # Specifies how to handle the gap between the lines (in multi-line
    # captions). ENABLED: Fill with the captions background color (as
    # specified in the input captions). DISABLED: Leave the gap unfilled
    member fill_line_gap : (AWS::MediaLive::EbuTtDFillLineGapControl | ::String), "fillLineGap", converter: AWS::MediaLive::Converters::EbuTtDFillLineGapControl

    # Specifies the font family to include in the font data attached to the
    # EBU-TT captions. Valid only if style_control is set to include. (If
    # style_control is set to exclude, the font family is always set to
    # monospaced.) Enter a list of font families, as a comma-separated list
    # of font names, in order of preference. The name can be a font family
    # (such as Arial), or a generic font family (such as serif), or default
    # (to let the downstream player choose the font). Or leave blank to set
    # the family to monospace. Note that you can specify only the font
    # family. All other style information (color, bold, position and so on)
    # is copied from the input captions. The size is always set to 100% to
    # allow the downstream player to choose the size.
    member font_family : ::String, "fontFamily"

    # Specifies the style information to include in the font data that is
    # attached to the EBU-TT captions. INCLUDE: Take the style information
    # from the source captions and include that information in the font data
    # attached to the EBU-TT captions. This option is valid only if the
    # source captions are Embedded or Teletext. EXCLUDE: Set the font family
    # to monospaced. Do not include any other style information.
    member style_control : (AWS::MediaLive::EbuTtDDestinationStyleControl | ::String), "styleControl", converter: AWS::MediaLive::Converters::EbuTtDDestinationStyleControl

    # Specifies the default font size as a percentage of the computed cell
    # size. Valid only if the defaultLineHeight is also set. If you leave
    # this field empty, the default font size is 80% of the cell size.
    member default_font_size : ::Int32, "defaultFontSize"

    # Documentation update needed
    member default_line_height : ::Int32, "defaultLineHeight"

    define_shape_methods
  end

  # Ebu Tt DDestination Style Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EbuTtDDestinationStyleControl, EbuTtDDestinationStyleControl,
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
  )

  # Ebu Tt DFill Line Gap Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EbuTtDFillLineGapControl, EbuTtDFillLineGapControl,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Embedded Caption Position Settings
  class EmbeddedCaptionPositionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the vertical position of the caption as a row counted from
    # the top of the output. Row 1 is the topmost row. Acceptable values are
    # 1 through 15.
    member y_position_line : ::Int32, "yPositionLine"

    define_shape_methods
  end

  # Embedded Convert608 To708
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EmbeddedConvert608To708, EmbeddedConvert608To708,
    {Disabled, "DISABLED", ""},
    {Upconvert, "UPCONVERT", ""},
  )

  # Embedded Destination Settings
  class EmbeddedDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the position of the output captions. Applies only when
    # styleControl is set to manual.
    member position : AWS::MediaLive::EmbeddedCaptionPositionSettings, "position"

    # Controls the source of position and style information for the output
    # captions.
    #
    # - "passthrough": Carry the caption position and style from the source
    #   captions. When the source captions are embedded, SCTE-20, or
    #   ancillary, the position and style are preserved exactly. When the
    #   source captions are another format, the position and any supported
    #   style are carried over.
    # - "manual": Applies the specified styling and positioning. All other
    #   styling and positioning is given default values.
    member style_control : (AWS::MediaLive::EmbeddedDestinationStyleControl | ::String), "styleControl", converter: AWS::MediaLive::Converters::EmbeddedDestinationStyleControl

    # CC Channel / Service number for 608/708 encode mode. Serves as both
    # the 608 CC channel and the 708 service number (e.g., 1 = CC1 + Service
    # 1). Only takes effect when the source is non-embedded (teletext, smart
    # captions, etc.) — ignored in passthrough mode.
    #
    # Range 1-4: valid for embedded608Only, embedded708Only, or
    # embedded608And708. Range 5-63: valid for embedded708Only.
    member caption_service_channel : ::Int32, "captionServiceChannel"

    # Controls what the encoder generates when in encode mode (non-embedded
    # source → embedded destination). Ignored in passthrough mode
    # (embedded source → embedded destination).
    #
    # - "embedded608Only": Generate CEA-608 CC pairs only (channel must be
    #   1-4)
    # - "embedded708Only": Generate CEA-708 service blocks only (channel
    #   1-63)
    # - "embedded608And708": Generate both 608 CC pairs and 708 service
    #   blocks (channel 1-4 gets both, 5-63 gets 708 only)
    member embedded_mode : (AWS::MediaLive::EmbeddedModeType | ::String), "embeddedMode", converter: AWS::MediaLive::Converters::EmbeddedModeType

    define_shape_methods
  end

  # Controls the source of position and style information for embedded outputs.
  # - "passthrough": Carry the caption position and style from the source
  #   captions. When the source captions are embedded, SCTE-20, or
  #   ancillary, the position and style are preserved exactly. When the
  #   source captions are another format, the position and any supported
  #   style are carried over.
  # - "manual": Use the position specified in the destination's position
  #   field.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EmbeddedDestinationStyleControl, EmbeddedDestinationStyleControl,
    {Manual, "MANUAL", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Controls what the embedded encoder generates.
  # - "embedded_608_only": CEA-608 CC pairs only
  # - "embedded_708_only": CEA-708 service blocks only
  # - "embedded_608_and_708": Both 608 and 708
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EmbeddedModeType, EmbeddedModeType,
    {Embedded608And708, "EMBEDDED_608_AND_708", ""},
    {Embedded608Only, "EMBEDDED_608_ONLY", ""},
    {Embedded708Only, "EMBEDDED_708_ONLY", ""},
  )

  # Embedded Plus Scte20 Destination Settings
  class EmbeddedPlusScte20DestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Embedded Scte20 Detection
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EmbeddedScte20Detection, EmbeddedScte20Detection,
    {Auto, "AUTO", ""},
    {Off, "OFF", ""},
  )

  # Embedded Source Settings
  class EmbeddedSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If upconvert, 608 data is both passed through via the "608
    # compatibility bytes" fields of the 708 wrapper as well as translated
    # into 708. 708 data present in the source content will be discarded.
    member convert608_to708 : (AWS::MediaLive::EmbeddedConvert608To708 | ::String), "convert608To708", converter: AWS::MediaLive::Converters::EmbeddedConvert608To708

    # Set to "auto" to handle streams with intermittent and/or non-aligned
    # SCTE-20 and Embedded captions.
    member scte20_detection : (AWS::MediaLive::EmbeddedScte20Detection | ::String), "scte20Detection", converter: AWS::MediaLive::Converters::EmbeddedScte20Detection

    # Specifies the 608/708 channel number within the video track from which
    # to extract captions. Unused for passthrough.
    member source608_channel_number : ::Int32, "source608ChannelNumber"

    # This field is unused and deprecated.
    member source608_track_number : ::Int32, "source608TrackNumber"

    define_shape_methods
  end

  # Encoder Settings
  class EncoderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member audio_descriptions : ::Array(AWS::MediaLive::AudioDescription), "audioDescriptions", required: true

    # Settings for ad avail blanking.
    member avail_blanking : AWS::MediaLive::AvailBlanking, "availBlanking"

    # Event-wide configuration settings for ad avail insertion.
    member avail_configuration : AWS::MediaLive::AvailConfiguration, "availConfiguration"

    # Settings for blackout slate.
    member blackout_slate : AWS::MediaLive::BlackoutSlate, "blackoutSlate"

    # Settings for caption decriptions
    member caption_descriptions : ::Array(AWS::MediaLive::CaptionDescription), "captionDescriptions"

    # Feature Activations
    member feature_activations : AWS::MediaLive::FeatureActivations, "featureActivations"

    # Configuration settings that apply to the event as a whole.
    member global_configuration : AWS::MediaLive::GlobalConfiguration, "globalConfiguration"

    # Settings for motion graphics.
    member motion_graphics_configuration : AWS::MediaLive::MotionGraphicsConfiguration, "motionGraphicsConfiguration"

    # Nielsen configuration settings.
    member nielsen_configuration : AWS::MediaLive::NielsenConfiguration, "nielsenConfiguration"

    # **Required.**
    member output_groups : ::Array(AWS::MediaLive::OutputGroup), "outputGroups", required: true

    # **Required.**
    # Contains settings used to acquire and adjust timecode information from
    # inputs.
    member timecode_config : AWS::MediaLive::TimecodeConfig, "timecodeConfig", required: true

    # **Required.**
    member video_descriptions : ::Array(AWS::MediaLive::VideoDescription), "videoDescriptions", required: true

    # Thumbnail configuration settings.
    member thumbnail_configuration : AWS::MediaLive::ThumbnailConfiguration, "thumbnailConfiguration"

    # Color Correction Settings
    member color_correction_settings : AWS::MediaLive::ColorCorrectionSettings, "colorCorrectionSettings"

    define_shape_methods
  end

  # A Contextual Metadata Enrichment method. Each value selects a strategy
  # for enriching the channel's output with contextual metadata derived from
  # the Elemental Inference feed. SCTE35_ELEMENTAL_INFERENCE_QUERY_PARAMS
  # enriches outbound SCTE-35 messages with query parameters that downstream
  # systems can use to call the Elemental Inference GetMetadata API.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EnrichmentMethod, EnrichmentMethod,
    {Scte35ElementalInferenceQueryParams, "SCTE35_ELEMENTAL_INFERENCE_QUERY_PARAMS", ""},
  )

  # Epoch Locking Settings
  class EpochLockingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. Enter a value here to use a custom epoch, instead of the
    # standard epoch (which started at 1970-01-01T00:00:00 UTC). Specify the
    # start time of the custom epoch, in YYYY-MM-DDTHH:MM:SS in UTC. The
    # time must be 2000-01-01T00:00:00 or later. Always set the MM:SS
    # portion to 00:00.
    member custom_epoch : ::String, "customEpoch"

    # Optional. Enter a time for the jam sync. The default is midnight UTC.
    # When epoch locking is enabled, MediaLive performs a daily jam sync on
    # every output encode to ensure timecodes don’t diverge from the wall
    # clock. The jam sync applies only to encodes with frame rate of 29.97
    # or 59.94 FPS. To override, enter a time in HH:MM:SS in UTC. Always set
    # the MM:SS portion to 00:00.
    member jam_sync_time : ::String, "jamSyncTime"

    define_shape_methods
  end

  # Esam
  class Esam
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Sent as acquisitionPointIdentity to identify the MediaLive channel to
    # the POIS.
    member acquisition_point_id : ::String, "acquisitionPointId", required: true

    # When specified, this offset (in milliseconds) is added to the input Ad
    # Avail PTS time. This only applies to embedded SCTE 104/35 messages and
    # does not apply to OOB messages.
    member ad_avail_offset : ::Int32, "adAvailOffset"

    # Documentation update needed
    member password_param : ::String, "passwordParam"

    # **Required.**
    # The URL of the signal conditioner endpoint on the Placement
    # Opportunity Information System (POIS). MediaLive sends
    # SignalProcessingEvents here when SCTE-35 messages are read.
    member pois_endpoint : ::String, "poisEndpoint", required: true

    # Documentation update needed
    member username : ::String, "username"

    # Optional data sent as zoneIdentity to identify the MediaLive channel
    # to the POIS.
    member zone_identity : ::String, "zoneIdentity"

    define_shape_methods
  end

  # The type of event to match with the rule.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::EventBridgeRuleTemplateEventType, EventBridgeRuleTemplateEventType,
    {MedialiveMultiplexAlert, "MEDIALIVE_MULTIPLEX_ALERT", ""},
    {MedialiveMultiplexStateChange, "MEDIALIVE_MULTIPLEX_STATE_CHANGE", ""},
    {MedialiveChannelAlert, "MEDIALIVE_CHANNEL_ALERT", ""},
    {MedialiveChannelInputChange, "MEDIALIVE_CHANNEL_INPUT_CHANGE", ""},
    {MedialiveChannelStateChange, "MEDIALIVE_CHANNEL_STATE_CHANGE", ""},
    {MediapackageInputNotification, "MEDIAPACKAGE_INPUT_NOTIFICATION", ""},
    {MediapackageKeyProviderNotification, "MEDIAPACKAGE_KEY_PROVIDER_NOTIFICATION", ""},
    {MediapackageHarvestJobNotification, "MEDIAPACKAGE_HARVEST_JOB_NOTIFICATION", ""},
    {SignalMapActiveAlarm, "SIGNAL_MAP_ACTIVE_ALARM", ""},
    {MediaconnectAlert, "MEDIACONNECT_ALERT", ""},
    {MediaconnectSourceHealth, "MEDIACONNECT_SOURCE_HEALTH", ""},
    {MediaconnectOutputHealth, "MEDIACONNECT_OUTPUT_HEALTH", ""},
    {MediaconnectFlowStatusChange, "MEDIACONNECT_FLOW_STATUS_CHANGE", ""},
  )

  # Placeholder documentation for EventBridgeRuleTemplateGroupSummary
  class EventBridgeRuleTemplateGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An eventbridge rule template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn", required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id", required: true

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The number of templates in a group.
    member template_count : ::Int32, "templateCount", required: true

    define_shape_methods
  end

  # Placeholder documentation for EventBridgeRuleTemplateSummary
  class EventBridgeRuleTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An eventbridge rule template's ARN (Amazon Resource Name)
    member arn : ::String, "arn", required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # The number of targets configured to send matching events.
    member event_target_count : ::Int32, "eventTargetCount", required: true

    # **Required.**
    member event_type : (AWS::MediaLive::EventBridgeRuleTemplateEventType | ::String), "eventType", converter: AWS::MediaLive::Converters::EventBridgeRuleTemplateEventType, required: true

    # **Required.**
    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId", required: true

    # **Required.**
    # An eventbridge rule template's id. AWS provided templates have ids
    # that start with `aws-`
    member id : ::String, "id", required: true

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The target to which to send matching events.
  class EventBridgeRuleTemplateTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Target ARNs must be either an SNS topic or CloudWatch log group.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Failover Condition settings. There can be multiple failover conditions
  # inside AutomaticInputFailoverSettings.
  class FailoverCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Failover condition type-specific settings.
    member failover_condition_settings : AWS::MediaLive::FailoverConditionSettings, "failoverConditionSettings"

    define_shape_methods
  end

  # Settings for one failover condition.
  class FailoverConditionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # MediaLive will perform a failover if the specified audio selector is
    # silent for the specified period.
    member audio_silence_settings : AWS::MediaLive::AudioSilenceFailoverSettings, "audioSilenceSettings"

    # MediaLive will perform a failover if content is not detected in this
    # input for the specified period.
    member input_loss_settings : AWS::MediaLive::InputLossFailoverSettings, "inputLossSettings"

    # MediaLive will perform a failover if content is considered black for
    # the specified period.
    member video_black_settings : AWS::MediaLive::VideoBlackFailoverSettings, "videoBlackSettings"

    define_shape_methods
  end

  # Feature Activations
  class FeatureActivations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables the Input Prepare feature. You can create Input Prepare
    # actions in the schedule only if this feature is enabled. If you
    # disable the feature on an existing schedule, make sure that you first
    # delete all input prepare actions from the schedule.
    member input_prepare_schedule_actions : (AWS::MediaLive::FeatureActivationsInputPrepareScheduleActions | ::String), "inputPrepareScheduleActions", converter: AWS::MediaLive::Converters::FeatureActivationsInputPrepareScheduleActions

    # Enables the output static image overlay feature. Enabling this feature
    # allows you to send channel schedule updates to display/clear/modify
    # image overlays on an output-by-output bases.
    member output_static_image_overlay_schedule_actions : (AWS::MediaLive::FeatureActivationsOutputStaticImageOverlayScheduleActions | ::String), "outputStaticImageOverlayScheduleActions", converter: AWS::MediaLive::Converters::FeatureActivationsOutputStaticImageOverlayScheduleActions

    define_shape_methods
  end

  # Feature Activations Input Prepare Schedule Actions
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::FeatureActivationsInputPrepareScheduleActions, FeatureActivationsInputPrepareScheduleActions,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Feature Activations Output Static Image Overlay Schedule Actions
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::FeatureActivationsOutputStaticImageOverlayScheduleActions, FeatureActivationsOutputStaticImageOverlayScheduleActions,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Fec Output Include Fec
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::FecOutputIncludeFec, FecOutputIncludeFec,
    {Column, "COLUMN", ""},
    {ColumnAndRow, "COLUMN_AND_ROW", ""},
  )

  # Fec Output Settings
  class FecOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Parameter D from SMPTE 2022-1. The height of the FEC protection
    # matrix. The number of transport stream packets per column error
    # correction packet. Must be between 4 and 20, inclusive.
    member column_depth : ::Int32, "columnDepth"

    # Enables column only or column and row based FEC
    member include_fec : (AWS::MediaLive::FecOutputIncludeFec | ::String), "includeFec", converter: AWS::MediaLive::Converters::FecOutputIncludeFec

    # Parameter L from SMPTE 2022-1. The width of the FEC protection matrix.
    # Must be between 1 and 20, inclusive. If only Column FEC is used, then
    # larger values increase robustness. If Row FEC is used, then this is
    # the number of transport stream packets per row error correction
    # packet, and the value must be between 4 and 20, inclusive, if
    # includeFec is columnAndRow. If includeFec is column, this value must
    # be 1 to 20, inclusive.
    member row_length : ::Int32, "rowLength"

    define_shape_methods
  end

  # Fixed Afd
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::FixedAfd, FixedAfd,
    {Afd0000, "AFD_0000", ""},
    {Afd0010, "AFD_0010", ""},
    {Afd0011, "AFD_0011", ""},
    {Afd0100, "AFD_0100", ""},
    {Afd1000, "AFD_1000", ""},
    {Afd1001, "AFD_1001", ""},
    {Afd1010, "AFD_1010", ""},
    {Afd1011, "AFD_1011", ""},
    {Afd1101, "AFD_1101", ""},
    {Afd1110, "AFD_1110", ""},
    {Afd1111, "AFD_1111", ""},
  )

  # Start time for the action.
  class FixedModeScheduleActionStartSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start time for the action to start in the channel. (Not the time for
    # the action to be added to the schedule: actions are always added to
    # the schedule immediately.) UTC format: yyyy-mm-ddThh:mm:ss.nnnZ. All
    # the letters are digits (for example, mm might be 01) except for the
    # two constants "T" for time and "Z" for "UTC format".
    member time : ::String, "time", required: true

    define_shape_methods
  end

  # Fmp4 Hls Settings
  class Fmp4HlsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List all the audio groups that are used with the video output stream.
    # Input all the audio GROUP-IDs that are associated to the video,
    # separate by ','.
    member audio_rendition_sets : ::String, "audioRenditionSets"

    # If set to passthrough, Nielsen inaudible tones for media tracking will
    # be detected in the input audio and an equivalent ID3 tag will be
    # inserted in the output.
    member nielsen_id3_behavior : (AWS::MediaLive::Fmp4NielsenId3Behavior | ::String), "nielsenId3Behavior", converter: AWS::MediaLive::Converters::Fmp4NielsenId3Behavior

    # Set to PASSTHROUGH to enable ID3 metadata insertion. To include
    # metadata, you configure other parameters in the output group or
    # individual outputs, or you add an ID3 action to the channel schedule.
    member timed_metadata_behavior : (AWS::MediaLive::Fmp4TimedMetadataBehavior | ::String), "timedMetadataBehavior", converter: AWS::MediaLive::Converters::Fmp4TimedMetadataBehavior

    define_shape_methods
  end

  # Fmp4 Nielsen Id3 Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Fmp4NielsenId3Behavior, Fmp4NielsenId3Behavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Fmp4 Timed Metadata Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Fmp4TimedMetadataBehavior, Fmp4TimedMetadataBehavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Settings to specify if an action follows another.
  class FollowModeScheduleActionStartSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies whether this action starts relative to the start or
    # relative to the end of the reference action.
    member follow_point : (AWS::MediaLive::FollowPoint | ::String), "followPoint", converter: AWS::MediaLive::Converters::FollowPoint, required: true

    # **Required.**
    # The action name of another action that this one refers to.
    member reference_action_name : ::String, "referenceActionName", required: true

    define_shape_methods
  end

  # Follow reference point.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::FollowPoint, FollowPoint,
    {End, "END", ""},
    {Start, "START", ""},
  )

  # Settings for a follower channel in a linked pair
  class FollowerChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies this as a follower channel
    member linked_channel_type : (AWS::MediaLive::LinkedChannelType | ::String), "linkedChannelType", converter: AWS::MediaLive::Converters::LinkedChannelType

    # The ARN of the primary channel to follow
    member primary_channel_arn : ::String, "primaryChannelArn"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for ForbiddenException
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  # Frame Capture Cdn Settings
  class FrameCaptureCdnSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member frame_capture_s3_settings : AWS::MediaLive::FrameCaptureS3Settings, "frameCaptureS3Settings"

    define_shape_methods
  end

  # Frame Capture Group Settings
  class FrameCaptureGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination for the frame capture files. Either the URI for an
    # Amazon S3 bucket and object, plus a file name prefix (for example,
    # s3ssl://sportsDelivery/highlights/20180820/curling-) or the URI for a
    # MediaStore container, plus a file name prefix (for example,
    # mediastoressl://sportsDelivery/20180820/curling-). The final file
    # names consist of the prefix from the destination field (for example,
    # "curling-") + name modifier + the counter (5 digits, starting from
    # 00001) + extension (which is always .jpg). For example,
    # curling-low.00001.jpg
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # Parameters that control interactions with the CDN.
    member frame_capture_cdn_settings : AWS::MediaLive::FrameCaptureCdnSettings, "frameCaptureCdnSettings"

    define_shape_methods
  end

  # Frame Capture Hls Settings
  class FrameCaptureHlsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Frame Capture Interval Unit
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::FrameCaptureIntervalUnit, FrameCaptureIntervalUnit,
    {Milliseconds, "MILLISECONDS", ""},
    {Seconds, "SECONDS", ""},
  )

  # Frame Capture Output Settings
  class FrameCaptureOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Required if the output group contains more than one output. This
    # modifier forms part of the output file name.
    member name_modifier : ::String, "nameModifier"

    define_shape_methods
  end

  # Frame Capture S3 Settings
  class FrameCaptureS3Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify the canned ACL to apply to each S3 request. Defaults to none.
    member canned_acl : (AWS::MediaLive::S3CannedAcl | ::String), "cannedAcl", converter: AWS::MediaLive::Converters::S3CannedAcl

    define_shape_methods
  end

  # Frame Capture Settings
  class FrameCaptureSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The frequency at which to capture frames for inclusion in the output.
    # May be specified in either seconds or milliseconds, as specified by
    # captureIntervalUnits.
    member capture_interval : ::Int32, "captureInterval"

    # Unit for the frame capture interval.
    member capture_interval_units : (AWS::MediaLive::FrameCaptureIntervalUnit | ::String), "captureIntervalUnits", converter: AWS::MediaLive::Converters::FrameCaptureIntervalUnit

    # Timecode burn-in settings
    member timecode_burnin_settings : AWS::MediaLive::TimecodeBurninSettings, "timecodeBurninSettings"

    define_shape_methods
  end

  struct GatewayTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for GatewayTimeoutException
  class GatewayTimeoutException < ServiceError
    json_error GatewayTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # Placeholder documentation for GetCloudWatchAlarmTemplateGroupRequest
  class GetCloudWatchAlarmTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for GetCloudWatchAlarmTemplateGroupResponse
  class GetCloudWatchAlarmTemplateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cloudwatch alarm template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for GetCloudWatchAlarmTemplateRequest
  class GetCloudWatchAlarmTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A cloudwatch alarm template's identifier. Can be either be its id or
    # current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for GetCloudWatchAlarmTemplateResponse
  class GetCloudWatchAlarmTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cloudwatch alarm template's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member comparison_operator : (AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator | ::String), "comparisonOperator", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateComparisonOperator

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of datapoints within the evaluation period that must be
    # breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # A resource's optional description.
    member description : ::String, "description"

    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods"

    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId"

    # A cloudwatch alarm template's id. AWS provided templates have ids that
    # start with `aws-`
    member id : ::String, "id"

    # The name of the metric associated with the alarm. Must be compatible
    # with targetResourceType.
    member metric_name : ::String, "metricName"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    # The period, in seconds, over which the specified statistic is applied.
    member period : ::Int32, "period"

    member statistic : (AWS::MediaLive::CloudWatchAlarmTemplateStatistic | ::String), "statistic", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateStatistic

    member tags : ::Hash(::String, ::String), "tags"

    member target_resource_type : (AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType | ::String), "targetResourceType", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTargetResourceType

    # The threshold value to compare with the specified statistic.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter

    member treat_missing_data : (AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData | ::String), "treatMissingData", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTreatMissingData

    define_shape_methods
  end

  # Placeholder documentation for GetEventBridgeRuleTemplateGroupRequest
  class GetEventBridgeRuleTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for GetEventBridgeRuleTemplateGroupResponse
  class GetEventBridgeRuleTemplateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An eventbridge rule template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for GetEventBridgeRuleTemplateRequest
  class GetEventBridgeRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An eventbridge rule template's identifier. Can be either be its id or
    # current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for GetEventBridgeRuleTemplateResponse
  class GetEventBridgeRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An eventbridge rule template's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    member event_targets : ::Array(AWS::MediaLive::EventBridgeRuleTemplateTarget), "eventTargets"

    member event_type : (AWS::MediaLive::EventBridgeRuleTemplateEventType | ::String), "eventType", converter: AWS::MediaLive::Converters::EventBridgeRuleTemplateEventType

    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId"

    # An eventbridge rule template's id. AWS provided templates have ids
    # that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for GetSignalMapRequest
  class GetSignalMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A signal map's identifier. Can be either be its id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for GetSignalMapResponse
  class GetSignalMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A signal map's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member cloud_watch_alarm_template_group_ids : ::Array(::String), "cloudWatchAlarmTemplateGroupIds"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn"

    # Error message associated with a failed creation or failed update
    # attempt of a signal map.
    member error_message : ::String, "errorMessage"

    member event_bridge_rule_template_group_ids : ::Array(::String), "eventBridgeRuleTemplateGroupIds"

    member failed_media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "failedMediaResourceMap"

    # A signal map's id.
    member id : ::String, "id"

    member last_discovered_at : ::Time, "lastDiscoveredAt", converter: AWS::JSON::DateTimeStringConverter

    member last_successful_monitor_deployment : AWS::MediaLive::SuccessfulMonitorDeployment, "lastSuccessfulMonitorDeployment"

    member media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "mediaResourceMap"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # If true, there are pending monitor changes for this signal map that
    # can be deployed.
    member monitor_changes_pending_deployment : ::Bool, "monitorChangesPendingDeployment"

    member monitor_deployment : AWS::MediaLive::MonitorDeployment, "monitorDeployment"

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member status : (AWS::MediaLive::SignalMapStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapStatus

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Global Configuration
  class GlobalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Value to set the initial audio gain for the Live Event.
    member initial_audio_gain : ::Int32, "initialAudioGain"

    # Indicates the action to take when the current input completes (e.g.
    # end-of-file). When switchAndLoopInputs is configured the encoder will
    # restart at the beginning of the first input. When "none" is configured
    # the encoder will transcode either black, a solid color, or a user
    # specified slate images per the "Input Loss Behavior" configuration
    # until the next input switch occurs (which is controlled through the
    # Channel Schedule API).
    member input_end_action : (AWS::MediaLive::GlobalConfigurationInputEndAction | ::String), "inputEndAction", converter: AWS::MediaLive::Converters::GlobalConfigurationInputEndAction

    # Settings for system actions when input is lost.
    member input_loss_behavior : AWS::MediaLive::InputLossBehavior, "inputLossBehavior"

    # Indicates how MediaLive pipelines are synchronized.
    #
    # PIPELINE_LOCKING - MediaLive will attempt to synchronize the output of
    # each pipeline to the other. EPOCH_LOCKING - MediaLive will attempt to
    # synchronize the output of each pipeline to the Unix epoch. DISABLED -
    # MediaLive will not attempt to synchronize the output of pipelines. We
    # advise against disabling output locking because it has negative side
    # effects in most workflows. For more information, see the section about
    # output locking (pipeline locking) in the Medialive user guide.
    member output_locking_mode : (AWS::MediaLive::GlobalConfigurationOutputLockingMode | ::String), "outputLockingMode", converter: AWS::MediaLive::Converters::GlobalConfigurationOutputLockingMode

    # Indicates whether the rate of frames emitted by the Live encoder
    # should be paced by its system clock (which optionally may be locked to
    # another source via NTP) or should be locked to the clock of the source
    # that is providing the input stream.
    member output_timing_source : (AWS::MediaLive::GlobalConfigurationOutputTimingSource | ::String), "outputTimingSource", converter: AWS::MediaLive::Converters::GlobalConfigurationOutputTimingSource

    # Adjusts video input buffer for streams with very low video framerates.
    # This is commonly set to enabled for music channels with less than one
    # video frame per second.
    member support_low_framerate_inputs : (AWS::MediaLive::GlobalConfigurationLowFramerateInputs | ::String), "supportLowFramerateInputs", converter: AWS::MediaLive::Converters::GlobalConfigurationLowFramerateInputs

    # Advanced output locking settings
    member output_locking_settings : AWS::MediaLive::OutputLockingSettings, "outputLockingSettings"

    define_shape_methods
  end

  # Global Configuration Input End Action
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::GlobalConfigurationInputEndAction, GlobalConfigurationInputEndAction,
    {None, "NONE", ""},
    {SwitchAndLoopInputs, "SWITCH_AND_LOOP_INPUTS", ""},
  )

  # Global Configuration Low Framerate Inputs
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::GlobalConfigurationLowFramerateInputs, GlobalConfigurationLowFramerateInputs,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Global Configuration Output Locking Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::GlobalConfigurationOutputLockingMode, GlobalConfigurationOutputLockingMode,
    {EpochLocking, "EPOCH_LOCKING", ""},
    {PipelineLocking, "PIPELINE_LOCKING", ""},
    {Disabled, "DISABLED", ""},
  )

  # Global Configuration Output Timing Source
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::GlobalConfigurationOutputTimingSource, GlobalConfigurationOutputTimingSource,
    {InputClock, "INPUT_CLOCK", ""},
    {SystemClock, "SYSTEM_CLOCK", ""},
  )

  # H264 Adaptive Quantization
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264AdaptiveQuantization, H264AdaptiveQuantization,
    {Auto, "AUTO", ""},
    {High, "HIGH", ""},
    {Higher, "HIGHER", ""},
    {Low, "LOW", ""},
    {Max, "MAX", ""},
    {Medium, "MEDIUM", ""},
    {Off, "OFF", ""},
  )

  # H264 Allow Explicit Weighted Prediction
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264AllowExplicitWeightedPrediction, H264AllowExplicitWeightedPrediction,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Color Metadata
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264ColorMetadata, H264ColorMetadata,
    {Ignore, "IGNORE", ""},
    {Insert, "INSERT", ""},
  )

  # H264 Color Space Settings
  class H264ColorSpaceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member color_space_passthrough_settings : AWS::MediaLive::ColorSpacePassthroughSettings, "colorSpacePassthroughSettings"

    member rec601_settings : AWS::MediaLive::Rec601Settings, "rec601Settings"

    member rec709_settings : AWS::MediaLive::Rec709Settings, "rec709Settings"

    define_shape_methods
  end

  # H264 Entropy Encoding
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264EntropyEncoding, H264EntropyEncoding,
    {Cabac, "CABAC", ""},
    {Cavlc, "CAVLC", ""},
  )

  # H264 Filter Settings
  class H264FilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member temporal_filter_settings : AWS::MediaLive::TemporalFilterSettings, "temporalFilterSettings"

    member bandwidth_reduction_filter_settings : AWS::MediaLive::BandwidthReductionFilterSettings, "bandwidthReductionFilterSettings"

    member auto_filter_settings : AWS::MediaLive::AutoFilterSettings, "autoFilterSettings"

    member none_filter_settings : AWS::MediaLive::NoneFilterSettings, "noneFilterSettings"

    member perceptual_filter_settings : AWS::MediaLive::PerceptualFilterSettings, "perceptualFilterSettings"

    define_shape_methods
  end

  # H264 Flicker Aq
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264FlickerAq, H264FlickerAq,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Force Field Pictures
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264ForceFieldPictures, H264ForceFieldPictures,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Framerate Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264FramerateControl, H264FramerateControl,
    {InitializeFromSource, "INITIALIZE_FROM_SOURCE", ""},
    {Specified, "SPECIFIED", ""},
  )

  # H264 Gop BReference
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264GopBReference, H264GopBReference,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Gop Size Units
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264GopSizeUnits, H264GopSizeUnits,
    {Frames, "FRAMES", ""},
    {Seconds, "SECONDS", ""},
  )

  # H264 Level
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264Level, H264Level,
    {H264Level1, "H264_LEVEL_1", ""},
    {H264Level11, "H264_LEVEL_1_1", ""},
    {H264Level12, "H264_LEVEL_1_2", ""},
    {H264Level13, "H264_LEVEL_1_3", ""},
    {H264Level2, "H264_LEVEL_2", ""},
    {H264Level21, "H264_LEVEL_2_1", ""},
    {H264Level22, "H264_LEVEL_2_2", ""},
    {H264Level3, "H264_LEVEL_3", ""},
    {H264Level31, "H264_LEVEL_3_1", ""},
    {H264Level32, "H264_LEVEL_3_2", ""},
    {H264Level4, "H264_LEVEL_4", ""},
    {H264Level41, "H264_LEVEL_4_1", ""},
    {H264Level42, "H264_LEVEL_4_2", ""},
    {H264Level5, "H264_LEVEL_5", ""},
    {H264Level51, "H264_LEVEL_5_1", ""},
    {H264Level52, "H264_LEVEL_5_2", ""},
    {H264LevelAuto, "H264_LEVEL_AUTO", ""},
  )

  # H264 Look Ahead Rate Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264LookAheadRateControl, H264LookAheadRateControl,
    {High, "HIGH", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
  )

  # H264 Par Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264ParControl, H264ParControl,
    {InitializeFromSource, "INITIALIZE_FROM_SOURCE", ""},
    {Specified, "SPECIFIED", ""},
  )

  # H264 Profile
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264Profile, H264Profile,
    {Baseline, "BASELINE", ""},
    {High, "HIGH", ""},
    {High10Bit, "HIGH_10BIT", ""},
    {High422, "HIGH_422", ""},
    {High42210Bit, "HIGH_422_10BIT", ""},
    {Main, "MAIN", ""},
  )

  # H264 Quality Level
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264QualityLevel, H264QualityLevel,
    {EnhancedQuality, "ENHANCED_QUALITY", ""},
    {StandardQuality, "STANDARD_QUALITY", ""},
  )

  # H264 Rate Control Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264RateControlMode, H264RateControlMode,
    {Cbr, "CBR", ""},
    {Multiplex, "MULTIPLEX", ""},
    {Qvbr, "QVBR", ""},
    {Vbr, "VBR", ""},
  )

  # H264 Scan Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264ScanType, H264ScanType,
    {Interlaced, "INTERLACED", ""},
    {Progressive, "PROGRESSIVE", ""},
  )

  # H264 Scene Change Detect
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264SceneChangeDetect, H264SceneChangeDetect,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Settings
  class H264Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables or disables adaptive quantization (AQ), which is a technique
    # MediaLive can apply to video on a frame-by-frame basis to produce more
    # compression without losing quality. There are three types of adaptive
    # quantization: spatial, temporal, and flicker. We recommend that you
    # set the field to Auto. For more information about all the options, see
    # the topic about video adaptive quantization in the MediaLive user
    # guide.
    member adaptive_quantization : (AWS::MediaLive::H264AdaptiveQuantization | ::String), "adaptiveQuantization", converter: AWS::MediaLive::Converters::H264AdaptiveQuantization

    # Indicates that AFD values will be written into the output stream. If
    # afdSignaling is "auto", the system will try to preserve the input AFD
    # value (in cases where multiple AFD values are valid). If set to
    # "fixed", the AFD value will be the value configured in the fixedAfd
    # parameter.
    member afd_signaling : (AWS::MediaLive::AfdSignaling | ::String), "afdSignaling", converter: AWS::MediaLive::Converters::AfdSignaling

    # Average bitrate in bits/second. Required when the rate control mode is
    # VBR or CBR. Not used for QVBR. In an MS Smooth output group, each
    # output must have a unique value when its bitrate is rounded down to
    # the nearest multiple of 1000.
    member bitrate : ::Int32, "bitrate"

    # Percentage of the buffer that should initially be filled (HRD buffer
    # model).
    member buf_fill_pct : ::Int32, "bufFillPct"

    # Size of buffer (HRD buffer model) in bits.
    member buf_size : ::Int32, "bufSize"

    # Includes colorspace metadata in the output.
    member color_metadata : (AWS::MediaLive::H264ColorMetadata | ::String), "colorMetadata", converter: AWS::MediaLive::Converters::H264ColorMetadata

    # Specify the type of color space to apply or choose to pass through.
    # The default is to pass through the color space that is in the source.
    member color_space_settings : AWS::MediaLive::H264ColorSpaceSettings, "colorSpaceSettings"

    # Entropy encoding mode. Use cabac (must be in Main or High profile) or
    # cavlc.
    member entropy_encoding : (AWS::MediaLive::H264EntropyEncoding | ::String), "entropyEncoding", converter: AWS::MediaLive::Converters::H264EntropyEncoding

    # Optional. Both filters reduce bandwidth by removing imperceptible
    # details. You can enable one of the filters. We recommend that you try
    # both filters and observe the results to decide which one to use.
    #
    # The Temporal Filter reduces bandwidth by removing imperceptible
    # details in the content. It combines perceptual filtering and motion
    # compensated temporal filtering (MCTF). It operates independently of
    # the compression level.
    #
    # The Bandwidth Reduction filter is a perceptual filter located within
    # the encoding loop. It adapts to the current compression level to
    # filter imperceptible signals. This filter works only when the
    # resolution is 1080p or lower.
    member filter_settings : AWS::MediaLive::H264FilterSettings, "filterSettings"

    # Four bit AFD value to write on all frames of video in the output
    # stream. Only valid when afdSignaling is set to 'Fixed'.
    member fixed_afd : (AWS::MediaLive::FixedAfd | ::String), "fixedAfd", converter: AWS::MediaLive::Converters::FixedAfd

    # Flicker AQ makes adjustments within each frame to reduce flicker or
    # 'pop' on I-frames. The value to enter in this field depends on the
    # value in the Adaptive quantization field. For more information, see
    # the topic about video adaptive quantization in the MediaLive user
    # guide.
    member flicker_aq : (AWS::MediaLive::H264FlickerAq | ::String), "flickerAq", converter: AWS::MediaLive::Converters::H264FlickerAq

    # This setting applies only when scan type is "interlaced." It controls
    # whether coding is performed on a field basis or on a frame basis.
    # (When the video is progressive, the coding is always performed on a
    # frame basis.) enabled: Force MediaLive to code on a field basis, so
    # that odd and even sets of fields are coded separately. disabled: Code
    # the two sets of fields separately (on a field basis) or together (on a
    # frame basis using PAFF), depending on what is most appropriate for the
    # content.
    member force_field_pictures : (AWS::MediaLive::H264ForceFieldPictures | ::String), "forceFieldPictures", converter: AWS::MediaLive::Converters::H264ForceFieldPictures

    # This field indicates how the output video frame rate is specified. If
    # "specified" is selected then the output video frame rate is determined
    # by framerateNumerator and framerateDenominator, else if
    # "initializeFromSource" is selected then the output video frame rate
    # will be set equal to the input video frame rate of the first input.
    member framerate_control : (AWS::MediaLive::H264FramerateControl | ::String), "framerateControl", converter: AWS::MediaLive::Converters::H264FramerateControl

    # Framerate denominator.
    member framerate_denominator : ::Int32, "framerateDenominator"

    # Framerate numerator - framerate is a fraction, e.g. 24000 / 1001 =
    # 23.976 fps.
    member framerate_numerator : ::Int32, "framerateNumerator"

    # Documentation update needed
    member gop_b_reference : (AWS::MediaLive::H264GopBReference | ::String), "gopBReference", converter: AWS::MediaLive::Converters::H264GopBReference

    # Frequency of closed GOPs. In streaming applications, it is recommended
    # that this be set to 1 so a decoder joining mid-stream will receive an
    # IDR frame as quickly as possible. Setting this value to 0 will break
    # output segmenting.
    member gop_closed_cadence : ::Int32, "gopClosedCadence"

    # Number of B-frames between reference frames.
    member gop_num_b_frames : ::Int32, "gopNumBFrames"

    # GOP size (keyframe interval) in units of either frames or seconds per
    # gopSizeUnits. If gopSizeUnits is frames, gopSize must be an integer
    # and must be greater than or equal to 1. If gopSizeUnits is seconds,
    # gopSize must be greater than 0, but need not be an integer.
    member gop_size : ::Float64, "gopSize", converter: AWS::JSON::Float64Converter

    # Indicates if the gopSize is specified in frames or seconds. If seconds
    # the system will convert the gopSize into a frame count at run time.
    member gop_size_units : (AWS::MediaLive::H264GopSizeUnits | ::String), "gopSizeUnits", converter: AWS::MediaLive::Converters::H264GopSizeUnits

    # H.264 Level.
    member level : (AWS::MediaLive::H264Level | ::String), "level", converter: AWS::MediaLive::Converters::H264Level

    # Amount of lookahead. A value of low can decrease latency and memory
    # usage, while high can produce better quality for certain content.
    member look_ahead_rate_control : (AWS::MediaLive::H264LookAheadRateControl | ::String), "lookAheadRateControl", converter: AWS::MediaLive::Converters::H264LookAheadRateControl

    # For QVBR: See the tooltip for Quality level
    #
    # For VBR: Set the maximum bitrate in order to accommodate expected
    # spikes in the complexity of the video.
    member max_bitrate : ::Int32, "maxBitrate"

    # Only meaningful if sceneChangeDetect is set to enabled. Defaults to 5
    # if multiplex rate control is used. Enforces separation between
    # repeated (cadence) I-frames and I-frames inserted by Scene Change
    # Detection. If a scene change I-frame is within I-interval frames of a
    # cadence I-frame, the GOP is shrunk and/or stretched to the scene
    # change I-frame. GOP stretch requires enabling lookahead as well as
    # setting I-interval. The normal cadence resumes for the next GOP. Note:
    # Maximum GOP stretch = GOP size + Min-I-interval - 1
    member min_i_interval : ::Int32, "minIInterval"

    # Number of reference frames to use. The encoder may use more than
    # requested if using B-frames and/or interlaced encoding.
    member num_ref_frames : ::Int32, "numRefFrames"

    # This field indicates how the output pixel aspect ratio is specified.
    # If "specified" is selected then the output video pixel aspect ratio is
    # determined by parNumerator and parDenominator, else if
    # "initializeFromSource" is selected then the output pixsel aspect ratio
    # will be set equal to the input video pixel aspect ratio of the first
    # input.
    member par_control : (AWS::MediaLive::H264ParControl | ::String), "parControl", converter: AWS::MediaLive::Converters::H264ParControl

    # Pixel Aspect Ratio denominator.
    member par_denominator : ::Int32, "parDenominator"

    # Pixel Aspect Ratio numerator.
    member par_numerator : ::Int32, "parNumerator"

    # H.264 Profile.
    member profile : (AWS::MediaLive::H264Profile | ::String), "profile", converter: AWS::MediaLive::Converters::H264Profile

    # Leave as STANDARD_QUALITY or choose a different value (which might result in additional costs to run the channel).
    # - ENHANCED_QUALITY: Produces a slightly better video quality without
    #   an increase in the bitrate. Has an effect only when the Rate control
    #   mode is QVBR or CBR. If this channel is in a MediaLive multiplex,
    #   the value must be ENHANCED_QUALITY.
    # - STANDARD_QUALITY: Valid for any Rate control mode.
    member quality_level : (AWS::MediaLive::H264QualityLevel | ::String), "qualityLevel", converter: AWS::MediaLive::Converters::H264QualityLevel

    # Controls the target quality for the video encode. Applies only when the rate control mode is QVBR. You can set a target quality or you can let MediaLive determine the best quality. To set a target quality, enter values in the QVBR quality level field and the Max bitrate field. Enter values that suit your most important viewing devices. Recommended values are:
    # - Primary screen: Quality level: 8 to 10. Max bitrate: 4M
    # - PC or tablet: Quality level: 7. Max bitrate: 1.5M to 3M
    # - Smartphone: Quality level: 6. Max bitrate: 1M to 1.5M
    # To let MediaLive decide, leave the QVBR quality level field empty, and in Max bitrate enter the maximum rate you want in the video. For more information, see the section called "Video - rate control mode" in the MediaLive user guide
    member qvbr_quality_level : ::Int32, "qvbrQualityLevel"

    # Rate control mode.
    #
    # QVBR: Quality will match the specified quality level except when it is
    # constrained by the maximum bitrate. Recommended if you or your viewers
    # pay for bandwidth.
    #
    # VBR: Quality and bitrate vary, depending on the video complexity.
    # Recommended instead of QVBR if you want to maintain a specific average
    # bitrate over the duration of the channel.
    #
    # CBR: Quality varies, depending on the video complexity. Recommended
    # only if you distribute your assets to devices that cannot handle
    # variable bitrates.
    #
    # Multiplex: This rate control mode is only supported (and is required)
    # when the video is being delivered to a MediaLive Multiplex in which
    # case the rate control configuration is controlled by the properties
    # within the Multiplex Program.
    member rate_control_mode : (AWS::MediaLive::H264RateControlMode | ::String), "rateControlMode", converter: AWS::MediaLive::Converters::H264RateControlMode

    # Sets the scan type of the output to progressive or top-field-first
    # interlaced.
    member scan_type : (AWS::MediaLive::H264ScanType | ::String), "scanType", converter: AWS::MediaLive::Converters::H264ScanType

    # Scene change detection.
    #
    # - On: inserts I-frames when scene change is detected.
    # - Off: does not force an I-frame when scene change is detected.
    member scene_change_detect : (AWS::MediaLive::H264SceneChangeDetect | ::String), "sceneChangeDetect", converter: AWS::MediaLive::Converters::H264SceneChangeDetect

    # Number of slices per picture. Must be less than or equal to the number
    # of macroblock rows for progressive pictures, and less than or equal to
    # half the number of macroblock rows for interlaced pictures. This field
    # is optional; when no value is specified the encoder will choose the
    # number of slices based on encode resolution.
    member slices : ::Int32, "slices"

    # Softness. Selects quantizer matrix, larger values reduce
    # high-frequency content in the encoded image. If not set to zero, must
    # be greater than 15.
    member softness : ::Int32, "softness"

    # Spatial AQ makes adjustments within each frame based on spatial
    # variation of content complexity. The value to enter in this field
    # depends on the value in the Adaptive quantization field. For more
    # information, see the topic about video adaptive quantization in the
    # MediaLive user guide.
    member spatial_aq : (AWS::MediaLive::H264SpatialAq | ::String), "spatialAq", converter: AWS::MediaLive::Converters::H264SpatialAq

    # If set to fixed, use gopNumBFrames B-frames per sub-GOP. If set to
    # dynamic, optimize the number of B-frames used for each sub-GOP to
    # improve visual quality.
    member subgop_length : (AWS::MediaLive::H264SubGopLength | ::String), "subgopLength", converter: AWS::MediaLive::Converters::H264SubGopLength

    # Produces a bitstream compliant with SMPTE RP-2027.
    member syntax : (AWS::MediaLive::H264Syntax | ::String), "syntax", converter: AWS::MediaLive::Converters::H264Syntax

    # Temporal makes adjustments within each frame based on variations in
    # content complexity over time. The value to enter in this field depends
    # on the value in the Adaptive quantization field. For more information,
    # see the topic about video adaptive quantization in the MediaLive user
    # guide.
    member temporal_aq : (AWS::MediaLive::H264TemporalAq | ::String), "temporalAq", converter: AWS::MediaLive::Converters::H264TemporalAq

    # Determines how timecodes should be inserted into the video elementary stream.
    # - 'disabled': Do not include timecodes
    # - 'picTimingSei': Pass through picture timing SEI messages from the
    #   source specified in Timecode Config
    member timecode_insertion : (AWS::MediaLive::H264TimecodeInsertionBehavior | ::String), "timecodeInsertion", converter: AWS::MediaLive::Converters::H264TimecodeInsertionBehavior

    # Timecode burn-in settings
    member timecode_burnin_settings : AWS::MediaLive::TimecodeBurninSettings, "timecodeBurninSettings"

    # Sets the minimum QP. If you aren't familiar with quantization
    # adjustment, leave the field empty. MediaLive will apply an appropriate
    # value.
    member min_qp : ::Int32, "minQp"

    # Used for QVBR rate control mode only. Optional. Enter a minimum
    # bitrate if you want to keep the output bitrate about a threshold, in
    # order to prevent the downstream system from de-allocating network
    # bandwidth for this output.
    member min_bitrate : ::Int32, "minBitrate"

    # Specifies whether the encoder may apply explicit weighted prediction
    # (EWP), an H.264 coding tool that can improve compression. EWP applies
    # a scaling factor and offset to reference frames, which helps when
    # brightness changes between frames, such as during a fade. When this
    # setting is enabled, the encoder decides whether to apply EWP based on
    # the output's other codec settings, such as profile and quality level.
    # We recommend that you keep the default, enabled. When disabled, the
    # encoder never applies EWP.
    member allow_explicit_weighted_prediction : (AWS::MediaLive::H264AllowExplicitWeightedPrediction | ::String), "allowExplicitWeightedPrediction", converter: AWS::MediaLive::Converters::H264AllowExplicitWeightedPrediction

    define_shape_methods
  end

  # H264 Spatial Aq
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264SpatialAq, H264SpatialAq,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Sub Gop Length
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264SubGopLength, H264SubGopLength,
    {Dynamic, "DYNAMIC", ""},
    {Fixed, "FIXED", ""},
  )

  # H264 Syntax
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264Syntax, H264Syntax,
    {Default, "DEFAULT", ""},
    {Rp2027, "RP2027", ""},
  )

  # H264 Temporal Aq
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264TemporalAq, H264TemporalAq,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H264 Timecode Insertion Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H264TimecodeInsertionBehavior, H264TimecodeInsertionBehavior,
    {Disabled, "DISABLED", ""},
    {PicTimingSei, "PIC_TIMING_SEI", ""},
  )

  # H265 Adaptive Quantization
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265AdaptiveQuantization, H265AdaptiveQuantization,
    {Auto, "AUTO", ""},
    {High, "HIGH", ""},
    {Higher, "HIGHER", ""},
    {Low, "LOW", ""},
    {Max, "MAX", ""},
    {Medium, "MEDIUM", ""},
    {Off, "OFF", ""},
  )

  # H265 Alternative Transfer Function
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265AlternativeTransferFunction, H265AlternativeTransferFunction,
    {Insert, "INSERT", ""},
    {Omit, "OMIT", ""},
  )

  # H265 Color Metadata
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265ColorMetadata, H265ColorMetadata,
    {Ignore, "IGNORE", ""},
    {Insert, "INSERT", ""},
  )

  # H265 Color Space Settings
  class H265ColorSpaceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member color_space_passthrough_settings : AWS::MediaLive::ColorSpacePassthroughSettings, "colorSpacePassthroughSettings"

    member dolby_vision81_settings : AWS::MediaLive::DolbyVision81Settings, "dolbyVision81Settings"

    member hdr10_settings : AWS::MediaLive::Hdr10Settings, "hdr10Settings"

    member rec601_settings : AWS::MediaLive::Rec601Settings, "rec601Settings"

    member rec709_settings : AWS::MediaLive::Rec709Settings, "rec709Settings"

    member hlg2020_settings : AWS::MediaLive::Hlg2020Settings, "hlg2020Settings"

    member dolby_vision84_settings : AWS::MediaLive::DolbyVision84Settings, "dolbyVision84Settings"

    define_shape_methods
  end

  # H265 Deblocking
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265Deblocking, H265Deblocking,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H265 Filter Settings
  class H265FilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member temporal_filter_settings : AWS::MediaLive::TemporalFilterSettings, "temporalFilterSettings"

    member bandwidth_reduction_filter_settings : AWS::MediaLive::BandwidthReductionFilterSettings, "bandwidthReductionFilterSettings"

    member auto_filter_settings : AWS::MediaLive::AutoFilterSettings, "autoFilterSettings"

    member none_filter_settings : AWS::MediaLive::NoneFilterSettings, "noneFilterSettings"

    member perceptual_filter_settings : AWS::MediaLive::PerceptualFilterSettings, "perceptualFilterSettings"

    define_shape_methods
  end

  # H265 Flicker Aq
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265FlickerAq, H265FlickerAq,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H265 Gop BReference
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265GopBReference, H265GopBReference,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H265 Gop Size Units
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265GopSizeUnits, H265GopSizeUnits,
    {Frames, "FRAMES", ""},
    {Seconds, "SECONDS", ""},
  )

  # H265 Level
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265Level, H265Level,
    {H265Level1, "H265_LEVEL_1", ""},
    {H265Level2, "H265_LEVEL_2", ""},
    {H265Level21, "H265_LEVEL_2_1", ""},
    {H265Level3, "H265_LEVEL_3", ""},
    {H265Level31, "H265_LEVEL_3_1", ""},
    {H265Level4, "H265_LEVEL_4", ""},
    {H265Level41, "H265_LEVEL_4_1", ""},
    {H265Level5, "H265_LEVEL_5", ""},
    {H265Level51, "H265_LEVEL_5_1", ""},
    {H265Level52, "H265_LEVEL_5_2", ""},
    {H265Level6, "H265_LEVEL_6", ""},
    {H265Level61, "H265_LEVEL_6_1", ""},
    {H265Level62, "H265_LEVEL_6_2", ""},
    {H265LevelAuto, "H265_LEVEL_AUTO", ""},
  )

  # H265 Look Ahead Rate Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265LookAheadRateControl, H265LookAheadRateControl,
    {High, "HIGH", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
  )

  # H265 Mv Over Picture Boundaries
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265MvOverPictureBoundaries, H265MvOverPictureBoundaries,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H265 Mv Temporal Predictor
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265MvTemporalPredictor, H265MvTemporalPredictor,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H265 Profile
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265Profile, H265Profile,
    {Main, "MAIN", ""},
    {Main10Bit, "MAIN_10BIT", ""},
  )

  # H265 Rate Control Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265RateControlMode, H265RateControlMode,
    {Cbr, "CBR", ""},
    {Multiplex, "MULTIPLEX", ""},
    {Qvbr, "QVBR", ""},
  )

  # H265 Scan Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265ScanType, H265ScanType,
    {Interlaced, "INTERLACED", ""},
    {Progressive, "PROGRESSIVE", ""},
  )

  # H265 Scene Change Detect
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265SceneChangeDetect, H265SceneChangeDetect,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # H265 Settings
  class H265Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables or disables adaptive quantization (AQ), which is a technique
    # MediaLive can apply to video on a frame-by-frame basis to produce more
    # compression without losing quality. There are three types of adaptive
    # quantization: spatial, temporal, and flicker. Flicker is the only type
    # that you can customize. We recommend that you set the field to Auto.
    # For more information about all the options, see the topic about video
    # adaptive quantization in the MediaLive user guide.
    member adaptive_quantization : (AWS::MediaLive::H265AdaptiveQuantization | ::String), "adaptiveQuantization", converter: AWS::MediaLive::Converters::H265AdaptiveQuantization

    # Indicates that AFD values will be written into the output stream. If
    # afdSignaling is "auto", the system will try to preserve the input AFD
    # value (in cases where multiple AFD values are valid). If set to
    # "fixed", the AFD value will be the value configured in the fixedAfd
    # parameter.
    member afd_signaling : (AWS::MediaLive::AfdSignaling | ::String), "afdSignaling", converter: AWS::MediaLive::Converters::AfdSignaling

    # When video uses HLG color space, whether to support backward compatibility with SDR decoders and displays.
    # - 'insert': support SDR backward compatibility. Writes the VUI
    #   transferCharacteristics to 14 (BT.2020 10-bit) and emits an
    #   Alternative Transfer Characteristics SEI carrying
    #   preferredTransferCharacteristics=18.
    # - 'omit' (the default): do not support SDR backward compatibility.
    #   Write the VUI transferCharacteristics to 18 (HLG) and do not insert
    #   such SEI.
    # For Dolby Vision 8.4 this field also sets Chroma Location following H.265 (2018-02)
    member alternative_transfer_function : (AWS::MediaLive::H265AlternativeTransferFunction | ::String), "alternativeTransferFunction", converter: AWS::MediaLive::Converters::H265AlternativeTransferFunction

    # Average bitrate in bits/second. Required when the rate control mode is
    # VBR or CBR. Not used for QVBR. In an MS Smooth output group, each
    # output must have a unique value when its bitrate is rounded down to
    # the nearest multiple of 1000.
    member bitrate : ::Int32, "bitrate"

    # Size of buffer (HRD buffer model) in bits.
    member buf_size : ::Int32, "bufSize"

    # Includes colorspace metadata in the output.
    member color_metadata : (AWS::MediaLive::H265ColorMetadata | ::String), "colorMetadata", converter: AWS::MediaLive::Converters::H265ColorMetadata

    # Specify the type of color space to apply or choose to pass through.
    # The default is to pass through the color space that is in the source.
    member color_space_settings : AWS::MediaLive::H265ColorSpaceSettings, "colorSpaceSettings"

    # Optional. Both filters reduce bandwidth by removing imperceptible
    # details. You can enable one of the filters. We recommend that you try
    # both filters and observe the results to decide which one to use.
    #
    # The Temporal Filter reduces bandwidth by removing imperceptible
    # details in the content. It combines perceptual filtering and motion
    # compensated temporal filtering (MCTF). It operates independently of
    # the compression level.
    #
    # The Bandwidth Reduction filter is a perceptual filter located within
    # the encoding loop. It adapts to the current compression level to
    # filter imperceptible signals. This filter works only when the
    # resolution is 1080p or lower.
    member filter_settings : AWS::MediaLive::H265FilterSettings, "filterSettings"

    # Four bit AFD value to write on all frames of video in the output
    # stream. Only valid when afdSignaling is set to 'Fixed'.
    member fixed_afd : (AWS::MediaLive::FixedAfd | ::String), "fixedAfd", converter: AWS::MediaLive::Converters::FixedAfd

    # Flicker AQ makes adjustments within each frame to reduce flicker or
    # 'pop' on I-frames. The value to enter in this field depends on the
    # value in the Adaptive quantization field. For more information, see
    # the topic about video adaptive quantization in the MediaLive user
    # guide.
    member flicker_aq : (AWS::MediaLive::H265FlickerAq | ::String), "flickerAq", converter: AWS::MediaLive::Converters::H265FlickerAq

    # **Required.**
    # Framerate denominator.
    member framerate_denominator : ::Int32, "framerateDenominator", required: true

    # **Required.**
    # Framerate numerator - framerate is a fraction, e.g. 24000 / 1001 =
    # 23.976 fps.
    member framerate_numerator : ::Int32, "framerateNumerator", required: true

    # Frequency of closed GOPs. In streaming applications, it is recommended
    # that this be set to 1 so a decoder joining mid-stream will receive an
    # IDR frame as quickly as possible. Setting this value to 0 will break
    # output segmenting.
    member gop_closed_cadence : ::Int32, "gopClosedCadence"

    # GOP size (keyframe interval) in units of either frames or seconds per
    # gopSizeUnits. If gopSizeUnits is frames, gopSize must be an integer
    # and must be greater than or equal to 1. If gopSizeUnits is seconds,
    # gopSize must be greater than 0, but need not be an integer.
    member gop_size : ::Float64, "gopSize", converter: AWS::JSON::Float64Converter

    # Indicates if the gopSize is specified in frames or seconds. If seconds
    # the system will convert the gopSize into a frame count at run time.
    member gop_size_units : (AWS::MediaLive::H265GopSizeUnits | ::String), "gopSizeUnits", converter: AWS::MediaLive::Converters::H265GopSizeUnits

    # H.265 Level.
    member level : (AWS::MediaLive::H265Level | ::String), "level", converter: AWS::MediaLive::Converters::H265Level

    # Amount of lookahead. A value of low can decrease latency and memory
    # usage, while high can produce better quality for certain content.
    member look_ahead_rate_control : (AWS::MediaLive::H265LookAheadRateControl | ::String), "lookAheadRateControl", converter: AWS::MediaLive::Converters::H265LookAheadRateControl

    # For QVBR: See the tooltip for Quality level
    member max_bitrate : ::Int32, "maxBitrate"

    # Only meaningful if sceneChangeDetect is set to enabled. Defaults to 5
    # if multiplex rate control is used. Enforces separation between
    # repeated (cadence) I-frames and I-frames inserted by Scene Change
    # Detection. If a scene change I-frame is within I-interval frames of a
    # cadence I-frame, the GOP is shrunk and/or stretched to the scene
    # change I-frame. GOP stretch requires enabling lookahead as well as
    # setting I-interval. The normal cadence resumes for the next GOP. Note:
    # Maximum GOP stretch = GOP size + Min-I-interval - 1
    member min_i_interval : ::Int32, "minIInterval"

    # Pixel Aspect Ratio denominator.
    member par_denominator : ::Int32, "parDenominator"

    # Pixel Aspect Ratio numerator.
    member par_numerator : ::Int32, "parNumerator"

    # H.265 Profile.
    member profile : (AWS::MediaLive::H265Profile | ::String), "profile", converter: AWS::MediaLive::Converters::H265Profile

    # Controls the target quality for the video encode. Applies only when the rate control mode is QVBR. Set values for the QVBR quality level field and Max bitrate field that suit your most important viewing devices. Recommended values are:
    # - Primary screen: Quality level: 8 to 10. Max bitrate: 4M
    # - PC or tablet: Quality level: 7. Max bitrate: 1.5M to 3M
    # - Smartphone: Quality level: 6. Max bitrate: 1M to 1.5M
    member qvbr_quality_level : ::Int32, "qvbrQualityLevel"

    # Rate control mode.
    #
    # QVBR: Quality will match the specified quality level except when it is
    # constrained by the maximum bitrate. Recommended if you or your viewers
    # pay for bandwidth.
    #
    # CBR: Quality varies, depending on the video complexity. Recommended
    # only if you distribute your assets to devices that cannot handle
    # variable bitrates.
    #
    # Multiplex: This rate control mode is only supported (and is required)
    # when the video is being delivered to a MediaLive Multiplex in which
    # case the rate control configuration is controlled by the properties
    # within the Multiplex Program.
    member rate_control_mode : (AWS::MediaLive::H265RateControlMode | ::String), "rateControlMode", converter: AWS::MediaLive::Converters::H265RateControlMode

    # Sets the scan type of the output to progressive or top-field-first
    # interlaced.
    member scan_type : (AWS::MediaLive::H265ScanType | ::String), "scanType", converter: AWS::MediaLive::Converters::H265ScanType

    # Scene change detection.
    member scene_change_detect : (AWS::MediaLive::H265SceneChangeDetect | ::String), "sceneChangeDetect", converter: AWS::MediaLive::Converters::H265SceneChangeDetect

    # Number of slices per picture. Must be less than or equal to the number
    # of macroblock rows for progressive pictures, and less than or equal to
    # half the number of macroblock rows for interlaced pictures. This field
    # is optional; when no value is specified the encoder will choose the
    # number of slices based on encode resolution.
    member slices : ::Int32, "slices"

    # H.265 Tier.
    member tier : (AWS::MediaLive::H265Tier | ::String), "tier", converter: AWS::MediaLive::Converters::H265Tier

    # Determines how timecodes should be inserted into the video elementary stream.
    # - 'disabled': Do not include timecodes
    # - 'picTimingSei': Pass through picture timing SEI messages from the
    #   source specified in Timecode Config
    member timecode_insertion : (AWS::MediaLive::H265TimecodeInsertionBehavior | ::String), "timecodeInsertion", converter: AWS::MediaLive::Converters::H265TimecodeInsertionBehavior

    # Timecode burn-in settings
    member timecode_burnin_settings : AWS::MediaLive::TimecodeBurninSettings, "timecodeBurninSettings"

    # If you are setting up the picture as a tile, you must set this to
    # "disabled". In all other configurations, you typically enter
    # "enabled".
    member mv_over_picture_boundaries : (AWS::MediaLive::H265MvOverPictureBoundaries | ::String), "mvOverPictureBoundaries", converter: AWS::MediaLive::Converters::H265MvOverPictureBoundaries

    # If you are setting up the picture as a tile, you must set this to
    # "disabled". In other configurations, you typically enter "enabled".
    member mv_temporal_predictor : (AWS::MediaLive::H265MvTemporalPredictor | ::String), "mvTemporalPredictor", converter: AWS::MediaLive::Converters::H265MvTemporalPredictor

    # Set this field to set up the picture as a tile. You must also set
    # tileWidth. The tile height must result in 22 or fewer rows in the
    # frame. The tile width must result in 20 or fewer columns in the frame.
    # And finally, the product of the column count and row count must be 64
    # of less. If the tile width and height are specified, MediaLive will
    # override the video codec slices field with a value that MediaLive
    # calculates
    member tile_height : ::Int32, "tileHeight"

    # Set to "padded" to force MediaLive to add padding to the frame, to
    # obtain a frame that is a whole multiple of the tile size. If you are
    # setting up the picture as a tile, you must enter "padded". In all
    # other configurations, you typically enter "none".
    member tile_padding : (AWS::MediaLive::H265TilePadding | ::String), "tilePadding", converter: AWS::MediaLive::Converters::H265TilePadding

    # Set this field to set up the picture as a tile. See tileHeight for
    # more information.
    member tile_width : ::Int32, "tileWidth"

    # Select the tree block size used for encoding. If you enter "auto", the
    # encoder will pick the best size. If you are setting up the picture as
    # a tile, you must set this to 32x32. In all other configurations, you
    # typically enter "auto".
    member treeblock_size : (AWS::MediaLive::H265TreeblockSize | ::String), "treeblockSize", converter: AWS::MediaLive::Converters::H265TreeblockSize

    # Sets the minimum QP. If you aren't familiar with quantization
    # adjustment, leave the field empty. MediaLive will apply an appropriate
    # value.
    member min_qp : ::Int32, "minQp"

    # Enable or disable the deblocking filter for this codec. The filter
    # reduces blocking artifacts at block boundaries, which improves overall
    # video quality. If the filter is disabled, visible block edges might
    # appear in the output, especially at lower bitrates.
    member deblocking : (AWS::MediaLive::H265Deblocking | ::String), "deblocking", converter: AWS::MediaLive::Converters::H265Deblocking

    # Allows the encoder to use a B-Frame as a reference frame as well.
    # ENABLED: B-frames will also serve as reference frames. DISABLED:
    # B-frames won't be reference frames. Must be DISABLED if resolution is
    # greater than 1080p or when using tiled hevc encoding.
    member gop_b_reference : (AWS::MediaLive::H265GopBReference | ::String), "gopBReference", converter: AWS::MediaLive::Converters::H265GopBReference

    # Sets the number of B-frames between reference frames. Set to 2 if
    # resolution is greater than 1080p or when using tiled hevc encoding.
    member gop_num_b_frames : ::Int32, "gopNumBFrames"

    # Used for QVBR rate control mode only. Optional. Enter a minimum
    # bitrate if you want to keep the output bitrate about a threshold, in
    # order to prevent the downstream system from de-allocating network
    # bandwidth for this output.
    member min_bitrate : ::Int32, "minBitrate"

    # Sets the number of B-frames in each sub-GOP. FIXED: Use the value in
    # Num B-frames. DYNAMIC: Optimizes the number of B-frames in each
    # sub-GOP to improve visual quality. Must be FIXED if resolution is
    # greater than 1080p or when using tiled hevc encoding.
    member subgop_length : (AWS::MediaLive::H265SubGopLength | ::String), "subgopLength", converter: AWS::MediaLive::Converters::H265SubGopLength

    define_shape_methods
  end

  # H265 Sub Gop Length
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265SubGopLength, H265SubGopLength,
    {Dynamic, "DYNAMIC", ""},
    {Fixed, "FIXED", ""},
  )

  # H265 Tier
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265Tier, H265Tier,
    {High, "HIGH", ""},
    {Main, "MAIN", ""},
  )

  # H265 Tile Padding
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265TilePadding, H265TilePadding,
    {None, "NONE", ""},
    {Padded, "PADDED", ""},
  )

  # H265 Timecode Insertion Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265TimecodeInsertionBehavior, H265TimecodeInsertionBehavior,
    {Disabled, "DISABLED", ""},
    {PicTimingSei, "PIC_TIMING_SEI", ""},
  )

  # H265 Treeblock Size
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::H265TreeblockSize, H265TreeblockSize,
    {Auto, "AUTO", ""},
    {TreeSize32X32, "TREE_SIZE_32X32", ""},
  )

  # Hdr10 Settings
  class Hdr10Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum Content Light Level An integer metadata value defining the
    # maximum light level, in nits, of any single pixel within an encoded
    # HDR video stream or file.
    member max_cll : ::Int32, "maxCll"

    # Maximum Frame Average Light Level An integer metadata value defining
    # the maximum average light level, in nits, for any single frame within
    # an encoded HDR video stream or file.
    member max_fall : ::Int32, "maxFall"

    define_shape_methods
  end

  # Hlg2020 Settings
  class Hlg2020Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Hls Ad Markers
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsAdMarkers, HlsAdMarkers,
    {Adobe, "ADOBE", ""},
    {Elemental, "ELEMENTAL", ""},
    {ElementalScte35, "ELEMENTAL_SCTE35", ""},
  )

  # Hls Akamai Http Transfer Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsAkamaiHttpTransferMode, HlsAkamaiHttpTransferMode,
    {Chunked, "CHUNKED", ""},
    {NonChunked, "NON_CHUNKED", ""},
  )

  # Hls Akamai Settings
  class HlsAkamaiSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of seconds to wait before retrying connection to the CDN if the
    # connection is lost.
    member connection_retry_interval : ::Int32, "connectionRetryInterval"

    # Size in seconds of file cache for streaming outputs.
    member filecache_duration : ::Int32, "filecacheDuration"

    # Specify whether or not to use chunked transfer encoding to Akamai.
    # User should contact Akamai to enable this feature.
    member http_transfer_mode : (AWS::MediaLive::HlsAkamaiHttpTransferMode | ::String), "httpTransferMode", converter: AWS::MediaLive::Converters::HlsAkamaiHttpTransferMode

    # Number of retry attempts that will be made before the Live Event is
    # put into an error state. Applies only if the CDN destination URI
    # begins with "s3" or "mediastore". For other URIs, the value is always
    # 3.
    member num_retries : ::Int32, "numRetries"

    # If a streaming output fails, number of seconds to wait until a restart
    # is initiated. A value of 0 means never restart.
    member restart_delay : ::Int32, "restartDelay"

    # Salt for authenticated Akamai.
    member salt : ::String, "salt"

    # Token parameter for authenticated akamai. If not specified, _gda_ is
    # used.
    member token : ::String, "token"

    define_shape_methods
  end

  # Hls Auto Select
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsAutoSelect, HlsAutoSelect,
    {No, "NO", ""},
    {Omit, "OMIT", ""},
    {Yes, "YES", ""},
  )

  # Hls Basic Put Settings
  class HlsBasicPutSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of seconds to wait before retrying connection to the CDN if the
    # connection is lost.
    member connection_retry_interval : ::Int32, "connectionRetryInterval"

    # Size in seconds of file cache for streaming outputs.
    member filecache_duration : ::Int32, "filecacheDuration"

    # Number of retry attempts that will be made before the Live Event is
    # put into an error state. Applies only if the CDN destination URI
    # begins with "s3" or "mediastore". For other URIs, the value is always
    # 3.
    member num_retries : ::Int32, "numRetries"

    # If a streaming output fails, number of seconds to wait until a restart
    # is initiated. A value of 0 means never restart.
    member restart_delay : ::Int32, "restartDelay"

    define_shape_methods
  end

  # Hls Caption Language Setting
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsCaptionLanguageSetting, HlsCaptionLanguageSetting,
    {Insert, "INSERT", ""},
    {None, "NONE", ""},
    {Omit, "OMIT", ""},
  )

  # Hls Cdn Settings
  class HlsCdnSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member hls_akamai_settings : AWS::MediaLive::HlsAkamaiSettings, "hlsAkamaiSettings"

    member hls_basic_put_settings : AWS::MediaLive::HlsBasicPutSettings, "hlsBasicPutSettings"

    member hls_media_store_settings : AWS::MediaLive::HlsMediaStoreSettings, "hlsMediaStoreSettings"

    member hls_s3_settings : AWS::MediaLive::HlsS3Settings, "hlsS3Settings"

    member hls_webdav_settings : AWS::MediaLive::HlsWebdavSettings, "hlsWebdavSettings"

    define_shape_methods
  end

  # Hls Client Cache
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsClientCache, HlsClientCache,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Hls Codec Specification
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsCodecSpecification, HlsCodecSpecification,
    {Rfc4281, "RFC_4281", ""},
    {Rfc6381, "RFC_6381", ""},
  )

  # Hls Default
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsDefault, HlsDefault,
    {No, "NO", ""},
    {Omit, "OMIT", ""},
    {Yes, "YES", ""},
  )

  # Hls Directory Structure
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsDirectoryStructure, HlsDirectoryStructure,
    {SingleDirectory, "SINGLE_DIRECTORY", ""},
    {SubdirectoryPerStream, "SUBDIRECTORY_PER_STREAM", ""},
  )

  # Hls Discontinuity Tags
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsDiscontinuityTags, HlsDiscontinuityTags,
    {Insert, "INSERT", ""},
    {NeverInsert, "NEVER_INSERT", ""},
  )

  # Hls Encryption Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsEncryptionType, HlsEncryptionType,
    {Aes128, "AES128", ""},
    {SampleAes, "SAMPLE_AES", ""},
  )

  # Hls Group Settings
  class HlsGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose one or more ad marker types to pass SCTE35 signals through to
    # this group of Apple HLS outputs.
    member ad_markers : ::Array((AWS::MediaLive::HlsAdMarkers | ::String)), "adMarkers", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::HlsAdMarkers)

    # A partial URI prefix that will be prepended to each output in the
    # media .m3u8 file. Can be used if base manifest is delivered from a
    # different URL than the main .m3u8 file.
    member base_url_content : ::String, "baseUrlContent"

    # Optional. One value per output group.
    #
    # This field is required only if you are completing Base URL content A,
    # and the downstream system has notified you that the media files for
    # pipeline 1 of all outputs are in a location different from the media
    # files for pipeline 0.
    member base_url_content1 : ::String, "baseUrlContent1"

    # A partial URI prefix that will be prepended to each output in the
    # media .m3u8 file. Can be used if base manifest is delivered from a
    # different URL than the main .m3u8 file.
    member base_url_manifest : ::String, "baseUrlManifest"

    # Optional. One value per output group.
    #
    # Complete this field only if you are completing Base URL manifest A,
    # and the downstream system has notified you that the child manifest
    # files for pipeline 1 of all outputs are in a location different from
    # the child manifest files for pipeline 0.
    member base_url_manifest1 : ::String, "baseUrlManifest1"

    # Mapping of up to 4 caption channels to caption languages. Is only
    # meaningful if captionLanguageSetting is set to "insert".
    member caption_language_mappings : ::Array(AWS::MediaLive::CaptionLanguageMapping), "captionLanguageMappings"

    # Applies only to 608 Embedded output captions. insert: Include
    # CLOSED-CAPTIONS lines in the manifest. Specify at least one language
    # in the CC1 Language Code field. One CLOSED-CAPTION line is added for
    # each Language Code you specify. Make sure to specify the languages in
    # the order in which they appear in the original source (if the source
    # is embedded format) or the order of the caption selectors (if the
    # source is other than embedded). Otherwise, languages in the manifest
    # will not match up properly with the output captions. none: Include
    # CLOSED-CAPTIONS=NONE line in the manifest. omit: Omit any
    # CLOSED-CAPTIONS line from the manifest.
    member caption_language_setting : (AWS::MediaLive::HlsCaptionLanguageSetting | ::String), "captionLanguageSetting", converter: AWS::MediaLive::Converters::HlsCaptionLanguageSetting

    # When set to "disabled", sets the #EXT-X-ALLOW-CACHE:no tag in the
    # manifest, which prevents clients from saving media segments for later
    # replay.
    member client_cache : (AWS::MediaLive::HlsClientCache | ::String), "clientCache", converter: AWS::MediaLive::Converters::HlsClientCache

    # Specification to use (RFC-6381 or the default RFC-4281) during m3u8
    # playlist generation.
    member codec_specification : (AWS::MediaLive::HlsCodecSpecification | ::String), "codecSpecification", converter: AWS::MediaLive::Converters::HlsCodecSpecification

    # For use with encryptionType. This is a 128-bit, 16-byte hex value
    # represented by a 32-character text string. If ivSource is set to
    # "explicit" then this parameter is required and is used as the IV for
    # encryption.
    member constant_iv : ::String, "constantIv"

    # **Required.**
    # A directory or HTTP destination for the HLS segments, manifest files,
    # and encryption keys (if enabled).
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # Place segments in subdirectories.
    member directory_structure : (AWS::MediaLive::HlsDirectoryStructure | ::String), "directoryStructure", converter: AWS::MediaLive::Converters::HlsDirectoryStructure

    # Specifies whether to insert EXT-X-DISCONTINUITY tags in the HLS child
    # manifests for this output group. Typically, choose Insert because
    # these tags are required in the manifest (according to the HLS
    # specification) and serve an important purpose. Choose Never Insert
    # only if the downstream system is doing real-time failover (without
    # using the MediaLive automatic failover feature) and only if that
    # downstream system has advised you to exclude the tags.
    member discontinuity_tags : (AWS::MediaLive::HlsDiscontinuityTags | ::String), "discontinuityTags", converter: AWS::MediaLive::Converters::HlsDiscontinuityTags

    # Encrypts the segments with the given encryption scheme. Exclude this
    # parameter if no encryption is desired.
    member encryption_type : (AWS::MediaLive::HlsEncryptionType | ::String), "encryptionType", converter: AWS::MediaLive::Converters::HlsEncryptionType

    # Parameters that control interactions with the CDN.
    member hls_cdn_settings : AWS::MediaLive::HlsCdnSettings, "hlsCdnSettings"

    # State of HLS ID3 Segment Tagging
    member hls_id3_segment_tagging : (AWS::MediaLive::HlsId3SegmentTaggingState | ::String), "hlsId3SegmentTagging", converter: AWS::MediaLive::Converters::HlsId3SegmentTaggingState

    # DISABLED: Do not create an I-frame-only manifest, but do create the
    # master and media manifests (according to the Output Selection field).
    #
    # STANDARD: Create an I-frame-only manifest for each output that
    # contains video, as well as the other manifests (according to the
    # Output Selection field). The I-frame manifest contains a
    # #EXT-X-I-FRAMES-ONLY tag to indicate it is I-frame only, and one or
    # more #EXT-X-BYTERANGE entries identifying the I-frame position. For
    # example, #EXT-X-BYTERANGE:160364@1461888"
    member i_frame_only_playlists : (AWS::MediaLive::IFrameOnlyPlaylistType | ::String), "iFrameOnlyPlaylists", converter: AWS::MediaLive::Converters::IFrameOnlyPlaylistType

    # Specifies whether to include the final (incomplete) segment in the
    # media output when the pipeline stops producing output because of a
    # channel stop, a channel pause or a loss of input to the pipeline. Auto
    # means that MediaLive decides whether to include the final segment,
    # depending on the channel class and the types of output groups.
    # Suppress means to never include the incomplete segment. We recommend
    # you choose Auto and let MediaLive control the behavior.
    member incomplete_segment_behavior : (AWS::MediaLive::HlsIncompleteSegmentBehavior | ::String), "incompleteSegmentBehavior", converter: AWS::MediaLive::Converters::HlsIncompleteSegmentBehavior

    # Applies only if Mode field is LIVE.
    #
    # Specifies the maximum number of segments in the media manifest file.
    # After this maximum, older segments are removed from the media
    # manifest. This number must be smaller than the number in the Keep
    # Segments field.
    member index_n_segments : ::Int32, "indexNSegments"

    # Parameter that control output group behavior on input loss.
    member input_loss_action : (AWS::MediaLive::InputLossActionForHlsOut | ::String), "inputLossAction", converter: AWS::MediaLive::Converters::InputLossActionForHlsOut

    # For use with encryptionType. The IV (Initialization Vector) is a
    # 128-bit number used in conjunction with the key for encrypting blocks.
    # If set to "include", IV is listed in the manifest, otherwise the IV is
    # not in the manifest.
    member iv_in_manifest : (AWS::MediaLive::HlsIvInManifest | ::String), "ivInManifest", converter: AWS::MediaLive::Converters::HlsIvInManifest

    # For use with encryptionType. The IV (Initialization Vector) is a
    # 128-bit number used in conjunction with the key for encrypting blocks.
    # If this setting is "followsSegmentNumber", it will cause the IV to
    # change every segment (to match the segment number). If this is set to
    # "explicit", you must enter a constantIv value.
    member iv_source : (AWS::MediaLive::HlsIvSource | ::String), "ivSource", converter: AWS::MediaLive::Converters::HlsIvSource

    # Applies only if Mode field is LIVE.
    #
    # Specifies the number of media segments to retain in the destination
    # directory. This number should be bigger than indexNSegments (Num
    # segments). We recommend (value = (2 x indexNsegments) + 1).
    #
    # If this "keep segments" number is too low, the following might happen:
    # the player is still reading a media manifest file that lists this
    # segment, but that segment has been removed from the destination
    # directory (as directed by indexNSegments). This situation would result
    # in a 404 HTTP error on the player.
    member keep_segments : ::Int32, "keepSegments"

    # The value specifies how the key is represented in the resource
    # identified by the URI. If parameter is absent, an implicit value of
    # "identity" is used. A reverse DNS string can also be given.
    member key_format : ::String, "keyFormat"

    # Either a single positive integer version value or a slash delimited
    # list of version values (1/2/3).
    member key_format_versions : ::String, "keyFormatVersions"

    # The key provider settings.
    member key_provider_settings : AWS::MediaLive::KeyProviderSettings, "keyProviderSettings"

    # When set to gzip, compresses HLS playlist.
    member manifest_compression : (AWS::MediaLive::HlsManifestCompression | ::String), "manifestCompression", converter: AWS::MediaLive::Converters::HlsManifestCompression

    # Indicates whether the output manifest should use floating point or
    # integer values for segment duration.
    member manifest_duration_format : (AWS::MediaLive::HlsManifestDurationFormat | ::String), "manifestDurationFormat", converter: AWS::MediaLive::Converters::HlsManifestDurationFormat

    # Minimum length of MPEG-2 Transport Stream segments in seconds. When
    # set, minimum segment length is enforced by looking ahead and back
    # within the specified range for a nearby avail and extending the
    # segment size if needed.
    member min_segment_length : ::Int32, "minSegmentLength"

    # If "vod", all segments are indexed and kept permanently in the
    # destination and manifest. If "live", only the number segments
    # specified in keepSegments and indexNSegments are kept; newer segments
    # replace older segments, which may prevent players from rewinding all
    # the way to the beginning of the event.
    #
    # VOD mode uses HLS EXT-X-PLAYLIST-TYPE of EVENT while the channel is
    # running, converting it to a "VOD" type manifest on completion of the
    # stream.
    member mode : (AWS::MediaLive::HlsMode | ::String), "mode", converter: AWS::MediaLive::Converters::HlsMode

    # MANIFESTS_AND_SEGMENTS: Generates manifests (master manifest, if
    # applicable, and media manifests) for this output group.
    #
    # VARIANT_MANIFESTS_AND_SEGMENTS: Generates media manifests for this
    # output group, but not a master manifest.
    #
    # SEGMENTS_ONLY: Does not generate any manifests for this output group.
    member output_selection : (AWS::MediaLive::HlsOutputSelection | ::String), "outputSelection", converter: AWS::MediaLive::Converters::HlsOutputSelection

    # Includes or excludes EXT-X-PROGRAM-DATE-TIME tag in .m3u8 manifest
    # files. The value is calculated using the program date time clock.
    member program_date_time : (AWS::MediaLive::HlsProgramDateTime | ::String), "programDateTime", converter: AWS::MediaLive::Converters::HlsProgramDateTime

    # Specifies the algorithm used to drive the HLS EXT-X-PROGRAM-DATE-TIME
    # clock. Options include:
    #
    # INITIALIZE_FROM_OUTPUT_TIMECODE: The PDT clock is initialized as a
    # function of the first output timecode, then incremented by the EXTINF
    # duration of each encoded segment.
    #
    # SYSTEM_CLOCK: The PDT clock is initialized as a function of the UTC
    # wall clock, then incremented by the EXTINF duration of each encoded
    # segment. If the PDT clock diverges from the wall clock by more than
    # 500ms, it is resynchronized to the wall clock.
    member program_date_time_clock : (AWS::MediaLive::HlsProgramDateTimeClock | ::String), "programDateTimeClock", converter: AWS::MediaLive::Converters::HlsProgramDateTimeClock

    # Period of insertion of EXT-X-PROGRAM-DATE-TIME entry, in seconds.
    member program_date_time_period : ::Int32, "programDateTimePeriod"

    # ENABLED: The master manifest (.m3u8 file) for each pipeline includes
    # information about both pipelines: first its own media files, then the
    # media files of the other pipeline. This feature allows playout device
    # that support stale manifest detection to switch from one manifest to
    # the other, when the current manifest seems to be stale. There are
    # still two destinations and two master manifests, but both master
    # manifests reference the media files from both pipelines.
    #
    # DISABLED: The master manifest (.m3u8 file) for each pipeline includes
    # information about its own pipeline only.
    #
    # For an HLS output group with MediaPackage as the destination, the
    # DISABLED behavior is always followed. MediaPackage regenerates the
    # manifests it serves to players so a redundant manifest from MediaLive
    # is irrelevant.
    member redundant_manifest : (AWS::MediaLive::HlsRedundantManifest | ::String), "redundantManifest", converter: AWS::MediaLive::Converters::HlsRedundantManifest

    # Length of MPEG-2 Transport Stream segments to create in seconds. Note
    # that segments will end on the next keyframe after this duration, so
    # actual segment length may be longer.
    member segment_length : ::Int32, "segmentLength"

    # useInputSegmentation has been deprecated. The configured segment size
    # is always used.
    member segmentation_mode : (AWS::MediaLive::HlsSegmentationMode | ::String), "segmentationMode", converter: AWS::MediaLive::Converters::HlsSegmentationMode

    # Number of segments to write to a subdirectory before starting a new
    # one. directoryStructure must be subdirectoryPerStream for this setting
    # to have an effect.
    member segments_per_subdirectory : ::Int32, "segmentsPerSubdirectory"

    # Include or exclude RESOLUTION attribute for video in EXT-X-STREAM-INF
    # tag of variant manifest.
    member stream_inf_resolution : (AWS::MediaLive::HlsStreamInfResolution | ::String), "streamInfResolution", converter: AWS::MediaLive::Converters::HlsStreamInfResolution

    # Indicates ID3 frame that has the timecode.
    member timed_metadata_id3_frame : (AWS::MediaLive::HlsTimedMetadataId3Frame | ::String), "timedMetadataId3Frame", converter: AWS::MediaLive::Converters::HlsTimedMetadataId3Frame

    # Timed Metadata interval in seconds.
    member timed_metadata_id3_period : ::Int32, "timedMetadataId3Period"

    # Provides an extra millisecond delta offset to fine tune the
    # timestamps.
    member timestamp_delta_milliseconds : ::Int32, "timestampDeltaMilliseconds"

    # SEGMENTED_FILES: Emit the program as segments - multiple .ts media
    # files.
    #
    # SINGLE_FILE: Applies only if Mode field is VOD. Emit the program as a
    # single .ts media file. The media manifest includes #EXT-X-BYTERANGE
    # tags to index segments for playback. A typical use for this value is
    # when sending the output to AWS Elemental MediaConvert, which can
    # accept only a single media file. Playback while the channel is running
    # is not guaranteed due to HTTP server caching.
    member ts_file_mode : (AWS::MediaLive::HlsTsFileMode | ::String), "tsFileMode", converter: AWS::MediaLive::Converters::HlsTsFileMode

    define_shape_methods
  end

  # Hls H265 Packaging Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsH265PackagingType, HlsH265PackagingType,
    {Hev1, "HEV1", ""},
    {Hvc1, "HVC1", ""},
  )

  # Settings for the action to insert ID3 metadata in every segment, in HLS
  # output groups.
  class HlsId3SegmentTaggingScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Complete this parameter if you want to specify only the metadata, not
    # the entire frame. MediaLive will insert the metadata in a TXXX frame.
    # Enter the value as plain text. You can include standard MediaLive
    # variable data such as the current segment number.
    member tag : ::String, "tag"

    # Complete this parameter if you want to specify the entire ID3
    # metadata. Enter a base64 string that contains one or more fully formed
    # ID3 tags, according to the ID3 specification:
    # http://id3.org/id3v2.4.0-structure
    member id3 : ::String, "id3"

    define_shape_methods
  end

  # State of HLS ID3 Segment Tagging
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsId3SegmentTaggingState, HlsId3SegmentTaggingState,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Hls Incomplete Segment Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsIncompleteSegmentBehavior, HlsIncompleteSegmentBehavior,
    {Auto, "AUTO", ""},
    {Suppress, "SUPPRESS", ""},
  )

  # Hls Input Settings
  class HlsInputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When specified the HLS stream with the m3u8 BANDWIDTH that most
    # closely matches this value will be chosen, otherwise the highest
    # bandwidth stream in the m3u8 will be chosen. The bitrate is specified
    # in bits per second, as in an HLS manifest.
    member bandwidth : ::Int32, "bandwidth"

    # When specified, reading of the HLS input will begin this many buffer
    # segments from the end (most recently written segment). When not
    # specified, the HLS input will begin with the first segment specified
    # in the m3u8.
    member buffer_segments : ::Int32, "bufferSegments"

    # The number of consecutive times that attempts to read a manifest or
    # segment must fail before the input is considered unavailable.
    member retries : ::Int32, "retries"

    # The number of seconds between retries when an attempt to read a
    # manifest or segment fails.
    member retry_interval : ::Int32, "retryInterval"

    # Identifies the source for the SCTE-35 messages that MediaLive will
    # ingest. Messages can be ingested from the content segments (in the
    # stream) or from tags in the playlist (the HLS manifest). MediaLive
    # ignores SCTE-35 information in the source that is not selected.
    member scte35_source : (AWS::MediaLive::HlsScte35SourceType | ::String), "scte35Source", converter: AWS::MediaLive::Converters::HlsScte35SourceType

    define_shape_methods
  end

  # Hls Iv In Manifest
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsIvInManifest, HlsIvInManifest,
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
  )

  # Hls Iv Source
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsIvSource, HlsIvSource,
    {Explicit, "EXPLICIT", ""},
    {FollowsSegmentNumber, "FOLLOWS_SEGMENT_NUMBER", ""},
  )

  # Hls Manifest Compression
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsManifestCompression, HlsManifestCompression,
    {Gzip, "GZIP", ""},
    {None, "NONE", ""},
  )

  # Hls Manifest Duration Format
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsManifestDurationFormat, HlsManifestDurationFormat,
    {FloatingPoint, "FLOATING_POINT", ""},
    {Integer, "INTEGER", ""},
  )

  # Hls Media Store Settings
  class HlsMediaStoreSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of seconds to wait before retrying connection to the CDN if the
    # connection is lost.
    member connection_retry_interval : ::Int32, "connectionRetryInterval"

    # Size in seconds of file cache for streaming outputs.
    member filecache_duration : ::Int32, "filecacheDuration"

    # When set to temporal, output files are stored in non-persistent memory
    # for faster reading and writing.
    member media_store_storage_class : (AWS::MediaLive::HlsMediaStoreStorageClass | ::String), "mediaStoreStorageClass", converter: AWS::MediaLive::Converters::HlsMediaStoreStorageClass

    # Number of retry attempts that will be made before the Live Event is
    # put into an error state. Applies only if the CDN destination URI
    # begins with "s3" or "mediastore". For other URIs, the value is always
    # 3.
    member num_retries : ::Int32, "numRetries"

    # If a streaming output fails, number of seconds to wait until a restart
    # is initiated. A value of 0 means never restart.
    member restart_delay : ::Int32, "restartDelay"

    define_shape_methods
  end

  # Hls Media Store Storage Class
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsMediaStoreStorageClass, HlsMediaStoreStorageClass,
    {Temporal, "TEMPORAL", ""},
  )

  # Hls Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsMode, HlsMode,
    {Live, "LIVE", ""},
    {Vod, "VOD", ""},
  )

  # Hls Output Selection
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsOutputSelection, HlsOutputSelection,
    {ManifestsAndSegments, "MANIFESTS_AND_SEGMENTS", ""},
    {SegmentsOnly, "SEGMENTS_ONLY", ""},
    {VariantManifestsAndSegments, "VARIANT_MANIFESTS_AND_SEGMENTS", ""},
  )

  # Hls Output Settings
  class HlsOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Only applicable when this output is referencing an H.265 video
    # description. Specifies whether MP4 segments should be packaged as HEV1
    # or HVC1.
    member h265_packaging_type : (AWS::MediaLive::HlsH265PackagingType | ::String), "h265PackagingType", converter: AWS::MediaLive::Converters::HlsH265PackagingType

    # **Required.**
    # Settings regarding the underlying stream. These settings are different
    # for audio-only outputs.
    member hls_settings : AWS::MediaLive::HlsSettings, "hlsSettings", required: true

    # String concatenated to the end of the destination filename. Accepts
    # \"Format Identifiers\":#formatIdentifierParameters.
    member name_modifier : ::String, "nameModifier"

    # String concatenated to end of segment filenames.
    member segment_modifier : ::String, "segmentModifier"

    define_shape_methods
  end

  # Hls Program Date Time
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsProgramDateTime, HlsProgramDateTime,
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
  )

  # Hls Program Date Time Clock
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsProgramDateTimeClock, HlsProgramDateTimeClock,
    {InitializeFromOutputTimecode, "INITIALIZE_FROM_OUTPUT_TIMECODE", ""},
    {SystemClock, "SYSTEM_CLOCK", ""},
  )

  # Hls Redundant Manifest
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsRedundantManifest, HlsRedundantManifest,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Hls S3 Settings
  class HlsS3Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify the canned ACL to apply to each S3 request. Defaults to none.
    member canned_acl : (AWS::MediaLive::S3CannedAcl | ::String), "cannedAcl", converter: AWS::MediaLive::Converters::S3CannedAcl

    define_shape_methods
  end

  # Hls Scte35 Source Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsScte35SourceType, HlsScte35SourceType,
    {Manifest, "MANIFEST", ""},
    {Segments, "SEGMENTS", ""},
  )

  # Hls Segmentation Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsSegmentationMode, HlsSegmentationMode,
    {UseInputSegmentation, "USE_INPUT_SEGMENTATION", ""},
    {UseSegmentDuration, "USE_SEGMENT_DURATION", ""},
  )

  # Hls Settings
  class HlsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member audio_only_hls_settings : AWS::MediaLive::AudioOnlyHlsSettings, "audioOnlyHlsSettings"

    member fmp4_hls_settings : AWS::MediaLive::Fmp4HlsSettings, "fmp4HlsSettings"

    member frame_capture_hls_settings : AWS::MediaLive::FrameCaptureHlsSettings, "frameCaptureHlsSettings"

    member standard_hls_settings : AWS::MediaLive::StandardHlsSettings, "standardHlsSettings"

    define_shape_methods
  end

  # Hls Stream Inf Resolution
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsStreamInfResolution, HlsStreamInfResolution,
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
  )

  # Hls Timed Metadata Id3 Frame
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsTimedMetadataId3Frame, HlsTimedMetadataId3Frame,
    {None, "NONE", ""},
    {Priv, "PRIV", ""},
    {Tdrl, "TDRL", ""},
  )

  # Settings for the action to insert ID3 metadata (as a one-time action) in
  # HLS output groups.
  class HlsTimedMetadataScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enter a base64 string that contains one or more fully formed ID3
    # tags.See the ID3 specification: http://id3.org/id3v2.4.0-structure
    member id3 : ::String, "id3", required: true

    define_shape_methods
  end

  # Hls Ts File Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsTsFileMode, HlsTsFileMode,
    {SegmentedFiles, "SEGMENTED_FILES", ""},
    {SingleFile, "SINGLE_FILE", ""},
  )

  # Hls Webdav Http Transfer Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::HlsWebdavHttpTransferMode, HlsWebdavHttpTransferMode,
    {Chunked, "CHUNKED", ""},
    {NonChunked, "NON_CHUNKED", ""},
  )

  # Hls Webdav Settings
  class HlsWebdavSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of seconds to wait before retrying connection to the CDN if the
    # connection is lost.
    member connection_retry_interval : ::Int32, "connectionRetryInterval"

    # Size in seconds of file cache for streaming outputs.
    member filecache_duration : ::Int32, "filecacheDuration"

    # Specify whether or not to use chunked transfer encoding to WebDAV.
    member http_transfer_mode : (AWS::MediaLive::HlsWebdavHttpTransferMode | ::String), "httpTransferMode", converter: AWS::MediaLive::Converters::HlsWebdavHttpTransferMode

    # Number of retry attempts that will be made before the Live Event is
    # put into an error state. Applies only if the CDN destination URI
    # begins with "s3" or "mediastore". For other URIs, the value is always
    # 3.
    member num_retries : ::Int32, "numRetries"

    # If a streaming output fails, number of seconds to wait until a restart
    # is initiated. A value of 0 means never restart.
    member restart_delay : ::Int32, "restartDelay"

    define_shape_methods
  end

  # Html Motion Graphics Settings
  class HtmlMotionGraphicsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # When set to "standard", an I-Frame only playlist will be written out for
  # each video output in the output group. This I-Frame only playlist will
  # contain byte range offsets pointing to the I-frame(s) in each segment.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::IFrameOnlyPlaylistType, IFrameOnlyPlaylistType,
    {Disabled, "DISABLED", ""},
    {Standard, "STANDARD", ""},
  )

  # Settings for the action to insert ID3 metadata in every segment, in
  # applicable output groups.
  class Id3SegmentTaggingScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Complete this parameter if you want to specify the entire ID3
    # metadata. Enter a base64 string that contains one or more fully formed
    # ID3 tags, according to the ID3 specification:
    # http://id3.org/id3v2.4.0-structure
    member id3 : ::String, "id3"

    # Complete this parameter if you want to specify only the metadata, not
    # the entire frame. MediaLive will insert the metadata in a TXXX frame.
    # Enter the value as plain text. You can include standard MediaLive
    # variable data such as the current segment number.
    member tag : ::String, "tag"

    define_shape_methods
  end

  # Settings to configure an action so that it occurs as soon as possible.
  class ImmediateModeScheduleActionStartSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Include Filler Nal Units
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::IncludeFillerNalUnits, IncludeFillerNalUnits,
    {Auto, "AUTO", ""},
    {Drop, "DROP", ""},
    {Include, "INCLUDE", ""},
  )

  # Configures Elemental Inference features in a channel.
  class InferenceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the feed resource that is associated with this channel. The
    # feed is a resource in the Elemental Inference service.
    member feed_arn : ::String, "feedArn"

    # A list of audio feed inputs that map audio selectors in the channel to
    # feed inputs on the associated Elemental Inference feed.
    member audio_feed_inputs : ::Array(AWS::MediaLive::AudioFeedInput), "audioFeedInputs"

    # The set of Contextual Metadata Enrichment methods enabled for this
    # channel. Each method represents a specific way the channel will use
    # the inference feed to augment its output with contextual metadata. An
    # empty array (or omitting the field) disables enrichment. Order is not
    # significant; duplicate values are not permitted.
    member enrichment_methods : ::Array((AWS::MediaLive::EnrichmentMethod | ::String)), "enrichmentMethods", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::EnrichmentMethod)

    define_shape_methods
  end

  # Placeholder documentation for Input
  class Input
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unique ARN of the input (generated, immutable).
    member arn : ::String, "arn"

    # A list of channel IDs that that input is attached to (currently an
    # input can only be attached to one channel).
    member attached_channels : ::Array(::String), "attachedChannels"

    # A list of the destinations of the input (PUSH-type).
    member destinations : ::Array(AWS::MediaLive::InputDestination), "destinations"

    # The generated ID of the input (unique for user account, immutable).
    member id : ::String, "id"

    # STANDARD - MediaLive expects two sources to be connected to this
    # input. If the channel is also STANDARD, both sources will be ingested.
    # If the channel is SINGLE_PIPELINE, only the first source will be
    # ingested; the second source will always be ignored, even if the first
    # source fails. SINGLE_PIPELINE - You can connect only one source to
    # this input. If the ChannelClass is also SINGLE_PIPELINE, this value is
    # valid. If the ChannelClass is STANDARD, this value is not valid
    # because the channel requires two sources in the input.
    member input_class : (AWS::MediaLive::InputClass | ::String), "inputClass", converter: AWS::MediaLive::Converters::InputClass

    # Settings for the input devices.
    member input_devices : ::Array(AWS::MediaLive::InputDeviceSettings), "inputDevices"

    # A list of IDs for all Inputs which are partners of this one.
    member input_partner_ids : ::Array(::String), "inputPartnerIds"

    # Certain pull input sources can be dynamic, meaning that they can have
    # their URL's dynamically changes during input switch actions.
    # Presently, this functionality only works with MP4_FILE and TS_FILE
    # inputs.
    member input_source_type : (AWS::MediaLive::InputSourceType | ::String), "inputSourceType", converter: AWS::MediaLive::Converters::InputSourceType

    # A list of MediaConnect Flows for this input.
    member media_connect_flows : ::Array(AWS::MediaLive::MediaConnectFlow), "mediaConnectFlows"

    # The user-assigned name (This is a mutable value).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the role this input assumes during
    # and after creation.
    member role_arn : ::String, "roleArn"

    # A list of IDs for all the Input Security Groups attached to the input.
    member security_groups : ::Array(::String), "securityGroups"

    # A list of the sources of the input (PULL-type).
    member sources : ::Array(AWS::MediaLive::InputSource), "sources"

    member state : (AWS::MediaLive::InputState | ::String), "state", converter: AWS::MediaLive::Converters::InputState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    member type_ : (AWS::MediaLive::InputType | ::String), "type", converter: AWS::MediaLive::Converters::InputType

    # The settings associated with an SRT input.
    member srt_settings : AWS::MediaLive::SrtSettings, "srtSettings"

    # The location of this input. AWS, for an input existing in the AWS
    # Cloud, On-Prem for an input in a customer network.
    member input_network_location : (AWS::MediaLive::InputNetworkLocation | ::String), "inputNetworkLocation", converter: AWS::MediaLive::Converters::InputNetworkLocation

    # Multicast Input settings.
    member multicast_settings : AWS::MediaLive::MulticastSettings, "multicastSettings"

    # Include this parameter if the input is a SMPTE 2110 input, to identify
    # the stream sources for this input.
    member smpte2110_receiver_group_settings : AWS::MediaLive::Smpte2110ReceiverGroupSettings, "smpte2110ReceiverGroupSettings"

    member sdi_sources : ::Array(::String), "sdiSources"

    # Information about any MediaConnect router association with this input.
    member router_settings : AWS::MediaLive::RouterInputSettings, "routerSettings"

    define_shape_methods
  end

  # Placeholder documentation for InputAttachment
  class InputAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # User-specified settings for defining what the conditions are for
    # declaring the input unhealthy and failing over to a different input.
    member automatic_input_failover_settings : AWS::MediaLive::AutomaticInputFailoverSettings, "automaticInputFailoverSettings"

    # User-specified name for the attachment. This is required if the user
    # wants to use this input in an input switch action.
    member input_attachment_name : ::String, "inputAttachmentName"

    # The ID of the input
    member input_id : ::String, "inputId"

    # Settings of an input (caption selector, etc.)
    member input_settings : AWS::MediaLive::InputSettings, "inputSettings"

    # Optional assignment of an input to a logical interface on the Node.
    # Only applies to on premises channels.
    member logical_interface_names : ::Array(::String), "logicalInterfaceNames"

    define_shape_methods
  end

  # Input Channel Level
  class InputChannelLevel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Remixing value. Units are in dB and acceptable values are within the
    # range from -60 (mute) and 6 dB.
    member gain : ::Int32, "gain", required: true

    # **Required.**
    # The index of the input channel used as a source.
    member input_channel : ::Int32, "inputChannel", required: true

    define_shape_methods
  end

  # A standard input has two sources and a single pipeline input only has
  # one.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputClass, InputClass,
    {Standard, "STANDARD", ""},
    {SinglePipeline, "SINGLE_PIPELINE", ""},
  )

  # Settings to let you create a clip of the file input, in order to set up
  # the input to ingest only a portion of the file.
  class InputClippingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the timecodes in the source being clipped.
    member input_timecode_source : (AWS::MediaLive::InputTimecodeSource | ::String), "inputTimecodeSource", converter: AWS::MediaLive::Converters::InputTimecodeSource, required: true

    # Settings to identify the start of the clip.
    member start_timecode : AWS::MediaLive::StartTimecode, "startTimecode"

    # Settings to identify the end of the clip.
    member stop_timecode : AWS::MediaLive::StopTimecode, "stopTimecode"

    define_shape_methods
  end

  # codec in increasing order of complexity
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputCodec, InputCodec,
    {Mpeg2, "MPEG2", ""},
    {Avc, "AVC", ""},
    {Hevc, "HEVC", ""},
    {Jpegxs, "JPEGXS", ""},
  )

  # Input Deblock Filter
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeblockFilter, InputDeblockFilter,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Input Denoise Filter
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDenoiseFilter, InputDenoiseFilter,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # The settings for a PUSH type input.
  class InputDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated static IP address of endpoint. It remains fixed
    # for the lifetime of the input.
    member ip : ::String, "ip"

    # The port number for the input.
    member port : ::String, "port"

    # This represents the endpoint that the customer stream will be pushed
    # to.
    member url : ::String, "url"

    member vpc : AWS::MediaLive::InputDestinationVpc, "vpc"

    # The ID of the attached network.
    member network : ::String, "network"

    # If the push input has an input location of ON-PREM it's a requirement
    # to specify what the route of the input is going to be on the customer
    # local network.
    member network_routes : ::Array(AWS::MediaLive::InputDestinationRoute), "networkRoutes"

    define_shape_methods
  end

  # Endpoint settings for a PUSH type input.
  class InputDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique name for the location the RTMP stream is being pushed to.
    member stream_name : ::String, "streamName"

    # If the push input has an input location of ON-PREM, ID the ID of the
    # attached network.
    member network : ::String, "network"

    # If the push input has an input location of ON-PREM it's a requirement
    # to specify what the route of the input is going to be on the customer
    # local network.
    member network_routes : ::Array(AWS::MediaLive::InputRequestDestinationRoute), "networkRoutes"

    # If the push input has an input location of ON-PREM it's optional to
    # specify what the ip address of the input is going to be on the
    # customer local network.
    member static_ip_address : ::String, "staticIpAddress"

    define_shape_methods
  end

  # A network route configuration.
  class InputDestinationRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CIDR of the route.
    member cidr : ::String, "cidr"

    # An optional gateway for the route.
    member gateway : ::String, "gateway"

    define_shape_methods
  end

  # The properties for a VPC type input destination.
  class InputDestinationVpc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The availability zone of the Input destination.
    member availability_zone : ::String, "availabilityZone"

    # The network interface ID of the Input destination in the VPC.
    member network_interface_id : ::String, "networkInterfaceId"

    define_shape_methods
  end

  # The source at the input device that is currently active.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceActiveInput, InputDeviceActiveInput,
    {Hdmi, "HDMI", ""},
    {Sdi, "SDI", ""},
  )

  # The codec to use on the video that the device produces.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceCodec, InputDeviceCodec,
    {Hevc, "HEVC", ""},
    {Avc, "AVC", ""},
  )

  # One audio configuration that specifies the format for one audio pair
  # that the device produces as output.
  class InputDeviceConfigurableAudioChannelPairConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID for one audio pair configuration, a value from 1 to 8.
    member id : ::Int32, "id"

    # The profile to set for one audio pair configuration. Choose an
    # enumeration value. Each value describes one audio configuration using
    # the format (rate control algorithm)-(codec)_(quality)-(bitrate in
    # bytes). For example, CBR-AAC_HQ-192000. Or choose DISABLED, in which
    # case the device won't produce audio for this pair.
    member profile : (AWS::MediaLive::InputDeviceConfigurableAudioChannelPairProfile | ::String), "profile", converter: AWS::MediaLive::Converters::InputDeviceConfigurableAudioChannelPairProfile

    define_shape_methods
  end

  # Property of InputDeviceConfigurableAudioChannelPairConfig, which
  # configures one audio channel that the device produces.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceConfigurableAudioChannelPairProfile, InputDeviceConfigurableAudioChannelPairProfile,
    {Disabled, "DISABLED", ""},
    {VbrAacHhe16000, "VBR-AAC_HHE-16000", ""},
    {VbrAacHe64000, "VBR-AAC_HE-64000", ""},
    {VbrAacLc128000, "VBR-AAC_LC-128000", ""},
    {CbrAacHq192000, "CBR-AAC_HQ-192000", ""},
    {CbrAacHq256000, "CBR-AAC_HQ-256000", ""},
    {CbrAacHq384000, "CBR-AAC_HQ-384000", ""},
    {CbrAacHq512000, "CBR-AAC_HQ-512000", ""},
  )

  # Configurable settings for the input device.
  class InputDeviceConfigurableSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The input source that you want to use. If the device has a source
    # connected to only one of its input ports, or if you don't care which
    # source the device sends, specify Auto. If the device has sources
    # connected to both its input ports, and you want to use a specific
    # source, specify the source.
    member configured_input : (AWS::MediaLive::InputDeviceConfiguredInput | ::String), "configuredInput", converter: AWS::MediaLive::Converters::InputDeviceConfiguredInput

    # The maximum bitrate in bits per second. Set a value here to throttle
    # the bitrate of the source video.
    member max_bitrate : ::Int32, "maxBitrate"

    # The Link device's buffer size (latency) in milliseconds (ms).
    member latency_ms : ::Int32, "latencyMs"

    # Choose the codec for the video that the device produces. Only UHD
    # devices can specify this parameter.
    member codec : (AWS::MediaLive::InputDeviceCodec | ::String), "codec", converter: AWS::MediaLive::Converters::InputDeviceCodec

    # To attach this device to a MediaConnect flow, specify these
    # parameters. To detach an existing flow, enter {} for the value of
    # mediaconnectSettings. Only UHD devices can specify this parameter.
    member mediaconnect_settings : AWS::MediaLive::InputDeviceMediaConnectConfigurableSettings, "mediaconnectSettings"

    # An array of eight audio configurations, one for each audio pair in the
    # source. Set up each audio configuration either to exclude the pair, or
    # to format it and include it in the output from the device. This
    # parameter applies only to UHD devices, and only when the device is
    # configured as the source for a MediaConnect flow. For an HD device,
    # you configure the audio by setting up audio selectors in the channel
    # configuration.
    member audio_channel_pairs : ::Array(AWS::MediaLive::InputDeviceConfigurableAudioChannelPairConfig), "audioChannelPairs"

    # Choose the resolution of the Link device's source (HD or UHD). Make
    # sure the resolution matches the current source from the device. This
    # value determines MediaLive resource allocation and billing for this
    # input. Only UHD devices can specify this parameter.
    member input_resolution : ::String, "inputResolution"

    define_shape_methods
  end

  # The source to activate (use) from the input device.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceConfiguredInput, InputDeviceConfiguredInput,
    {Auto, "AUTO", ""},
    {Hdmi, "HDMI", ""},
    {Sdi, "SDI", ""},
  )

  # The state of the connection between the input device and AWS.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceConnectionState, InputDeviceConnectionState,
    {Disconnected, "DISCONNECTED", ""},
    {Connected, "CONNECTED", ""},
  )

  # Settings that describe the active source from the input device, and the
  # video characteristics of that source.
  class InputDeviceHdSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specified Auto as the configured input, specifies which of the
    # sources is currently active (SDI or HDMI).
    member active_input : (AWS::MediaLive::InputDeviceActiveInput | ::String), "activeInput", converter: AWS::MediaLive::Converters::InputDeviceActiveInput

    # The source at the input device that is currently active. You can
    # specify this source.
    member configured_input : (AWS::MediaLive::InputDeviceConfiguredInput | ::String), "configuredInput", converter: AWS::MediaLive::Converters::InputDeviceConfiguredInput

    # The state of the input device.
    member device_state : (AWS::MediaLive::InputDeviceState | ::String), "deviceState", converter: AWS::MediaLive::Converters::InputDeviceState

    # The frame rate of the video source.
    member framerate : ::Float64, "framerate", converter: AWS::JSON::Float64Converter

    # The height of the video source, in pixels.
    member height : ::Int32, "height"

    # The current maximum bitrate for ingesting this source, in bits per
    # second. You can specify this maximum.
    member max_bitrate : ::Int32, "maxBitrate"

    # The scan type of the video source.
    member scan_type : (AWS::MediaLive::InputDeviceScanType | ::String), "scanType", converter: AWS::MediaLive::Converters::InputDeviceScanType

    # The width of the video source, in pixels.
    member width : ::Int32, "width"

    # The Link device's buffer size (latency) in milliseconds (ms). You can
    # specify this value.
    member latency_ms : ::Int32, "latencyMs"

    define_shape_methods
  end

  # Specifies whether the input device has been configured (outside of
  # MediaLive) to use a dynamic IP address assignment (DHCP) or a static IP
  # address.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceIpScheme, InputDeviceIpScheme,
    {Static, "STATIC", ""},
    {Dhcp, "DHCP", ""},
  )

  # Parameters required to attach a MediaConnect flow to the device.
  class InputDeviceMediaConnectConfigurableSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the MediaConnect flow to attach this device to.
    member flow_arn : ::String, "flowArn"

    # The ARN for the role that MediaLive assumes to access the attached
    # flow and secret. For more information about how to create this role,
    # see the MediaLive user guide.
    member role_arn : ::String, "roleArn"

    # The ARN for the secret that holds the encryption key to encrypt the
    # content output by the device.
    member secret_arn : ::String, "secretArn"

    # The name of the MediaConnect Flow source to stream to.
    member source_name : ::String, "sourceName"

    define_shape_methods
  end

  # Information about the MediaConnect flow attached to the device.
  class InputDeviceMediaConnectSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the MediaConnect flow.
    member flow_arn : ::String, "flowArn"

    # The ARN for the role that MediaLive assumes to access the attached
    # flow and secret.
    member role_arn : ::String, "roleArn"

    # The ARN of the secret used to encrypt the stream.
    member secret_arn : ::String, "secretArn"

    # The name of the MediaConnect flow source.
    member source_name : ::String, "sourceName"

    define_shape_methods
  end

  # The network settings for the input device.
  class InputDeviceNetworkSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS addresses of the input device.
    member dns_addresses : ::Array(::String), "dnsAddresses"

    # The network gateway IP address.
    member gateway : ::String, "gateway"

    # The IP address of the input device.
    member ip_address : ::String, "ipAddress"

    # Specifies whether the input device has been configured (outside of
    # MediaLive) to use a dynamic IP address assignment (DHCP) or a static
    # IP address.
    member ip_scheme : (AWS::MediaLive::InputDeviceIpScheme | ::String), "ipScheme", converter: AWS::MediaLive::Converters::InputDeviceIpScheme

    # The subnet mask of the input device.
    member subnet_mask : ::String, "subnetMask"

    define_shape_methods
  end

  # The output attachment type of the input device.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceOutputType, InputDeviceOutputType,
    {None, "NONE", ""},
    {MedialiveInput, "MEDIALIVE_INPUT", ""},
    {MediaconnectFlow, "MEDIACONNECT_FLOW", ""},
  )

  # Settings for an input device.
  class InputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique ID for the device.
    member id : ::String, "id"

    define_shape_methods
  end

  # The scan type of the video source.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceScanType, InputDeviceScanType,
    {Interlaced, "INTERLACED", ""},
    {Progressive, "PROGRESSIVE", ""},
  )

  # Settings for an input device.
  class InputDeviceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique ID for the device.
    member id : ::String, "id"

    define_shape_methods
  end

  # The state of the input device.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceState, InputDeviceState,
    {Idle, "IDLE", ""},
    {Streaming, "STREAMING", ""},
  )

  # Details of the input device.
  class InputDeviceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ARN of the input device.
    member arn : ::String, "arn"

    # The state of the connection between the input device and AWS.
    member connection_state : (AWS::MediaLive::InputDeviceConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::InputDeviceConnectionState

    # The status of the action to synchronize the device configuration. If
    # you change the configuration of the input device (for example, the
    # maximum bitrate), MediaLive sends the new data to the device. The
    # device might not update itself immediately. SYNCED means the device
    # has updated its configuration. SYNCING means that it has not updated
    # its configuration.
    member device_settings_sync_state : (AWS::MediaLive::DeviceSettingsSyncState | ::String), "deviceSettingsSyncState", converter: AWS::MediaLive::Converters::DeviceSettingsSyncState

    # The status of software on the input device.
    member device_update_status : (AWS::MediaLive::DeviceUpdateStatus | ::String), "deviceUpdateStatus", converter: AWS::MediaLive::Converters::DeviceUpdateStatus

    # Settings that describe an input device that is type HD.
    member hd_device_settings : AWS::MediaLive::InputDeviceHdSettings, "hdDeviceSettings"

    # The unique ID of the input device.
    member id : ::String, "id"

    # The network MAC address of the input device.
    member mac_address : ::String, "macAddress"

    # A name that you specify for the input device.
    member name : ::String, "name"

    # Network settings for the input device.
    member network_settings : AWS::MediaLive::InputDeviceNetworkSettings, "networkSettings"

    # The unique serial number of the input device.
    member serial_number : ::String, "serialNumber"

    # The type of the input device.
    member type_ : (AWS::MediaLive::InputDeviceType | ::String), "type", converter: AWS::MediaLive::Converters::InputDeviceType

    # Settings that describe an input device that is type UHD.
    member uhd_device_settings : AWS::MediaLive::InputDeviceUhdSettings, "uhdDeviceSettings"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # The Availability Zone associated with this input device.
    member availability_zone : ::String, "availabilityZone"

    # An array of the ARNs for the MediaLive inputs attached to the device.
    # Returned only if the outputType is MEDIALIVE_INPUT.
    member medialive_input_arns : ::Array(::String), "medialiveInputArns"

    # The output attachment type of the input device. Specifies
    # MEDIACONNECT_FLOW if this device is the source for a MediaConnect
    # flow. Specifies MEDIALIVE_INPUT if this device is the source for a
    # MediaLive input.
    member output_type : (AWS::MediaLive::InputDeviceOutputType | ::String), "outputType", converter: AWS::MediaLive::Converters::InputDeviceOutputType

    define_shape_methods
  end

  # The type of device transfer. INCOMING for an input device that is being
  # transferred to you, OUTGOING for an input device that you are
  # transferring to another AWS account.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceTransferType, InputDeviceTransferType,
    {Outgoing, "OUTGOING", ""},
    {Incoming, "INCOMING", ""},
  )

  # The type of the input device. For an AWS Elemental Link device that
  # outputs resolutions up to 1080, choose "HD".
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceType, InputDeviceType,
    {Hd, "HD", ""},
    {Uhd, "UHD", ""},
  )

  # One audio configuration that specifies the format for one audio pair
  # that the device produces as output.
  class InputDeviceUhdAudioChannelPairConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for one audio pair configuration, a value from 1 to 8.
    member id : ::Int32, "id"

    # The profile for one audio pair configuration. This property describes
    # one audio configuration in the format (rate control
    # algorithm)-(codec)_(quality)-(bitrate in bytes). For example,
    # CBR-AAC_HQ-192000. Or DISABLED, in which case the device won't produce
    # audio for this pair.
    member profile : (AWS::MediaLive::InputDeviceUhdAudioChannelPairProfile | ::String), "profile", converter: AWS::MediaLive::Converters::InputDeviceUhdAudioChannelPairProfile

    define_shape_methods
  end

  # Property of InputDeviceUhdAudioChannelPairConfig, which describes one
  # audio channel that the device is configured to produce.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputDeviceUhdAudioChannelPairProfile, InputDeviceUhdAudioChannelPairProfile,
    {Disabled, "DISABLED", ""},
    {VbrAacHhe16000, "VBR-AAC_HHE-16000", ""},
    {VbrAacHe64000, "VBR-AAC_HE-64000", ""},
    {VbrAacLc128000, "VBR-AAC_LC-128000", ""},
    {CbrAacHq192000, "CBR-AAC_HQ-192000", ""},
    {CbrAacHq256000, "CBR-AAC_HQ-256000", ""},
    {CbrAacHq384000, "CBR-AAC_HQ-384000", ""},
    {CbrAacHq512000, "CBR-AAC_HQ-512000", ""},
  )

  # Settings that describe the active source from the input device, and the
  # video characteristics of that source.
  class InputDeviceUhdSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specified Auto as the configured input, specifies which of the
    # sources is currently active (SDI or HDMI).
    member active_input : (AWS::MediaLive::InputDeviceActiveInput | ::String), "activeInput", converter: AWS::MediaLive::Converters::InputDeviceActiveInput

    # The source at the input device that is currently active. You can
    # specify this source.
    member configured_input : (AWS::MediaLive::InputDeviceConfiguredInput | ::String), "configuredInput", converter: AWS::MediaLive::Converters::InputDeviceConfiguredInput

    # The state of the input device.
    member device_state : (AWS::MediaLive::InputDeviceState | ::String), "deviceState", converter: AWS::MediaLive::Converters::InputDeviceState

    # The frame rate of the video source.
    member framerate : ::Float64, "framerate", converter: AWS::JSON::Float64Converter

    # The height of the video source, in pixels.
    member height : ::Int32, "height"

    # The current maximum bitrate for ingesting this source, in bits per
    # second. You can specify this maximum.
    member max_bitrate : ::Int32, "maxBitrate"

    # The scan type of the video source.
    member scan_type : (AWS::MediaLive::InputDeviceScanType | ::String), "scanType", converter: AWS::MediaLive::Converters::InputDeviceScanType

    # The width of the video source, in pixels.
    member width : ::Int32, "width"

    # The Link device's buffer size (latency) in milliseconds (ms). You can
    # specify this value.
    member latency_ms : ::Int32, "latencyMs"

    # The codec for the video that the device produces.
    member codec : (AWS::MediaLive::InputDeviceCodec | ::String), "codec", converter: AWS::MediaLive::Converters::InputDeviceCodec

    # Information about the MediaConnect flow attached to the device.
    # Returned only if the outputType is MEDIACONNECT_FLOW.
    member mediaconnect_settings : AWS::MediaLive::InputDeviceMediaConnectSettings, "mediaconnectSettings"

    # An array of eight audio configurations, one for each audio pair in the
    # source. Each audio configuration specifies either to exclude the pair,
    # or to format it and include it in the output from the UHD device.
    # Applies only when the device is configured as the source for a
    # MediaConnect flow.
    member audio_channel_pairs : ::Array(AWS::MediaLive::InputDeviceUhdAudioChannelPairConfig), "audioChannelPairs"

    # The resolution of the Link device's source (HD or UHD). This value
    # determines MediaLive resource allocation and billing for this input.
    member input_resolution : ::String, "inputResolution"

    define_shape_methods
  end

  # Input Filter
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputFilter, InputFilter,
    {Auto, "AUTO", ""},
    {Disabled, "DISABLED", ""},
    {Forced, "FORCED", ""},
  )

  # Input Location
  class InputLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # key used to extract the password from EC2 Parameter store
    member password_param : ::String, "passwordParam"

    # **Required.**
    # Uniform Resource Identifier - This should be a path to a file
    # accessible to the Live system (eg. a http:// URI) depending on the
    # output type. For example, a RTMP destination should have a uri simliar
    # to: "rtmp://fmsserver/live".
    member uri : ::String, "uri", required: true

    # Documentation update needed
    member username : ::String, "username"

    define_shape_methods
  end

  # Input Loss Action For Hls Out
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputLossActionForHlsOut, InputLossActionForHlsOut,
    {EmitOutput, "EMIT_OUTPUT", ""},
    {PauseOutput, "PAUSE_OUTPUT", ""},
  )

  # Input Loss Action For Ms Smooth Out
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputLossActionForMsSmoothOut, InputLossActionForMsSmoothOut,
    {EmitOutput, "EMIT_OUTPUT", ""},
    {PauseOutput, "PAUSE_OUTPUT", ""},
  )

  # Input Loss Action For Rtmp Out
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputLossActionForRtmpOut, InputLossActionForRtmpOut,
    {EmitOutput, "EMIT_OUTPUT", ""},
    {PauseOutput, "PAUSE_OUTPUT", ""},
  )

  # Input Loss Action For Udp Out
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputLossActionForUdpOut, InputLossActionForUdpOut,
    {DropProgram, "DROP_PROGRAM", ""},
    {DropTs, "DROP_TS", ""},
    {EmitProgram, "EMIT_PROGRAM", ""},
  )

  # Input Loss Behavior
  class InputLossBehavior
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Documentation update needed
    member black_frame_msec : ::Int32, "blackFrameMsec"

    # When input loss image type is "color" this field specifies the color
    # to use. Value: 6 hex characters representing the values of RGB.
    member input_loss_image_color : ::String, "inputLossImageColor"

    # When input loss image type is "slate" these fields specify the
    # parameters for accessing the slate.
    member input_loss_image_slate : AWS::MediaLive::InputLocation, "inputLossImageSlate"

    # Indicates whether to substitute a solid color or a slate into the
    # output after input loss exceeds blackFrameMsec.
    member input_loss_image_type : (AWS::MediaLive::InputLossImageType | ::String), "inputLossImageType", converter: AWS::MediaLive::Converters::InputLossImageType

    # Documentation update needed
    member repeat_frame_msec : ::Int32, "repeatFrameMsec"

    define_shape_methods
  end

  # MediaLive will perform a failover if content is not detected in this
  # input for the specified period.
  class InputLossFailoverSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time (in milliseconds) that no input is detected. After
    # that time, an input failover will occur.
    member input_loss_threshold_msec : ::Int32, "inputLossThresholdMsec"

    define_shape_methods
  end

  # Input Loss Image Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputLossImageType, InputLossImageType,
    {Color, "COLOR", ""},
    {Slate, "SLATE", ""},
  )

  # Maximum input bitrate in megabits per second. Bitrates up to 50 Mbps are
  # supported currently.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputMaximumBitrate, InputMaximumBitrate,
    {Max10Mbps, "MAX_10_MBPS", ""},
    {Max20Mbps, "MAX_20_MBPS", ""},
    {Max50Mbps, "MAX_50_MBPS", ""},
  )

  # With the introduction of MediaLive Anywhere, a MediaLive input can now
  # exist in two different places: AWS or inside an on-premises datacenter.
  # By default all inputs will continue to be AWS inputs.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputNetworkLocation, InputNetworkLocation,
    {Aws, "AWS", ""},
    {OnPremises, "ON_PREMISES", ""},
  )

  # Input preference when deciding which input to make active when a
  # previously failed input has recovered. If \"EQUAL_INPUT_PREFERENCE\",
  # then the active input will stay active as long as it is healthy. If
  # \"PRIMARY_INPUT_PREFERRED\", then always switch back to the primary
  # input when it is healthy.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputPreference, InputPreference,
    {EqualInputPreference, "EQUAL_INPUT_PREFERENCE", ""},
    {PrimaryInputPreferred, "PRIMARY_INPUT_PREFERRED", ""},
  )

  # Action to prepare an input for a future immediate input switch.
  class InputPrepareScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the input attachment that should be prepared by this
    # action. If no name is provided, the action will stop the most recent
    # prepare (if any) when activated.
    member input_attachment_name_reference : ::String, "inputAttachmentNameReference"

    # Settings to let you create a clip of the file input, in order to set
    # up the input to ingest only a portion of the file.
    member input_clipping_settings : AWS::MediaLive::InputClippingSettings, "inputClippingSettings"

    # The value for the variable portion of the URL for the dynamic input,
    # for this instance of the input. Each time you use the same dynamic
    # input in an input switch action, you can provide a different value, in
    # order to connect the input to a different content source.
    member url_path : ::Array(::String), "urlPath"

    define_shape_methods
  end

  # A network route configuration.
  class InputRequestDestinationRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIDR of the route.
    member cidr : ::String, "cidr"

    # An optional gateway for the route.
    member gateway : ::String, "gateway"

    define_shape_methods
  end

  # Input resolution based on lines of vertical resolution in the input; SD
  # is less than 720 lines, HD is 720 to 1080 lines, UHD is greater than
  # 1080 lines
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputResolution, InputResolution,
    {Sd, "SD", ""},
    {Hd, "HD", ""},
    {Uhd, "UHD", ""},
  )

  # The location of the SDP file for one of the SMPTE 2110 streams in a
  # receiver group.
  class InputSdpLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The index of the media stream in the SDP file for one SMPTE 2110
    # stream.
    member media_index : ::Int32, "mediaIndex"

    # The URL of the SDP file for one SMPTE 2110 stream.
    member sdp_url : ::String, "sdpUrl"

    define_shape_methods
  end

  # An Input Security Group
  class InputSecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ARN of Input Security Group
    member arn : ::String, "arn"

    # The Id of the Input Security Group
    member id : ::String, "id"

    # The list of inputs currently using this Input Security Group.
    member inputs : ::Array(::String), "inputs"

    # The current state of the Input Security Group.
    member state : (AWS::MediaLive::InputSecurityGroupState | ::String), "state", converter: AWS::MediaLive::Converters::InputSecurityGroupState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Whitelist rules and their sync status
    member whitelist_rules : ::Array(AWS::MediaLive::InputWhitelistRule), "whitelistRules"

    # The list of channels currently using this Input Security Group as
    # their channel security group.
    member channels : ::Array(::String), "channels"

    define_shape_methods
  end

  # Placeholder documentation for InputSecurityGroupState
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputSecurityGroupState, InputSecurityGroupState,
    {Idle, "IDLE", ""},
    {InUse, "IN_USE", ""},
    {Updating, "UPDATING", ""},
    {Deleted, "DELETED", ""},
  )

  # Live Event input parameters. There can be multiple inputs in a single
  # Live Event.
  class InputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Used to select the audio stream to decode for inputs that have
    # multiple available.
    member audio_selectors : ::Array(AWS::MediaLive::AudioSelector), "audioSelectors"

    # Used to select the caption input to use for inputs that have multiple
    # available.
    member caption_selectors : ::Array(AWS::MediaLive::CaptionSelector), "captionSelectors"

    # Enable or disable the deblock filter when filtering.
    member deblock_filter : (AWS::MediaLive::InputDeblockFilter | ::String), "deblockFilter", converter: AWS::MediaLive::Converters::InputDeblockFilter

    # Enable or disable the denoise filter when filtering.
    member denoise_filter : (AWS::MediaLive::InputDenoiseFilter | ::String), "denoiseFilter", converter: AWS::MediaLive::Converters::InputDenoiseFilter

    # Adjusts the magnitude of filtering from 1 (minimal) to 5 (strongest).
    member filter_strength : ::Int32, "filterStrength"

    # Turns on the filter for this input. MPEG-2 inputs have the deblocking
    # filter enabled by default. 1) auto - filtering will be applied
    # depending on input type/quality 2) disabled - no filtering will be
    # applied to the input 3) forced - filtering will be applied regardless
    # of input type
    member input_filter : (AWS::MediaLive::InputFilter | ::String), "inputFilter", converter: AWS::MediaLive::Converters::InputFilter

    # Input settings.
    member network_input_settings : AWS::MediaLive::NetworkInputSettings, "networkInputSettings"

    # PID from which to read SCTE-35 messages. If left undefined, EML will
    # select the first SCTE-35 PID found in the input.
    member scte35_pid : ::Int32, "scte35Pid"

    # Specifies whether to extract applicable ancillary data from a SMPTE-2038 source in this input. Applicable data types are captions, timecode, AFD, and SCTE-104 messages.
    # - PREFER: Extract from SMPTE-2038 if present in this input, otherwise
    #   extract from another source (if any).
    # - IGNORE: Never extract any ancillary data from SMPTE-2038.
    member smpte2038_data_preference : (AWS::MediaLive::Smpte2038DataPreference | ::String), "smpte2038DataPreference", converter: AWS::MediaLive::Converters::Smpte2038DataPreference

    # Loop input if it is a file. This allows a file input to be streamed
    # indefinitely.
    member source_end_behavior : (AWS::MediaLive::InputSourceEndBehavior | ::String), "sourceEndBehavior", converter: AWS::MediaLive::Converters::InputSourceEndBehavior

    # Informs which video elementary stream to decode for input types that
    # have multiple available.
    member video_selector : AWS::MediaLive::VideoSelector, "videoSelector"

    define_shape_methods
  end

  # The settings for a PULL type input.
  class InputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key used to extract the password from EC2 Parameter store.
    member password_param : ::String, "passwordParam"

    # This represents the customer's source URL where stream is pulled from.
    member url : ::String, "url"

    # The username for the input source.
    member username : ::String, "username"

    define_shape_methods
  end

  # Input Source End Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputSourceEndBehavior, InputSourceEndBehavior,
    {Continue, "CONTINUE", ""},
    {Loop, "LOOP", ""},
  )

  # Settings for for a PULL type input.
  class InputSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key used to extract the password from EC2 Parameter store.
    member password_param : ::String, "passwordParam"

    # This represents the customer's source URL where stream is pulled from.
    member url : ::String, "url"

    # The username for the input source.
    member username : ::String, "username"

    define_shape_methods
  end

  # There are two types of input sources, static and dynamic. If an input
  # source is dynamic you can change the source url of the input dynamically
  # using an input switch action. Currently, two input types support a
  # dynamic url at this time, MP4_FILE and TS_FILE. By default all input
  # sources are static.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputSourceType, InputSourceType,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  # Placeholder documentation for InputSpecification
  class InputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Input codec
    member codec : (AWS::MediaLive::InputCodec | ::String), "codec", converter: AWS::MediaLive::Converters::InputCodec

    # Maximum input bitrate, categorized coarsely
    member maximum_bitrate : (AWS::MediaLive::InputMaximumBitrate | ::String), "maximumBitrate", converter: AWS::MediaLive::Converters::InputMaximumBitrate

    # Input resolution, categorized coarsely
    member resolution : (AWS::MediaLive::InputResolution | ::String), "resolution", converter: AWS::MediaLive::Converters::InputResolution

    define_shape_methods
  end

  # Placeholder documentation for InputState
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputState, InputState,
    {Creating, "CREATING", ""},
    {Detached, "DETACHED", ""},
    {Attached, "ATTACHED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Settings for the "switch input" action: to switch from ingesting one
  # input to ingesting another input.
  class InputSwitchScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the input attachment (not the name of the input!) to
    # switch to. The name is specified in the channel configuration.
    member input_attachment_name_reference : ::String, "inputAttachmentNameReference", required: true

    # Settings to let you create a clip of the file input, in order to set
    # up the input to ingest only a portion of the file.
    member input_clipping_settings : AWS::MediaLive::InputClippingSettings, "inputClippingSettings"

    # The value for the variable portion of the URL for the dynamic input,
    # for this instance of the input. Each time you use the same dynamic
    # input in an input switch action, you can provide a different value, in
    # order to connect the input to a different content source.
    member url_path : ::Array(::String), "urlPath"

    define_shape_methods
  end

  # Documentation update needed
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputTimecodeSource, InputTimecodeSource,
    {Zerobased, "ZEROBASED", ""},
    {Embedded, "EMBEDDED", ""},
  )

  # The different types of inputs that AWS Elemental MediaLive supports.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::InputType, InputType,
    {UdpPush, "UDP_PUSH", ""},
    {RtpPush, "RTP_PUSH", ""},
    {RtmpPush, "RTMP_PUSH", ""},
    {RtmpPull, "RTMP_PULL", ""},
    {UrlPull, "URL_PULL", ""},
    {Mp4File, "MP4_FILE", ""},
    {Mediaconnect, "MEDIACONNECT", ""},
    {InputDevice, "INPUT_DEVICE", ""},
    {AwsCdi, "AWS_CDI", ""},
    {TsFile, "TS_FILE", ""},
    {SrtCaller, "SRT_CALLER", ""},
    {Multicast, "MULTICAST", ""},
    {Smpte2110ReceiverGroup, "SMPTE_2110_RECEIVER_GROUP", ""},
    {Sdi, "SDI", ""},
    {MediaconnectRouter, "MEDIACONNECT_ROUTER", ""},
    {SrtListener, "SRT_LISTENER", ""},
  )

  # Settings for a private VPC Input. When this property is specified, the
  # input destination addresses will be created in a VPC rather than with
  # public Internet addresses. This property requires setting the roleArn
  # property on Input creation. Not compatible with the inputSecurityGroups
  # property.
  class InputVpcRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of up to 5 EC2 VPC security group IDs to attach to the Input
    # VPC network interfaces. Requires subnetIds. If none are specified then
    # the VPC default security group will be used.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # **Required.**
    # A list of 2 VPC subnet IDs from the same VPC. Subnet IDs must be
    # mapped to two unique availability zones (AZ).
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    define_shape_methods
  end

  # Whitelist rule
  class InputWhitelistRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IPv4 CIDR that's whitelisted.
    member cidr : ::String, "cidr"

    define_shape_methods
  end

  # An IPv4 CIDR to whitelist.
  class InputWhitelistRuleCidr
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IPv4 CIDR to whitelist.
    member cidr : ::String, "cidr"

    define_shape_methods
  end

  # Used in ClusterNetworkSettings
  class InterfaceMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical name for one interface (on every Node) that handles a
    # specific type of traffic. We recommend that the name hints at the
    # physical interface it applies to. For example, it could refer to the
    # traffic that the physical interface handles. For example,
    # my-Inputs-Interface.
    member logical_interface_name : ::String, "logicalInterfaceName"

    # The ID of the network that you want to connect to the specified
    # logicalInterfaceName.
    member network_id : ::String, "networkId"

    define_shape_methods
  end

  # Used in ClusterNetworkSettingsCreateRequest.
  class InterfaceMappingCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The logical name for one interface (on every Node) that handles a
    # specific type of traffic. We recommend that the name hints at the
    # physical interface it applies to. For example, it could refer to the
    # traffic that the physical interface handles. For example,
    # my-Inputs-Interface.
    member logical_interface_name : ::String, "logicalInterfaceName"

    # The ID of the network that you want to connect to the specified
    # logicalInterfaceName.
    member network_id : ::String, "networkId"

    define_shape_methods
  end

  # Placeholder documentation for InterfaceMappingUpdateRequest
  class InterfaceMappingUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The logical name for one interface (on every Node) that handles a
    # specific type of traffic. We recommend that the name hints at the
    # physical interface it applies to. For example, it could refer to the
    # traffic that the physical interface handles. For example,
    # my-Inputs-Interface.
    member logical_interface_name : ::String, "logicalInterfaceName"

    # The ID of the network that you want to connect to the specified
    # logicalInterfaceName. You can use the ListNetworks operation to
    # discover all the IDs.
    member network_id : ::String, "networkId"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for InternalServerErrorException
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  # Used in DescribeNetworkResult, DescribeNetworkSummary,
  # UpdateNetworkResult.
  class IpPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A CIDR block of IP addresses that are reserved for MediaLive Anywhere.
    member cidr : ::String, "cidr"

    define_shape_methods
  end

  # Used in CreateNetworkRequest.
  class IpPoolCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A CIDR block of IP addresses to reserve for MediaLive Anywhere.
    member cidr : ::String, "cidr"

    define_shape_methods
  end

  # Used in UpdateNetworkRequest.
  class IpPoolUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A CIDR block of IP addresses to reserve for MediaLive Anywhere.
    member cidr : ::String, "cidr"

    define_shape_methods
  end

  # The maximum bitrate of a JPEG XS input, in megabits per second.
  # MAX_500_MBPS is 500 Mbps.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::JpegXsInputMaximumBitrate, JpegXsInputMaximumBitrate,
    {Max500Mbps, "MAX_500_MBPS", ""},
  )

  # The maximum resolution of a JPEG XS input. HD is 720 to 1080 lines of
  # vertical resolution.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::JpegXsInputResolution, JpegXsInputResolution,
    {Hd, "HD", ""},
  )

  # Specification of the JPEG XS (TR-07) input for a channel. Use this
  # specification instead of InputSpecification for a channel that ingests
  # JPEG XS video in an MPEG-2 transport stream from MEDIACONNECT or
  # MEDIACONNECT_ROUTER inputs. All three fields are required, and each
  # field has one valid value.
  class JpegXsInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The input codec. The only valid value is JPEGXS.
    member codec : (AWS::MediaLive::InputCodec | ::String), "codec", converter: AWS::MediaLive::Converters::InputCodec

    # The maximum input bitrate. The only valid value is MAX_500_MBPS.
    member maximum_bitrate : (AWS::MediaLive::JpegXsInputMaximumBitrate | ::String), "maximumBitrate", converter: AWS::MediaLive::Converters::JpegXsInputMaximumBitrate

    # The maximum input resolution. The only valid value is HD.
    member resolution : (AWS::MediaLive::JpegXsInputResolution | ::String), "resolution", converter: AWS::MediaLive::Converters::JpegXsInputResolution

    define_shape_methods
  end

  # Key Provider Settings
  class KeyProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member static_key_settings : AWS::MediaLive::StaticKeySettings, "staticKeySettings"

    define_shape_methods
  end

  # If you specify a StopTimecode in an input (in order to clip the file),
  # you can specify if you want the clip to exclude (the default) or include
  # the frame specified by the timecode.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::LastFrameClippingBehavior, LastFrameClippingBehavior,
    {ExcludeLastFrame, "EXCLUDE_LAST_FRAME", ""},
    {IncludeLastFrame, "INCLUDE_LAST_FRAME", ""},
  )

  # Configuration for linked channel relationships
  class LinkedChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member follower_channel_settings : AWS::MediaLive::FollowerChannelSettings, "followerChannelSettings"

    member primary_channel_settings : AWS::MediaLive::PrimaryChannelSettings, "primaryChannelSettings"

    define_shape_methods
  end

  # The values for the role for a linked channel.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::LinkedChannelType, LinkedChannelType,
    {FollowingChannel, "FOLLOWING_CHANNEL", ""},
    {PrimaryChannel, "PRIMARY_CHANNEL", ""},
  )

  # Placeholder documentation for ListAlertsRequest
  class ListAlertsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the channel
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    # The maximum number of items to return
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next pagination token
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies the set of alerts to return based on their state. SET -
    # Return only alerts with SET state. CLEARED - Return only alerts with
    # CLEARED state. ALL - Return all alerts.
    member state_filter : ::String, "StateFilter", ignore_serialize: true, http: {location: :query, wire: "stateFilter"}

    define_shape_methods
  end

  # Placeholder documentation for ListAlertsResponse
  class ListAlertsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alerts found for this channel
    member alerts : ::Array(AWS::MediaLive::ChannelAlert), "alerts"

    # The token to use to retrieve the next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListChannelPlacementGroupsRequest
  class ListChannelPlacementGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListChannelPlacementGroupsResponse
  class ListChannelPlacementGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of ChannelPlacementGroups that exist in the Cluster.
    member channel_placement_groups : ::Array(AWS::MediaLive::DescribeChannelPlacementGroupSummary), "channelPlacementGroups"

    # Token for the next result.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListChannelsRequest
  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListChannelsResponse
  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member channels : ::Array(AWS::MediaLive::ChannelSummary), "channels"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListCloudWatchAlarmTemplateGroupsRequest
  class ListCloudWatchAlarmTemplateGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the scope of a resource, with options for all scopes, AWS
    # provided resources, or local resources.
    member scope : ::String, "Scope", ignore_serialize: true, http: {location: :query, wire: "scope"}

    # A signal map's identifier. Can be either be its id or current name.
    member signal_map_identifier : ::String, "SignalMapIdentifier", ignore_serialize: true, http: {location: :query, wire: "signalMapIdentifier"}

    define_shape_methods
  end

  # Placeholder documentation for ListCloudWatchAlarmTemplateGroupsResponse
  class ListCloudWatchAlarmTemplateGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cloud_watch_alarm_template_groups : ::Array(AWS::MediaLive::CloudWatchAlarmTemplateGroupSummary), "cloudWatchAlarmTemplateGroups"

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListCloudWatchAlarmTemplatesRequest
  class ListCloudWatchAlarmTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, http: {location: :query, wire: "groupIdentifier"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the scope of a resource, with options for all scopes, AWS
    # provided resources, or local resources.
    member scope : ::String, "Scope", ignore_serialize: true, http: {location: :query, wire: "scope"}

    # A signal map's identifier. Can be either be its id or current name.
    member signal_map_identifier : ::String, "SignalMapIdentifier", ignore_serialize: true, http: {location: :query, wire: "signalMapIdentifier"}

    define_shape_methods
  end

  # Placeholder documentation for ListCloudWatchAlarmTemplatesResponse
  class ListCloudWatchAlarmTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cloud_watch_alarm_templates : ::Array(AWS::MediaLive::CloudWatchAlarmTemplateSummary), "cloudWatchAlarmTemplates"

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListClusterAlertsRequest
  class ListClusterAlertsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # The maximum number of items to return
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next pagination token
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies the set of alerts to return based on their state. SET -
    # Return only alerts with SET state. CLEARED - Return only alerts with
    # CLEARED state. ALL - Return all alerts.
    member state_filter : ::String, "StateFilter", ignore_serialize: true, http: {location: :query, wire: "stateFilter"}

    define_shape_methods
  end

  # Placeholder documentation for ListClusterAlertsResponse
  class ListClusterAlertsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alerts found for this cluster
    member alerts : ::Array(AWS::MediaLive::ClusterAlert), "alerts"

    # The token to use to retrieve the next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListClustersRequest
  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListClustersResponse
  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the Clusters that exist in your AWS account.
    member clusters : ::Array(AWS::MediaLive::DescribeClusterSummary), "clusters"

    # Token for the next result.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListEventBridgeRuleTemplateGroupsRequest
  class ListEventBridgeRuleTemplateGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A signal map's identifier. Can be either be its id or current name.
    member signal_map_identifier : ::String, "SignalMapIdentifier", ignore_serialize: true, http: {location: :query, wire: "signalMapIdentifier"}

    define_shape_methods
  end

  # Placeholder documentation for ListEventBridgeRuleTemplateGroupsResponse
  class ListEventBridgeRuleTemplateGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member event_bridge_rule_template_groups : ::Array(AWS::MediaLive::EventBridgeRuleTemplateGroupSummary), "eventBridgeRuleTemplateGroups"

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListEventBridgeRuleTemplatesRequest
  class ListEventBridgeRuleTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member group_identifier : ::String, "GroupIdentifier", ignore_serialize: true, http: {location: :query, wire: "groupIdentifier"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A signal map's identifier. Can be either be its id or current name.
    member signal_map_identifier : ::String, "SignalMapIdentifier", ignore_serialize: true, http: {location: :query, wire: "signalMapIdentifier"}

    define_shape_methods
  end

  # Placeholder documentation for ListEventBridgeRuleTemplatesResponse
  class ListEventBridgeRuleTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member event_bridge_rule_templates : ::Array(AWS::MediaLive::EventBridgeRuleTemplateSummary), "eventBridgeRuleTemplates"

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListInputDeviceTransfersRequest
  class ListInputDeviceTransfersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    member transfer_type : ::String, "TransferType", ignore_serialize: true, required: true, http: {location: :query, wire: "transferType"}

    define_shape_methods
  end

  # Placeholder documentation for ListInputDeviceTransfersResponse
  class ListInputDeviceTransfersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of devices that you are transferring or are being transferred
    # to you.
    member input_device_transfers : ::Array(AWS::MediaLive::TransferringInputDeviceSummary), "inputDeviceTransfers"

    # A token to get additional list results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListInputDevicesRequest
  class ListInputDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListInputDevicesResponse
  class ListInputDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of input devices.
    member input_devices : ::Array(AWS::MediaLive::InputDeviceSummary), "inputDevices"

    # A token to get additional list results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListInputSecurityGroupsRequest
  class ListInputSecurityGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListInputSecurityGroupsResponse
  class ListInputSecurityGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of input security groups
    member input_security_groups : ::Array(AWS::MediaLive::InputSecurityGroup), "inputSecurityGroups"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListInputsRequest
  class ListInputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListInputsResponse
  class ListInputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member inputs : ::Array(AWS::MediaLive::Input), "inputs"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListMultiplexAlertsRequest
  class ListMultiplexAlertsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The unique ID of the multiplex
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # The next pagination token
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies the set of alerts to return based on their state. SET -
    # Return only alerts with SET state. CLEARED - Return only alerts with
    # CLEARED state. ALL - Return all alerts.
    member state_filter : ::String, "StateFilter", ignore_serialize: true, http: {location: :query, wire: "stateFilter"}

    define_shape_methods
  end

  # Placeholder documentation for ListMultiplexAlertsResponse
  class ListMultiplexAlertsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alerts found for this multiplex
    member alerts : ::Array(AWS::MediaLive::MultiplexAlert), "alerts"

    # The token to use to retrieve the next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListMultiplexProgramsRequest
  class ListMultiplexProgramsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The ID of the multiplex that the programs belong to.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListMultiplexProgramsResponse
  class ListMultiplexProgramsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of multiplex programs.
    member multiplex_programs : ::Array(AWS::MediaLive::MultiplexProgramSummary), "multiplexPrograms"

    # Token for the next ListMultiplexProgram request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListMultiplexesRequest
  class ListMultiplexesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListMultiplexesResponse
  class ListMultiplexesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of multiplexes.
    member multiplexes : ::Array(AWS::MediaLive::MultiplexSummary), "multiplexes"

    # Token for the next ListMultiplexes request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListNetworksRequest
  class ListNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListNetworksResponse
  class ListNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of networks that you have created.
    member networks : ::Array(AWS::MediaLive::DescribeNetworkSummary), "networks"

    # Token for the next ListNetworks request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Placeholder documentation for ListNodesRequest
  class ListNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListNodesResponse
  class ListNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token for the next result.
    member next_token : ::String, "nextToken"

    # An array of Nodes that exist in the Cluster.
    member nodes : ::Array(AWS::MediaLive::DescribeNodeSummary), "nodes"

    define_shape_methods
  end

  # Placeholder documentation for ListOfferingsRequest
  class ListOfferingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by channel class, 'STANDARD' or 'SINGLE_PIPELINE'
    member channel_class : ::String, "ChannelClass", ignore_serialize: true, http: {location: :query, wire: "channelClass"}

    # Filter to offerings that match the configuration of an existing
    # channel, e.g. '2345678' (a channel ID)
    member channel_configuration : ::String, "ChannelConfiguration", ignore_serialize: true, http: {location: :query, wire: "channelConfiguration"}

    # Filter by codec, 'AVC', 'HEVC', 'MPEG2', 'AUDIO', 'LINK', or 'AV1'
    member codec : ::String, "Codec", ignore_serialize: true, http: {location: :query, wire: "codec"}

    # Filter by offering duration, e.g. '12'
    member duration : ::String, "Duration", ignore_serialize: true, http: {location: :query, wire: "duration"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filter by bitrate, 'MAX_10_MBPS', 'MAX_20_MBPS', or 'MAX_50_MBPS'
    member maximum_bitrate : ::String, "MaximumBitrate", ignore_serialize: true, http: {location: :query, wire: "maximumBitrate"}

    # Filter by framerate, 'MAX_30_FPS' or 'MAX_60_FPS'
    member maximum_framerate : ::String, "MaximumFramerate", ignore_serialize: true, http: {location: :query, wire: "maximumFramerate"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filter by resolution, 'SD', 'HD', 'FHD', or 'UHD'
    member resolution : ::String, "Resolution", ignore_serialize: true, http: {location: :query, wire: "resolution"}

    # Filter by resource type, 'INPUT', 'OUTPUT', 'MULTIPLEX', or 'CHANNEL'
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # Filter by special feature, 'ADVANCED_AUDIO' or 'AUDIO_NORMALIZATION'
    member special_feature : ::String, "SpecialFeature", ignore_serialize: true, http: {location: :query, wire: "specialFeature"}

    # Filter by video quality, 'STANDARD', 'ENHANCED', or 'PREMIUM'
    member video_quality : ::String, "VideoQuality", ignore_serialize: true, http: {location: :query, wire: "videoQuality"}

    define_shape_methods
  end

  # Placeholder documentation for ListOfferingsResponse
  class ListOfferingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token to retrieve the next page of results
    member next_token : ::String, "nextToken"

    # List of offerings
    member offerings : ::Array(AWS::MediaLive::Offering), "offerings"

    define_shape_methods
  end

  # Placeholder documentation for ListReservationsRequest
  class ListReservationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by channel class, 'STANDARD' or 'SINGLE_PIPELINE'
    member channel_class : ::String, "ChannelClass", ignore_serialize: true, http: {location: :query, wire: "channelClass"}

    # Filter by codec, 'AVC', 'HEVC', 'MPEG2', 'AUDIO', 'LINK', or 'AV1'
    member codec : ::String, "Codec", ignore_serialize: true, http: {location: :query, wire: "codec"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filter by bitrate, 'MAX_10_MBPS', 'MAX_20_MBPS', or 'MAX_50_MBPS'
    member maximum_bitrate : ::String, "MaximumBitrate", ignore_serialize: true, http: {location: :query, wire: "maximumBitrate"}

    # Filter by framerate, 'MAX_30_FPS' or 'MAX_60_FPS'
    member maximum_framerate : ::String, "MaximumFramerate", ignore_serialize: true, http: {location: :query, wire: "maximumFramerate"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filter by resolution, 'SD', 'HD', 'FHD', or 'UHD'
    member resolution : ::String, "Resolution", ignore_serialize: true, http: {location: :query, wire: "resolution"}

    # Filter by resource type, 'INPUT', 'OUTPUT', 'MULTIPLEX', or 'CHANNEL'
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # Filter by special feature, 'ADVANCED_AUDIO' or 'AUDIO_NORMALIZATION'
    member special_feature : ::String, "SpecialFeature", ignore_serialize: true, http: {location: :query, wire: "specialFeature"}

    # Filter by video quality, 'STANDARD', 'ENHANCED', or 'PREMIUM'
    member video_quality : ::String, "VideoQuality", ignore_serialize: true, http: {location: :query, wire: "videoQuality"}

    define_shape_methods
  end

  # Placeholder documentation for ListReservationsResponse
  class ListReservationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token to retrieve the next page of results
    member next_token : ::String, "nextToken"

    # List of reservations
    member reservations : ::Array(AWS::MediaLive::Reservation), "reservations"

    define_shape_methods
  end

  # Placeholder documentation for ListSdiSourcesRequest
  class ListSdiSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListSdiSourcesResponse
  class ListSdiSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    member sdi_sources : ::Array(AWS::MediaLive::SdiSourceSummary), "sdiSources"

    define_shape_methods
  end

  # Placeholder documentation for ListSignalMapsRequest
  class ListSignalMapsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member cloud_watch_alarm_template_group_identifier : ::String, "CloudWatchAlarmTemplateGroupIdentifier", ignore_serialize: true, http: {location: :query, wire: "cloudWatchAlarmTemplateGroupIdentifier"}

    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member event_bridge_rule_template_group_identifier : ::String, "EventBridgeRuleTemplateGroupIdentifier", ignore_serialize: true, http: {location: :query, wire: "eventBridgeRuleTemplateGroupIdentifier"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Placeholder documentation for ListSignalMapsResponse
  class ListSignalMapsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used to retrieve the next set of results in paginated list
    # responses.
    member next_token : ::String, "nextToken"

    member signal_maps : ::Array(AWS::MediaLive::SignalMapSummary), "signalMaps"

    define_shape_methods
  end

  # Placeholder documentation for ListTagsForResourceRequest
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  # Placeholder documentation for ListTagsForResourceResponse
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for ListVersionsRequest
  class ListVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Placeholder documentation for ListVersionsResponse
  class ListVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of engine versions that are available for this AWS account.
    member versions : ::Array(AWS::MediaLive::ChannelEngineVersionResponse), "versions"

    define_shape_methods
  end

  # The log level the user wants for their channel.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::LogLevel, LogLevel,
    {Error, "ERROR", ""},
    {Warning, "WARNING", ""},
    {Info, "INFO", ""},
    {Debug, "DEBUG", ""},
    {Disabled, "DISABLED", ""},
  )

  # M2ts Absent Input Audio Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsAbsentInputAudioBehavior, M2tsAbsentInputAudioBehavior,
    {Drop, "DROP", ""},
    {EncodeSilence, "ENCODE_SILENCE", ""},
  )

  # M2ts Arib
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsArib, M2tsArib,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # M2ts Arib Captions Pid Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsAribCaptionsPidControl, M2tsAribCaptionsPidControl,
    {Auto, "AUTO", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
  )

  # M2ts Audio Buffer Model
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsAudioBufferModel, M2tsAudioBufferModel,
    {Atsc, "ATSC", ""},
    {Dvb, "DVB", ""},
  )

  # M2ts Audio Interval
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsAudioInterval, M2tsAudioInterval,
    {VideoAndFixedIntervals, "VIDEO_AND_FIXED_INTERVALS", ""},
    {VideoInterval, "VIDEO_INTERVAL", ""},
  )

  # M2ts Audio Stream Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsAudioStreamType, M2tsAudioStreamType,
    {Atsc, "ATSC", ""},
    {Dvb, "DVB", ""},
  )

  # M2ts Buffer Model
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsBufferModel, M2tsBufferModel,
    {Multiplex, "MULTIPLEX", ""},
    {None, "NONE", ""},
  )

  # M2ts Cc Descriptor
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsCcDescriptor, M2tsCcDescriptor,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # M2ts Ebif Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsEbifControl, M2tsEbifControl,
    {None, "NONE", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # M2ts Ebp Placement
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsEbpPlacement, M2tsEbpPlacement,
    {VideoAndAudioPids, "VIDEO_AND_AUDIO_PIDS", ""},
    {VideoPid, "VIDEO_PID", ""},
  )

  # M2ts Es Rate In Pes
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsEsRateInPes, M2tsEsRateInPes,
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
  )

  # M2ts Klv
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsKlv, M2tsKlv,
    {None, "NONE", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # M2ts Nielsen Id3 Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsNielsenId3Behavior, M2tsNielsenId3Behavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # M2ts Pcr Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsPcrControl, M2tsPcrControl,
    {ConfiguredPcrPeriod, "CONFIGURED_PCR_PERIOD", ""},
    {PcrEveryPesPacket, "PCR_EVERY_PES_PACKET", ""},
  )

  # M2ts Rate Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsRateMode, M2tsRateMode,
    {Cbr, "CBR", ""},
    {Vbr, "VBR", ""},
  )

  # M2ts Scte35 Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsScte35Control, M2tsScte35Control,
    {None, "NONE", ""},
    {Passthrough, "PASSTHROUGH", ""},
    {Scte35WithoutIdr, "SCTE_35_WITHOUT_IDR", ""},
  )

  # M2ts Segmentation Markers
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsSegmentationMarkers, M2tsSegmentationMarkers,
    {Ebp, "EBP", ""},
    {EbpLegacy, "EBP_LEGACY", ""},
    {None, "NONE", ""},
    {PsiSegstart, "PSI_SEGSTART", ""},
    {RaiAdapt, "RAI_ADAPT", ""},
    {RaiSegstart, "RAI_SEGSTART", ""},
  )

  # M2ts Segmentation Style
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsSegmentationStyle, M2tsSegmentationStyle,
    {MaintainCadence, "MAINTAIN_CADENCE", ""},
    {ResetCadence, "RESET_CADENCE", ""},
  )

  # M2ts Settings
  class M2tsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When set to drop, output audio streams will be removed from the
    # program if the selected input audio stream is removed from the input.
    # This allows the output audio configuration to dynamically change based
    # on input configuration. If this is set to encodeSilence, all output
    # audio streams will output encoded silence when not connected to an
    # active input stream.
    member absent_input_audio_behavior : (AWS::MediaLive::M2tsAbsentInputAudioBehavior | ::String), "absentInputAudioBehavior", converter: AWS::MediaLive::Converters::M2tsAbsentInputAudioBehavior

    # When set to enabled, uses ARIB-compliant field muxing and removes
    # video descriptor.
    member arib : (AWS::MediaLive::M2tsArib | ::String), "arib", converter: AWS::MediaLive::Converters::M2tsArib

    # Packet Identifier (PID) for ARIB Captions in the transport stream. Can
    # be entered as a decimal or hexadecimal value. Valid values are 32 (or
    # 0x20)..8182 (or 0x1ff6).
    member arib_captions_pid : ::String, "aribCaptionsPid"

    # If set to auto, pid number used for ARIB Captions will be
    # auto-selected from unused pids. If set to useConfigured, ARIB Captions
    # will be on the configured pid number.
    member arib_captions_pid_control : (AWS::MediaLive::M2tsAribCaptionsPidControl | ::String), "aribCaptionsPidControl", converter: AWS::MediaLive::Converters::M2tsAribCaptionsPidControl

    # When set to dvb, uses DVB buffer model for Dolby Digital audio. When
    # set to atsc, the ATSC model is used.
    member audio_buffer_model : (AWS::MediaLive::M2tsAudioBufferModel | ::String), "audioBufferModel", converter: AWS::MediaLive::Converters::M2tsAudioBufferModel

    # The number of audio frames to insert for each PES packet.
    member audio_frames_per_pes : ::Int32, "audioFramesPerPes"

    # Packet Identifier (PID) of the elementary audio stream(s) in the
    # transport stream. Multiple values are accepted, and can be entered in
    # ranges and/or by comma separation. Can be entered as decimal or
    # hexadecimal values. Each PID specified must be in the range of 32 (or
    # 0x20)..8182 (or 0x1ff6).
    member audio_pids : ::String, "audioPids"

    # When set to atsc, uses stream type = 0x81 for AC3 and stream type =
    # 0x87 for EAC3. When set to dvb, uses stream type = 0x06.
    member audio_stream_type : (AWS::MediaLive::M2tsAudioStreamType | ::String), "audioStreamType", converter: AWS::MediaLive::Converters::M2tsAudioStreamType

    # The output bitrate of the transport stream in bits per second. Setting
    # to 0 lets the muxer automatically determine the appropriate bitrate.
    member bitrate : ::Int32, "bitrate"

    # Controls the timing accuracy for output network traffic. Leave as
    # MULTIPLEX to ensure accurate network packet timing. Or set to NONE,
    # which might result in lower latency but will result in more
    # variability in output network packet timing. This variability might
    # cause interruptions, jitter, or bursty behavior in your playback or
    # receiving devices.
    member buffer_model : (AWS::MediaLive::M2tsBufferModel | ::String), "bufferModel", converter: AWS::MediaLive::Converters::M2tsBufferModel

    # When set to enabled, generates captionServiceDescriptor in PMT.
    member cc_descriptor : (AWS::MediaLive::M2tsCcDescriptor | ::String), "ccDescriptor", converter: AWS::MediaLive::Converters::M2tsCcDescriptor

    # Inserts DVB Network Information Table (NIT) at the specified table
    # repetition interval.
    member dvb_nit_settings : AWS::MediaLive::DvbNitSettings, "dvbNitSettings"

    # Inserts DVB Service Description Table (SDT) at the specified table
    # repetition interval.
    member dvb_sdt_settings : AWS::MediaLive::DvbSdtSettings, "dvbSdtSettings"

    # Packet Identifier (PID) for input source DVB Subtitle data to this
    # output. Multiple values are accepted, and can be entered in ranges
    # and/or by comma separation. Can be entered as decimal or hexadecimal
    # values. Each PID specified must be in the range of 32 (or 0x20)..8182
    # (or 0x1ff6).
    member dvb_sub_pids : ::String, "dvbSubPids"

    # Inserts DVB Time and Date Table (TDT) at the specified table
    # repetition interval.
    member dvb_tdt_settings : AWS::MediaLive::DvbTdtSettings, "dvbTdtSettings"

    # Packet Identifier (PID) for input source DVB Teletext data to this
    # output. Can be entered as a decimal or hexadecimal value. Valid values
    # are 32 (or 0x20)..8182 (or 0x1ff6).
    member dvb_teletext_pid : ::String, "dvbTeletextPid"

    # If set to passthrough, passes any EBIF data from the input source to
    # this output.
    member ebif : (AWS::MediaLive::M2tsEbifControl | ::String), "ebif", converter: AWS::MediaLive::Converters::M2tsEbifControl

    # When videoAndFixedIntervals is selected, audio EBP markers will be
    # added to partitions 3 and 4. The interval between these additional
    # markers will be fixed, and will be slightly shorter than the video EBP
    # marker interval. Only available when EBP Cablelabs segmentation
    # markers are selected. Partitions 1 and 2 will always follow the video
    # interval.
    member ebp_audio_interval : (AWS::MediaLive::M2tsAudioInterval | ::String), "ebpAudioInterval", converter: AWS::MediaLive::Converters::M2tsAudioInterval

    # When set, enforces that Encoder Boundary Points do not come within the
    # specified time interval of each other by looking ahead at input video.
    # If another EBP is going to come in within the specified time interval,
    # the current EBP is not emitted, and the segment is "stretched" to the
    # next marker. The lookahead value does not add latency to the system.
    # The Live Event must be configured elsewhere to create sufficient
    # latency to make the lookahead accurate.
    member ebp_lookahead_ms : ::Int32, "ebpLookaheadMs"

    # Controls placement of EBP on Audio PIDs. If set to videoAndAudioPids,
    # EBP markers will be placed on the video PID and all audio PIDs. If set
    # to videoPid, EBP markers will be placed on only the video PID.
    member ebp_placement : (AWS::MediaLive::M2tsEbpPlacement | ::String), "ebpPlacement", converter: AWS::MediaLive::Converters::M2tsEbpPlacement

    # This field is unused and deprecated.
    member ecm_pid : ::String, "ecmPid"

    # Include or exclude the ES Rate field in the PES header.
    member es_rate_in_pes : (AWS::MediaLive::M2tsEsRateInPes | ::String), "esRateInPes", converter: AWS::MediaLive::Converters::M2tsEsRateInPes

    # Packet Identifier (PID) for input source ETV Platform data to this
    # output. Can be entered as a decimal or hexadecimal value. Valid values
    # are 32 (or 0x20)..8182 (or 0x1ff6).
    member etv_platform_pid : ::String, "etvPlatformPid"

    # Packet Identifier (PID) for input source ETV Signal data to this
    # output. Can be entered as a decimal or hexadecimal value. Valid values
    # are 32 (or 0x20)..8182 (or 0x1ff6).
    member etv_signal_pid : ::String, "etvSignalPid"

    # The length in seconds of each fragment. Only used with EBP markers.
    member fragment_time : ::Float64, "fragmentTime", converter: AWS::JSON::Float64Converter

    # If set to passthrough, passes any KLV data from the input source to
    # this output.
    member klv : (AWS::MediaLive::M2tsKlv | ::String), "klv", converter: AWS::MediaLive::Converters::M2tsKlv

    # Packet Identifier (PID) for input source KLV data to this output.
    # Multiple values are accepted, and can be entered in ranges and/or by
    # comma separation. Can be entered as decimal or hexadecimal values.
    # Each PID specified must be in the range of 32 (or 0x20)..8182 (or
    # 0x1ff6).
    member klv_data_pids : ::String, "klvDataPids"

    # If set to passthrough, Nielsen inaudible tones for media tracking will
    # be detected in the input audio and an equivalent ID3 tag will be
    # inserted in the output.
    member nielsen_id3_behavior : (AWS::MediaLive::M2tsNielsenId3Behavior | ::String), "nielsenId3Behavior", converter: AWS::MediaLive::Converters::M2tsNielsenId3Behavior

    # Value in bits per second of extra null packets to insert into the
    # transport stream. This can be used if a downstream encryption system
    # requires periodic null packets.
    member null_packet_bitrate : ::Float64, "nullPacketBitrate", converter: AWS::JSON::Float64Converter

    # The number of milliseconds between instances of this table in the
    # output transport stream. Valid values are 0, 10..1000.
    member pat_interval : ::Int32, "patInterval"

    # When set to pcrEveryPesPacket, a Program Clock Reference value is
    # inserted for every Packetized Elementary Stream (PES) header. This
    # parameter is effective only when the PCR PID is the same as the video
    # or audio elementary stream.
    member pcr_control : (AWS::MediaLive::M2tsPcrControl | ::String), "pcrControl", converter: AWS::MediaLive::Converters::M2tsPcrControl

    # Maximum time in milliseconds between Program Clock Reference (PCRs)
    # inserted into the transport stream.
    member pcr_period : ::Int32, "pcrPeriod"

    # Packet Identifier (PID) of the Program Clock Reference (PCR) in the
    # transport stream. When no value is given, the encoder will assign the
    # same value as the Video PID. Can be entered as a decimal or
    # hexadecimal value. Valid values are 32 (or 0x20)..8182 (or 0x1ff6).
    member pcr_pid : ::String, "pcrPid"

    # The number of milliseconds between instances of this table in the
    # output transport stream. Valid values are 0, 10..1000.
    member pmt_interval : ::Int32, "pmtInterval"

    # Packet Identifier (PID) for the Program Map Table (PMT) in the
    # transport stream. Can be entered as a decimal or hexadecimal value.
    # Valid values are 32 (or 0x20)..8182 (or 0x1ff6).
    member pmt_pid : ::String, "pmtPid"

    # The value of the program number field in the Program Map Table.
    member program_num : ::Int32, "programNum"

    # When vbr, does not insert null packets into transport stream to fill
    # specified bitrate. The bitrate setting acts as the maximum bitrate
    # when vbr is set.
    member rate_mode : (AWS::MediaLive::M2tsRateMode | ::String), "rateMode", converter: AWS::MediaLive::Converters::M2tsRateMode

    # Packet Identifier (PID) for input source SCTE-27 data to this output.
    # Multiple values are accepted, and can be entered in ranges and/or by
    # comma separation. Can be entered as decimal or hexadecimal values.
    # Each PID specified must be in the range of 32 (or 0x20)..8182 (or
    # 0x1ff6).
    member scte27_pids : ::String, "scte27Pids"

    # SCTE-35 control. Option "none" indicates that a SCTE-35 marker will
    # not be inserted, nor will an IDR be inserted at the SCTE-35 cue point,
    # nor will the segment be segmented. Option "scte35WithoutIdr" indicates
    # that a SCTE-35 marker will be inserted to indicate the cue point, but
    # MediaLive will not insert an IDR on that frame nor will it introduce a
    # new segment boundary there if it wasn't already going to be one (this
    # option is required for use with downstream multiview bitstream
    # stitching workflows). Option "passthrough" indicates that a SCTE-35
    # marker will be inserted to indicate the cue point, and an IDR will be
    # inserted on that frame, and MediaLive itself will introduce a new
    # segment boundary there.
    member scte35_control : (AWS::MediaLive::M2tsScte35Control | ::String), "scte35Control", converter: AWS::MediaLive::Converters::M2tsScte35Control

    # Packet Identifier (PID) of the SCTE-35 stream in the transport stream.
    # Can be entered as a decimal or hexadecimal value. Valid values are 32
    # (or 0x20)..8182 (or 0x1ff6).
    member scte35_pid : ::String, "scte35Pid"

    # Inserts segmentation markers at each segmentationTime period.
    # raiSegstart sets the Random Access Indicator bit in the adaptation
    # field. raiAdapt sets the RAI bit and adds the current timecode in the
    # private data bytes. psiSegstart inserts PAT and PMT tables at the
    # start of segments. ebp adds Encoder Boundary Point information to the
    # adaptation field as per OpenCable specification OC-SP-EBP-I01-130118.
    # ebpLegacy adds Encoder Boundary Point information to the adaptation
    # field using a legacy proprietary format.
    member segmentation_markers : (AWS::MediaLive::M2tsSegmentationMarkers | ::String), "segmentationMarkers", converter: AWS::MediaLive::Converters::M2tsSegmentationMarkers

    # The segmentation style parameter controls how segmentation markers are
    # inserted into the transport stream. With avails, it is possible that
    # segments may be truncated, which can influence where future
    # segmentation markers are inserted.
    #
    # When a segmentation style of "resetCadence" is selected and a segment
    # is truncated due to an avail, we will reset the segmentation cadence.
    # This means the subsequent segment will have a duration of
    # $segmentationTime seconds.
    #
    # When a segmentation style of "maintainCadence" is selected and a
    # segment is truncated due to an avail, we will not reset the
    # segmentation cadence. This means the subsequent segment will likely be
    # truncated as well. However, all segments after that will have a
    # duration of $segmentationTime seconds. Note that EBP lookahead is a
    # slight exception to this rule.
    member segmentation_style : (AWS::MediaLive::M2tsSegmentationStyle | ::String), "segmentationStyle", converter: AWS::MediaLive::Converters::M2tsSegmentationStyle

    # The length in seconds of each segment. Required unless markers is set
    # to _none_.
    member segmentation_time : ::Float64, "segmentationTime", converter: AWS::JSON::Float64Converter

    # When set to passthrough, timed metadata will be passed through from
    # input to output.
    member timed_metadata_behavior : (AWS::MediaLive::M2tsTimedMetadataBehavior | ::String), "timedMetadataBehavior", converter: AWS::MediaLive::Converters::M2tsTimedMetadataBehavior

    # Packet Identifier (PID) of the timed metadata stream in the transport
    # stream. Can be entered as a decimal or hexadecimal value. Valid values
    # are 32 (or 0x20)..8182 (or 0x1ff6).
    member timed_metadata_pid : ::String, "timedMetadataPid"

    # The value of the transport stream ID field in the Program Map Table.
    member transport_stream_id : ::Int32, "transportStreamId"

    # Packet Identifier (PID) of the elementary video stream in the
    # transport stream. Can be entered as a decimal or hexadecimal value.
    # Valid values are 32 (or 0x20)..8182 (or 0x1ff6).
    member video_pid : ::String, "videoPid"

    # Defines the amount SCTE-35 preroll will be increased (in milliseconds)
    # on the output. Preroll is the amount of time between the presence of a
    # SCTE-35 indication in a transport stream and the PTS of the video
    # frame it references. Zero means don't add pullup (it doesn't mean set
    # the preroll to zero). Negative pullup is not supported, which means
    # that you can't make the preroll shorter. Be aware that latency in the
    # output will increase by the pullup amount.
    member scte35_preroll_pullup_milliseconds : ::Float64, "scte35PrerollPullupMilliseconds", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # M2ts Timed Metadata Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M2tsTimedMetadataBehavior, M2tsTimedMetadataBehavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # M3u8 Klv Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M3u8KlvBehavior, M3u8KlvBehavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # M3u8 Nielsen Id3 Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M3u8NielsenId3Behavior, M3u8NielsenId3Behavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # M3u8 Pcr Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M3u8PcrControl, M3u8PcrControl,
    {ConfiguredPcrPeriod, "CONFIGURED_PCR_PERIOD", ""},
    {PcrEveryPesPacket, "PCR_EVERY_PES_PACKET", ""},
  )

  # M3u8 Scte35 Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M3u8Scte35Behavior, M3u8Scte35Behavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Settings information for the .m3u8 container
  class M3u8Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of audio frames to insert for each PES packet.
    member audio_frames_per_pes : ::Int32, "audioFramesPerPes"

    # Packet Identifier (PID) of the elementary audio stream(s) in the
    # transport stream. Multiple values are accepted, and can be entered in
    # ranges and/or by comma separation. Can be entered as decimal or
    # hexadecimal values.
    member audio_pids : ::String, "audioPids"

    # This parameter is unused and deprecated.
    member ecm_pid : ::String, "ecmPid"

    # If set to passthrough, Nielsen inaudible tones for media tracking will
    # be detected in the input audio and an equivalent ID3 tag will be
    # inserted in the output.
    member nielsen_id3_behavior : (AWS::MediaLive::M3u8NielsenId3Behavior | ::String), "nielsenId3Behavior", converter: AWS::MediaLive::Converters::M3u8NielsenId3Behavior

    # The number of milliseconds between instances of this table in the
    # output transport stream. A value of \"0\" writes out the PMT once per
    # segment file.
    member pat_interval : ::Int32, "patInterval"

    # When set to pcrEveryPesPacket, a Program Clock Reference value is
    # inserted for every Packetized Elementary Stream (PES) header. This
    # parameter is effective only when the PCR PID is the same as the video
    # or audio elementary stream.
    member pcr_control : (AWS::MediaLive::M3u8PcrControl | ::String), "pcrControl", converter: AWS::MediaLive::Converters::M3u8PcrControl

    # Maximum time in milliseconds between Program Clock References (PCRs)
    # inserted into the transport stream.
    member pcr_period : ::Int32, "pcrPeriod"

    # Packet Identifier (PID) of the Program Clock Reference (PCR) in the
    # transport stream. When no value is given, the encoder will assign the
    # same value as the Video PID. Can be entered as a decimal or
    # hexadecimal value.
    member pcr_pid : ::String, "pcrPid"

    # The number of milliseconds between instances of this table in the
    # output transport stream. A value of \"0\" writes out the PMT once per
    # segment file.
    member pmt_interval : ::Int32, "pmtInterval"

    # Packet Identifier (PID) for the Program Map Table (PMT) in the
    # transport stream. Can be entered as a decimal or hexadecimal value.
    member pmt_pid : ::String, "pmtPid"

    # The value of the program number field in the Program Map Table.
    member program_num : ::Int32, "programNum"

    # If set to passthrough, passes any SCTE-35 signals from the input
    # source to this output.
    member scte35_behavior : (AWS::MediaLive::M3u8Scte35Behavior | ::String), "scte35Behavior", converter: AWS::MediaLive::Converters::M3u8Scte35Behavior

    # Packet Identifier (PID) of the SCTE-35 stream in the transport stream.
    # Can be entered as a decimal or hexadecimal value.
    member scte35_pid : ::String, "scte35Pid"

    # Set to PASSTHROUGH to enable ID3 metadata insertion. To include
    # metadata, you configure other parameters in the output group or
    # individual outputs, or you add an ID3 action to the channel schedule.
    member timed_metadata_behavior : (AWS::MediaLive::M3u8TimedMetadataBehavior | ::String), "timedMetadataBehavior", converter: AWS::MediaLive::Converters::M3u8TimedMetadataBehavior

    # Packet Identifier (PID) of the timed metadata stream in the transport
    # stream. Can be entered as a decimal or hexadecimal value. Valid values
    # are 32 (or 0x20)..8182 (or 0x1ff6).
    member timed_metadata_pid : ::String, "timedMetadataPid"

    # The value of the transport stream ID field in the Program Map Table.
    member transport_stream_id : ::Int32, "transportStreamId"

    # Packet Identifier (PID) of the elementary video stream in the
    # transport stream. Can be entered as a decimal or hexadecimal value.
    member video_pid : ::String, "videoPid"

    # If set to passthrough, passes any KLV data from the input source to
    # this output.
    member klv_behavior : (AWS::MediaLive::M3u8KlvBehavior | ::String), "klvBehavior", converter: AWS::MediaLive::Converters::M3u8KlvBehavior

    # Packet Identifier (PID) for input source KLV data to this output.
    # Multiple values are accepted, and can be entered in ranges and/or by
    # comma separation. Can be entered as decimal or hexadecimal values.
    # Each PID specified must be in the range of 32 (or 0x20)..8182 (or
    # 0x1ff6).
    member klv_data_pids : ::String, "klvDataPids"

    define_shape_methods
  end

  # M3u8 Timed Metadata Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::M3u8TimedMetadataBehavior, M3u8TimedMetadataBehavior,
    {NoPassthrough, "NO_PASSTHROUGH", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Placeholder documentation for MaintenanceCreateSettings
  class MaintenanceCreateSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose one day of the week for maintenance. The chosen day is used for
    # all future maintenance windows.
    member maintenance_day : (AWS::MediaLive::MaintenanceDay | ::String), "maintenanceDay", converter: AWS::MediaLive::Converters::MaintenanceDay

    # Choose the hour that maintenance will start. The chosen time is used
    # for all future maintenance windows.
    member maintenance_start_time : ::String, "maintenanceStartTime"

    define_shape_methods
  end

  # The currently selected maintenance day.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MaintenanceDay, MaintenanceDay,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  # Placeholder documentation for MaintenanceStatus
  class MaintenanceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The currently selected maintenance day.
    member maintenance_day : (AWS::MediaLive::MaintenanceDay | ::String), "maintenanceDay", converter: AWS::MediaLive::Converters::MaintenanceDay

    # Maintenance is required by the displayed date and time. Date and time
    # is in ISO.
    member maintenance_deadline : ::String, "maintenanceDeadline"

    # The currently scheduled maintenance date and time. Date and time is in
    # ISO.
    member maintenance_scheduled_date : ::String, "maintenanceScheduledDate"

    # The currently selected maintenance start time. Time is in UTC.
    member maintenance_start_time : ::String, "maintenanceStartTime"

    define_shape_methods
  end

  # Placeholder documentation for MaintenanceUpdateSettings
  class MaintenanceUpdateSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose one day of the week for maintenance. The chosen day is used for
    # all future maintenance windows.
    member maintenance_day : (AWS::MediaLive::MaintenanceDay | ::String), "maintenanceDay", converter: AWS::MediaLive::Converters::MaintenanceDay

    # Choose a specific date for maintenance to occur. The chosen date is
    # used for the next maintenance window only.
    member maintenance_scheduled_date : ::String, "maintenanceScheduledDate"

    # Choose the hour that maintenance will start. The chosen time is used
    # for all future maintenance windows.
    member maintenance_start_time : ::String, "maintenanceStartTime"

    define_shape_methods
  end

  # The settings for a MediaConnect Flow.
  class MediaConnectFlow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ARN of the MediaConnect Flow being used as a source.
    member flow_arn : ::String, "flowArn"

    define_shape_methods
  end

  # The settings for a MediaConnect Flow.
  class MediaConnectFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the MediaConnect Flow that you want to use as a source.
    member flow_arn : ::String, "flowArn"

    define_shape_methods
  end

  # Media Connect Router Container Settings
  class MediaConnectRouterContainerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member m2ts_settings : AWS::MediaLive::M2tsSettings, "m2tsSettings"

    define_shape_methods
  end

  # Media Connect Router Group Settings
  class MediaConnectRouterGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The names of the Availability Zones in which to write output to
    # MediaConnect Router.
    member availability_zones : ::Array(::String), "availabilityZones"

    define_shape_methods
  end

  # Connection details for a single pipeline of a MediaConnect Router
  # output.
  class MediaConnectRouterOutputConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the MediaConnect Router Input connected to this pipeline.
    member router_input_arn : ::String, "routerInputArn"

    define_shape_methods
  end

  # Map of MediaLive pipeline IDs to the ARNs of the MediaConnect Router
  # Inputs to which this Output is connected.
  class MediaConnectRouterOutputConnectionMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the MediaConnect Router Input connected to pipeline 0.
    member pipeline0 : ::String, "pipeline0"

    # The ARN of the MediaConnect Router Input connected to pipeline 1.
    member pipeline1 : ::String, "pipeline1"

    define_shape_methods
  end

  # MediaConnect Router Output Destination Settings
  class MediaConnectRouterOutputDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Encryption configuration for MediaConnect router. When using
    # SECRETS_MANAGER encryption, you must provide the ARN of the secret
    # used to encrypt data in transit. When using AUTOMATIC encryption, a
    # service-managed secret will be used instead.
    member encryption_type : (AWS::MediaLive::MediaConnectRouterOutputEncryptionType | ::String), "encryptionType", converter: AWS::MediaLive::Converters::MediaConnectRouterOutputEncryptionType

    # ARN of the secret used to encrypt this input. Used only with the
    # SECRETS_MANAGER encryption type.
    member secret_arn : ::String, "secretArn"

    define_shape_methods
  end

  # Encryption configuration for MediaConnect router. When using
  # SECRETS_MANAGER encryption, you must provide the ARN of the secret used
  # to encrypt data in transit. When using AUTOMATIC encryption, a
  # service-managed secret will be used instead.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MediaConnectRouterOutputEncryptionType, MediaConnectRouterOutputEncryptionType,
    {Automatic, "AUTOMATIC", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # Media Connect Router Output Settings
  class MediaConnectRouterOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This parameter is deprecated and unused.
    member connected_router_inputs : AWS::MediaLive::MediaConnectRouterOutputConnectionMap, "connectedRouterInputs"

    # **Required.**
    member container_settings : AWS::MediaLive::MediaConnectRouterContainerSettings, "containerSettings", required: true

    # **Required.**
    # Destination for this MediaConnect Router Output. The referenced
    # OutputDestination must have MediaConnect Router settings configured.
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    define_shape_methods
  end

  # Additional output destinations for a CMAF Ingest output group
  class MediaPackageAdditionalDestinations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination location
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    define_shape_methods
  end

  # Media Package Group Settings
  class MediaPackageGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # MediaPackage channel destination.
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # Parameters that apply only if the destination parameter (for the
    # output group) specifies a channelGroup and channelName. Use of these
    # two paramters indicates that the output group is for MediaPackage V2
    # (CMAF Ingest).
    member mediapackage_v2_group_settings : AWS::MediaLive::MediaPackageV2GroupSettings, "mediapackageV2GroupSettings"

    define_shape_methods
  end

  # MediaPackage Output Destination Settings
  class MediaPackageOutputDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # ID of the channel in MediaPackage that is the destination for this
    # output group. You do not need to specify the individual inputs in
    # MediaPackage; MediaLive will handle the connection of the two
    # MediaLive pipelines to the two MediaPackage inputs. The MediaPackage
    # channel and MediaLive channel must be in the same region.
    member channel_id : ::String, "channelId"

    # Name of the channel group in MediaPackageV2. Only use if you are
    # sending CMAF Ingest output to a CMAF ingest endpoint on a MediaPackage
    # channel that uses MediaPackage v2.
    member channel_group : ::String, "channelGroup"

    # Name of the channel in MediaPackageV2. Only use if you are sending
    # CMAF Ingest output to a CMAF ingest endpoint on a MediaPackage channel
    # that uses MediaPackage v2.
    member channel_name : ::String, "channelName"

    # Endpoint 1 or 2 of the channel in MediaPackageV2. Only use if you are
    # sending CMAF Ingest output to a CMAF ingest endpoint on a MediaPackage
    # channel that uses MediaPackage v2.
    member channel_endpoint_id : ::String, "channelEndpointId"

    # Region the channel group and channel are located in for
    # MediaPackageV2. Only use if you are sending CMAF Ingest output to a
    # CMAF ingest endpoint on a MediaPackage channel that uses MediaPackage
    # v2.
    member media_package_region_name : ::String, "mediaPackageRegionName"

    define_shape_methods
  end

  # Media Package Output Settings
  class MediaPackageOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional settings for MediaPackage V2 destinations
    member media_package_v2_destination_settings : AWS::MediaLive::MediaPackageV2DestinationSettings, "mediaPackageV2DestinationSettings"

    define_shape_methods
  end

  # A/B Watermarker settings for MediaPackage V2 output groups.
  class MediaPackageV2AbWatermarkerIrdetoSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The "B" pipeline renditions for the additional destinations.
    member additional_destinations_alternate_destinations : ::Array(AWS::MediaLive::OutputLocationRef), "additionalDestinationsAlternateDestinations"

    # **Required.**
    # The "B" pipeline renditions for the main destination.
    member alternate_destination : AWS::MediaLive::OutputLocationRef, "alternateDestination", required: true

    # The vendor-provided custom profile values.
    member custom_profile : AWS::MediaLive::AbWatermarkingCustomProfile, "customProfile"

    # The name of the Secrets Manager secret containing the license file.
    member license : ::String, "license"

    # **Required.**
    # The vendor-provided Operator ID.
    member operator_id : ::Int32, "operatorId", required: true

    # The number of segments per watermarking bit. The total duration of the
    # watermarking bit should be the LCM (least common multiple) of all
    # segments sizes emitted by the downstream packager.
    member poly_period : ::Int32, "polyPeriod"

    # **Required.**
    # The vendor-provided profile choice.
    member profile : (AWS::MediaLive::AbWatermarkingProfile | ::String), "profile", converter: AWS::MediaLive::Converters::AbWatermarkingProfile, required: true

    # The number of bits that compose the watermarking identifier to be
    # embedded.
    member watermark_id_length : (AWS::MediaLive::AbWatermarkerIdLength | ::String), "watermarkIdLength", converter: AWS::MediaLive::Converters::AbWatermarkerIdLength

    # The vendor-provided visibility mask profile values. Used when profile
    # is set to "vmask". Vmask provides content-adaptive embedding that
    # masks out frame areas where the watermark may become visible.
    member vmask_profile : AWS::MediaLive::AbWatermarkingVmaskProfile, "vmaskProfile"

    define_shape_methods
  end

  # Media Package V2 Caption Language Setting
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MediaPackageV2CaptionLanguageSetting, MediaPackageV2CaptionLanguageSetting,
    {Auto, "AUTO", ""},
    {None, "NONE", ""},
  )

  # Media Package V2 Destination Settings
  class MediaPackageV2DestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Applies only to an output that contains audio. If you want to put
    # several audio encodes into one audio rendition group, decide on a name
    # (ID) for the group. Then in every audio output that you want to belong
    # to that group, enter that ID in this field. Note that this information
    # is part of the HLS specification (not the CMAF specification), but if
    # you include it then MediaPackage will include it in the manifest it
    # creates for the video player.
    member audio_group_id : ::String, "audioGroupId"

    # Applies only to an output that contains video, and only if you want to
    # associate one or more audio groups to this video. In this field you
    # assign the groups that you create (in the Group ID fields in the
    # various audio outputs). Enter one group ID, or enter a comma-separated
    # list of group IDs. Note that this information is part of the HLS
    # specification (not the CMAF specification), but if you include it then
    # MediaPackage will include it in the manifest it creates for the video
    # player.
    member audio_rendition_sets : ::String, "audioRenditionSets"

    # Specifies whether MediaPackage should set this output as the
    # auto-select rendition in the HLS manifest. YES means this must be the
    # auto-select. NO means this should never be the auto-select. OMIT means
    # MediaPackage decides what to set on this rendition. When you consider
    # all the renditions, follow these guidelines. You can set zero or one
    # renditions to YES. You can set zero or more renditions to NO, but you
    # can't set all renditions to NO. You can set zero, some, or all to
    # OMIT.
    member hls_auto_select : (AWS::MediaLive::HlsAutoSelect | ::String), "hlsAutoSelect", converter: AWS::MediaLive::Converters::HlsAutoSelect

    # Specifies whether MediaPackage should set this output as the default
    # rendition in the HLS manifest. YES means this must be the default. NO
    # means this should never be the default. OMIT means MediaPackage
    # decides what to set on this rendition. When you consider all the
    # renditions, follow these guidelines. You can set zero or one
    # renditions to YES. You can set zero or more renditions to NO, but you
    # can't set all renditions to NO. You can set zero, some, or all to
    # OMIT.
    member hls_default : (AWS::MediaLive::HlsDefault | ::String), "hlsDefault", converter: AWS::MediaLive::Converters::HlsDefault

    # List of usage tags declaring how this MediaPackage V2 output is used.
    # Currently these are all multiview-related (multiviewPrimaryView,
    # multiviewSecondaryView, multiviewEqualSizeView) and enable multiview
    # validations and augmentations to help ensure proper multiview
    # configuration and compatibility with MediaPackage. Leave empty (the
    # default) if this output has no multiview role. If any video-carrying
    # MediaPackage V2 output in an output group specifies a multiview value,
    # every video-carrying MediaPackage V2 output in the group must also
    # specify a multiview value; place standalone video outputs in a
    # separate output group.
    member output_usage : ::Array((AWS::MediaLive::OutputUsage | ::String)), "outputUsage", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::OutputUsage)

    define_shape_methods
  end

  # Media Package V2 Group Settings
  class MediaPackageV2GroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Mapping of up to 4 caption channels to caption languages.
    member caption_language_mappings : ::Array(AWS::MediaLive::CaptionLanguageMapping), "captionLanguageMappings"

    # Set to ENABLED to enable ID3 metadata insertion. To include metadata,
    # you configure other parameters in the output group, or you add an ID3
    # action to the channel schedule.
    member id3_behavior : (AWS::MediaLive::CmafId3Behavior | ::String), "id3Behavior", converter: AWS::MediaLive::Converters::CmafId3Behavior

    # If set to passthrough, passes any KLV data from the input source to
    # this output.
    member klv_behavior : (AWS::MediaLive::CmafKLVBehavior | ::String), "klvBehavior", converter: AWS::MediaLive::Converters::CmafKLVBehavior

    # If set to passthrough, Nielsen inaudible tones for media tracking will
    # be detected in the input audio and an equivalent ID3 tag will be
    # inserted in the output.
    member nielsen_id3_behavior : (AWS::MediaLive::CmafNielsenId3Behavior | ::String), "nielsenId3Behavior", converter: AWS::MediaLive::Converters::CmafNielsenId3Behavior

    # SCTE-35 insertion type. Option "none" indicates that a SCTE-35 marker
    # will not be inserted, nor will an IDR be inserted at the SCTE-35 cue
    # point, nor will the segment be segmented. Option "scte35WithoutIdr"
    # indicates that a SCTE-35 marker will be inserted to indicate the cue
    # point, but MediaLive will not insert an IDR on that frame nor will it
    # introduce a new segment boundary there if it wasn't already going to
    # be one (this option is required for use with downstream multiview
    # bitstream stitching workflows). Option "scte35WithoutSegmentation"
    # indicates that a SCTE-35 marker will be inserted to indicate the cue
    # point, and an IDR will be inserted on that frame so that a downstream
    # re-packager might split the segment there, but MediaLive itself will
    # not introduce a new segment boundary there.
    member scte35_type : (AWS::MediaLive::Scte35Type | ::String), "scte35Type", converter: AWS::MediaLive::Converters::Scte35Type

    # The nominal duration of segments. The units are specified in
    # SegmentLengthUnits. The segments will end on the next keyframe after
    # the specified duration, so the actual segment length might be longer,
    # and it might be a fraction of the units.
    member segment_length : ::Int32, "segmentLength"

    # Time unit for segment length parameter.
    member segment_length_units : (AWS::MediaLive::CmafIngestSegmentLengthUnits | ::String), "segmentLengthUnits", converter: AWS::MediaLive::Converters::CmafIngestSegmentLengthUnits

    # Set to none if you don't want to insert a timecode in the output.
    # Otherwise choose the frame type for the timecode.
    member timed_metadata_id3_frame : (AWS::MediaLive::CmafTimedMetadataId3Frame | ::String), "timedMetadataId3Frame", converter: AWS::MediaLive::Converters::CmafTimedMetadataId3Frame

    # If you set up to insert a timecode in the output, specify the
    # frequency for the frame, in seconds.
    member timed_metadata_id3_period : ::Int32, "timedMetadataId3Period"

    # Set to enabled to pass through ID3 metadata from the input sources.
    member timed_metadata_passthrough : (AWS::MediaLive::CmafTimedMetadataPassthrough | ::String), "timedMetadataPassthrough", converter: AWS::MediaLive::Converters::CmafTimedMetadataPassthrough

    # Optional an array of additional destinational HTTP destinations for
    # the OutputGroup outputs
    member additional_destinations : ::Array(AWS::MediaLive::MediaPackageAdditionalDestinations), "additionalDestinations"

    # Specifies the type of watermarking technology to use.
    member watermarking_settings : AWS::MediaLive::MediaPackageV2WatermarkingSettings, "watermarkingSettings"

    # Applies only to 608 Embedded output captions. Controls the
    # CLOSED-CAPTIONS signaling that MediaPackage v2 writes into the HLS
    # manifest it delivers. auto: The default. If captionLanguageMappings is
    # non-empty, the HLS manifest includes a CLOSED-CAPTIONS line for each
    # mapped caption channel. If captionLanguageMappings is empty, the HLS
    # manifest omits any CLOSED-CAPTIONS line. none: The HLS manifest
    # carries CLOSED-CAPTIONS=NONE on each EXT-X-STREAM-INF tag, which
    # signals to players that the stream has no closed captions, so they
    # stop offering a CC track. The API rejects none combined with a
    # non-empty captionLanguageMappings.
    member caption_language_setting : (AWS::MediaLive::MediaPackageV2CaptionLanguageSetting | ::String), "captionLanguageSetting", converter: AWS::MediaLive::Converters::MediaPackageV2CaptionLanguageSetting

    define_shape_methods
  end

  # A/B Watermarker settings for MediaPackage V2 output groups.
  class MediaPackageV2WatermarkingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member media_package_v2_ab_watermarker_irdeto_settings : AWS::MediaLive::MediaPackageV2AbWatermarkerIrdetoSettings, "mediaPackageV2AbWatermarkerIrdetoSettings"

    define_shape_methods
  end

  # An AWS resource used in media workflows.
  class MediaResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member destinations : ::Array(AWS::MediaLive::MediaResourceNeighbor), "destinations"

    # The logical name of an AWS media resource.
    member name : ::String, "name"

    member sources : ::Array(AWS::MediaLive::MediaResourceNeighbor), "sources"

    define_shape_methods
  end

  # A direct source or destination neighbor to an AWS media resource.
  class MediaResourceNeighbor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of a resource used in AWS media workflows.
    member arn : ::String, "arn", required: true

    # The logical name of an AWS media resource.
    member name : ::String, "name"

    define_shape_methods
  end

  # Represents the latest monitor deployment of a signal map.
  class MonitorDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # URI associated with a signal map's monitor deployment.
    member details_uri : ::String, "detailsUri"

    # Error message associated with a failed monitor deployment of a signal
    # map.
    member error_message : ::String, "errorMessage"

    # **Required.**
    member status : (AWS::MediaLive::SignalMapMonitorDeploymentStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapMonitorDeploymentStatus, required: true

    define_shape_methods
  end

  # Settings to specify the rendering of motion graphics into the video
  # stream.
  class MotionGraphicsActivateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Duration (in milliseconds) that motion graphics should render on to
    # the video stream. Leaving out this property or setting to 0 will
    # result in rendering continuing until a deactivate action is processed.
    member duration : ::Int64, "duration"

    # Key used to extract the password from EC2 Parameter store
    member password_param : ::String, "passwordParam"

    # URI of the HTML5 content to be rendered into the live stream.
    member url : ::String, "url"

    # Documentation update needed
    member username : ::String, "username"

    # Content to render into each named motion graphics overlay configured
    # on the channel. Each entry applies only to the overlay it names. The
    # url, username and passwordParam properties of this action apply only
    # to the main motion graphic of the channel. The url property is
    # optional only when this list contains at least one entry.
    member overlays : ::Array(AWS::MediaLive::MotionGraphicsOverlayActivateSettings), "overlays"

    define_shape_methods
  end

  # Motion Graphics Configuration
  class MotionGraphicsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member motion_graphics_insertion : (AWS::MediaLive::MotionGraphicsInsertion | ::String), "motionGraphicsInsertion", converter: AWS::MediaLive::Converters::MotionGraphicsInsertion

    # **Required.**
    # Motion Graphics Settings
    member motion_graphics_settings : AWS::MediaLive::MotionGraphicsSettings, "motionGraphicsSettings", required: true

    # Named overlays composited onto specific video descriptions (for
    # example Starfish smart-crop renditions). Each overlay is driven
    # independently by schedule actions that reference it by name, alongside
    # the regular full-frame overlay.
    member motion_graphics_overlays : ::Array(AWS::MediaLive::MotionGraphicsOverlay), "motionGraphicsOverlays"

    define_shape_methods
  end

  # Settings to specify the ending of rendering motion graphics into the
  # video stream.
  class MotionGraphicsDeactivateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Motion Graphics Insertion
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MotionGraphicsInsertion, MotionGraphicsInsertion,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # A named motion graphics overlay composited onto one or more named video
  # descriptions (for example a Starfish smart-crop rendition). An activate
  # action references an overlay by name to give it its own HTML content; a
  # deactivate action clears every overlay.
  class MotionGraphicsOverlay
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for this overlay, unique within motionGraphicsOverlays.
    # Schedule action overlays reference it by name.
    member name : ::String, "name", required: true

    # **Required.**
    # The names of the video descriptions this overlay is composited onto.
    member video_description_names : ::Array(::String), "videoDescriptionNames", required: true

    define_shape_methods
  end

  # Settings to specify the content to render into one named motion graphics
  # overlay.
  class MotionGraphicsOverlayActivateSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a motion graphics overlay configured in
    # encoderSettings.motionGraphicsConfiguration.motionGraphicsOverlays[].name
    # on the channel.
    member name : ::String, "name", required: true

    # Key used to extract the password from EC2 Parameter store
    member password_param : ::String, "passwordParam"

    # **Required.**
    # URI of the HTML5 content to be rendered into this overlay.
    member url : ::String, "url", required: true

    # Documentation update needed
    member username : ::String, "username"

    define_shape_methods
  end

  # Motion Graphics Settings
  class MotionGraphicsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member html_motion_graphics_settings : AWS::MediaLive::HtmlMotionGraphicsSettings, "htmlMotionGraphicsSettings"

    define_shape_methods
  end

  # Mp2 Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mp2CodingMode, Mp2CodingMode,
    {CodingMode10, "CODING_MODE_1_0", ""},
    {CodingMode20, "CODING_MODE_2_0", ""},
  )

  # Mp2 Settings
  class Mp2Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Average bitrate in bits/second.
    member bitrate : ::Float64, "bitrate", converter: AWS::JSON::Float64Converter

    # The MPEG2 Audio coding mode. Valid values are codingMode10 (for mono)
    # or codingMode20 (for stereo).
    member coding_mode : (AWS::MediaLive::Mp2CodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::Mp2CodingMode

    # Sample rate in Hz.
    member sample_rate : ::Float64, "sampleRate", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Mpeg2 Adaptive Quantization
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2AdaptiveQuantization, Mpeg2AdaptiveQuantization,
    {Auto, "AUTO", ""},
    {High, "HIGH", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {Off, "OFF", ""},
  )

  # Mpeg2 Color Metadata
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2ColorMetadata, Mpeg2ColorMetadata,
    {Ignore, "IGNORE", ""},
    {Insert, "INSERT", ""},
  )

  # Mpeg2 Color Space
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2ColorSpace, Mpeg2ColorSpace,
    {Auto, "AUTO", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Mpeg2 Display Ratio
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2DisplayRatio, Mpeg2DisplayRatio,
    {Displayratio16X9, "DISPLAYRATIO16X9", ""},
    {Displayratio4X3, "DISPLAYRATIO4X3", ""},
  )

  # Mpeg2 Filter Settings
  class Mpeg2FilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member temporal_filter_settings : AWS::MediaLive::TemporalFilterSettings, "temporalFilterSettings"

    define_shape_methods
  end

  # Mpeg2 Gop Size Units
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2GopSizeUnits, Mpeg2GopSizeUnits,
    {Frames, "FRAMES", ""},
    {Seconds, "SECONDS", ""},
  )

  # Mpeg2 Scan Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2ScanType, Mpeg2ScanType,
    {Interlaced, "INTERLACED", ""},
    {Progressive, "PROGRESSIVE", ""},
  )

  # Mpeg2 Settings
  class Mpeg2Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose Off to disable adaptive quantization. Or choose another value
    # to enable the quantizer and set its strength. The strengths are: Auto,
    # Off, Low, Medium, High. When you enable this field, MediaLive allows
    # intra-frame quantizers to vary, which might improve visual quality.
    member adaptive_quantization : (AWS::MediaLive::Mpeg2AdaptiveQuantization | ::String), "adaptiveQuantization", converter: AWS::MediaLive::Converters::Mpeg2AdaptiveQuantization

    # Indicates the AFD values that MediaLive will write into the video
    # encode. If you do not know what AFD signaling is, or if your
    # downstream system has not given you guidance, choose AUTO. AUTO:
    # MediaLive will try to preserve the input AFD value (in cases where
    # multiple AFD values are valid). FIXED: MediaLive will use the value
    # you specify in fixedAFD.
    member afd_signaling : (AWS::MediaLive::AfdSignaling | ::String), "afdSignaling", converter: AWS::MediaLive::Converters::AfdSignaling

    # Specifies whether to include the color space metadata. The metadata
    # describes the color space that applies to the video (the colorSpace
    # field). We recommend that you insert the metadata.
    member color_metadata : (AWS::MediaLive::Mpeg2ColorMetadata | ::String), "colorMetadata", converter: AWS::MediaLive::Converters::Mpeg2ColorMetadata

    # Choose the type of color space conversion to apply to the output. For
    # detailed information on setting up both the input and the output to
    # obtain the desired color space in the output, see the section on
    # \"MediaLive Features - Video - color space\" in the MediaLive User
    # Guide. PASSTHROUGH: Keep the color space of the input content - do not
    # convert it. AUTO:Convert all content that is SD to rec 601, and
    # convert all content that is HD to rec 709.
    member color_space : (AWS::MediaLive::Mpeg2ColorSpace | ::String), "colorSpace", converter: AWS::MediaLive::Converters::Mpeg2ColorSpace

    # Sets the pixel aspect ratio for the encode.
    member display_aspect_ratio : (AWS::MediaLive::Mpeg2DisplayRatio | ::String), "displayAspectRatio", converter: AWS::MediaLive::Converters::Mpeg2DisplayRatio

    # Optionally specify a noise reduction filter, which can improve quality
    # of compressed content. If you do not choose a filter, no filter will
    # be applied. TEMPORAL: This filter is useful for both source content
    # that is noisy (when it has excessive digital artifacts) and source
    # content that is clean. When the content is noisy, the filter cleans up
    # the source content before the encoding phase, with these two effects:
    # First, it improves the output video quality because the content has
    # been cleaned up. Secondly, it decreases the bandwidth because
    # MediaLive does not waste bits on encoding noise. When the content is
    # reasonably clean, the filter tends to decrease the bitrate.
    member filter_settings : AWS::MediaLive::Mpeg2FilterSettings, "filterSettings"

    # Complete this field only when afdSignaling is set to FIXED. Enter the
    # AFD value (4 bits) to write on all frames of the video encode.
    member fixed_afd : (AWS::MediaLive::FixedAfd | ::String), "fixedAfd", converter: AWS::MediaLive::Converters::FixedAfd

    # **Required.**
    # description": "The framerate denominator. For example, 1001. The
    # framerate is the numerator divided by the denominator. For example,
    # 24000 / 1001 = 23.976 FPS.
    member framerate_denominator : ::Int32, "framerateDenominator", required: true

    # **Required.**
    # The framerate numerator. For example, 24000. The framerate is the
    # numerator divided by the denominator. For example, 24000 / 1001 =
    # 23.976 FPS.
    member framerate_numerator : ::Int32, "framerateNumerator", required: true

    # MPEG2: default is open GOP.
    member gop_closed_cadence : ::Int32, "gopClosedCadence"

    # Relates to the GOP structure. The number of B-frames between reference
    # frames. If you do not know what a B-frame is, use the default.
    member gop_num_b_frames : ::Int32, "gopNumBFrames"

    # Relates to the GOP structure. The GOP size (keyframe interval) in the
    # units specified in gopSizeUnits. If you do not know what GOP is, use
    # the default. If gopSizeUnits is frames, then the gopSize must be an
    # integer and must be greater than or equal to 1. If gopSizeUnits is
    # seconds, the gopSize must be greater than 0, but does not need to be
    # an integer.
    member gop_size : ::Float64, "gopSize", converter: AWS::JSON::Float64Converter

    # Relates to the GOP structure. Specifies whether the gopSize is
    # specified in frames or seconds. If you do not plan to change the
    # default gopSize, leave the default. If you specify SECONDS, MediaLive
    # will internally convert the gop size to a frame count.
    member gop_size_units : (AWS::MediaLive::Mpeg2GopSizeUnits | ::String), "gopSizeUnits", converter: AWS::MediaLive::Converters::Mpeg2GopSizeUnits

    # Set the scan type of the output to PROGRESSIVE or INTERLACED (top
    # field first).
    member scan_type : (AWS::MediaLive::Mpeg2ScanType | ::String), "scanType", converter: AWS::MediaLive::Converters::Mpeg2ScanType

    # Relates to the GOP structure. If you do not know what GOP is, use the
    # default. FIXED: Set the number of B-frames in each sub-GOP to the
    # value in gopNumBFrames. DYNAMIC: Let MediaLive optimize the number of
    # B-frames in each sub-GOP, to improve visual quality.
    member subgop_length : (AWS::MediaLive::Mpeg2SubGopLength | ::String), "subgopLength", converter: AWS::MediaLive::Converters::Mpeg2SubGopLength

    # Determines how MediaLive inserts timecodes in the output video. For
    # detailed information about setting up the input and the output for a
    # timecode, see the section on \"MediaLive Features - Timecode
    # configuration\" in the MediaLive User Guide. DISABLED: do not include
    # timecodes. GOP_TIMECODE: Include timecode metadata in the GOP header.
    member timecode_insertion : (AWS::MediaLive::Mpeg2TimecodeInsertionBehavior | ::String), "timecodeInsertion", converter: AWS::MediaLive::Converters::Mpeg2TimecodeInsertionBehavior

    # Timecode burn-in settings
    member timecode_burnin_settings : AWS::MediaLive::TimecodeBurninSettings, "timecodeBurninSettings"

    define_shape_methods
  end

  # Mpeg2 Sub Gop Length
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2SubGopLength, Mpeg2SubGopLength,
    {Dynamic, "DYNAMIC", ""},
    {Fixed, "FIXED", ""},
  )

  # Mpeg2 Timecode Insertion Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Mpeg2TimecodeInsertionBehavior, Mpeg2TimecodeInsertionBehavior,
    {Disabled, "DISABLED", ""},
    {GopTimecode, "GOP_TIMECODE", ""},
  )

  # Ms Smooth Group Settings
  class MsSmoothGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID to include in each message in the sparse track. Ignored if
    # sparseTrackType is NONE.
    member acquisition_point_id : ::String, "acquisitionPointId"

    # If set to passthrough for an audio-only MS Smooth output, the fragment
    # absolute time will be set to the current timecode. This option does
    # not write timecodes to the audio elementary stream.
    member audio_only_timecode_control : (AWS::MediaLive::SmoothGroupAudioOnlyTimecodeControl | ::String), "audioOnlyTimecodeControl", converter: AWS::MediaLive::Converters::SmoothGroupAudioOnlyTimecodeControl

    # If set to verifyAuthenticity, verify the https certificate chain to a
    # trusted Certificate Authority (CA). This will cause https outputs to
    # self-signed certificates to fail.
    member certificate_mode : (AWS::MediaLive::SmoothGroupCertificateMode | ::String), "certificateMode", converter: AWS::MediaLive::Converters::SmoothGroupCertificateMode

    # Number of seconds to wait before retrying connection to the IIS server
    # if the connection is lost. Content will be cached during this time and
    # the cache will be be delivered to the IIS server once the connection
    # is re-established.
    member connection_retry_interval : ::Int32, "connectionRetryInterval"

    # **Required.**
    # Smooth Streaming publish point on an IIS server. Elemental Live acts
    # as a "Push" encoder to IIS.
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # MS Smooth event ID to be sent to the IIS server.
    #
    # Should only be specified if eventIdMode is set to useConfigured.
    member event_id : ::String, "eventId"

    # Specifies whether or not to send an event ID to the IIS server. If no
    # event ID is sent and the same Live Event is used without changing the
    # publishing point, clients might see cached video from the previous
    # run.
    #
    # Options:
    # - "useConfigured" - use the value provided in eventId
    # - "useTimestamp" - generate and send an event ID based on the current
    #   timestamp
    # - "noEventId" - do not send an event ID to the IIS server.
    member event_id_mode : (AWS::MediaLive::SmoothGroupEventIdMode | ::String), "eventIdMode", converter: AWS::MediaLive::Converters::SmoothGroupEventIdMode

    # When set to sendEos, send EOS signal to IIS server when stopping the
    # event
    member event_stop_behavior : (AWS::MediaLive::SmoothGroupEventStopBehavior | ::String), "eventStopBehavior", converter: AWS::MediaLive::Converters::SmoothGroupEventStopBehavior

    # Size in seconds of file cache for streaming outputs.
    member filecache_duration : ::Int32, "filecacheDuration"

    # Length of mp4 fragments to generate (in seconds). Fragment length must
    # be compatible with GOP size and framerate.
    member fragment_length : ::Int32, "fragmentLength"

    # Parameter that control output group behavior on input loss.
    member input_loss_action : (AWS::MediaLive::InputLossActionForMsSmoothOut | ::String), "inputLossAction", converter: AWS::MediaLive::Converters::InputLossActionForMsSmoothOut

    # Number of retry attempts.
    member num_retries : ::Int32, "numRetries"

    # Number of seconds before initiating a restart due to output failure,
    # due to exhausting the numRetries on one segment, or exceeding
    # filecacheDuration.
    member restart_delay : ::Int32, "restartDelay"

    # useInputSegmentation has been deprecated. The configured segment size
    # is always used.
    member segmentation_mode : (AWS::MediaLive::SmoothGroupSegmentationMode | ::String), "segmentationMode", converter: AWS::MediaLive::Converters::SmoothGroupSegmentationMode

    # Number of milliseconds to delay the output from the second pipeline.
    member send_delay_ms : ::Int32, "sendDelayMs"

    # Identifies the type of data to place in the sparse track:
    # - SCTE35: Insert SCTE-35 messages from the source content. With each
    #   message, insert an IDR frame to start a new segment.
    # - SCTE35_WITHOUT_SEGMENTATION: Insert SCTE-35 messages from the source
    #   content. With each message, insert an IDR frame but don't start a
    #   new segment.
    # - NONE: Don't generate a sparse track for any outputs in this output
    #   group.
    member sparse_track_type : (AWS::MediaLive::SmoothGroupSparseTrackType | ::String), "sparseTrackType", converter: AWS::MediaLive::Converters::SmoothGroupSparseTrackType

    # When set to send, send stream manifest so publishing point doesn't
    # start until all streams start.
    member stream_manifest_behavior : (AWS::MediaLive::SmoothGroupStreamManifestBehavior | ::String), "streamManifestBehavior", converter: AWS::MediaLive::Converters::SmoothGroupStreamManifestBehavior

    # Timestamp offset for the event. Only used if timestampOffsetMode is
    # set to useConfiguredOffset.
    member timestamp_offset : ::String, "timestampOffset"

    # Type of timestamp date offset to use.
    # - useEventStartDate: Use the date the event was started as the offset
    # - useConfiguredOffset: Use an explicitly configured date as the offset
    member timestamp_offset_mode : (AWS::MediaLive::SmoothGroupTimestampOffsetMode | ::String), "timestampOffsetMode", converter: AWS::MediaLive::Converters::SmoothGroupTimestampOffsetMode

    define_shape_methods
  end

  # Ms Smooth H265 Packaging Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MsSmoothH265PackagingType, MsSmoothH265PackagingType,
    {Hev1, "HEV1", ""},
    {Hvc1, "HVC1", ""},
  )

  # Ms Smooth Output Settings
  class MsSmoothOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Only applicable when this output is referencing an H.265 video
    # description. Specifies whether MP4 segments should be packaged as HEV1
    # or HVC1.
    member h265_packaging_type : (AWS::MediaLive::MsSmoothH265PackagingType | ::String), "h265PackagingType", converter: AWS::MediaLive::Converters::MsSmoothH265PackagingType

    # String concatenated to the end of the destination filename. Required
    # for multiple outputs of the same type.
    member name_modifier : ::String, "nameModifier"

    define_shape_methods
  end

  # Multicast-specific input settings.
  class MulticastInputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optionally, a source ip address to filter by for Source-specific
    # Multicast (SSM)
    member source_ip_address : ::String, "sourceIpAddress"

    define_shape_methods
  end

  # Settings for a Multicast input. Contains a list of multicast Urls and
  # optional source ip addresses.
  class MulticastSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member sources : ::Array(AWS::MediaLive::MulticastSource), "sources"

    define_shape_methods
  end

  # Settings for a Multicast input. Contains a list of multicast Urls and
  # optional source ip addresses.
  class MulticastSettingsCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member sources : ::Array(AWS::MediaLive::MulticastSourceCreateRequest), "sources"

    define_shape_methods
  end

  # Settings for a Multicast input. Contains a list of multicast Urls and
  # optional source ip addresses.
  class MulticastSettingsUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member sources : ::Array(AWS::MediaLive::MulticastSourceUpdateRequest), "sources"

    define_shape_methods
  end

  # Pair of multicast url and source ip address (optional) that make up a
  # multicast source.
  class MulticastSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This represents the ip address of the device sending the multicast
    # stream.
    member source_ip : ::String, "sourceIp"

    # **Required.**
    # This represents the customer's source URL where multicast stream is
    # pulled from.
    member url : ::String, "url", required: true

    # This represents the ip address of the device sending the secondary
    # multicast stream.
    member secondary_source_ip : ::String, "secondarySourceIp"

    # This represents the customer's secondary source URL where the
    # redundant multicast stream (SMPTE 2022-7) is pulled from.
    member secondary_url : ::String, "secondaryUrl"

    define_shape_methods
  end

  # Pair of multicast url and source ip address (optional) that make up a
  # multicast source.
  class MulticastSourceCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This represents the ip address of the device sending the multicast
    # stream.
    member source_ip : ::String, "sourceIp"

    # **Required.**
    # This represents the customer's source URL where multicast stream is
    # pulled from.
    member url : ::String, "url", required: true

    # This represents the ip address of the device sending the secondary
    # multicast stream.
    member secondary_source_ip : ::String, "secondarySourceIp"

    # This represents the customer's secondary source URL where the
    # redundant multicast stream (SMPTE 2022-7) is pulled from.
    member secondary_url : ::String, "secondaryUrl"

    define_shape_methods
  end

  # Pair of multicast url and source ip address (optional) that make up a
  # multicast source.
  class MulticastSourceUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This represents the ip address of the device sending the multicast
    # stream.
    member source_ip : ::String, "sourceIp"

    # **Required.**
    # This represents the customer's source URL where multicast stream is
    # pulled from.
    member url : ::String, "url", required: true

    # This represents the ip address of the device sending the secondary
    # multicast stream.
    member secondary_source_ip : ::String, "secondarySourceIp"

    # This represents the customer's secondary source URL where the
    # redundant multicast stream (SMPTE 2022-7) is pulled from.
    member secondary_url : ::String, "secondaryUrl"

    define_shape_methods
  end

  # The multiplex object.
  class Multiplex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the multiplex.
    member arn : ::String, "arn"

    # A list of availability zones for the multiplex.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of the multiplex output destinations.
    member destinations : ::Array(AWS::MediaLive::MultiplexOutputDestination), "destinations"

    # The unique id of the multiplex.
    member id : ::String, "id"

    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings"

    # The name of the multiplex.
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The number of programs in the multiplex.
    member program_count : ::Int32, "programCount"

    # The current state of the multiplex.
    member state : (AWS::MediaLive::MultiplexState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # An alert on a multiplex
  class MultiplexAlert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the alert
    member alert_type : ::String, "alertType"

    # The time when the alert was cleared
    member cleared_timestamp : ::Time, "clearedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The unique ID for this alert instance
    member id : ::String, "id"

    # The user facing alert message which can have more context
    member message : ::String, "message"

    # The ID of the pipeline this alert is associated with
    member pipeline_id : ::String, "pipelineId"

    # The time when the alert was set
    member set_timestamp : ::Time, "setTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The state of the alert
    member state : (AWS::MediaLive::MultiplexAlertState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexAlertState

    define_shape_methods
  end

  # The possible states of a multiplex alert. SET - The alert is actively
  # happening. CLEARED - The alert is no longer happening.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MultiplexAlertState, MultiplexAlertState,
    {Set, "SET", ""},
    {Cleared, "CLEARED", ""},
  )

  # Multiplex Container Settings
  class MultiplexContainerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member multiplex_m2ts_settings : AWS::MediaLive::MultiplexM2tsSettings, "multiplexM2tsSettings"

    define_shape_methods
  end

  # Multiplex Group Settings
  class MultiplexGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Multiplex M2ts Settings
  class MultiplexM2tsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When set to drop, output audio streams will be removed from the
    # program if the selected input audio stream is removed from the input.
    # This allows the output audio configuration to dynamically change based
    # on input configuration. If this is set to encodeSilence, all output
    # audio streams will output encoded silence when not connected to an
    # active input stream.
    member absent_input_audio_behavior : (AWS::MediaLive::M2tsAbsentInputAudioBehavior | ::String), "absentInputAudioBehavior", converter: AWS::MediaLive::Converters::M2tsAbsentInputAudioBehavior

    # When set to enabled, uses ARIB-compliant field muxing and removes
    # video descriptor.
    member arib : (AWS::MediaLive::M2tsArib | ::String), "arib", converter: AWS::MediaLive::Converters::M2tsArib

    # When set to dvb, uses DVB buffer model for Dolby Digital audio. When
    # set to atsc, the ATSC model is used.
    member audio_buffer_model : (AWS::MediaLive::M2tsAudioBufferModel | ::String), "audioBufferModel", converter: AWS::MediaLive::Converters::M2tsAudioBufferModel

    # The number of audio frames to insert for each PES packet.
    member audio_frames_per_pes : ::Int32, "audioFramesPerPes"

    # When set to atsc, uses stream type = 0x81 for AC3 and stream type =
    # 0x87 for EAC3. When set to dvb, uses stream type = 0x06.
    member audio_stream_type : (AWS::MediaLive::M2tsAudioStreamType | ::String), "audioStreamType", converter: AWS::MediaLive::Converters::M2tsAudioStreamType

    # When set to enabled, generates captionServiceDescriptor in PMT.
    member cc_descriptor : (AWS::MediaLive::M2tsCcDescriptor | ::String), "ccDescriptor", converter: AWS::MediaLive::Converters::M2tsCcDescriptor

    # If set to passthrough, passes any EBIF data from the input source to
    # this output.
    member ebif : (AWS::MediaLive::M2tsEbifControl | ::String), "ebif", converter: AWS::MediaLive::Converters::M2tsEbifControl

    # Include or exclude the ES Rate field in the PES header.
    member es_rate_in_pes : (AWS::MediaLive::M2tsEsRateInPes | ::String), "esRateInPes", converter: AWS::MediaLive::Converters::M2tsEsRateInPes

    # If set to passthrough, passes any KLV data from the input source to
    # this output.
    member klv : (AWS::MediaLive::M2tsKlv | ::String), "klv", converter: AWS::MediaLive::Converters::M2tsKlv

    # If set to passthrough, Nielsen inaudible tones for media tracking will
    # be detected in the input audio and an equivalent ID3 tag will be
    # inserted in the output.
    member nielsen_id3_behavior : (AWS::MediaLive::M2tsNielsenId3Behavior | ::String), "nielsenId3Behavior", converter: AWS::MediaLive::Converters::M2tsNielsenId3Behavior

    # When set to pcrEveryPesPacket, a Program Clock Reference value is
    # inserted for every Packetized Elementary Stream (PES) header. This
    # parameter is effective only when the PCR PID is the same as the video
    # or audio elementary stream.
    member pcr_control : (AWS::MediaLive::M2tsPcrControl | ::String), "pcrControl", converter: AWS::MediaLive::Converters::M2tsPcrControl

    # Maximum time in milliseconds between Program Clock Reference (PCRs)
    # inserted into the transport stream.
    member pcr_period : ::Int32, "pcrPeriod"

    # SCTE-35 control. Option "none" indicates that a SCTE-35 marker will
    # not be inserted, nor will an IDR be inserted at the SCTE-35 cue point,
    # nor will the segment be segmented. Option "scte35WithoutIdr" indicates
    # that a SCTE-35 marker will be inserted to indicate the cue point, but
    # MediaLive will not insert an IDR on that frame nor will it introduce a
    # new segment boundary there if it wasn't already going to be one (this
    # option is required for use with downstream multiview bitstream
    # stitching workflows). Option "passthrough" indicates that a SCTE-35
    # marker will be inserted to indicate the cue point, and an IDR will be
    # inserted on that frame, and MediaLive itself will introduce a new
    # segment boundary there.
    member scte35_control : (AWS::MediaLive::M2tsScte35Control | ::String), "scte35Control", converter: AWS::MediaLive::Converters::M2tsScte35Control

    # Defines the amount SCTE-35 preroll will be increased (in milliseconds)
    # on the output. Preroll is the amount of time between the presence of a
    # SCTE-35 indication in a transport stream and the PTS of the video
    # frame it references. Zero means don't add pullup (it doesn't mean set
    # the preroll to zero). Negative pullup is not supported, which means
    # that you can't make the preroll shorter. Be aware that latency in the
    # output will increase by the pullup amount.
    member scte35_preroll_pullup_milliseconds : ::Float64, "scte35PrerollPullupMilliseconds", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Multiplex MediaConnect output destination settings.
  class MultiplexMediaConnectOutputDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MediaConnect entitlement ARN available as a Flow source.
    member entitlement_arn : ::String, "entitlementArn"

    define_shape_methods
  end

  # Multiplex output destination settings
  class MultiplexOutputDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Multiplex MediaConnect output destination settings.
    member media_connect_settings : AWS::MediaLive::MultiplexMediaConnectOutputDestinationSettings, "mediaConnectSettings"

    define_shape_methods
  end

  # Multiplex Output Settings
  class MultiplexOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Destination is a Multiplex.
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    member container_settings : AWS::MediaLive::MultiplexContainerSettings, "containerSettings"

    define_shape_methods
  end

  # The multiplex program object.
  class MultiplexProgram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MediaLive channel associated with the program.
    member channel_id : ::String, "channelId"

    # The settings for this multiplex program.
    member multiplex_program_settings : AWS::MediaLive::MultiplexProgramSettings, "multiplexProgramSettings"

    # The packet identifier map for this multiplex program.
    member packet_identifiers_map : AWS::MediaLive::MultiplexProgramPacketIdentifiersMap, "packetIdentifiersMap"

    # Contains information about the current sources for the specified
    # program in the specified multiplex. Keep in mind that each multiplex
    # pipeline connects to both pipelines in a given source channel (the
    # channel identified by the program). But only one of those channel
    # pipelines is ever active at one time.
    member pipeline_details : ::Array(AWS::MediaLive::MultiplexProgramPipelineDetail), "pipelineDetails"

    # The name of the multiplex program.
    member program_name : ::String, "programName"

    define_shape_methods
  end

  # Multiplex Program Input Destination Settings for outputting a Channel to
  # a Multiplex
  class MultiplexProgramChannelDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Multiplex that the encoder is providing output to. You
    # do not need to specify the individual inputs to the Multiplex;
    # MediaLive will handle the connection of the two MediaLive pipelines to
    # the two Multiplex instances. The Multiplex must be in the same region
    # as the Channel.
    member multiplex_id : ::String, "multiplexId"

    # The program name of the Multiplex program that the encoder is
    # providing output to.
    member program_name : ::String, "programName"

    define_shape_methods
  end

  # Packet identifiers map for a given Multiplex program.
  class MultiplexProgramPacketIdentifiersMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member audio_pids : ::Array(::Int32), "audioPids"

    member dvb_sub_pids : ::Array(::Int32), "dvbSubPids"

    member dvb_teletext_pid : ::Int32, "dvbTeletextPid"

    member etv_platform_pid : ::Int32, "etvPlatformPid"

    member etv_signal_pid : ::Int32, "etvSignalPid"

    member klv_data_pids : ::Array(::Int32), "klvDataPids"

    member pcr_pid : ::Int32, "pcrPid"

    member pmt_pid : ::Int32, "pmtPid"

    member private_metadata_pid : ::Int32, "privateMetadataPid"

    member scte27_pids : ::Array(::Int32), "scte27Pids"

    member scte35_pid : ::Int32, "scte35Pid"

    member timed_metadata_pid : ::Int32, "timedMetadataPid"

    member video_pid : ::Int32, "videoPid"

    member arib_captions_pid : ::Int32, "aribCaptionsPid"

    member dvb_teletext_pids : ::Array(::Int32), "dvbTeletextPids"

    member ecm_pid : ::Int32, "ecmPid"

    member smpte2038_pid : ::Int32, "smpte2038Pid"

    define_shape_methods
  end

  # The current source for one of the pipelines in the multiplex.
  class MultiplexProgramPipelineDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies the channel pipeline that is currently active for the
    # pipeline (identified by PipelineId) in the multiplex.
    member active_channel_pipeline : ::String, "activeChannelPipeline"

    # Identifies a specific pipeline in the multiplex.
    member pipeline_id : ::String, "pipelineId"

    define_shape_methods
  end

  # Transport stream service descriptor configuration for the Multiplex
  # program.
  class MultiplexProgramServiceDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the provider.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # Name of the service.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  # Multiplex Program settings configuration.
  class MultiplexProgramSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates which pipeline is preferred by the multiplex for program
    # ingest.
    member preferred_channel_pipeline : (AWS::MediaLive::PreferredChannelPipeline | ::String), "preferredChannelPipeline", converter: AWS::MediaLive::Converters::PreferredChannelPipeline

    # **Required.**
    # Unique program number.
    member program_number : ::Int32, "programNumber", required: true

    # Transport stream service descriptor configuration for the Multiplex
    # program.
    member service_descriptor : AWS::MediaLive::MultiplexProgramServiceDescriptor, "serviceDescriptor"

    # Program video settings configuration.
    member video_settings : AWS::MediaLive::MultiplexVideoSettings, "videoSettings"

    define_shape_methods
  end

  # Placeholder documentation for MultiplexProgramSummary
  class MultiplexProgramSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MediaLive Channel associated with the program.
    member channel_id : ::String, "channelId"

    # The name of the multiplex program.
    member program_name : ::String, "programName"

    define_shape_methods
  end

  # Contains configuration for a Multiplex event
  class MultiplexSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum video buffer delay in milliseconds.
    member maximum_video_buffer_delay_milliseconds : ::Int32, "maximumVideoBufferDelayMilliseconds"

    # **Required.**
    # Transport stream bit rate.
    member transport_stream_bitrate : ::Int32, "transportStreamBitrate", required: true

    # **Required.**
    # Transport stream ID.
    member transport_stream_id : ::Int32, "transportStreamId", required: true

    # Transport stream reserved bit rate.
    member transport_stream_reserved_bitrate : ::Int32, "transportStreamReservedBitrate"

    define_shape_methods
  end

  # Contains summary configuration for a Multiplex event.
  class MultiplexSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Transport stream bit rate.
    member transport_stream_bitrate : ::Int32, "transportStreamBitrate"

    define_shape_methods
  end

  # The current state of the multiplex.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::MultiplexState, MultiplexState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Idle, "IDLE", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Recovering, "RECOVERING", ""},
    {Stopping, "STOPPING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Statmux rate control settings
  class MultiplexStatmuxVideoSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum statmux bitrate.
    member maximum_bitrate : ::Int32, "maximumBitrate"

    # Minimum statmux bitrate.
    member minimum_bitrate : ::Int32, "minimumBitrate"

    # The purpose of the priority is to use a combination of the\nmultiplex
    # rate control algorithm and the QVBR capability of the\nencoder to
    # prioritize the video quality of some channels in a\nmultiplex over
    # others. Channels that have a higher priority will\nget higher video
    # quality at the expense of the video quality of\nother channels in the
    # multiplex with lower priority.
    member priority : ::Int32, "priority"

    define_shape_methods
  end

  # Placeholder documentation for MultiplexSummary
  class MultiplexSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the multiplex.
    member arn : ::String, "arn"

    # A list of availability zones for the multiplex.
    member availability_zones : ::Array(::String), "availabilityZones"

    # The unique id of the multiplex.
    member id : ::String, "id"

    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettingsSummary, "multiplexSettings"

    # The name of the multiplex.
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The number of programs in the multiplex.
    member program_count : ::Int32, "programCount"

    # The current state of the multiplex.
    member state : (AWS::MediaLive::MultiplexState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The video configuration for each program in a multiplex.
  class MultiplexVideoSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The constant bitrate configuration for the video encode. When this
    # field is defined, StatmuxSettings must be undefined.
    member constant_bitrate : ::Int32, "constantBitrate"

    # Statmux rate control settings. When this field is defined,
    # ConstantBitrate must be undefined.
    member statmux_settings : AWS::MediaLive::MultiplexStatmuxVideoSettings, "statmuxSettings"

    define_shape_methods
  end

  # Network Input Server Validation
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NetworkInputServerValidation, NetworkInputServerValidation,
    {CheckCryptographyAndValidateName, "CHECK_CRYPTOGRAPHY_AND_VALIDATE_NAME", ""},
    {CheckCryptographyOnly, "CHECK_CRYPTOGRAPHY_ONLY", ""},
  )

  # Network source to transcode. Must be accessible to the Elemental Live
  # node that is running the live event through a network connection.
  class NetworkInputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies HLS input settings when the uri is for a HLS manifest.
    member hls_input_settings : AWS::MediaLive::HlsInputSettings, "hlsInputSettings"

    # Check HTTPS server certificates. When set to checkCryptographyOnly,
    # cryptography in the certificate will be checked, but not the server's
    # name. Certain subdomains (notably S3 buckets that use dots in the
    # bucket name) do not strictly match the corresponding certificate's
    # wildcard pattern and would otherwise cause the event to error. This
    # setting is ignored for protocols that do not use https.
    member server_validation : (AWS::MediaLive::NetworkInputServerValidation | ::String), "serverValidation", converter: AWS::MediaLive::Converters::NetworkInputServerValidation

    # Specifies multicast input settings when the uri is for a multicast
    # event.
    member multicast_input_settings : AWS::MediaLive::MulticastInputSettings, "multicastInputSettings"

    define_shape_methods
  end

  # Used in NodeInterfaceMapping and NodeInterfaceMappingCreateRequest
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NetworkInterfaceMode, NetworkInterfaceMode,
    {Nat, "NAT", ""},
    {Bridge, "BRIDGE", ""},
  )

  # Used in DescribeNetworkResult, DescribeNetworkSummary,
  # UpdateNetworkResult.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NetworkState, NetworkState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Idle, "IDLE", ""},
    {InUse, "IN_USE", ""},
    {Updating, "UPDATING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Nielsen CBET
  class NielsenCBET
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enter the CBET check digits to use in the watermark.
    member cbet_check_digit_string : ::String, "cbetCheckDigitString", required: true

    # **Required.**
    # Determines the method of CBET insertion mode when prior encoding is
    # detected on the same layer.
    member cbet_stepaside : (AWS::MediaLive::NielsenWatermarksCbetStepaside | ::String), "cbetStepaside", converter: AWS::MediaLive::Converters::NielsenWatermarksCbetStepaside, required: true

    # **Required.**
    # Enter the CBET Source ID (CSID) to use in the watermark
    member csid : ::String, "csid", required: true

    define_shape_methods
  end

  # Nielsen Configuration
  class NielsenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enter the Distributor ID assigned to your organization by Nielsen.
    member distributor_id : ::String, "distributorId"

    # Enables Nielsen PCM to ID3 tagging
    member nielsen_pcm_to_id3_tagging : (AWS::MediaLive::NielsenPcmToId3TaggingState | ::String), "nielsenPcmToId3Tagging", converter: AWS::MediaLive::Converters::NielsenPcmToId3TaggingState

    define_shape_methods
  end

  # Nielsen Naes Ii Nw
  class NielsenNaesIiNw
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enter the check digit string for the watermark
    member check_digit_string : ::String, "checkDigitString", required: true

    # **Required.**
    # Enter the Nielsen Source ID (SID) to include in the watermark
    member sid : ::Float64, "sid", converter: AWS::JSON::Float64Converter, required: true

    # Choose the timezone for the time stamps in the watermark. If not
    # provided, the timestamps will be in Coordinated Universal Time (UTC)
    member timezone : (AWS::MediaLive::NielsenWatermarkTimezones | ::String), "timezone", converter: AWS::MediaLive::Converters::NielsenWatermarkTimezones

    define_shape_methods
  end

  # Nielsen Nw Only
  class NielsenNwOnly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enter the check digit string for the watermark
    member check_digit_string : ::String, "checkDigitString", required: true

    # **Required.**
    # Enter the Nielsen Source ID (SID) to include in the watermark
    member sid : ::Float64, "sid", converter: AWS::JSON::Float64Converter, required: true

    # Choose the timezone for the time stamps in the watermark. If not
    # provided, the timestamps will be in Coordinated Universal Time (UTC)
    member timezone : (AWS::MediaLive::NielsenWatermarkTimezones | ::String), "timezone", converter: AWS::MediaLive::Converters::NielsenWatermarkTimezones

    define_shape_methods
  end

  # State of Nielsen PCM to ID3 tagging
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NielsenPcmToId3TaggingState, NielsenPcmToId3TaggingState,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Nielsen Watermark Timezones
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NielsenWatermarkTimezones, NielsenWatermarkTimezones,
    {AmericaPuertoRico, "AMERICA_PUERTO_RICO", ""},
    {UsAlaska, "US_ALASKA", ""},
    {UsArizona, "US_ARIZONA", ""},
    {UsCentral, "US_CENTRAL", ""},
    {UsEastern, "US_EASTERN", ""},
    {UsHawaii, "US_HAWAII", ""},
    {UsMountain, "US_MOUNTAIN", ""},
    {UsPacific, "US_PACIFIC", ""},
    {UsSamoa, "US_SAMOA", ""},
    {Utc, "UTC", ""},
  )

  # Nielsen Watermarks Cbet Stepaside
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NielsenWatermarksCbetStepaside, NielsenWatermarksCbetStepaside,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Nielsen Watermarks Distribution Types
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NielsenWatermarksDistributionTypes, NielsenWatermarksDistributionTypes,
    {FinalDistributor, "FINAL_DISTRIBUTOR", ""},
    {ProgramContent, "PROGRAM_CONTENT", ""},
  )

  # Nielsen Watermarks Settings
  class NielsenWatermarksSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Complete these fields only if you want to insert watermarks of type
    # Nielsen CBET
    member nielsen_cbet_settings : AWS::MediaLive::NielsenCBET, "nielsenCbetSettings"

    # Choose the distribution types that you want to assign to the watermarks:
    # - PROGRAM_CONTENT
    # - FINAL_DISTRIBUTOR
    member nielsen_distribution_type : (AWS::MediaLive::NielsenWatermarksDistributionTypes | ::String), "nielsenDistributionType", converter: AWS::MediaLive::Converters::NielsenWatermarksDistributionTypes

    # Complete these fields only if you want to insert watermarks of type
    # Nielsen NAES II (N2) and Nielsen NAES VI (NW).
    member nielsen_naes_ii_nw_settings : AWS::MediaLive::NielsenNaesIiNw, "nielsenNaesIiNwSettings"

    # Complete these fields only if you want to insert watermarks of type
    # Nielsen NAES VI (NW) only, without inserting NAES II (N2) watermarks.
    member nielsen_nw_only_settings : AWS::MediaLive::NielsenNwOnly, "nielsenNwOnlySettings"

    define_shape_methods
  end

  # Used in DescribeNodeSummary.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NodeConnectionState, NodeConnectionState,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
  )

  # A mapping that's used to pair a logical network interface name on a Node
  # with the physical interface name exposed in the operating system.
  class NodeInterfaceMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A uniform logical interface name to address in a MediaLive channel
    # configuration.
    member logical_interface_name : ::String, "logicalInterfaceName"

    member network_interface_mode : (AWS::MediaLive::NetworkInterfaceMode | ::String), "networkInterfaceMode", converter: AWS::MediaLive::Converters::NetworkInterfaceMode

    # The name of the physical interface on the hardware that will be
    # running Elemental anywhere.
    member physical_interface_name : ::String, "physicalInterfaceName"

    # The IP addresses associated with the physical interface on the node
    # hardware.
    member physical_interface_ip_addresses : ::Array(::String), "physicalInterfaceIpAddresses"

    define_shape_methods
  end

  # Used in CreateNodeRequest.
  class NodeInterfaceMappingCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify one of the logicalInterfaceNames that you created in the
    # Cluster that this node belongs to. For example, my-Inputs-Interface.
    member logical_interface_name : ::String, "logicalInterfaceName"

    # The style of the network -- NAT or BRIDGE.
    member network_interface_mode : (AWS::MediaLive::NetworkInterfaceMode | ::String), "networkInterfaceMode", converter: AWS::MediaLive::Converters::NetworkInterfaceMode

    # Specify the physical name that corresponds to the logicalInterfaceName
    # that you specified in this interface mapping. For example, Eth1 or
    # ENO1234EXAMPLE.
    member physical_interface_name : ::String, "physicalInterfaceName"

    define_shape_methods
  end

  # Used in CreateNodeRequest, CreateNodeRegistrationScriptRequest,
  # DescribeNodeResult, DescribeNodeSummary, UpdateNodeRequest.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NodeRole, NodeRole,
    {Backup, "BACKUP", ""},
    {Active, "ACTIVE", ""},
  )

  # Used in DescribeNodeSummary.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::NodeState, NodeState,
    {Created, "CREATED", ""},
    {Registering, "REGISTERING", ""},
    {ReadyToActivate, "READY_TO_ACTIVATE", ""},
    {RegistrationFailed, "REGISTRATION_FAILED", ""},
    {ActivationFailed, "ACTIVATION_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Ready, "READY", ""},
    {InUse, "IN_USE", ""},
    {Deregistering, "DEREGISTERING", ""},
    {Draining, "DRAINING", ""},
    {DeregistrationFailed, "DEREGISTRATION_FAILED", ""},
    {Deregistered, "DEREGISTERED", ""},
  )

  # Explicitly disables the video filter. This is the customer opt-out: a
  # video description set to "none" never has a filter applied and is never
  # overridden by the system-managed "auto" default.
  #
  # Carries no body (extends EmptySettings, which sets additionalProperties:
  # false), mirroring the ColorSpacePassthroughSettings empty-settings
  # pattern.
  class NoneFilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for NotFoundException
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Reserved resources available for purchase
  class Offering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique offering ARN, e.g.
    # 'arn:aws:medialive:us-west-2:123456789012:offering:87654321'
    member arn : ::String, "arn"

    # Currency code for usagePrice and fixedPrice in ISO-4217 format, e.g.
    # 'USD'
    member currency_code : ::String, "currencyCode"

    # Lease duration, e.g. '12'
    member duration : ::Int32, "duration"

    # Units for duration, e.g. 'MONTHS'
    member duration_units : (AWS::MediaLive::OfferingDurationUnits | ::String), "durationUnits", converter: AWS::MediaLive::Converters::OfferingDurationUnits

    # One-time charge for each reserved resource, e.g. '0.0' for a
    # NO_UPFRONT offering
    member fixed_price : ::Float64, "fixedPrice", converter: AWS::JSON::Float64Converter

    # Offering description, e.g. 'HD AVC output at 10-20 Mbps, 30 fps, and
    # standard VQ in US West (Oregon)'
    member offering_description : ::String, "offeringDescription"

    # Unique offering ID, e.g. '87654321'
    member offering_id : ::String, "offeringId"

    # Offering type, e.g. 'NO_UPFRONT'
    member offering_type : (AWS::MediaLive::OfferingType | ::String), "offeringType", converter: AWS::MediaLive::Converters::OfferingType

    # AWS region, e.g. 'us-west-2'
    member region : ::String, "region"

    # Resource configuration details
    member resource_specification : AWS::MediaLive::ReservationResourceSpecification, "resourceSpecification"

    # Recurring usage charge for each reserved resource, e.g. '157.0'
    member usage_price : ::Float64, "usagePrice", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Units for duration, e.g. 'MONTHS'
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::OfferingDurationUnits, OfferingDurationUnits,
    {Months, "MONTHS", ""},
  )

  # Offering type, e.g. 'NO_UPFRONT'
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::OfferingType, OfferingType,
    {NoUpfront, "NO_UPFRONT", ""},
  )

  # Output settings. There can be multiple outputs within a group.
  class Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The names of the AudioDescriptions used as audio sources for this
    # output.
    member audio_description_names : ::Array(::String), "audioDescriptionNames"

    # The names of the CaptionDescriptions used as caption sources for this
    # output.
    member caption_description_names : ::Array(::String), "captionDescriptionNames"

    # The name used to identify an output.
    member output_name : ::String, "outputName"

    # **Required.**
    # Output type-specific settings.
    member output_settings : AWS::MediaLive::OutputSettings, "outputSettings", required: true

    # The name of the VideoDescription used as the source for this output.
    member video_description_name : ::String, "videoDescriptionName"

    define_shape_methods
  end

  # Placeholder documentation for OutputDestination
  class OutputDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # User-specified id. This is used in an output group or an output.
    member id : ::String, "id"

    # Destination settings for a MediaPackage output; one destination for
    # both encoders.
    member media_package_settings : ::Array(AWS::MediaLive::MediaPackageOutputDestinationSettings), "mediaPackageSettings"

    # Destination settings for a Multiplex output; one destination for both
    # encoders.
    member multiplex_settings : AWS::MediaLive::MultiplexProgramChannelDestinationSettings, "multiplexSettings"

    # Destination settings for a standard output; one destination for each
    # redundant encoder.
    member settings : ::Array(AWS::MediaLive::OutputDestinationSettings), "settings"

    # SRT settings for an SRT output; one destination for each redundant
    # encoder.
    member srt_settings : ::Array(AWS::MediaLive::SrtOutputDestinationSettings), "srtSettings"

    # Optional assignment of an output to a logical interface on the Node.
    # Only applies to on premises channels.
    member logical_interface_names : ::Array(::String), "logicalInterfaceNames"

    # Destination settings for a MediaConnect Router output; one destination
    # for each redundant encoder.
    member media_connect_router_settings : ::Array(AWS::MediaLive::MediaConnectRouterOutputDestinationSettings), "mediaConnectRouterSettings"

    define_shape_methods
  end

  # Placeholder documentation for OutputDestinationSettings
  class OutputDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # key used to extract the password from EC2 Parameter store
    member password_param : ::String, "passwordParam"

    # Stream name for RTMP destinations (URLs of type rtmp://)
    member stream_name : ::String, "streamName"

    # A URL specifying a destination
    member url : ::String, "url"

    # username for destination
    member username : ::String, "username"

    # Specifies the source IP address for outbound multicast packets.
    member virtual_source_address : ::String, "virtualSourceAddress"

    define_shape_methods
  end

  # Output groups for this Live Event. Output groups contain information
  # about where streams should be distributed.
  class OutputGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Custom output group name optionally defined by the user.
    member name : ::String, "name"

    # **Required.**
    # Settings associated with the output group.
    member output_group_settings : AWS::MediaLive::OutputGroupSettings, "outputGroupSettings", required: true

    # **Required.**
    member outputs : ::Array(AWS::MediaLive::Output), "outputs", required: true

    define_shape_methods
  end

  # Output Group Settings
  class OutputGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member archive_group_settings : AWS::MediaLive::ArchiveGroupSettings, "archiveGroupSettings"

    member frame_capture_group_settings : AWS::MediaLive::FrameCaptureGroupSettings, "frameCaptureGroupSettings"

    member hls_group_settings : AWS::MediaLive::HlsGroupSettings, "hlsGroupSettings"

    member media_package_group_settings : AWS::MediaLive::MediaPackageGroupSettings, "mediaPackageGroupSettings"

    member ms_smooth_group_settings : AWS::MediaLive::MsSmoothGroupSettings, "msSmoothGroupSettings"

    member multiplex_group_settings : AWS::MediaLive::MultiplexGroupSettings, "multiplexGroupSettings"

    member rtmp_group_settings : AWS::MediaLive::RtmpGroupSettings, "rtmpGroupSettings"

    member udp_group_settings : AWS::MediaLive::UdpGroupSettings, "udpGroupSettings"

    member cmaf_ingest_group_settings : AWS::MediaLive::CmafIngestGroupSettings, "cmafIngestGroupSettings"

    member srt_group_settings : AWS::MediaLive::SrtGroupSettings, "srtGroupSettings"

    member media_connect_router_group_settings : AWS::MediaLive::MediaConnectRouterGroupSettings, "mediaConnectRouterGroupSettings"

    define_shape_methods
  end

  # Reference to an OutputDestination ID defined in the channel
  class OutputLocationRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member destination_ref_id : ::String, "destinationRefId"

    define_shape_methods
  end

  # Output Locking Settings
  class OutputLockingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member epoch_locking_settings : AWS::MediaLive::EpochLockingSettings, "epochLockingSettings"

    member pipeline_locking_settings : AWS::MediaLive::PipelineLockingSettings, "pipelineLockingSettings"

    member disabled_locking_settings : AWS::MediaLive::DisabledLockingSettings, "disabledLockingSettings"

    define_shape_methods
  end

  # Output Settings
  class OutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member archive_output_settings : AWS::MediaLive::ArchiveOutputSettings, "archiveOutputSettings"

    member frame_capture_output_settings : AWS::MediaLive::FrameCaptureOutputSettings, "frameCaptureOutputSettings"

    member hls_output_settings : AWS::MediaLive::HlsOutputSettings, "hlsOutputSettings"

    member media_package_output_settings : AWS::MediaLive::MediaPackageOutputSettings, "mediaPackageOutputSettings"

    member ms_smooth_output_settings : AWS::MediaLive::MsSmoothOutputSettings, "msSmoothOutputSettings"

    member multiplex_output_settings : AWS::MediaLive::MultiplexOutputSettings, "multiplexOutputSettings"

    member rtmp_output_settings : AWS::MediaLive::RtmpOutputSettings, "rtmpOutputSettings"

    member udp_output_settings : AWS::MediaLive::UdpOutputSettings, "udpOutputSettings"

    member cmaf_ingest_output_settings : AWS::MediaLive::CmafIngestOutputSettings, "cmafIngestOutputSettings"

    member srt_output_settings : AWS::MediaLive::SrtOutputSettings, "srtOutputSettings"

    member media_connect_router_output_settings : AWS::MediaLive::MediaConnectRouterOutputSettings, "mediaConnectRouterOutputSettings"

    define_shape_methods
  end

  # Output Usage
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::OutputUsage, OutputUsage,
    {MultiviewEqualSizeView, "MULTIVIEW_EQUAL_SIZE_VIEW", ""},
    {MultiviewPrimaryView, "MULTIVIEW_PRIMARY_VIEW", ""},
    {MultiviewSecondaryView, "MULTIVIEW_SECONDARY_VIEW", ""},
  )

  # Pass Through Settings
  class PassThroughSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Settings for the action to set pause state of a channel.
  class PauseStateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member pipelines : ::Array(AWS::MediaLive::PipelinePauseStateSettings), "pipelines"

    define_shape_methods
  end

  # Perceptual Filter Settings
  class PerceptualFilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Selects the perceptual noise filter strength. Strength 1 (perceptual
    # lite) is the recommended default and adds approximately 30% of an AVC
    # encode of compute on the highest rendition. Strength 2 adds
    # approximately 60% of an AVC encode of compute and can introduce slight
    # softening on noisy content.
    member strength : (AWS::MediaLive::PerceptualFilterStrength | ::String), "strength", converter: AWS::MediaLive::Converters::PerceptualFilterStrength, required: true

    define_shape_methods
  end

  # Perceptual Filter Strength
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::PerceptualFilterStrength, PerceptualFilterStrength,
    {Strength1, "STRENGTH_1", ""},
    {Strength2, "STRENGTH_2", ""},
  )

  # Runtime details of a pipeline when a channel is running.
  class PipelineDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the active input attachment currently being ingested by
    # this pipeline.
    member active_input_attachment_name : ::String, "activeInputAttachmentName"

    # The name of the input switch schedule action that occurred most
    # recently and that resulted in the switch to the current input
    # attachment for this pipeline.
    member active_input_switch_action_name : ::String, "activeInputSwitchActionName"

    # The name of the motion graphics activate action that occurred most
    # recently and that resulted in the current graphics URI for this
    # pipeline.
    member active_motion_graphics_action_name : ::String, "activeMotionGraphicsActionName"

    # The current URI being used for HTML5 motion graphics for this
    # pipeline.
    member active_motion_graphics_uri : ::String, "activeMotionGraphicsUri"

    # Pipeline ID
    member pipeline_id : ::String, "pipelineId"

    # Current engine version of the encoder for this pipeline.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # A map of output names to the MediaConnect Router connection for this
    # pipeline. Only present for channels with MediaConnect Router outputs.
    member media_connect_router_output_connection_map : ::Hash(::String, AWS::MediaLive::MediaConnectRouterOutputConnection), "mediaConnectRouterOutputConnectionMap"

    define_shape_methods
  end

  # Pipeline ID
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::PipelineId, PipelineId,
    {Pipeline0, "PIPELINE_0", ""},
    {Pipeline1, "PIPELINE_1", ""},
  )

  # Pipeline Locking Method
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::PipelineLockingMethod, PipelineLockingMethod,
    {SourceTimecode, "SOURCE_TIMECODE", ""},
    {VideoAlignment, "VIDEO_ALIGNMENT", ""},
  )

  # Pipeline Locking Settings
  class PipelineLockingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The method to use to lock the video frames in the pipelines.
    # sourceTimecode (default): Use the timecode in the source.
    # videoAlignment: Lock frames that the encoder identifies as having
    # matching content. If videoAlignment is selected, existing timecodes
    # will not be used for any locking decisions.
    member pipeline_locking_method : (AWS::MediaLive::PipelineLockingMethod | ::String), "pipelineLockingMethod", converter: AWS::MediaLive::Converters::PipelineLockingMethod

    # Optional. Only applies to CMAF Ingest Output Group and MediaPackage V2
    # Output Group Only. Enter a value here to use a custom epoch, instead
    # of the standard epoch (which started at 1970-01-01T00:00:00 UTC).
    # Specify the start time of the custom epoch, in YYYY-MM-DDTHH:MM:SS in
    # UTC. The time must be 2000-01-01T00:00:00 or later. Always set the
    # MM:SS portion to 00:00.
    member custom_epoch : ::String, "customEpoch"

    define_shape_methods
  end

  # Settings for pausing a pipeline.
  class PipelinePauseStateSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Pipeline ID to pause ("PIPELINE_0" or "PIPELINE_1").
    member pipeline_id : (AWS::MediaLive::PipelineId | ::String), "pipelineId", converter: AWS::MediaLive::Converters::PipelineId, required: true

    define_shape_methods
  end

  # Indicates which pipeline is preferred by the multiplex for program
  # ingest. If set to \"PIPELINE_0\" or \"PIPELINE_1\" and an unhealthy
  # ingest causes the multiplex to switch to the non-preferred pipeline, it
  # will switch back once that ingest is healthy again. If set to
  # \"CURRENTLY_ACTIVE\", it will not switch back to the other pipeline
  # based on it recovering to a healthy state, it will only switch if the
  # active pipeline becomes unhealthy.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::PreferredChannelPipeline, PreferredChannelPipeline,
    {CurrentlyActive, "CURRENTLY_ACTIVE", ""},
    {Pipeline0, "PIPELINE_0", ""},
    {Pipeline1, "PIPELINE_1", ""},
  )

  # Settings for a primary (leader) channel in a linked pair
  class PrimaryChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies this as a primary channel
    member linked_channel_type : (AWS::MediaLive::LinkedChannelType | ::String), "linkedChannelType", converter: AWS::MediaLive::Converters::LinkedChannelType

    define_shape_methods
  end

  # Placeholder documentation for PurchaseOfferingRequest
  class PurchaseOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Number of resources
    member count : ::Int32, "count", required: true

    # Name for the new reservation
    member name : ::String, "name"

    # **Required.**
    # Offering to purchase, e.g. '87654321'
    member offering_id : ::String, "OfferingId", ignore_serialize: true, required: true, http: {location: :label, wire: "OfferingId"}

    # Renewal settings for the reservation
    member renewal_settings : AWS::MediaLive::RenewalSettings, "renewalSettings"

    # Unique request ID to be specified. This is needed to prevent retries
    # from creating multiple resources.
    member request_id : ::String, "requestId"

    # Requested reservation start time (UTC) in ISO-8601 format. The
    # specified time must be between the first day of the current month and
    # one year from now. If no value is given, the default is now.
    member start : ::String, "start"

    # A collection of key-value pairs
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Placeholder documentation for PurchaseOfferingResponse
  class PurchaseOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member reservation : AWS::MediaLive::Reservation, "reservation"

    define_shape_methods
  end

  # Raw Settings
  class RawSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Whether or not to force reboot the input device.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::RebootInputDeviceForce, RebootInputDeviceForce,
    {No, "NO", ""},
    {Yes, "YES", ""},
  )

  # A request to reboot an AWS Elemental device.
  class RebootInputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Force a reboot of an input device. If the device is streaming, it will
    # stop streaming and begin rebooting within a few seconds of sending the
    # command. If the device was streaming prior to the reboot, the device
    # will resume streaming when the reboot completes.
    member force : (AWS::MediaLive::RebootInputDeviceForce | ::String), "force", converter: AWS::MediaLive::Converters::RebootInputDeviceForce

    # **Required.**
    # The unique ID of the input device to reboot. For example,
    # hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for RebootInputDeviceResponse
  class RebootInputDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Rec601 Settings
  class Rec601Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Rec709 Settings
  class Rec709Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Placeholder documentation for RejectInputDeviceTransferRequest
  class RejectInputDeviceTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the input device to reject. For example,
    # hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for RejectInputDeviceTransferResponse
  class RejectInputDeviceTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Remix Settings
  class RemixSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mapping of input channels to output channels, with appropriate gain
    # adjustments.
    member channel_mappings : ::Array(AWS::MediaLive::AudioChannelMapping), "channelMappings", required: true

    # Number of input channels to be used.
    member channels_in : ::Int32, "channelsIn"

    # Number of output channels to be produced. Valid values: 1, 2, 4, 6, 8
    member channels_out : ::Int32, "channelsOut"

    define_shape_methods
  end

  # The Renewal settings for Reservations
  class RenewalSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Automatic renewal status for the reservation
    member automatic_renewal : (AWS::MediaLive::ReservationAutomaticRenewal | ::String), "automaticRenewal", converter: AWS::MediaLive::Converters::ReservationAutomaticRenewal

    # Count for the reservation renewal
    member renewal_count : ::Int32, "renewalCount"

    define_shape_methods
  end

  # Reserved resources available to use
  class Reservation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique reservation ARN, e.g.
    # 'arn:aws:medialive:us-west-2:123456789012:reservation:1234567'
    member arn : ::String, "arn"

    # Number of reserved resources
    member count : ::Int32, "count"

    # Currency code for usagePrice and fixedPrice in ISO-4217 format, e.g.
    # 'USD'
    member currency_code : ::String, "currencyCode"

    # Lease duration, e.g. '12'
    member duration : ::Int32, "duration"

    # Units for duration, e.g. 'MONTHS'
    member duration_units : (AWS::MediaLive::OfferingDurationUnits | ::String), "durationUnits", converter: AWS::MediaLive::Converters::OfferingDurationUnits

    # Reservation UTC end date and time in ISO-8601 format, e.g.
    # '2019-03-01T00:00:00'
    member end_ : ::String, "end"

    # One-time charge for each reserved resource, e.g. '0.0' for a
    # NO_UPFRONT offering
    member fixed_price : ::Float64, "fixedPrice", converter: AWS::JSON::Float64Converter

    # User specified reservation name
    member name : ::String, "name"

    # Offering description, e.g. 'HD AVC output at 10-20 Mbps, 30 fps, and
    # standard VQ in US West (Oregon)'
    member offering_description : ::String, "offeringDescription"

    # Unique offering ID, e.g. '87654321'
    member offering_id : ::String, "offeringId"

    # Offering type, e.g. 'NO_UPFRONT'
    member offering_type : (AWS::MediaLive::OfferingType | ::String), "offeringType", converter: AWS::MediaLive::Converters::OfferingType

    # AWS region, e.g. 'us-west-2'
    member region : ::String, "region"

    # Renewal settings for the reservation
    member renewal_settings : AWS::MediaLive::RenewalSettings, "renewalSettings"

    # Unique reservation ID, e.g. '1234567'
    member reservation_id : ::String, "reservationId"

    # Resource configuration details
    member resource_specification : AWS::MediaLive::ReservationResourceSpecification, "resourceSpecification"

    # Reservation UTC start date and time in ISO-8601 format, e.g.
    # '2018-03-01T00:00:00'
    member start : ::String, "start"

    # Current state of reservation, e.g. 'ACTIVE'
    member state : (AWS::MediaLive::ReservationState | ::String), "state", converter: AWS::MediaLive::Converters::ReservationState

    # A collection of key-value pairs
    member tags : ::Hash(::String, ::String), "tags"

    # Recurring usage charge for each reserved resource, e.g. '157.0'
    member usage_price : ::Float64, "usagePrice", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Automatic Renewal Status for Reservation
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationAutomaticRenewal, ReservationAutomaticRenewal,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # Codec, 'MPEG2', 'AVC', 'HEVC', 'AUDIO', 'LINK', or 'AV1'
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationCodec, ReservationCodec,
    {Mpeg2, "MPEG2", ""},
    {Avc, "AVC", ""},
    {Hevc, "HEVC", ""},
    {Audio, "AUDIO", ""},
    {Link, "LINK", ""},
    {Av1, "AV1", ""},
    {Jpegxs, "JPEGXS", ""},
  )

  # Maximum bitrate in megabits per second
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationMaximumBitrate, ReservationMaximumBitrate,
    {Max10Mbps, "MAX_10_MBPS", ""},
    {Max20Mbps, "MAX_20_MBPS", ""},
    {Max50Mbps, "MAX_50_MBPS", ""},
    {Max500Mbps, "MAX_500_MBPS", ""},
  )

  # Maximum framerate in frames per second (Outputs only)
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationMaximumFramerate, ReservationMaximumFramerate,
    {Max30Fps, "MAX_30_FPS", ""},
    {Max60Fps, "MAX_60_FPS", ""},
  )

  # Resolution based on lines of vertical resolution; SD is less than 720
  # lines, HD is 720 to 1080 lines, FHD is 1080 lines, UHD is greater than
  # 1080 lines
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationResolution, ReservationResolution,
    {Sd, "SD", ""},
    {Hd, "HD", ""},
    {Fhd, "FHD", ""},
    {Uhd, "UHD", ""},
  )

  # Resource configuration (codec, resolution, bitrate, ...)
  class ReservationResourceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Channel class, e.g. 'STANDARD'
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # Codec, e.g. 'AVC'
    member codec : (AWS::MediaLive::ReservationCodec | ::String), "codec", converter: AWS::MediaLive::Converters::ReservationCodec

    # Maximum bitrate, e.g. 'MAX_20_MBPS'
    member maximum_bitrate : (AWS::MediaLive::ReservationMaximumBitrate | ::String), "maximumBitrate", converter: AWS::MediaLive::Converters::ReservationMaximumBitrate

    # Maximum framerate, e.g. 'MAX_30_FPS' (Outputs only)
    member maximum_framerate : (AWS::MediaLive::ReservationMaximumFramerate | ::String), "maximumFramerate", converter: AWS::MediaLive::Converters::ReservationMaximumFramerate

    # Resolution, e.g. 'HD'
    member resolution : (AWS::MediaLive::ReservationResolution | ::String), "resolution", converter: AWS::MediaLive::Converters::ReservationResolution

    # Resource type, 'INPUT', 'OUTPUT', 'MULTIPLEX', or 'CHANNEL'
    member resource_type : (AWS::MediaLive::ReservationResourceType | ::String), "resourceType", converter: AWS::MediaLive::Converters::ReservationResourceType

    # Special feature, e.g. 'AUDIO_NORMALIZATION' (Channels only)
    member special_feature : (AWS::MediaLive::ReservationSpecialFeature | ::String), "specialFeature", converter: AWS::MediaLive::Converters::ReservationSpecialFeature

    # Video quality, e.g. 'STANDARD' (Outputs only)
    member video_quality : (AWS::MediaLive::ReservationVideoQuality | ::String), "videoQuality", converter: AWS::MediaLive::Converters::ReservationVideoQuality

    define_shape_methods
  end

  # Resource type, 'INPUT', 'OUTPUT', 'MULTIPLEX', or 'CHANNEL'
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationResourceType, ReservationResourceType,
    {Input, "INPUT", ""},
    {Output, "OUTPUT", ""},
    {Multiplex, "MULTIPLEX", ""},
    {Channel, "CHANNEL", ""},
  )

  # Special features, 'ADVANCED_AUDIO' 'AUDIO_NORMALIZATION' 'MGHD' or
  # 'MGUHD'
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationSpecialFeature, ReservationSpecialFeature,
    {AdvancedAudio, "ADVANCED_AUDIO", ""},
    {AudioNormalization, "AUDIO_NORMALIZATION", ""},
    {Mghd, "MGHD", ""},
    {Mguhd, "MGUHD", ""},
  )

  # Current reservation state
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationState, ReservationState,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {Canceled, "CANCELED", ""},
    {Deleted, "DELETED", ""},
  )

  # Video quality, e.g. 'STANDARD' (Outputs only)
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ReservationVideoQuality, ReservationVideoQuality,
    {Standard, "STANDARD", ""},
    {Enhanced, "ENHANCED", ""},
    {Premium, "PREMIUM", ""},
  )

  # Pipelines to restart.
  class RestartChannelPipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of channel
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    # An array of pipelines to restart in this channel. Format PIPELINE_0 or
    # PIPELINE_1.
    member pipeline_ids : ::Array((AWS::MediaLive::ChannelPipelineIdToRestart | ::String)), "pipelineIds", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::ChannelPipelineIdToRestart)

    define_shape_methods
  end

  # Placeholder documentation for RestartChannelPipelinesResponse
  class RestartChannelPipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The time in milliseconds by when the PVRE restart must occur.
    member maintenance_status : ::String, "maintenanceStatus"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # Runtime details for the pipelines of a running channel.
    member pipeline_details : ::Array(AWS::MediaLive::PipelineDetail), "pipelineDetails"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for VPC output
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # Requested engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video in an
    # MPEG-2 transport stream. Such a channel uses this specification
    # instead of inputSpecification, and every input attached to it is a
    # MEDIACONNECT or MEDIACONNECT_ROUTER input.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # Used in DescribeNetworkResult, DescribeNetworkSummary,
  # UpdateNetworkResult.
  class Route
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A CIDR block for one Route.
    member cidr : ::String, "cidr"

    # The IP address of the Gateway for this route, if applicable.
    member gateway : ::String, "gateway"

    define_shape_methods
  end

  # Used in CreateNetworkRequest.
  class RouteCreateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A CIDR block for one Route.
    member cidr : ::String, "cidr"

    # The IP address of the Gateway for this route, if applicable.
    member gateway : ::String, "gateway"

    define_shape_methods
  end

  # Used in UpdateNetworkRequest.
  class RouteUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A CIDR block for one Route.
    member cidr : ::String, "cidr"

    # The IP address of the Gateway for this route, if applicable.
    member gateway : ::String, "gateway"

    define_shape_methods
  end

  # Placeholder documentation for RouterDestination
  class RouterDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Availability Zone (AZ) names of the AZs this destination is
    # created in.
    member availability_zone_name : ::String, "availabilityZoneName"

    # ARN of the output from MediaConnect Router currently connected to this
    # input.
    member router_output_arn : ::String, "routerOutputArn"

    define_shape_methods
  end

  # Placeholder documentation for RouterDestinationSettings
  class RouterDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Availability Zone for this MediaConnect Router destination.
    member availability_zone_name : ::String, "availabilityZoneName", required: true

    define_shape_methods
  end

  # Encryption configuration for MediaConnect router. When using
  # SECRETS_MANAGER encryption, you must provide the ARN of the secret used
  # to encrypt data in transit. When using AUTOMATIC encryption, a
  # service-managed secret will be used instead.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::RouterEncryptionType, RouterEncryptionType,
    {Automatic, "AUTOMATIC", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # The settings for a MediaConnect Router Input.
  class RouterInputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # MediaConnect Router destinations associated with the MediaLive Input.
    member destinations : ::Array(AWS::MediaLive::RouterDestination), "destinations"

    member encryption_type : (AWS::MediaLive::RouterEncryptionType | ::String), "encryptionType", converter: AWS::MediaLive::Converters::RouterEncryptionType

    # ARN of the secret used to encrypt this input.
    member secret_arn : ::String, "secretArn"

    define_shape_methods
  end

  # This is the collection of settings that are used during the creation of
  # a MediaConnect router input.
  class RouterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Destinations for the input from MediaConnect Router. Provide one for a
    # single-pipeline input and two for a standard input.
    member destinations : ::Array(AWS::MediaLive::RouterDestinationSettings), "destinations"

    member encryption_type : (AWS::MediaLive::RouterEncryptionType | ::String), "encryptionType", converter: AWS::MediaLive::Converters::RouterEncryptionType

    # ARN of the secret used to encrypt this input.
    member secret_arn : ::String, "secretArn"

    define_shape_methods
  end

  # Rtmp Ad Markers
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::RtmpAdMarkers, RtmpAdMarkers,
    {OnCuePointScte35, "ON_CUE_POINT_SCTE35", ""},
  )

  # Rtmp Cache Full Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::RtmpCacheFullBehavior, RtmpCacheFullBehavior,
    {DisconnectImmediately, "DISCONNECT_IMMEDIATELY", ""},
    {WaitForServer, "WAIT_FOR_SERVER", ""},
  )

  # Rtmp Caption Data
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::RtmpCaptionData, RtmpCaptionData,
    {All, "ALL", ""},
    {Field1608, "FIELD1_608", ""},
    {Field1AndField2608, "FIELD1_AND_FIELD2_608", ""},
  )

  # Rtmp Caption Info Destination Settings
  class RtmpCaptionInfoDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Rtmp Group Settings
  class RtmpGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose the ad marker type for this output group. MediaLive will create
    # a message based on the content of each SCTE-35 message, format it for
    # that marker type, and insert it in the datastream.
    member ad_markers : ::Array((AWS::MediaLive::RtmpAdMarkers | ::String)), "adMarkers", converter: ::JSON::ArrayConverter(AWS::MediaLive::Converters::RtmpAdMarkers)

    # Authentication scheme to use when connecting with CDN
    member authentication_scheme : (AWS::MediaLive::AuthenticationScheme | ::String), "authenticationScheme", converter: AWS::MediaLive::Converters::AuthenticationScheme

    # Controls behavior when content cache fills up. If remote origin server
    # stalls the RTMP connection and does not accept content fast enough the
    # 'Media Cache' will fill up. When the cache reaches the duration
    # specified by cacheLength the cache will stop accepting new content. If
    # set to disconnectImmediately, the RTMP output will force a disconnect.
    # Clear the media cache, and reconnect after restartDelay seconds. If
    # set to waitForServer, the RTMP output will wait up to 5 minutes to
    # allow the origin server to begin accepting data again.
    member cache_full_behavior : (AWS::MediaLive::RtmpCacheFullBehavior | ::String), "cacheFullBehavior", converter: AWS::MediaLive::Converters::RtmpCacheFullBehavior

    # Cache length, in seconds, is used to calculate buffer size.
    member cache_length : ::Int32, "cacheLength"

    # Controls the types of data that passes to onCaptionInfo outputs. If
    # set to 'all' then 608 and 708 carried DTVCC data will be passed. If
    # set to 'field1AndField2608' then DTVCC data will be stripped out, but
    # 608 data from both fields will be passed. If set to 'field1608' then
    # only the data carried in 608 from field 1 video will be passed.
    member caption_data : (AWS::MediaLive::RtmpCaptionData | ::String), "captionData", converter: AWS::MediaLive::Converters::RtmpCaptionData

    # Controls the behavior of this RTMP group if input becomes unavailable.
    #
    # - emitOutput: Emit a slate until input returns.
    # - pauseOutput: Stop transmitting data until input returns. This does
    #   not close the underlying RTMP connection.
    member input_loss_action : (AWS::MediaLive::InputLossActionForRtmpOut | ::String), "inputLossAction", converter: AWS::MediaLive::Converters::InputLossActionForRtmpOut

    # If a streaming output fails, number of seconds to wait until a restart
    # is initiated. A value of 0 means never restart.
    member restart_delay : ::Int32, "restartDelay"

    # Applies only when the rate control mode (in the codec settings) is CBR
    # (constant bit rate). Controls whether the RTMP output stream is padded
    # (with FILL NAL units) in order to achieve a constant bit rate that is
    # truly constant. When there is no padding, the bandwidth varies (up to
    # the bitrate value in the codec settings). We recommend that you choose
    # Auto.
    member include_filler_nal_units : (AWS::MediaLive::IncludeFillerNalUnits | ::String), "includeFillerNalUnits", converter: AWS::MediaLive::Converters::IncludeFillerNalUnits

    define_shape_methods
  end

  # Rtmp Output Certificate Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::RtmpOutputCertificateMode, RtmpOutputCertificateMode,
    {SelfSigned, "SELF_SIGNED", ""},
    {VerifyAuthenticity, "VERIFY_AUTHENTICITY", ""},
  )

  # Rtmp Output Settings
  class RtmpOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If set to verifyAuthenticity, verify the tls certificate chain to a
    # trusted Certificate Authority (CA). This will cause rtmps outputs with
    # self-signed certificates to fail.
    member certificate_mode : (AWS::MediaLive::RtmpOutputCertificateMode | ::String), "certificateMode", converter: AWS::MediaLive::Converters::RtmpOutputCertificateMode

    # Number of seconds to wait before retrying a connection to the Flash
    # Media server if the connection is lost.
    member connection_retry_interval : ::Int32, "connectionRetryInterval"

    # **Required.**
    # The RTMP endpoint excluding the stream name (eg. rtmp://host/appname).
    # For connection to Akamai, a username and password must be supplied.
    # URI fields accept format identifiers.
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # Number of retry attempts.
    member num_retries : ::Int32, "numRetries"

    define_shape_methods
  end

  # S3 Canned Acl
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::S3CannedAcl, S3CannedAcl,
    {AuthenticatedRead, "AUTHENTICATED_READ", ""},
    {BucketOwnerFullControl, "BUCKET_OWNER_FULL_CONTROL", ""},
    {BucketOwnerRead, "BUCKET_OWNER_READ", ""},
    {PublicRead, "PUBLIC_READ", ""},
  )

  # Contains information on a single schedule action.
  class ScheduleAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the action, must be unique within the schedule. This name
    # provides the main reference to an action once it is added to the
    # schedule. A name is unique if it is no longer in the schedule. The
    # schedule is automatically cleaned up to remove actions with a start
    # time of more than 1 hour ago (approximately) so at that point a name
    # can be reused.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Settings for this schedule action.
    member schedule_action_settings : AWS::MediaLive::ScheduleActionSettings, "scheduleActionSettings", required: true

    # **Required.**
    # The time for the action to start in the channel.
    member schedule_action_start_settings : AWS::MediaLive::ScheduleActionStartSettings, "scheduleActionStartSettings", required: true

    define_shape_methods
  end

  # Holds the settings for a single schedule action.
  class ScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Action to insert ID3 metadata in every segment, in HLS output groups
    member hls_id3_segment_tagging_settings : AWS::MediaLive::HlsId3SegmentTaggingScheduleActionSettings, "hlsId3SegmentTaggingSettings"

    # Action to insert ID3 metadata once, in HLS output groups
    member hls_timed_metadata_settings : AWS::MediaLive::HlsTimedMetadataScheduleActionSettings, "hlsTimedMetadataSettings"

    # Action to prepare an input for a future immediate input switch
    member input_prepare_settings : AWS::MediaLive::InputPrepareScheduleActionSettings, "inputPrepareSettings"

    # Action to switch the input
    member input_switch_settings : AWS::MediaLive::InputSwitchScheduleActionSettings, "inputSwitchSettings"

    # Action to activate a motion graphics image overlay
    member motion_graphics_image_activate_settings : AWS::MediaLive::MotionGraphicsActivateScheduleActionSettings, "motionGraphicsImageActivateSettings"

    # Action to deactivate a motion graphics image overlay
    member motion_graphics_image_deactivate_settings : AWS::MediaLive::MotionGraphicsDeactivateScheduleActionSettings, "motionGraphicsImageDeactivateSettings"

    # Action to pause or unpause one or both channel pipelines
    member pause_state_settings : AWS::MediaLive::PauseStateScheduleActionSettings, "pauseStateSettings"

    # Action to specify scte35 input
    member scte35_input_settings : AWS::MediaLive::Scte35InputScheduleActionSettings, "scte35InputSettings"

    # Action to insert SCTE-35 return_to_network message
    member scte35_return_to_network_settings : AWS::MediaLive::Scte35ReturnToNetworkScheduleActionSettings, "scte35ReturnToNetworkSettings"

    # Action to insert SCTE-35 splice_insert message
    member scte35_splice_insert_settings : AWS::MediaLive::Scte35SpliceInsertScheduleActionSettings, "scte35SpliceInsertSettings"

    # Action to insert SCTE-35 time_signal message
    member scte35_time_signal_settings : AWS::MediaLive::Scte35TimeSignalScheduleActionSettings, "scte35TimeSignalSettings"

    # Action to activate a static image overlay
    member static_image_activate_settings : AWS::MediaLive::StaticImageActivateScheduleActionSettings, "staticImageActivateSettings"

    # Action to deactivate a static image overlay
    member static_image_deactivate_settings : AWS::MediaLive::StaticImageDeactivateScheduleActionSettings, "staticImageDeactivateSettings"

    # Action to activate a static image overlay in one or more specified
    # outputs
    member static_image_output_activate_settings : AWS::MediaLive::StaticImageOutputActivateScheduleActionSettings, "staticImageOutputActivateSettings"

    # Action to deactivate a static image overlay in one or more specified
    # outputs
    member static_image_output_deactivate_settings : AWS::MediaLive::StaticImageOutputDeactivateScheduleActionSettings, "staticImageOutputDeactivateSettings"

    # Action to insert ID3 metadata in every segment, in applicable output
    # groups
    member id3_segment_tagging_settings : AWS::MediaLive::Id3SegmentTaggingScheduleActionSettings, "id3SegmentTaggingSettings"

    # Action to insert ID3 metadata once, in applicable output groups
    member timed_metadata_settings : AWS::MediaLive::TimedMetadataScheduleActionSettings, "timedMetadataSettings"

    define_shape_methods
  end

  # Settings to specify when an action should occur. Only one of the options
  # must be selected.
  class ScheduleActionStartSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Option for specifying the start time for an action.
    member fixed_mode_schedule_action_start_settings : AWS::MediaLive::FixedModeScheduleActionStartSettings, "fixedModeScheduleActionStartSettings"

    # Option for specifying an action as relative to another action.
    member follow_mode_schedule_action_start_settings : AWS::MediaLive::FollowModeScheduleActionStartSettings, "followModeScheduleActionStartSettings"

    # Option for specifying an action that should be applied immediately.
    member immediate_mode_schedule_action_start_settings : AWS::MediaLive::ImmediateModeScheduleActionStartSettings, "immediateModeScheduleActionStartSettings"

    define_shape_methods
  end

  # Scte20 Convert608 To708
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte20Convert608To708, Scte20Convert608To708,
    {Disabled, "DISABLED", ""},
    {Upconvert, "UPCONVERT", ""},
  )

  # Scte20 Plus Embedded Destination Settings
  class Scte20PlusEmbeddedDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Scte20 Source Settings
  class Scte20SourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If upconvert, 608 data is both passed through via the "608
    # compatibility bytes" fields of the 708 wrapper as well as translated
    # into 708. 708 data present in the source content will be discarded.
    member convert608_to708 : (AWS::MediaLive::Scte20Convert608To708 | ::String), "convert608To708", converter: AWS::MediaLive::Converters::Scte20Convert608To708

    # Specifies the 608/708 channel number within the video track from which
    # to extract captions. Unused for passthrough.
    member source608_channel_number : ::Int32, "source608ChannelNumber"

    define_shape_methods
  end

  # Scte27 Destination Settings
  class Scte27DestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Scte27 Ocr Language
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte27OcrLanguage, Scte27OcrLanguage,
    {Deu, "DEU", ""},
    {Eng, "ENG", ""},
    {Fra, "FRA", ""},
    {Nld, "NLD", ""},
    {Por, "POR", ""},
    {Spa, "SPA", ""},
  )

  # Scte27 Source Settings
  class Scte27SourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you will configure a WebVTT caption description that references
    # this caption selector, use this field to provide the language to
    # consider when translating the image-based source to text.
    member ocr_language : (AWS::MediaLive::Scte27OcrLanguage | ::String), "ocrLanguage", converter: AWS::MediaLive::Converters::Scte27OcrLanguage

    # The pid field is used in conjunction with the caption selector
    # languageCode field as follows: - Specify PID and Language: Extracts
    # captions from that PID; the language is "informational". - Specify PID
    # and omit Language: Extracts the specified PID. - Omit PID and specify
    # Language: Extracts the specified language, whichever PID that happens
    # to be. - Omit PID and omit Language: Valid only if source is DVB-Sub
    # that is being passed through; all languages will be passed through.
    member pid : ::Int32, "pid"

    define_shape_methods
  end

  # Scte35 Apos No Regional Blackout Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35AposNoRegionalBlackoutBehavior, Scte35AposNoRegionalBlackoutBehavior,
    {Follow, "FOLLOW", ""},
    {Ignore, "IGNORE", ""},
  )

  # Scte35 Apos Web Delivery Allowed Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35AposWebDeliveryAllowedBehavior, Scte35AposWebDeliveryAllowedBehavior,
    {Follow, "FOLLOW", ""},
    {Ignore, "IGNORE", ""},
  )

  # Corresponds to the archive_allowed parameter. A value of
  # ARCHIVE_NOT_ALLOWED corresponds to 0 (false) in the SCTE-35
  # specification. If you include one of the "restriction" flags then you
  # must include all four of them.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35ArchiveAllowedFlag, Scte35ArchiveAllowedFlag,
    {ArchiveNotAllowed, "ARCHIVE_NOT_ALLOWED", ""},
    {ArchiveAllowed, "ARCHIVE_ALLOWED", ""},
  )

  # Corresponds to SCTE-35 delivery_not_restricted_flag parameter. To
  # declare delivery restrictions, include this element and its four
  # "restriction" flags. To declare that there are no restrictions, omit
  # this element.
  class Scte35DeliveryRestrictions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Corresponds to SCTE-35 archive_allowed_flag.
    member archive_allowed_flag : (AWS::MediaLive::Scte35ArchiveAllowedFlag | ::String), "archiveAllowedFlag", converter: AWS::MediaLive::Converters::Scte35ArchiveAllowedFlag, required: true

    # **Required.**
    # Corresponds to SCTE-35 device_restrictions parameter.
    member device_restrictions : (AWS::MediaLive::Scte35DeviceRestrictions | ::String), "deviceRestrictions", converter: AWS::MediaLive::Converters::Scte35DeviceRestrictions, required: true

    # **Required.**
    # Corresponds to SCTE-35 no_regional_blackout_flag parameter.
    member no_regional_blackout_flag : (AWS::MediaLive::Scte35NoRegionalBlackoutFlag | ::String), "noRegionalBlackoutFlag", converter: AWS::MediaLive::Converters::Scte35NoRegionalBlackoutFlag, required: true

    # **Required.**
    # Corresponds to SCTE-35 web_delivery_allowed_flag parameter.
    member web_delivery_allowed_flag : (AWS::MediaLive::Scte35WebDeliveryAllowedFlag | ::String), "webDeliveryAllowedFlag", converter: AWS::MediaLive::Converters::Scte35WebDeliveryAllowedFlag, required: true

    define_shape_methods
  end

  # Holds one set of SCTE-35 Descriptor Settings.
  class Scte35Descriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # SCTE-35 Descriptor Settings.
    member scte35_descriptor_settings : AWS::MediaLive::Scte35DescriptorSettings, "scte35DescriptorSettings", required: true

    define_shape_methods
  end

  # SCTE-35 Descriptor settings.
  class Scte35DescriptorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # SCTE-35 Segmentation Descriptor.
    member segmentation_descriptor_scte35_descriptor_settings : AWS::MediaLive::Scte35SegmentationDescriptor, "segmentationDescriptorScte35DescriptorSettings", required: true

    define_shape_methods
  end

  # Corresponds to the device_restrictions parameter in a
  # segmentation_descriptor. If you include one of the "restriction" flags
  # then you must include all four of them.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35DeviceRestrictions, Scte35DeviceRestrictions,
    {None, "NONE", ""},
    {RestrictGroup0, "RESTRICT_GROUP0", ""},
    {RestrictGroup1, "RESTRICT_GROUP1", ""},
    {RestrictGroup2, "RESTRICT_GROUP2", ""},
  )

  # Whether the SCTE-35 input should be the active input or a fixed input.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35InputMode, Scte35InputMode,
    {Fixed, "FIXED", ""},
    {FollowActive, "FOLLOW_ACTIVE", ""},
  )

  # Scte35Input Schedule Action Settings
  class Scte35InputScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # In fixed mode, enter the name of the input attachment that you want to
    # use as a SCTE-35 input. (Don't enter the ID of the input.)"
    member input_attachment_name_reference : ::String, "inputAttachmentNameReference"

    # **Required.**
    # Whether the SCTE-35 input should be the active input or a fixed input.
    member mode : (AWS::MediaLive::Scte35InputMode | ::String), "mode", converter: AWS::MediaLive::Converters::Scte35InputMode, required: true

    define_shape_methods
  end

  # Corresponds to the no_regional_blackout_flag parameter. A value of
  # REGIONAL_BLACKOUT corresponds to 0 (false) in the SCTE-35 specification.
  # If you include one of the "restriction" flags then you must include all
  # four of them.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35NoRegionalBlackoutFlag, Scte35NoRegionalBlackoutFlag,
    {RegionalBlackout, "REGIONAL_BLACKOUT", ""},
    {NoRegionalBlackout, "NO_REGIONAL_BLACKOUT", ""},
  )

  # Settings for a SCTE-35 return_to_network message.
  class Scte35ReturnToNetworkScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The splice_event_id for the SCTE-35 splice_insert, as defined in
    # SCTE-35.
    member splice_event_id : ::Int64, "spliceEventId", required: true

    define_shape_methods
  end

  # Corresponds to SCTE-35 segmentation_event_cancel_indicator.
  # SEGMENTATION_EVENT_NOT_CANCELED corresponds to 0 in the SCTE-35
  # specification and indicates that this is an insertion request.
  # SEGMENTATION_EVENT_CANCELED corresponds to 1 in the SCTE-35
  # specification and indicates that this is a cancelation request, in which
  # case complete this field and the existing event ID to cancel.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35SegmentationCancelIndicator, Scte35SegmentationCancelIndicator,
    {SegmentationEventNotCanceled, "SEGMENTATION_EVENT_NOT_CANCELED", ""},
    {SegmentationEventCanceled, "SEGMENTATION_EVENT_CANCELED", ""},
  )

  # Corresponds to SCTE-35 segmentation_descriptor.
  class Scte35SegmentationDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Holds the four SCTE-35 delivery restriction parameters.
    member delivery_restrictions : AWS::MediaLive::Scte35DeliveryRestrictions, "deliveryRestrictions"

    # Corresponds to SCTE-35 segment_num. A value that is valid for the
    # specified segmentation_type_id.
    member segment_num : ::Int32, "segmentNum"

    # **Required.**
    # Corresponds to SCTE-35 segmentation_event_cancel_indicator.
    member segmentation_cancel_indicator : (AWS::MediaLive::Scte35SegmentationCancelIndicator | ::String), "segmentationCancelIndicator", converter: AWS::MediaLive::Converters::Scte35SegmentationCancelIndicator, required: true

    # Corresponds to SCTE-35 segmentation_duration. Optional. The duration
    # for the time_signal, in 90 KHz ticks. To convert seconds to ticks,
    # multiple the seconds by 90,000. Enter time in 90 KHz clock ticks. If
    # you do not enter a duration, the time_signal will continue until you
    # insert a cancellation message.
    member segmentation_duration : ::Int64, "segmentationDuration"

    # **Required.**
    # Corresponds to SCTE-35 segmentation_event_id.
    member segmentation_event_id : ::Int64, "segmentationEventId", required: true

    # Corresponds to SCTE-35 segmentation_type_id. One of the
    # segmentation_type_id values listed in the SCTE-35 specification. On
    # the console, enter the ID in decimal (for example, "52"). In the CLI,
    # API, or an SDK, enter the ID in hex (for example, "0x34") or decimal
    # (for example, "52").
    member segmentation_type_id : ::Int32, "segmentationTypeId"

    # Corresponds to SCTE-35 segmentation_upid. Enter a string containing
    # the hexadecimal representation of the characters that make up the
    # SCTE-35 segmentation_upid value. Must contain an even number of hex
    # characters. Do not include spaces between each hex pair. For example,
    # the ASCII "ADS Information" becomes hex
    # "41445320496e666f726d6174696f6e.
    member segmentation_upid : ::String, "segmentationUpid"

    # Corresponds to SCTE-35 segmentation_upid_type. On the console, enter
    # one of the types listed in the SCTE-35 specification, converted to a
    # decimal. For example, "0x0C" hex from the specification is "12" in
    # decimal. In the CLI, API, or an SDK, enter one of the types listed in
    # the SCTE-35 specification, in either hex (for example, "0x0C" ) or in
    # decimal (for example, "12").
    member segmentation_upid_type : ::Int32, "segmentationUpidType"

    # Corresponds to SCTE-35 segments_expected. A value that is valid for
    # the specified segmentation_type_id.
    member segments_expected : ::Int32, "segmentsExpected"

    # Corresponds to SCTE-35 sub_segment_num. A value that is valid for the
    # specified segmentation_type_id.
    member sub_segment_num : ::Int32, "subSegmentNum"

    # Corresponds to SCTE-35 sub_segments_expected. A value that is valid
    # for the specified segmentation_type_id.
    member sub_segments_expected : ::Int32, "subSegmentsExpected"

    define_shape_methods
  end

  # Scte35 Segmentation Scope
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35SegmentationScope, Scte35SegmentationScope,
    {AllOutputGroups, "ALL_OUTPUT_GROUPS", ""},
    {Scte35EnabledOutputGroups, "SCTE35_ENABLED_OUTPUT_GROUPS", ""},
  )

  # Typical configuration that applies breaks on splice inserts in addition
  # to time signal placement opportunities, breaks, and advertisements.
  class Scte35SpliceInsert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When specified, this offset (in milliseconds) is added to the input Ad
    # Avail PTS time. This only applies to embedded SCTE 104/35 messages and
    # does not apply to OOB messages.
    member ad_avail_offset : ::Int32, "adAvailOffset"

    # When set to ignore, Segment Descriptors with noRegionalBlackoutFlag
    # set to 0 will no longer trigger blackouts or Ad Avail slates
    member no_regional_blackout_flag : (AWS::MediaLive::Scte35SpliceInsertNoRegionalBlackoutBehavior | ::String), "noRegionalBlackoutFlag", converter: AWS::MediaLive::Converters::Scte35SpliceInsertNoRegionalBlackoutBehavior

    # When set to ignore, Segment Descriptors with webDeliveryAllowedFlag
    # set to 0 will no longer trigger blackouts or Ad Avail slates
    member web_delivery_allowed_flag : (AWS::MediaLive::Scte35SpliceInsertWebDeliveryAllowedBehavior | ::String), "webDeliveryAllowedFlag", converter: AWS::MediaLive::Converters::Scte35SpliceInsertWebDeliveryAllowedBehavior

    define_shape_methods
  end

  # Scte35 Splice Insert No Regional Blackout Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35SpliceInsertNoRegionalBlackoutBehavior, Scte35SpliceInsertNoRegionalBlackoutBehavior,
    {Follow, "FOLLOW", ""},
    {Ignore, "IGNORE", ""},
  )

  # Settings for a SCTE-35 splice_insert message.
  class Scte35SpliceInsertScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional, the duration for the splice_insert, in 90 KHz ticks. To
    # convert seconds to ticks, multiple the seconds by 90,000. If you enter
    # a duration, there is an expectation that the downstream system can
    # read the duration and cue in at that time. If you do not enter a
    # duration, the splice_insert will continue indefinitely and there is an
    # expectation that you will enter a return_to_network to end the
    # splice_insert at the appropriate time.
    member duration : ::Int64, "duration"

    # **Required.**
    # The splice_event_id for the SCTE-35 splice_insert, as defined in
    # SCTE-35.
    member splice_event_id : ::Int64, "spliceEventId", required: true

    define_shape_methods
  end

  # Scte35 Splice Insert Web Delivery Allowed Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35SpliceInsertWebDeliveryAllowedBehavior, Scte35SpliceInsertWebDeliveryAllowedBehavior,
    {Follow, "FOLLOW", ""},
    {Ignore, "IGNORE", ""},
  )

  # Atypical configuration that applies segment breaks only on SCTE-35 time
  # signal placement opportunities and breaks.
  class Scte35TimeSignalApos
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When specified, this offset (in milliseconds) is added to the input Ad
    # Avail PTS time. This only applies to embedded SCTE 104/35 messages and
    # does not apply to OOB messages.
    member ad_avail_offset : ::Int32, "adAvailOffset"

    # When set to ignore, Segment Descriptors with noRegionalBlackoutFlag
    # set to 0 will no longer trigger blackouts or Ad Avail slates
    member no_regional_blackout_flag : (AWS::MediaLive::Scte35AposNoRegionalBlackoutBehavior | ::String), "noRegionalBlackoutFlag", converter: AWS::MediaLive::Converters::Scte35AposNoRegionalBlackoutBehavior

    # When set to ignore, Segment Descriptors with webDeliveryAllowedFlag
    # set to 0 will no longer trigger blackouts or Ad Avail slates
    member web_delivery_allowed_flag : (AWS::MediaLive::Scte35AposWebDeliveryAllowedBehavior | ::String), "webDeliveryAllowedFlag", converter: AWS::MediaLive::Converters::Scte35AposWebDeliveryAllowedBehavior

    define_shape_methods
  end

  # Settings for a SCTE-35 time_signal.
  class Scte35TimeSignalScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of SCTE-35 descriptors accompanying the SCTE-35 time_signal.
    member scte35_descriptors : ::Array(AWS::MediaLive::Scte35Descriptor), "scte35Descriptors", required: true

    define_shape_methods
  end

  # Scte35 Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35Type, Scte35Type,
    {None, "NONE", ""},
    {Scte35WithoutSegmentation, "SCTE_35_WITHOUT_SEGMENTATION", ""},
    {Scte35WithoutIdr, "SCTE_35_WITHOUT_IDR", ""},
  )

  # Corresponds to the web_delivery_allowed_flag parameter. A value of
  # WEB_DELIVERY_NOT_ALLOWED corresponds to 0 (false) in the SCTE-35
  # specification. If you include one of the "restriction" flags then you
  # must include all four of them.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Scte35WebDeliveryAllowedFlag, Scte35WebDeliveryAllowedFlag,
    {WebDeliveryNotAllowed, "WEB_DELIVERY_NOT_ALLOWED", ""},
    {WebDeliveryAllowed, "WEB_DELIVERY_ALLOWED", ""},
  )

  # Used in CreateSdiSourceResponse, DeleteSdiSourceResponse,
  # DescribeSdiSourceResponse, ListSdiSourcesResponse,
  # UpdateSdiSourceResponse
  class SdiSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this SdiSource. It is automatically assigned when the
    # SdiSource is created.
    member arn : ::String, "arn"

    # The ID of the SdiSource. Unique in the AWS account.The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The list of inputs that are currently using this SDI source. This list
    # will be empty if the SdiSource has just been deleted.
    member inputs : ::Array(::String), "inputs"

    # Applies only if the type is QUAD. The mode for handling the quad-link
    # signal QUADRANT or INTERLEAVE.
    member mode : (AWS::MediaLive::SdiSourceMode | ::String), "mode", converter: AWS::MediaLive::Converters::SdiSourceMode

    # The name of the SdiSource.
    member name : ::String, "name"

    # Specifies whether the SDI source is attached to an SDI input (IN_USE)
    # or not (IDLE).
    member state : (AWS::MediaLive::SdiSourceState | ::String), "state", converter: AWS::MediaLive::Converters::SdiSourceState

    member type_ : (AWS::MediaLive::SdiSourceType | ::String), "type", converter: AWS::MediaLive::Converters::SdiSourceType

    define_shape_methods
  end

  # Used in DescribeNodeSummary, DescribeNodeResult.
  class SdiSourceMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A number that uniquely identifies the SDI card on the node hardware.
    member card_number : ::Int32, "cardNumber"

    # A number that uniquely identifies a port on the SDI card.
    member channel_number : ::Int32, "channelNumber"

    # The ID of the SdiSource to associate with this port on this card. You
    # can use the ListSdiSources operation to discover all the IDs.
    member sdi_source : ::String, "sdiSource"

    define_shape_methods
  end

  # Used in SdiSourceMappingsUpdateRequest. One SDI source mapping. It
  # connects one logical SdiSource to the physical SDI card and port that
  # the physical SDI source uses. You must specify all three parameters in
  # this object.
  class SdiSourceMappingUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A number that uniquely identifies the SDI card on the node hardware.
    # For information about how physical cards are identified on your node
    # hardware, see the documentation for your node hardware. The numbering
    # always starts at 1.
    member card_number : ::Int32, "cardNumber"

    # A number that uniquely identifies a port on the card. This must be an
    # SDI port (not a timecode port, for example). For information about how
    # ports are identified on physical cards, see the documentation for your
    # node hardware.
    member channel_number : ::Int32, "channelNumber"

    # The ID of a SDI source streaming on the given SDI capture card port.
    member sdi_source : ::String, "sdiSource"

    define_shape_methods
  end

  # Used in SdiSource, CreateSdiSourceRequest, UpdateSdiSourceRequest.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SdiSourceMode, SdiSourceMode,
    {Quadrant, "QUADRANT", ""},
    {Interleave, "INTERLEAVE", ""},
  )

  # Used in SdiSource, DescribeNodeRequest, DescribeNodeResult
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SdiSourceState, SdiSourceState,
    {Idle, "IDLE", ""},
    {InUse, "IN_USE", ""},
    {Deleted, "DELETED", ""},
  )

  # Used in CreateSdiSourceResponse, DeleteSdiSourceResponse,
  # DescribeSdiSourceResponse, ListSdiSourcesResponse,
  # UpdateSdiSourceResponse
  class SdiSourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this SdiSource. It is automatically assigned when the
    # SdiSource is created.
    member arn : ::String, "arn"

    # The ID of the SdiSource. Unique in the AWS account.The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The list of inputs that are currently using this SDI source. This list
    # will be empty if the SdiSource has just been deleted.
    member inputs : ::Array(::String), "inputs"

    # Applies only if the type is QUAD. The mode for handling the quad-link
    # signal QUADRANT or INTERLEAVE.
    member mode : (AWS::MediaLive::SdiSourceMode | ::String), "mode", converter: AWS::MediaLive::Converters::SdiSourceMode

    # The name of the SdiSource.
    member name : ::String, "name"

    # Specifies whether the SDI source is attached to an SDI input (IN_USE)
    # or not (IDLE).
    member state : (AWS::MediaLive::SdiSourceState | ::String), "state", converter: AWS::MediaLive::Converters::SdiSourceState

    member type_ : (AWS::MediaLive::SdiSourceType | ::String), "type", converter: AWS::MediaLive::Converters::SdiSourceType

    define_shape_methods
  end

  # Used in SdiSource, CreateSdiSourceRequest, UpdateSdiSourceRequest.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SdiSourceType, SdiSourceType,
    {Single, "SINGLE", ""},
    {Quad, "QUAD", ""},
  )

  # A signal map's monitor deployment status.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SignalMapMonitorDeploymentStatus, SignalMapMonitorDeploymentStatus,
    {NotDeployed, "NOT_DEPLOYED", ""},
    {DryRunDeploymentComplete, "DRY_RUN_DEPLOYMENT_COMPLETE", ""},
    {DryRunDeploymentFailed, "DRY_RUN_DEPLOYMENT_FAILED", ""},
    {DryRunDeploymentInProgress, "DRY_RUN_DEPLOYMENT_IN_PROGRESS", ""},
    {DeploymentComplete, "DEPLOYMENT_COMPLETE", ""},
    {DeploymentFailed, "DEPLOYMENT_FAILED", ""},
    {DeploymentInProgress, "DEPLOYMENT_IN_PROGRESS", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
  )

  # A signal map's current status which is dependent on its lifecycle
  # actions or associated jobs.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SignalMapStatus, SignalMapStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateReverted, "UPDATE_REVERTED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Ready, "READY", ""},
    {NotReady, "NOT_READY", ""},
  )

  # Placeholder documentation for SignalMapSummary
  class SignalMapSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A signal map's ARN (Amazon Resource Name)
    member arn : ::String, "arn", required: true

    # **Required.**
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # A signal map's id.
    member id : ::String, "id", required: true

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    member monitor_deployment_status : (AWS::MediaLive::SignalMapMonitorDeploymentStatus | ::String), "monitorDeploymentStatus", converter: AWS::MediaLive::Converters::SignalMapMonitorDeploymentStatus, required: true

    # **Required.**
    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name", required: true

    # **Required.**
    member status : (AWS::MediaLive::SignalMapStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapStatus, required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Smart Subtitle Source Settings
  class SmartSubtitleSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls whether MediaLive delays video to synchronize captions with
    # audio and video output.
    member caption_synchronization_mode : (AWS::MediaLive::CaptionSynchronizationMode | ::String), "captionSynchronizationMode", converter: AWS::MediaLive::Converters::CaptionSynchronizationMode

    # The name of the Elemental Inference feed output that supplies subtitle
    # input into this caption selector.
    member inference_feed_output : ::String, "inferenceFeedOutput"

    define_shape_methods
  end

  # Smooth Group Audio Only Timecode Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupAudioOnlyTimecodeControl, SmoothGroupAudioOnlyTimecodeControl,
    {Passthrough, "PASSTHROUGH", ""},
    {UseConfiguredClock, "USE_CONFIGURED_CLOCK", ""},
  )

  # Smooth Group Certificate Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupCertificateMode, SmoothGroupCertificateMode,
    {SelfSigned, "SELF_SIGNED", ""},
    {VerifyAuthenticity, "VERIFY_AUTHENTICITY", ""},
  )

  # Smooth Group Event Id Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupEventIdMode, SmoothGroupEventIdMode,
    {NoEventId, "NO_EVENT_ID", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
    {UseTimestamp, "USE_TIMESTAMP", ""},
  )

  # Smooth Group Event Stop Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupEventStopBehavior, SmoothGroupEventStopBehavior,
    {None, "NONE", ""},
    {SendEos, "SEND_EOS", ""},
  )

  # Smooth Group Segmentation Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupSegmentationMode, SmoothGroupSegmentationMode,
    {UseInputSegmentation, "USE_INPUT_SEGMENTATION", ""},
    {UseSegmentDuration, "USE_SEGMENT_DURATION", ""},
  )

  # Smooth Group Sparse Track Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupSparseTrackType, SmoothGroupSparseTrackType,
    {None, "NONE", ""},
    {Scte35, "SCTE_35", ""},
    {Scte35WithoutSegmentation, "SCTE_35_WITHOUT_SEGMENTATION", ""},
  )

  # Smooth Group Stream Manifest Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupStreamManifestBehavior, SmoothGroupStreamManifestBehavior,
    {DoNotSend, "DO_NOT_SEND", ""},
    {Send, "SEND", ""},
  )

  # Smooth Group Timestamp Offset Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SmoothGroupTimestampOffsetMode, SmoothGroupTimestampOffsetMode,
    {UseConfiguredOffset, "USE_CONFIGURED_OFFSET", ""},
    {UseEventStartDate, "USE_EVENT_START_DATE", ""},
  )

  # Smpte2038 Data Preference
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::Smpte2038DataPreference, Smpte2038DataPreference,
    {Ignore, "IGNORE", ""},
    {Prefer, "PREFER", ""},
  )

  # A receiver group is a collection of video, audio, and ancillary streams
  # that you want to group together and attach to one input.
  class Smpte2110ReceiverGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The single Smpte2110ReceiverGroupSdpSettings that identify the video,
    # audio, and ancillary streams for this receiver group.
    member sdp_settings : AWS::MediaLive::Smpte2110ReceiverGroupSdpSettings, "sdpSettings"

    define_shape_methods
  end

  # Information about the SDP files that describe the SMPTE 2110 streams
  # that go into one SMPTE 2110 receiver group.
  class Smpte2110ReceiverGroupSdpSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of InputSdpLocations. Each item in the list specifies the SDP
    # file and index for one ancillary SMPTE 2110 stream. Each stream
    # encapsulates one captions stream (out of any number you can include)
    # or the single SCTE 35 stream that you can include.
    member ancillary_sdps : ::Array(AWS::MediaLive::InputSdpLocation), "ancillarySdps"

    # A list of InputSdpLocations. Each item in the list specifies the SDP
    # file and index for one audio SMPTE 2110 stream.
    member audio_sdps : ::Array(AWS::MediaLive::InputSdpLocation), "audioSdps"

    # The InputSdpLocation that specifies the SDP file and index for the
    # single video SMPTE 2110 stream for this 2110 input.
    member video_sdp : AWS::MediaLive::InputSdpLocation, "videoSdp"

    define_shape_methods
  end

  # Configures the sources for the SMPTE 2110 Receiver Group input.
  class Smpte2110ReceiverGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member smpte2110_receiver_groups : ::Array(AWS::MediaLive::Smpte2110ReceiverGroup), "smpte2110ReceiverGroups"

    define_shape_methods
  end

  # Smpte Tt Destination Settings
  class SmpteTtDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # When using MediaConnect Router as the source of a MediaLive input
  # there's a special handoff that occurs when a router output is created.
  # This group of settings is set on your behalf by the MediaConnect Router
  # service using this set of settings. This setting object can only by used
  # by that service.
  class SpecialRouterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This is the arn of the MediaConnect Router resource being associated
    # with the MediaLive Input.
    member router_arn : ::String, "routerArn"

    define_shape_methods
  end

  # The decryption settings for the SRT caller source. Present only if the
  # source has decryption enabled.
  class SrtCallerDecryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The algorithm used to encrypt content.
    member algorithm : (AWS::MediaLive::Algorithm | ::String), "algorithm", converter: AWS::MediaLive::Converters::Algorithm

    # The ARN for the secret in Secrets Manager. Someone in your
    # organization must create a secret and provide you with its ARN. The
    # secret holds the passphrase that MediaLive uses to decrypt the source
    # content.
    member passphrase_secret_arn : ::String, "passphraseSecretArn"

    define_shape_methods
  end

  # Complete these parameters only if the content is encrypted.
  class SrtCallerDecryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The algorithm used to encrypt content.
    member algorithm : (AWS::MediaLive::Algorithm | ::String), "algorithm", converter: AWS::MediaLive::Converters::Algorithm

    # The ARN for the secret in Secrets Manager. Someone in your
    # organization must create a secret and provide you with its ARN. This
    # secret holds the passphrase that MediaLive will use to decrypt the
    # source content.
    member passphrase_secret_arn : ::String, "passphraseSecretArn"

    define_shape_methods
  end

  # The configuration for a source that uses SRT as the connection protocol.
  # In terms of establishing the connection, MediaLive is always caller and
  # the upstream system is always the listener. In terms of transmission of
  # the source content, MediaLive is always the receiver and the upstream
  # system is always the sender.
  class SrtCallerSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member decryption : AWS::MediaLive::SrtCallerDecryption, "decryption"

    # The preferred latency (in milliseconds) for implementing packet loss
    # and recovery. Packet recovery is a key feature of SRT.
    member minimum_latency : ::Int32, "minimumLatency"

    # The IP address at the upstream system (the listener) that MediaLive
    # (the caller) connects to.
    member srt_listener_address : ::String, "srtListenerAddress"

    # The port at the upstream system (the listener) that MediaLive (the
    # caller) connects to.
    member srt_listener_port : ::String, "srtListenerPort"

    # The stream ID, if the upstream system uses this identifier.
    member stream_id : ::String, "streamId"

    define_shape_methods
  end

  # Configures the connection for a source that uses SRT as the connection
  # protocol. In terms of establishing the connection, MediaLive is always
  # the caller and the upstream system is always the listener. In terms of
  # transmission of the source content, MediaLive is always the receiver and
  # the upstream system is always the sender.
  class SrtCallerSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member decryption : AWS::MediaLive::SrtCallerDecryptionRequest, "decryption"

    # The preferred latency (in milliseconds) for implementing packet loss
    # and recovery. Packet recovery is a key feature of SRT. Obtain this
    # value from the operator at the upstream system.
    member minimum_latency : ::Int32, "minimumLatency"

    # The IP address at the upstream system (the listener) that MediaLive
    # (the caller) will connect to.
    member srt_listener_address : ::String, "srtListenerAddress"

    # The port at the upstream system (the listener) that MediaLive (the
    # caller) will connect to.
    member srt_listener_port : ::String, "srtListenerPort"

    # This value is required if the upstream system uses this identifier
    # because without it, the SRT handshake between MediaLive (the caller)
    # and the upstream system (the listener) might fail.
    member stream_id : ::String, "streamId"

    define_shape_methods
  end

  # Srt Encryption Type
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::SrtEncryptionType, SrtEncryptionType,
    {Aes128, "AES128", ""},
    {Aes192, "AES192", ""},
    {Aes256, "AES256", ""},
  )

  # Srt Group Settings
  class SrtGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies behavior of last resort when input video is lost, and no
    # more backup inputs are available. When dropTs is selected the entire
    # transport stream will stop being emitted. When dropProgram is selected
    # the program can be dropped from the transport stream (and replaced
    # with null packets to meet the TS bitrate requirement). Or, when
    # emitProgram is chosen the transport stream will continue to be
    # produced normally with repeat frames, black frames, or slate frames
    # substituted for the absent input video.
    member input_loss_action : (AWS::MediaLive::InputLossActionForUdpOut | ::String), "inputLossAction", converter: AWS::MediaLive::Converters::InputLossActionForUdpOut

    define_shape_methods
  end

  # Decryption settings for SRT listener. If present, both algorithm and
  # passphraseSecretArn are required.
  class SrtListenerDecryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The algorithm used to decrypt content.
    member algorithm : (AWS::MediaLive::Algorithm | ::String), "algorithm", converter: AWS::MediaLive::Converters::Algorithm, required: true

    # **Required.**
    # The ARN for the secret in Secrets Manager that holds the passphrase
    # for decryption.
    member passphrase_secret_arn : ::String, "passphraseSecretArn", required: true

    define_shape_methods
  end

  # Decryption settings. If specified, both algorithm and
  # passphraseSecretArn are required.
  class SrtListenerDecryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The decryption algorithm.
    member algorithm : (AWS::MediaLive::Algorithm | ::String), "algorithm", converter: AWS::MediaLive::Converters::Algorithm, required: true

    # **Required.**
    # Required. The ARN for the secret in Secrets Manager that holds the
    # passphrase.
    member passphrase_secret_arn : ::String, "passphraseSecretArn", required: true

    define_shape_methods
  end

  # Settings for SRT Listener input.
  class SrtListenerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member decryption : AWS::MediaLive::SrtListenerDecryption, "decryption"

    # The preferred latency (in milliseconds) for implementing packet loss
    # and recovery. Range 120-15000.
    member minimum_latency : ::Int32, "minimumLatency"

    # The stream ID, if the upstream system uses this identifier.
    member stream_id : ::String, "streamId"

    define_shape_methods
  end

  # Configuration for SRT Listener input. Encryption is REQUIRED for all SRT
  # Listener inputs for security reasons. You must provide decryption
  # settings including algorithm and passphrase secret ARN.
  class SrtListenerSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member decryption : AWS::MediaLive::SrtListenerDecryptionRequest, "decryption", required: true

    # **Required.**
    # Required. The preferred latency in milliseconds for packet loss and
    # recovery. Range 120-15000.
    member minimum_latency : ::Int32, "minimumLatency", required: true

    # Optional. The stream ID if the upstream system uses this identifier.
    member stream_id : ::String, "streamId"

    define_shape_methods
  end

  # Placeholder documentation for SrtOutputDestinationSettings
  class SrtOutputDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Arn used to extract the password from Secrets Manager
    member encryption_passphrase_secret_arn : ::String, "encryptionPassphraseSecretArn"

    # Stream id for SRT destinations (URLs of type srt://)
    member stream_id : ::String, "streamId"

    # A URL specifying a destination
    member url : ::String, "url"

    # Specifies the mode the output should use for connection establishment.
    # CALLER mode requires URL, LISTENER mode requires port.
    member connection_mode : (AWS::MediaLive::ConnectionMode | ::String), "connectionMode", converter: AWS::MediaLive::Converters::ConnectionMode

    # Port number for listener mode connections (required when
    # connectionMode is LISTENER, must not be provided when connectionMode
    # is CALLER).
    member listener_port : ::Int32, "listenerPort"

    define_shape_methods
  end

  # Srt Output Settings
  class SrtOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # SRT output buffering in milliseconds. A higher value increases latency
    # through the encoder. But the benefits are that it helps to maintain a
    # constant, low-jitter SRT output, and it accommodates clock recovery,
    # input switching, input disruptions, picture reordering, and so on.
    # Range: 0-10000 milliseconds.
    member buffer_msec : ::Int32, "bufferMsec"

    # **Required.**
    member container_settings : AWS::MediaLive::UdpContainerSettings, "containerSettings", required: true

    # **Required.**
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # The encryption level for the content. Valid values are AES128, AES192,
    # AES256. You and the downstream system should plan how to set this
    # field because the values must not conflict with each other.
    member encryption_type : (AWS::MediaLive::SrtEncryptionType | ::String), "encryptionType", converter: AWS::MediaLive::Converters::SrtEncryptionType

    # The latency value, in milliseconds, that is proposed during the SRT
    # connection handshake. SRT will choose the maximum of the values
    # proposed by the sender and receiver. On the sender side, latency is
    # the amount of time a packet is held to give it a chance to be
    # delivered successfully. On the receiver side, latency is the amount of
    # time the packet is held before delivering to the application, aiding
    # in packet recovery and matching as closely as possible the packet
    # timing of the sender. Range: 40-16000 milliseconds.
    member latency : ::Int32, "latency"

    define_shape_methods
  end

  # The configured settings for SRT inputs (caller and listener).
  class SrtSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member srt_caller_sources : ::Array(AWS::MediaLive::SrtCallerSource), "srtCallerSources"

    member srt_listener_settings : AWS::MediaLive::SrtListenerSettings, "srtListenerSettings"

    define_shape_methods
  end

  # Configures the settings for SRT inputs. Provide either srtCallerSources
  # (for SRT_CALLER type) OR srtListenerSettings (for SRT_LISTENER type),
  # not both.
  class SrtSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member srt_caller_sources : ::Array(AWS::MediaLive::SrtCallerSourceRequest), "srtCallerSources"

    member srt_listener_settings : AWS::MediaLive::SrtListenerSettingsRequest, "srtListenerSettings"

    define_shape_methods
  end

  # Standard Hls Settings
  class StandardHlsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List all the audio groups that are used with the video output stream.
    # Input all the audio GROUP-IDs that are associated to the video,
    # separate by ','.
    member audio_rendition_sets : ::String, "audioRenditionSets"

    # **Required.**
    member m3u8_settings : AWS::MediaLive::M3u8Settings, "m3u8Settings", required: true

    define_shape_methods
  end

  # Placeholder documentation for StartChannelRequest
  class StartChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A request to start a channel
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    define_shape_methods
  end

  # Placeholder documentation for StartChannelResponse
  class StartChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # Runtime details for the pipelines of a running channel.
    member pipeline_details : ::Array(AWS::MediaLive::PipelineDetail), "pipelineDetails"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for VPC output
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # Requested engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video in an
    # MPEG-2 transport stream. Such a channel uses this specification
    # instead of inputSpecification, and every input attached to it is a
    # MEDIACONNECT or MEDIACONNECT_ROUTER input.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # Placeholder documentation for StartDeleteMonitorDeploymentRequest
  class StartDeleteMonitorDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A signal map's identifier. Can be either be its id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for StartDeleteMonitorDeploymentResponse
  class StartDeleteMonitorDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A signal map's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member cloud_watch_alarm_template_group_ids : ::Array(::String), "cloudWatchAlarmTemplateGroupIds"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn"

    # Error message associated with a failed creation or failed update
    # attempt of a signal map.
    member error_message : ::String, "errorMessage"

    member event_bridge_rule_template_group_ids : ::Array(::String), "eventBridgeRuleTemplateGroupIds"

    member failed_media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "failedMediaResourceMap"

    # A signal map's id.
    member id : ::String, "id"

    member last_discovered_at : ::Time, "lastDiscoveredAt", converter: AWS::JSON::DateTimeStringConverter

    member last_successful_monitor_deployment : AWS::MediaLive::SuccessfulMonitorDeployment, "lastSuccessfulMonitorDeployment"

    member media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "mediaResourceMap"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # If true, there are pending monitor changes for this signal map that
    # can be deployed.
    member monitor_changes_pending_deployment : ::Bool, "monitorChangesPendingDeployment"

    member monitor_deployment : AWS::MediaLive::MonitorDeployment, "monitorDeployment"

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member status : (AWS::MediaLive::SignalMapStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapStatus

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for StartInputDeviceMaintenanceWindowRequest
  class StartInputDeviceMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the input device to start a maintenance window for.
    # For example, hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for StartInputDeviceMaintenanceWindowResponse
  class StartInputDeviceMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Placeholder documentation for StartInputDeviceRequest
  class StartInputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the input device to start. For example,
    # hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for StartInputDeviceResponse
  class StartInputDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Placeholder documentation for StartMonitorDeploymentRequest
  class StartMonitorDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member dry_run : ::Bool, "dryRun"

    # **Required.**
    # A signal map's identifier. Can be either be its id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for StartMonitorDeploymentResponse
  class StartMonitorDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A signal map's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member cloud_watch_alarm_template_group_ids : ::Array(::String), "cloudWatchAlarmTemplateGroupIds"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn"

    # Error message associated with a failed creation or failed update
    # attempt of a signal map.
    member error_message : ::String, "errorMessage"

    member event_bridge_rule_template_group_ids : ::Array(::String), "eventBridgeRuleTemplateGroupIds"

    member failed_media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "failedMediaResourceMap"

    # A signal map's id.
    member id : ::String, "id"

    member last_discovered_at : ::Time, "lastDiscoveredAt", converter: AWS::JSON::DateTimeStringConverter

    member last_successful_monitor_deployment : AWS::MediaLive::SuccessfulMonitorDeployment, "lastSuccessfulMonitorDeployment"

    member media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "mediaResourceMap"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # If true, there are pending monitor changes for this signal map that
    # can be deployed.
    member monitor_changes_pending_deployment : ::Bool, "monitorChangesPendingDeployment"

    member monitor_deployment : AWS::MediaLive::MonitorDeployment, "monitorDeployment"

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member status : (AWS::MediaLive::SignalMapStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapStatus

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for StartMultiplexRequest
  class StartMultiplexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    define_shape_methods
  end

  # Placeholder documentation for StartMultiplexResponse
  class StartMultiplexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the multiplex.
    member arn : ::String, "arn"

    # A list of availability zones for the multiplex.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of the multiplex output destinations.
    member destinations : ::Array(AWS::MediaLive::MultiplexOutputDestination), "destinations"

    # The unique id of the multiplex.
    member id : ::String, "id"

    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings"

    # The name of the multiplex.
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The number of programs in the multiplex.
    member program_count : ::Int32, "programCount"

    # The current state of the multiplex.
    member state : (AWS::MediaLive::MultiplexState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Settings to identify the start of the clip.
  class StartTimecode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The timecode for the frame where you want to start the clip. Optional;
    # if not specified, the clip starts at first frame in the file. Enter
    # the timecode as HH:MM:SS:FF or HH:MM:SS;FF.
    member timecode : ::String, "timecode"

    define_shape_methods
  end

  # Placeholder documentation for StartUpdateSignalMapRequest
  class StartUpdateSignalMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cloud_watch_alarm_template_group_identifiers : ::Array(::String), "cloudWatchAlarmTemplateGroupIdentifiers"

    # A resource's optional description.
    member description : ::String, "description"

    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn"

    member event_bridge_rule_template_group_identifiers : ::Array(::String), "eventBridgeRuleTemplateGroupIdentifiers"

    # If true, will force a rediscovery of a signal map if an unchanged
    # discoveryEntryPointArn is provided.
    member force_rediscovery : ::Bool, "forceRediscovery"

    # **Required.**
    # A signal map's identifier. Can be either be its id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    define_shape_methods
  end

  # Placeholder documentation for StartUpdateSignalMapResponse
  class StartUpdateSignalMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A signal map's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member cloud_watch_alarm_template_group_ids : ::Array(::String), "cloudWatchAlarmTemplateGroupIds"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A top-level supported AWS resource ARN to discovery a signal map from.
    member discovery_entry_point_arn : ::String, "discoveryEntryPointArn"

    # Error message associated with a failed creation or failed update
    # attempt of a signal map.
    member error_message : ::String, "errorMessage"

    member event_bridge_rule_template_group_ids : ::Array(::String), "eventBridgeRuleTemplateGroupIds"

    member failed_media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "failedMediaResourceMap"

    # A signal map's id.
    member id : ::String, "id"

    member last_discovered_at : ::Time, "lastDiscoveredAt", converter: AWS::JSON::DateTimeStringConverter

    member last_successful_monitor_deployment : AWS::MediaLive::SuccessfulMonitorDeployment, "lastSuccessfulMonitorDeployment"

    member media_resource_map : ::Hash(::String, AWS::MediaLive::MediaResource), "mediaResourceMap"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # If true, there are pending monitor changes for this signal map that
    # can be deployed.
    member monitor_changes_pending_deployment : ::Bool, "monitorChangesPendingDeployment"

    member monitor_deployment : AWS::MediaLive::MonitorDeployment, "monitorDeployment"

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member status : (AWS::MediaLive::SignalMapStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapStatus

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Settings for the action to activate a static image.
  class StaticImageActivateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration in milliseconds for the image to remain on the video. If
    # omitted or set to 0 the duration is unlimited and the image will
    # remain until it is explicitly deactivated.
    member duration : ::Int32, "duration"

    # The time in milliseconds for the image to fade in. The fade-in starts
    # at the start time of the overlay. Default is 0 (no fade-in).
    member fade_in : ::Int32, "fadeIn"

    # Applies only if a duration is specified. The time in milliseconds for
    # the image to fade out. The fade-out starts when the duration time is
    # hit, so it effectively extends the duration. Default is 0 (no
    # fade-out).
    member fade_out : ::Int32, "fadeOut"

    # The height of the image when inserted into the video, in pixels. The
    # overlay will be scaled up or down to the specified height. Leave blank
    # to use the native height of the overlay.
    member height : ::Int32, "height"

    # **Required.**
    # The location and filename of the image file to overlay on the video.
    # The file must be a 32-bit BMP, PNG, or TGA file, and must not be
    # larger (in pixels) than the input video.
    member image : AWS::MediaLive::InputLocation, "image", required: true

    # Placement of the left edge of the overlay relative to the left edge of
    # the video frame, in pixels. 0 (the default) is the left edge of the
    # frame. If the placement causes the overlay to extend beyond the right
    # edge of the underlying video, then the overlay is cropped on the
    # right.
    member image_x : ::Int32, "imageX"

    # Placement of the top edge of the overlay relative to the top edge of
    # the video frame, in pixels. 0 (the default) is the top edge of the
    # frame. If the placement causes the overlay to extend beyond the bottom
    # edge of the underlying video, then the overlay is cropped on the
    # bottom.
    member image_y : ::Int32, "imageY"

    # The number of the layer, 0 to 7. There are 8 layers that can be
    # overlaid on the video, each layer with a different image. The layers
    # are in Z order, which means that overlays with higher values of layer
    # are inserted on top of overlays with lower values of layer. Default is
    # 0.
    member layer : ::Int32, "layer"

    # Opacity of image where 0 is transparent and 100 is fully opaque.
    # Default is 100.
    member opacity : ::Int32, "opacity"

    # The width of the image when inserted into the video, in pixels. The
    # overlay will be scaled up or down to the specified width. Leave blank
    # to use the native width of the overlay.
    member width : ::Int32, "width"

    define_shape_methods
  end

  # Settings for the action to deactivate the image in a specific layer.
  class StaticImageDeactivateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time in milliseconds for the image to fade out. Default is 0 (no
    # fade-out).
    member fade_out : ::Int32, "fadeOut"

    # The image overlay layer to deactivate, 0 to 7. Default is 0.
    member layer : ::Int32, "layer"

    define_shape_methods
  end

  # Settings for the action to activate a static image.
  class StaticImageOutputActivateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration in milliseconds for the image to remain on the video. If
    # omitted or set to 0 the duration is unlimited and the image will
    # remain until it is explicitly deactivated.
    member duration : ::Int32, "duration"

    # The time in milliseconds for the image to fade in. The fade-in starts
    # at the start time of the overlay. Default is 0 (no fade-in).
    member fade_in : ::Int32, "fadeIn"

    # Applies only if a duration is specified. The time in milliseconds for
    # the image to fade out. The fade-out starts when the duration time is
    # hit, so it effectively extends the duration. Default is 0 (no
    # fade-out).
    member fade_out : ::Int32, "fadeOut"

    # The height of the image when inserted into the video, in pixels. The
    # overlay will be scaled up or down to the specified height. Leave blank
    # to use the native height of the overlay.
    member height : ::Int32, "height"

    # **Required.**
    # The location and filename of the image file to overlay on the video.
    # The file must be a 32-bit BMP, PNG, or TGA file, and must not be
    # larger (in pixels) than the input video.
    member image : AWS::MediaLive::InputLocation, "image", required: true

    # Placement of the left edge of the overlay relative to the left edge of
    # the video frame, in pixels. 0 (the default) is the left edge of the
    # frame. If the placement causes the overlay to extend beyond the right
    # edge of the underlying video, then the overlay is cropped on the
    # right.
    member image_x : ::Int32, "imageX"

    # Placement of the top edge of the overlay relative to the top edge of
    # the video frame, in pixels. 0 (the default) is the top edge of the
    # frame. If the placement causes the overlay to extend beyond the bottom
    # edge of the underlying video, then the overlay is cropped on the
    # bottom.
    member image_y : ::Int32, "imageY"

    # The number of the layer, 0 to 7. There are 8 layers that can be
    # overlaid on the video, each layer with a different image. The layers
    # are in Z order, which means that overlays with higher values of layer
    # are inserted on top of overlays with lower values of layer. Default is
    # 0.
    member layer : ::Int32, "layer"

    # Opacity of image where 0 is transparent and 100 is fully opaque.
    # Default is 100.
    member opacity : ::Int32, "opacity"

    # **Required.**
    # The name(s) of the output(s) the activation should apply to.
    member output_names : ::Array(::String), "outputNames", required: true

    # The width of the image when inserted into the video, in pixels. The
    # overlay will be scaled up or down to the specified width. Leave blank
    # to use the native width of the overlay.
    member width : ::Int32, "width"

    define_shape_methods
  end

  # Settings for the action to deactivate the image in a specific layer.
  class StaticImageOutputDeactivateScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time in milliseconds for the image to fade out. Default is 0 (no
    # fade-out).
    member fade_out : ::Int32, "fadeOut"

    # The image overlay layer to deactivate, 0 to 7. Default is 0.
    member layer : ::Int32, "layer"

    # **Required.**
    # The name(s) of the output(s) the deactivation should apply to.
    member output_names : ::Array(::String), "outputNames", required: true

    define_shape_methods
  end

  # Static Key Settings
  class StaticKeySettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URL of the license server used for protecting content.
    member key_provider_server : AWS::MediaLive::InputLocation, "keyProviderServer"

    # **Required.**
    # Static key value as a 32 character hexadecimal string.
    member static_key_value : ::String, "staticKeyValue", required: true

    define_shape_methods
  end

  # Placeholder documentation for StopChannelRequest
  class StopChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A request to stop a running channel
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    define_shape_methods
  end

  # Placeholder documentation for StopChannelResponse
  class StopChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the channel.
    member arn : ::String, "arn"

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # The class for this channel. STANDARD for a channel with two pipelines
    # or SINGLE_PIPELINE for a channel with one pipeline.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass

    # A list of destinations of the channel. For UDP outputs, there is one
    # destination per output. For other types (HLS, for example), there is
    # one destination per packager.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The endpoints where outgoing connections initiate from
    member egress_endpoints : ::Array(AWS::MediaLive::ChannelEgressEndpoint), "egressEndpoints"

    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    # The unique id of the channel.
    member id : ::String, "id"

    # List of input attachments for channel.
    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level being written to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceStatus, "maintenance"

    # The name of the channel. (user-mutable)
    member name : ::String, "name"

    # Runtime details for the pipelines of a running channel.
    member pipeline_details : ::Array(AWS::MediaLive::PipelineDetail), "pipelineDetails"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The Amazon Resource Name (ARN) of the role assumed when running the
    # Channel.
    member role_arn : ::String, "roleArn"

    member state : (AWS::MediaLive::ChannelState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for VPC output
    member vpc : AWS::MediaLive::VpcOutputSettingsDescription, "vpc"

    # Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::DescribeAnywhereSettings, "anywhereSettings"

    # Requested engine version for this channel.
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionResponse, "channelEngineVersion"

    # Linked Channel Settings for this channel.
    member linked_channel_settings : AWS::MediaLive::DescribeLinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::DescribeInferenceSettings, "inferenceSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. This
    # field is present only on a channel that ingests JPEG XS video in an
    # MPEG-2 transport stream. Such a channel uses this specification
    # instead of inputSpecification, and every input attached to it is a
    # MEDIACONNECT or MEDIACONNECT_ROUTER input.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # Placeholder documentation for StopInputDeviceRequest
  class StopInputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the input device to stop. For example,
    # hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    define_shape_methods
  end

  # Placeholder documentation for StopInputDeviceResponse
  class StopInputDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Placeholder documentation for StopMultiplexRequest
  class StopMultiplexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    define_shape_methods
  end

  # Placeholder documentation for StopMultiplexResponse
  class StopMultiplexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique arn of the multiplex.
    member arn : ::String, "arn"

    # A list of availability zones for the multiplex.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of the multiplex output destinations.
    member destinations : ::Array(AWS::MediaLive::MultiplexOutputDestination), "destinations"

    # The unique id of the multiplex.
    member id : ::String, "id"

    # Configuration for a multiplex event.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings"

    # The name of the multiplex.
    member name : ::String, "name"

    # The number of currently healthy pipelines.
    member pipelines_running_count : ::Int32, "pipelinesRunningCount"

    # The number of programs in the multiplex.
    member program_count : ::Int32, "programCount"

    # The current state of the multiplex.
    member state : (AWS::MediaLive::MultiplexState | ::String), "state", converter: AWS::MediaLive::Converters::MultiplexState

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Settings to identify the end of the clip.
  class StopTimecode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you specify a StopTimecode in an input (in order to clip the file),
    # you can specify if you want the clip to exclude (the default) or
    # include the frame specified by the timecode.
    member last_frame_clipping_behavior : (AWS::MediaLive::LastFrameClippingBehavior | ::String), "lastFrameClippingBehavior", converter: AWS::MediaLive::Converters::LastFrameClippingBehavior

    # The timecode for the frame where you want to stop the clip. Optional;
    # if not specified, the clip continues to the end of the file. Enter the
    # timecode as HH:MM:SS:FF or HH:MM:SS;FF.
    member timecode : ::String, "timecode"

    define_shape_methods
  end

  # Represents the latest successful monitor deployment of a signal map.
  class SuccessfulMonitorDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # URI associated with a signal map's monitor deployment.
    member details_uri : ::String, "detailsUri", required: true

    # **Required.**
    member status : (AWS::MediaLive::SignalMapMonitorDeploymentStatus | ::String), "status", converter: AWS::MediaLive::Converters::SignalMapMonitorDeploymentStatus, required: true

    define_shape_methods
  end

  # Teletext Destination Settings
  class TeletextDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Teletext Source Settings
  class TeletextSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optionally defines a region where TTML style captions will be
    # displayed
    member output_rectangle : AWS::MediaLive::CaptionRectangle, "outputRectangle"

    # Specifies the teletext page number within the data stream from which
    # to extract captions. Range of 0x100 (256) to 0x8FF (2303). Unused for
    # passthrough. Should be specified as a hexadecimal string with no "0x"
    # prefix.
    member page_number : ::String, "pageNumber"

    define_shape_methods
  end

  # Temporal Filter Post Filter Sharpening
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::TemporalFilterPostFilterSharpening, TemporalFilterPostFilterSharpening,
    {Auto, "AUTO", ""},
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Temporal Filter Settings
  class TemporalFilterSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you enable this filter, the results are the following:
    # - If the source content is noisy (it contains excessive digital
    #   artifacts), the filter cleans up the source.
    # - If the source content is already clean, the filter tends to decrease
    #   the bitrate, especially when the rate control mode is QVBR.
    member post_filter_sharpening : (AWS::MediaLive::TemporalFilterPostFilterSharpening | ::String), "postFilterSharpening", converter: AWS::MediaLive::Converters::TemporalFilterPostFilterSharpening

    # Choose a filter strength. We recommend a strength of 1 or 2. A higher
    # strength might take out good information, resulting in an image that
    # is overly soft.
    member strength : (AWS::MediaLive::TemporalFilterStrength | ::String), "strength", converter: AWS::MediaLive::Converters::TemporalFilterStrength

    define_shape_methods
  end

  # Temporal Filter Strength
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::TemporalFilterStrength, TemporalFilterStrength,
    {Auto, "AUTO", ""},
    {Strength1, "STRENGTH_1", ""},
    {Strength2, "STRENGTH_2", ""},
    {Strength3, "STRENGTH_3", ""},
    {Strength4, "STRENGTH_4", ""},
    {Strength5, "STRENGTH_5", ""},
    {Strength6, "STRENGTH_6", ""},
    {Strength7, "STRENGTH_7", ""},
    {Strength8, "STRENGTH_8", ""},
    {Strength9, "STRENGTH_9", ""},
    {Strength10, "STRENGTH_10", ""},
    {Strength11, "STRENGTH_11", ""},
    {Strength12, "STRENGTH_12", ""},
    {Strength13, "STRENGTH_13", ""},
    {Strength14, "STRENGTH_14", ""},
    {Strength15, "STRENGTH_15", ""},
    {Strength16, "STRENGTH_16", ""},
  )

  # Text Caption Position Settings
  class TextCaptionPositionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the vertical position of the top edge of the caption
    # relative to the top of the output as a percentage. A value of 0 places
    # the caption at the top of the output and 100 at the bottom.
    member y_position_percentage : ::Int32, "yPositionPercentage"

    define_shape_methods
  end

  # Details of a single thumbnail
  class Thumbnail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The binary data for the latest thumbnail.
    member body : ::String, "body"

    # The content type for the latest thumbnail.
    member content_type : ::String, "contentType"

    # Thumbnail Type
    member thumbnail_type : (AWS::MediaLive::ThumbnailType | ::String), "thumbnailType", converter: AWS::MediaLive::Converters::ThumbnailType

    # Time stamp for the latest thumbnail.
    member time_stamp : ::Time, "timeStamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Thumbnail Configuration
  class ThumbnailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables the thumbnail feature. The feature generates thumbnails of the
    # incoming video in each pipeline in the channel. AUTO turns the feature
    # on, DISABLE turns the feature off.
    member state : (AWS::MediaLive::ThumbnailState | ::String), "state", converter: AWS::MediaLive::Converters::ThumbnailState, required: true

    define_shape_methods
  end

  # Thumbnail details for one pipeline of a running channel.
  class ThumbnailDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pipeline ID
    member pipeline_id : ::String, "pipelineId"

    # thumbnails of a single pipeline
    member thumbnails : ::Array(AWS::MediaLive::Thumbnail), "thumbnails"

    define_shape_methods
  end

  # Thumbnail State
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ThumbnailState, ThumbnailState,
    {Auto, "AUTO", ""},
    {Disabled, "DISABLED", ""},
  )

  # Thumbnail type.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::ThumbnailType, ThumbnailType,
    {Unspecified, "UNSPECIFIED", ""},
    {CurrentActive, "CURRENT_ACTIVE", ""},
  )

  # Timecode Burnin Font Size
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::TimecodeBurninFontSize, TimecodeBurninFontSize,
    {ExtraSmall10, "EXTRA_SMALL_10", ""},
    {Large48, "LARGE_48", ""},
    {Medium32, "MEDIUM_32", ""},
    {Small16, "SMALL_16", ""},
  )

  # Timecode Burnin Position
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::TimecodeBurninPosition, TimecodeBurninPosition,
    {BottomCenter, "BOTTOM_CENTER", ""},
    {BottomLeft, "BOTTOM_LEFT", ""},
    {BottomRight, "BOTTOM_RIGHT", ""},
    {MiddleCenter, "MIDDLE_CENTER", ""},
    {MiddleLeft, "MIDDLE_LEFT", ""},
    {MiddleRight, "MIDDLE_RIGHT", ""},
    {TopCenter, "TOP_CENTER", ""},
    {TopLeft, "TOP_LEFT", ""},
    {TopRight, "TOP_RIGHT", ""},
  )

  # Timecode Burnin Settings
  class TimecodeBurninSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Choose a timecode burn-in font size
    member font_size : (AWS::MediaLive::TimecodeBurninFontSize | ::String), "fontSize", converter: AWS::MediaLive::Converters::TimecodeBurninFontSize, required: true

    # **Required.**
    # Choose a timecode burn-in output position
    member position : (AWS::MediaLive::TimecodeBurninPosition | ::String), "position", converter: AWS::MediaLive::Converters::TimecodeBurninPosition, required: true

    # Create a timecode burn-in prefix (optional)
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Timecode Config
  class TimecodeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the source for the timecode that will be associated with
    # the events outputs. -Embedded (embedded): Initialize the output
    # timecode with timecode from the the source. If no embedded timecode is
    # detected in the source, the system falls back to using "Start at 0"
    # (zerobased). -System Clock (systemclock): Use the UTC time. -Start at
    # 0 (zerobased): The time of the first frame of the event will be
    # 00:00:00:00.
    member source : (AWS::MediaLive::TimecodeConfigSource | ::String), "source", converter: AWS::MediaLive::Converters::TimecodeConfigSource, required: true

    # Threshold in frames beyond which output timecode is resynchronized to
    # the input timecode. Discrepancies below this threshold are permitted
    # to avoid unnecessary discontinuities in the output timecode. No
    # timecode sync when this is not specified.
    member sync_threshold : ::Int32, "syncThreshold"

    define_shape_methods
  end

  # Timecode Config Source
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::TimecodeConfigSource, TimecodeConfigSource,
    {Embedded, "EMBEDDED", ""},
    {Systemclock, "SYSTEMCLOCK", ""},
    {Zerobased, "ZEROBASED", ""},
  )

  # Settings for the action to insert ID3 metadata (as a one-time action) in
  # applicable output groups.
  class TimedMetadataScheduleActionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enter a base64 string that contains one or more fully formed ID3
    # tags.See the ID3 specification: http://id3.org/id3v2.4.0-structure
    member id3 : ::String, "id3", required: true

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Placeholder documentation for TooManyRequestsException
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # A request to transfer an input device.
  class TransferInputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of this input device. For example, hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    # The AWS account ID (12 digits) for the recipient of the device
    # transfer.
    member target_customer_id : ::String, "targetCustomerId"

    # The target AWS region to transfer the device.
    member target_region : ::String, "targetRegion"

    # An optional message for the recipient. Maximum 280 characters.
    member transfer_message : ::String, "transferMessage"

    define_shape_methods
  end

  # Placeholder documentation for TransferInputDeviceResponse
  class TransferInputDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about the input device that is being transferred.
  class TransferringInputDeviceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the input device.
    member id : ::String, "id"

    # The optional message that the sender has attached to the transfer.
    member message : ::String, "message"

    # The AWS account ID for the recipient of the input device transfer.
    member target_customer_id : ::String, "targetCustomerId"

    # The type (direction) of the input device transfer.
    member transfer_type : (AWS::MediaLive::InputDeviceTransferType | ::String), "transferType", converter: AWS::MediaLive::Converters::InputDeviceTransferType

    define_shape_methods
  end

  # Ttml Destination Settings
  class TtmlDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls the source of style and position information for the output
    # captions. PASSTHROUGH - Preserve the style and position from the
    # source captions. USE_CONFIGURED - Don't pass through the style. The
    # output captions will use the default styling. MANUAL - Applies the
    # specified styling and positioning. All other styling and positioning
    # is given default values.
    member style_control : (AWS::MediaLive::TtmlDestinationStyleControl | ::String), "styleControl", converter: AWS::MediaLive::Converters::TtmlDestinationStyleControl

    # Specifies the position of the output captions. Applies only when
    # styleControl is set to manual.
    member position : AWS::MediaLive::TextCaptionPositionSettings, "position"

    define_shape_methods
  end

  # Ttml Destination Style Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::TtmlDestinationStyleControl, TtmlDestinationStyleControl,
    {Passthrough, "PASSTHROUGH", ""},
    {UseConfigured, "USE_CONFIGURED", ""},
    {Manual, "MANUAL", ""},
  )

  # Udp Container Settings
  class UdpContainerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member m2ts_settings : AWS::MediaLive::M2tsSettings, "m2tsSettings"

    define_shape_methods
  end

  # Udp Group Settings
  class UdpGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies behavior of last resort when input video is lost, and no
    # more backup inputs are available. When dropTs is selected the entire
    # transport stream will stop being emitted. When dropProgram is selected
    # the program can be dropped from the transport stream (and replaced
    # with null packets to meet the TS bitrate requirement). Or, when
    # emitProgram is chosen the transport stream will continue to be
    # produced normally with repeat frames, black frames, or slate frames
    # substituted for the absent input video.
    member input_loss_action : (AWS::MediaLive::InputLossActionForUdpOut | ::String), "inputLossAction", converter: AWS::MediaLive::Converters::InputLossActionForUdpOut

    # Indicates ID3 frame that has the timecode.
    member timed_metadata_id3_frame : (AWS::MediaLive::UdpTimedMetadataId3Frame | ::String), "timedMetadataId3Frame", converter: AWS::MediaLive::Converters::UdpTimedMetadataId3Frame

    # Timed Metadata interval in seconds.
    member timed_metadata_id3_period : ::Int32, "timedMetadataId3Period"

    define_shape_methods
  end

  # Udp Output Settings
  class UdpOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # UDP output buffering in milliseconds. Larger values increase latency
    # through the transcoder but simultaneously assist the transcoder in
    # maintaining a constant, low-jitter UDP/RTP output while accommodating
    # clock recovery, input switching, input disruptions, picture
    # reordering, etc.
    member buffer_msec : ::Int32, "bufferMsec"

    # **Required.**
    member container_settings : AWS::MediaLive::UdpContainerSettings, "containerSettings", required: true

    # **Required.**
    # Destination address and port number for RTP or UDP packets. Can be
    # unicast or multicast RTP or UDP (eg. rtp://239.10.10.10:5001 or
    # udp://10.100.100.100:5002).
    member destination : AWS::MediaLive::OutputLocationRef, "destination", required: true

    # Settings for enabling and adjusting Forward Error Correction on UDP
    # outputs.
    member fec_output_settings : AWS::MediaLive::FecOutputSettings, "fecOutputSettings"

    define_shape_methods
  end

  # Udp Timed Metadata Id3 Frame
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::UdpTimedMetadataId3Frame, UdpTimedMetadataId3Frame,
    {None, "NONE", ""},
    {Priv, "PRIV", ""},
    {Tdrl, "TDRL", ""},
  )

  struct UnprocessableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "message"

    # A collection of validation error responses.
    member validation_errors : ::Array(AWS::MediaLive::ValidationError), "validationErrors"

    define_shape_methods
  end

  # Placeholder documentation for UnprocessableEntityException
  class UnprocessableEntityException < ServiceError
    json_error UnprocessableEntityExceptionPayload, message: message, message_key: "message"
  end

  # List of account configuration parameters to update.
  class UpdateAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member account_configuration : AWS::MediaLive::AccountConfiguration, "accountConfiguration"

    define_shape_methods
  end

  # Placeholder documentation for UpdateAccountConfigurationResponse
  class UpdateAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member account_configuration : AWS::MediaLive::AccountConfiguration, "accountConfiguration"

    define_shape_methods
  end

  # Channel class that the channel should be updated to.
  class UpdateChannelClassRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channel class that you wish to update this channel to use.
    member channel_class : (AWS::MediaLive::ChannelClass | ::String), "channelClass", converter: AWS::MediaLive::Converters::ChannelClass, required: true

    # **Required.**
    # Channel Id of the channel whose class should be updated.
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    # A list of output destinations for this channel.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    define_shape_methods
  end

  # Placeholder documentation for UpdateChannelClassResponse
  class UpdateChannelClassResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member channel : AWS::MediaLive::Channel, "channel"

    define_shape_methods
  end

  # A request to update the channel placement group
  class UpdateChannelPlacementGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the channel placement group.
    member channel_placement_group_id : ::String, "ChannelPlacementGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelPlacementGroupId"}

    # **Required.**
    # The ID of the cluster.
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # Include this parameter only if you want to change the current name of
    # the ChannelPlacementGroup. Specify a name that is unique in the
    # Cluster. You can't change the name. Names are case-sensitive.
    member name : ::String, "name"

    # Include this parameter only if you want to change the list of Nodes
    # that are associated with the ChannelPlacementGroup.
    member nodes : ::Array(::String), "nodes"

    define_shape_methods
  end

  # Placeholder documentation for UpdateChannelPlacementGroupResponse
  class UpdateChannelPlacementGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this ChannelPlacementGroup. It is automatically assigned
    # when the ChannelPlacementGroup is created.
    member arn : ::String, "arn"

    # Used in ListChannelPlacementGroupsResult
    member channels : ::Array(::String), "channels"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The ID of the ChannelPlacementGroup. Unique in the AWS account. The ID
    # is the resource-id portion of the ARN.
    member id : ::String, "id"

    # The name that you specified for the ChannelPlacementGroup.
    member name : ::String, "name"

    # An array with one item, which is the single Node that is associated
    # with the ChannelPlacementGroup.
    member nodes : ::Array(::String), "nodes"

    # The current state of the ChannelPlacementGroup.
    member state : (AWS::MediaLive::ChannelPlacementGroupState | ::String), "state", converter: AWS::MediaLive::Converters::ChannelPlacementGroupState

    define_shape_methods
  end

  # A request to update a channel.
  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specification of CDI inputs for this channel
    member cdi_input_specification : AWS::MediaLive::CdiInputSpecification, "cdiInputSpecification"

    # **Required.**
    # channel ID
    member channel_id : ::String, "ChannelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelId"}

    # A list of output destinations for this channel.
    member destinations : ::Array(AWS::MediaLive::OutputDestination), "destinations"

    # The encoder settings for this channel.
    member encoder_settings : AWS::MediaLive::EncoderSettings, "encoderSettings"

    member input_attachments : ::Array(AWS::MediaLive::InputAttachment), "inputAttachments"

    # Specification of network and file inputs for this channel
    member input_specification : AWS::MediaLive::InputSpecification, "inputSpecification"

    # The log level to write to CloudWatch Logs.
    member log_level : (AWS::MediaLive::LogLevel | ::String), "logLevel", converter: AWS::MediaLive::Converters::LogLevel

    # Maintenance settings for this channel.
    member maintenance : AWS::MediaLive::MaintenanceUpdateSettings, "maintenance"

    # The name of the channel.
    member name : ::String, "name"

    # An optional Amazon Resource Name (ARN) of the role to assume when
    # running the Channel. If you do not specify this on an update call but
    # the role was previously set that role will be removed.
    member role_arn : ::String, "roleArn"

    # Channel engine version for this channel
    member channel_engine_version : AWS::MediaLive::ChannelEngineVersionRequest, "channelEngineVersion"

    member dry_run : ::Bool, "dryRun"

    # The Elemental Anywhere settings for this channel.
    member anywhere_settings : AWS::MediaLive::AnywhereSettings, "anywhereSettings"

    # The linked channel settings for the channel.
    member linked_channel_settings : AWS::MediaLive::LinkedChannelSettings, "linkedChannelSettings"

    # A list of IDs for all the Input Security Groups attached to the
    # channel.
    member channel_security_groups : ::Array(::String), "channelSecurityGroups"

    # Include this setting to include Elemental Inference features in this
    # channel.
    member inference_settings : AWS::MediaLive::InferenceSettings, "inferenceSettings"

    # When using MediaConnect Router as the source of a MediaLive input
    # there's a special handoff that occurs when a router output is created.
    # This group of settings is set on your behalf by the MediaConnect
    # Router service using this set of settings. This setting object can
    # only by used by that service.
    member special_router_settings : AWS::MediaLive::SpecialRouterSettings, "specialRouterSettings"

    # Specification of the JPEG XS (TR-07) input for this channel. Set this
    # field instead of inputSpecification when the channel ingests JPEG XS
    # video in an MPEG-2 transport stream. Every input attached to the
    # channel must be a MEDIACONNECT or MEDIACONNECT_ROUTER input. You can't
    # set this field together with inputSpecification or
    # cdiInputSpecification, on a MediaLive Anywhere channel, or on a
    # channel that has a multiplex output destination. To switch an existing
    # channel between inputSpecification and jpegXsInputSpecification, stop
    # the channel first.
    member jpeg_xs_input_specification : AWS::MediaLive::JpegXsInputSpecification, "jpegXsInputSpecification"

    define_shape_methods
  end

  # Placeholder documentation for UpdateChannelResponse
  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member channel : AWS::MediaLive::Channel, "channel"

    define_shape_methods
  end

  # Placeholder documentation for UpdateCloudWatchAlarmTemplateGroupRequest
  class UpdateCloudWatchAlarmTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for UpdateCloudWatchAlarmTemplateGroupResponse
  class UpdateCloudWatchAlarmTemplateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cloudwatch alarm template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for UpdateCloudWatchAlarmTemplateRequest
  class UpdateCloudWatchAlarmTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member comparison_operator : (AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator | ::String), "comparisonOperator", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateComparisonOperator

    # The number of datapoints within the evaluation period that must be
    # breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # A resource's optional description.
    member description : ::String, "description"

    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods"

    # A cloudwatch alarm template group's identifier. Can be either be its
    # id or current name.
    member group_identifier : ::String, "groupIdentifier"

    # **Required.**
    # A cloudwatch alarm template's identifier. Can be either be its id or
    # current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The name of the metric associated with the alarm. Must be compatible
    # with targetResourceType.
    member metric_name : ::String, "metricName"

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    # The period, in seconds, over which the specified statistic is applied.
    member period : ::Int32, "period"

    member statistic : (AWS::MediaLive::CloudWatchAlarmTemplateStatistic | ::String), "statistic", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateStatistic

    member target_resource_type : (AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType | ::String), "targetResourceType", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTargetResourceType

    # The threshold value to compare with the specified statistic.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter

    member treat_missing_data : (AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData | ::String), "treatMissingData", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTreatMissingData

    define_shape_methods
  end

  # Placeholder documentation for UpdateCloudWatchAlarmTemplateResponse
  class UpdateCloudWatchAlarmTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cloudwatch alarm template's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member comparison_operator : (AWS::MediaLive::CloudWatchAlarmTemplateComparisonOperator | ::String), "comparisonOperator", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateComparisonOperator

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of datapoints within the evaluation period that must be
    # breaching to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # A resource's optional description.
    member description : ::String, "description"

    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods"

    # A cloudwatch alarm template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId"

    # A cloudwatch alarm template's id. AWS provided templates have ids that
    # start with `aws-`
    member id : ::String, "id"

    # The name of the metric associated with the alarm. Must be compatible
    # with targetResourceType.
    member metric_name : ::String, "metricName"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    # The period, in seconds, over which the specified statistic is applied.
    member period : ::Int32, "period"

    member statistic : (AWS::MediaLive::CloudWatchAlarmTemplateStatistic | ::String), "statistic", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateStatistic

    member tags : ::Hash(::String, ::String), "tags"

    member target_resource_type : (AWS::MediaLive::CloudWatchAlarmTemplateTargetResourceType | ::String), "targetResourceType", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTargetResourceType

    # The threshold value to compare with the specified statistic.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter

    member treat_missing_data : (AWS::MediaLive::CloudWatchAlarmTemplateTreatMissingData | ::String), "treatMissingData", converter: AWS::MediaLive::Converters::CloudWatchAlarmTemplateTreatMissingData

    define_shape_methods
  end

  # A request to update the cluster.
  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # Include this parameter only if you want to change the current name of
    # the Cluster. Specify a name that is unique in the AWS account. You
    # can't change the name. Names are case-sensitive.
    member name : ::String, "name"

    # Include this property only if you want to change the current
    # connections between the Nodes in the Cluster and the Networks the
    # Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettingsUpdateRequest, "networkSettings"

    define_shape_methods
  end

  # Placeholder documentation for UpdateClusterResponse
  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Cluster.
    member arn : ::String, "arn"

    # An array of the IDs of the Channels that are associated with this
    # Cluster. One Channel is associated with the Cluster as follows: A
    # Channel belongs to a ChannelPlacementGroup. A ChannelPlacementGroup is
    # attached to a Node. A Node belongs to a Cluster.
    member channel_ids : ::Array(::String), "channelIds"

    # The hardware type for the Cluster
    member cluster_type : (AWS::MediaLive::ClusterType | ::String), "clusterType", converter: AWS::MediaLive::Converters::ClusterType

    # The unique ID of the Cluster.
    member id : ::String, "id"

    # The user-specified name of the Cluster.
    member name : ::String, "name"

    # Network settings that connect the Nodes in the Cluster to one or more
    # of the Networks that the Cluster is associated with.
    member network_settings : AWS::MediaLive::ClusterNetworkSettings, "networkSettings"

    # The current state of the Cluster.
    member state : (AWS::MediaLive::ClusterState | ::String), "state", converter: AWS::MediaLive::Converters::ClusterState

    define_shape_methods
  end

  # Placeholder documentation for UpdateEventBridgeRuleTemplateGroupRequest
  class UpdateEventBridgeRuleTemplateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A resource's optional description.
    member description : ::String, "description"

    # **Required.**
    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  # Placeholder documentation for UpdateEventBridgeRuleTemplateGroupResponse
  class UpdateEventBridgeRuleTemplateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An eventbridge rule template group's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Placeholder documentation for UpdateEventBridgeRuleTemplateRequest
  class UpdateEventBridgeRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A resource's optional description.
    member description : ::String, "description"

    member event_targets : ::Array(AWS::MediaLive::EventBridgeRuleTemplateTarget), "eventTargets"

    member event_type : (AWS::MediaLive::EventBridgeRuleTemplateEventType | ::String), "eventType", converter: AWS::MediaLive::Converters::EventBridgeRuleTemplateEventType

    # An eventbridge rule template group's identifier. Can be either be its
    # id or current name.
    member group_identifier : ::String, "groupIdentifier"

    # **Required.**
    # An eventbridge rule template's identifier. Can be either be its id or
    # current name.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    define_shape_methods
  end

  # Placeholder documentation for UpdateEventBridgeRuleTemplateResponse
  class UpdateEventBridgeRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An eventbridge rule template's ARN (Amazon Resource Name)
    member arn : ::String, "arn"

    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's optional description.
    member description : ::String, "description"

    member event_targets : ::Array(AWS::MediaLive::EventBridgeRuleTemplateTarget), "eventTargets"

    member event_type : (AWS::MediaLive::EventBridgeRuleTemplateEventType | ::String), "eventType", converter: AWS::MediaLive::Converters::EventBridgeRuleTemplateEventType

    # An eventbridge rule template group's id. AWS provided template groups
    # have ids that start with `aws-`
    member group_id : ::String, "groupId"

    # An eventbridge rule template's id. AWS provided templates have ids
    # that start with `aws-`
    member id : ::String, "id"

    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A resource's name. Names must be unique within the scope of a resource
    # type in a specific region.
    member name : ::String, "name"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A request to update an input device.
  class UpdateInputDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings that you want to apply to the HD input device.
    member hd_device_settings : AWS::MediaLive::InputDeviceConfigurableSettings, "hdDeviceSettings"

    # **Required.**
    # The unique ID of the input device. For example, hd-123456789abcdef.
    member input_device_id : ::String, "InputDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputDeviceId"}

    # The name that you assigned to this input device (not the unique ID).
    member name : ::String, "name"

    # The settings that you want to apply to the UHD input device.
    member uhd_device_settings : AWS::MediaLive::InputDeviceConfigurableSettings, "uhdDeviceSettings"

    # The Availability Zone you want associated with this input device.
    member availability_zone : ::String, "availabilityZone"

    define_shape_methods
  end

  # Placeholder documentation for UpdateInputDeviceResponse
  class UpdateInputDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ARN of the input device.
    member arn : ::String, "arn"

    # The state of the connection between the input device and AWS.
    member connection_state : (AWS::MediaLive::InputDeviceConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::InputDeviceConnectionState

    # The status of the action to synchronize the device configuration. If
    # you change the configuration of the input device (for example, the
    # maximum bitrate), MediaLive sends the new data to the device. The
    # device might not update itself immediately. SYNCED means the device
    # has updated its configuration. SYNCING means that it has not updated
    # its configuration.
    member device_settings_sync_state : (AWS::MediaLive::DeviceSettingsSyncState | ::String), "deviceSettingsSyncState", converter: AWS::MediaLive::Converters::DeviceSettingsSyncState

    # The status of software on the input device.
    member device_update_status : (AWS::MediaLive::DeviceUpdateStatus | ::String), "deviceUpdateStatus", converter: AWS::MediaLive::Converters::DeviceUpdateStatus

    # Settings that describe an input device that is type HD.
    member hd_device_settings : AWS::MediaLive::InputDeviceHdSettings, "hdDeviceSettings"

    # The unique ID of the input device.
    member id : ::String, "id"

    # The network MAC address of the input device.
    member mac_address : ::String, "macAddress"

    # A name that you specify for the input device.
    member name : ::String, "name"

    # The network settings for the input device.
    member network_settings : AWS::MediaLive::InputDeviceNetworkSettings, "networkSettings"

    # The unique serial number of the input device.
    member serial_number : ::String, "serialNumber"

    # The type of the input device.
    member type_ : (AWS::MediaLive::InputDeviceType | ::String), "type", converter: AWS::MediaLive::Converters::InputDeviceType

    # Settings that describe an input device that is type UHD.
    member uhd_device_settings : AWS::MediaLive::InputDeviceUhdSettings, "uhdDeviceSettings"

    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # The Availability Zone associated with this input device.
    member availability_zone : ::String, "availabilityZone"

    # An array of the ARNs for the MediaLive inputs attached to the device.
    # Returned only if the outputType is MEDIALIVE_INPUT.
    member medialive_input_arns : ::Array(::String), "medialiveInputArns"

    # The output attachment type of the input device. Specifies
    # MEDIACONNECT_FLOW if this device is the source for a MediaConnect
    # flow. Specifies MEDIALIVE_INPUT if this device is the source for a
    # MediaLive input.
    member output_type : (AWS::MediaLive::InputDeviceOutputType | ::String), "outputType", converter: AWS::MediaLive::Converters::InputDeviceOutputType

    define_shape_methods
  end

  # A request to update an input.
  class UpdateInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Destination settings for PUSH type inputs.
    member destinations : ::Array(AWS::MediaLive::InputDestinationRequest), "destinations"

    # Settings for the devices.
    member input_devices : ::Array(AWS::MediaLive::InputDeviceRequest), "inputDevices"

    # **Required.**
    # Unique ID of the input.
    member input_id : ::String, "InputId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputId"}

    # A list of security groups referenced by IDs to attach to the input.
    member input_security_groups : ::Array(::String), "inputSecurityGroups"

    # A list of the MediaConnect Flow ARNs that you want to use as the
    # source of the input. You can specify as few as one Flow and presently,
    # as many as two. The only requirement is when you have more than one is
    # that each Flow is in a separate Availability Zone as this ensures your
    # EML input is redundant to AZ issues.
    member media_connect_flows : ::Array(AWS::MediaLive::MediaConnectFlowRequest), "mediaConnectFlows"

    # Name of the input.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the role this input assumes during
    # and after creation.
    member role_arn : ::String, "roleArn"

    # The source URLs for a PULL-type input. Every PULL type input needs
    # exactly two source URLs for redundancy. Only specify sources for PULL
    # type Inputs. Leave Destinations empty.
    member sources : ::Array(AWS::MediaLive::InputSourceRequest), "sources"

    # The settings associated with an SRT input.
    member srt_settings : AWS::MediaLive::SrtSettingsRequest, "srtSettings"

    # Multicast Input settings.
    member multicast_settings : AWS::MediaLive::MulticastSettingsUpdateRequest, "multicastSettings"

    # Include this parameter if the input is a SMPTE 2110 input, to identify
    # the stream sources for this input.
    member smpte2110_receiver_group_settings : AWS::MediaLive::Smpte2110ReceiverGroupSettings, "smpte2110ReceiverGroupSettings"

    member sdi_sources : ::Array(::String), "sdiSources"

    # When using MediaConnect Router as the source of a MediaLive input
    # there's a special handoff that occurs when a router output is created.
    # This group of settings is set on your behalf by the MediaConnect
    # Router service using this set of settings. This setting object can
    # only by used by that service.
    member special_router_settings : AWS::MediaLive::SpecialRouterSettings, "specialRouterSettings"

    define_shape_methods
  end

  # Placeholder documentation for UpdateInputResponse
  class UpdateInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member input : AWS::MediaLive::Input, "input"

    define_shape_methods
  end

  # The request to update some combination of the Input Security Group name
  # and the IPv4 CIDRs the Input Security Group should allow.
  class UpdateInputSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the Input Security Group to update.
    member input_security_group_id : ::String, "InputSecurityGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "InputSecurityGroupId"}

    # **Deprecated since 2024-11-20.** This API is deprecated. You must use
    # UpdateTagsForResource instead.
    #
    # A collection of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # List of IPv4 CIDR addresses to whitelist
    member whitelist_rules : ::Array(AWS::MediaLive::InputWhitelistRuleCidr), "whitelistRules"

    define_shape_methods
  end

  # Placeholder documentation for UpdateInputSecurityGroupResponse
  class UpdateInputSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member security_group : AWS::MediaLive::InputSecurityGroup, "securityGroup"

    define_shape_methods
  end

  # A request to update a program in a multiplex.
  class UpdateMultiplexProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the multiplex of the program to update.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # The new settings for a multiplex program.
    member multiplex_program_settings : AWS::MediaLive::MultiplexProgramSettings, "multiplexProgramSettings"

    # **Required.**
    # The name of the program to update.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    define_shape_methods
  end

  # Placeholder documentation for UpdateMultiplexProgramResponse
  class UpdateMultiplexProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated multiplex program.
    member multiplex_program : AWS::MediaLive::MultiplexProgram, "multiplexProgram"

    define_shape_methods
  end

  # A request to update a multiplex.
  class UpdateMultiplexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the multiplex to update.
    member multiplex_id : ::String, "MultiplexId", ignore_serialize: true, required: true, http: {location: :label, wire: "MultiplexId"}

    # The new settings for a multiplex.
    member multiplex_settings : AWS::MediaLive::MultiplexSettings, "multiplexSettings"

    # Name of the multiplex.
    member name : ::String, "name"

    member packet_identifiers_mapping : ::Hash(::String, AWS::MediaLive::MultiplexProgramPacketIdentifiersMap), "packetIdentifiersMapping"

    define_shape_methods
  end

  # Placeholder documentation for UpdateMultiplexResponse
  class UpdateMultiplexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated multiplex.
    member multiplex : AWS::MediaLive::Multiplex, "multiplex"

    define_shape_methods
  end

  # A request to update the network.
  class UpdateNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include this parameter only if you want to change the pool of IP
    # addresses in the network. An array of IpPoolCreateRequests that
    # identify a collection of IP addresses in this network that you want to
    # reserve for use in MediaLive Anywhere. MediaLive Anywhere uses these
    # IP addresses for Push inputs (in both Bridge and NAT networks) and for
    # output destinations (only in Bridge networks). Each
    # IpPoolUpdateRequest specifies one CIDR block.
    member ip_pools : ::Array(AWS::MediaLive::IpPoolUpdateRequest), "ipPools"

    # Include this parameter only if you want to change the name of the
    # Network. Specify a name that is unique in the AWS account. Names are
    # case-sensitive.
    member name : ::String, "name"

    # **Required.**
    # The ID of the network
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # Include this parameter only if you want to change or add routes in the
    # Network. An array of Routes that MediaLive Anywhere needs to know
    # about in order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::RouteUpdateRequest), "routes"

    define_shape_methods
  end

  # Placeholder documentation for UpdateNetworkResponse
  class UpdateNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of this Network. It is automatically assigned when the Network
    # is created.
    member arn : ::String, "arn"

    member associated_cluster_ids : ::Array(::String), "associatedClusterIds"

    # The ID of the Network. Unique in the AWS account. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # An array of IpPools in your organization's network that identify a
    # collection of IP addresses in this network that are reserved for use
    # in MediaLive Anywhere. MediaLive Anywhere uses these IP addresses for
    # Push inputs (in both Bridge and NAT networks) and for output
    # destinations (only in Bridge networks). Each IpPool specifies one CIDR
    # block.
    member ip_pools : ::Array(AWS::MediaLive::IpPool), "ipPools"

    # The name that you specified for the Network.
    member name : ::String, "name"

    # An array of Routes that MediaLive Anywhere needs to know about in
    # order to route encoding traffic.
    member routes : ::Array(AWS::MediaLive::Route), "routes"

    # The current state of the Network. Only MediaLive Anywhere can change
    # the state.
    member state : (AWS::MediaLive::NetworkState | ::String), "state", converter: AWS::MediaLive::Converters::NetworkState

    define_shape_methods
  end

  # A request to update the node.
  class UpdateNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # Include this parameter only if you want to change the current name of
    # the Node. Specify a name that is unique in the Cluster. You can't
    # change the name. Names are case-sensitive.
    member name : ::String, "name"

    # **Required.**
    # The ID of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    # The initial role of the Node in the Cluster. ACTIVE means the Node is
    # available for encoding. BACKUP means the Node is a redundant Node and
    # might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The mappings of a SDI capture card port to a logical SDI data stream
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMappingUpdateRequest), "sdiSourceMappings"

    define_shape_methods
  end

  # Placeholder documentation for UpdateNodeResponse
  class UpdateNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Node. It is automatically assigned when the Node is
    # created.
    member arn : ::String, "arn"

    # An array of IDs. Each ID is one ChannelPlacementGroup that is
    # associated with this Node. Empty if the Node is not yet associated
    # with any groups.
    member channel_placement_groups : ::Array(::String), "channelPlacementGroups"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The current connection state of the Node.
    member connection_state : (AWS::MediaLive::NodeConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::NodeConnectionState

    # The unique ID of the Node. Unique in the Cluster. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the EC2 instance hosting the Node.
    member instance_arn : ::String, "instanceArn"

    # The name that you specified for the Node.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # The initial role current role of the Node in the Cluster. ACTIVE means
    # the Node is available for encoding. BACKUP means the Node is a
    # redundant Node and might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The current state of the Node.
    member state : (AWS::MediaLive::NodeState | ::String), "state", converter: AWS::MediaLive::Converters::NodeState

    # An array of SDI source mappings. Each mapping connects one logical
    # SdiSource to the physical SDI card and port that the physical SDI
    # source uses.
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMapping), "sdiSourceMappings"

    define_shape_methods
  end

  # A request to update the state of a node.
  class UpdateNodeStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster
    member cluster_id : ::String, "ClusterId", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterId"}

    # **Required.**
    # The ID of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    # The state to apply to the Node. Set to ACTIVE (COMMISSIONED) to
    # indicate that the Node is deployable. MediaLive Anywhere will consider
    # this node it needs a Node to run a Channel on, or when it needs a Node
    # to promote from a backup node to an active node. Set to DRAINING to
    # isolate the Node so that MediaLive Anywhere won't use it.
    member state : (AWS::MediaLive::UpdateNodeStateShape | ::String), "state", converter: AWS::MediaLive::Converters::UpdateNodeStateShape

    define_shape_methods
  end

  # Placeholder documentation for UpdateNodeStateResponse
  class UpdateNodeStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Node. It is automatically assigned when the Node is
    # created.
    member arn : ::String, "arn"

    # An array of IDs. Each ID is one ChannelPlacementGroup that is
    # associated with this Node. Empty if the Node is not yet associated
    # with any groups.
    member channel_placement_groups : ::Array(::String), "channelPlacementGroups"

    # The ID of the Cluster that the Node belongs to.
    member cluster_id : ::String, "clusterId"

    # The current connection state of the Node.
    member connection_state : (AWS::MediaLive::NodeConnectionState | ::String), "connectionState", converter: AWS::MediaLive::Converters::NodeConnectionState

    # The unique ID of the Node. Unique in the Cluster. The ID is the
    # resource-id portion of the ARN.
    member id : ::String, "id"

    # The ARN of the EC2 instance hosting the Node.
    member instance_arn : ::String, "instanceArn"

    # The name that you specified for the Node.
    member name : ::String, "name"

    # Documentation update needed
    member node_interface_mappings : ::Array(AWS::MediaLive::NodeInterfaceMapping), "nodeInterfaceMappings"

    # The initial role current role of the Node in the Cluster. ACTIVE means
    # the Node is available for encoding. BACKUP means the Node is a
    # redundant Node and might get used if an ACTIVE Node fails.
    member role : (AWS::MediaLive::NodeRole | ::String), "role", converter: AWS::MediaLive::Converters::NodeRole

    # The current state of the Node.
    member state : (AWS::MediaLive::NodeState | ::String), "state", converter: AWS::MediaLive::Converters::NodeState

    # An array of SDI source mappings. Each mapping connects one logical
    # SdiSource to the physical SDI card and port that the physical SDI
    # source uses.
    member sdi_source_mappings : ::Array(AWS::MediaLive::SdiSourceMapping), "sdiSourceMappings"

    define_shape_methods
  end

  # Used in UpdateNodeStateRequest.
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::UpdateNodeStateShape, UpdateNodeStateShape,
    {Active, "ACTIVE", ""},
    {Draining, "DRAINING", ""},
  )

  # Request to update a reservation
  class UpdateReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the reservation
    member name : ::String, "name"

    # Renewal settings for the reservation
    member renewal_settings : AWS::MediaLive::RenewalSettings, "renewalSettings"

    # **Required.**
    # Unique reservation ID, e.g. '1234567'
    member reservation_id : ::String, "ReservationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ReservationId"}

    define_shape_methods
  end

  # Placeholder documentation for UpdateReservationResponse
  class UpdateReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member reservation : AWS::MediaLive::Reservation, "reservation"

    define_shape_methods
  end

  # A request to update the SdiSource.
  class UpdateSdiSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include this parameter only if you want to change the name of the
    # SdiSource. Specify a name that is unique in the AWS account. We
    # recommend you assign a name that describes the source, for example
    # curling-cameraA. Names are case-sensitive.
    member mode : (AWS::MediaLive::SdiSourceMode | ::String), "mode", converter: AWS::MediaLive::Converters::SdiSourceMode

    # Include this parameter only if you want to change the name of the
    # SdiSource. Specify a name that is unique in the AWS account. We
    # recommend you assign a name that describes the source, for example
    # curling-cameraA. Names are case-sensitive.
    member name : ::String, "name"

    # **Required.**
    # The ID of the SdiSource
    member sdi_source_id : ::String, "SdiSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "SdiSourceId"}

    # Include this parameter only if you want to change the mode. Specify
    # the type of the SDI source: SINGLE: The source is a single-link
    # source. QUAD: The source is one part of a quad-link source.
    member type_ : (AWS::MediaLive::SdiSourceType | ::String), "type", converter: AWS::MediaLive::Converters::SdiSourceType

    define_shape_methods
  end

  # Placeholder documentation for UpdateSdiSourceResponse
  class UpdateSdiSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for the SDI source.
    member sdi_source : AWS::MediaLive::SdiSource, "sdiSource"

    define_shape_methods
  end

  # Placeholder documentation for ValidationError
  class ValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Path to the source of the error.
    member element_path : ::String, "elementPath"

    # The error message.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Placeholder documentation for VideoBlackFailoverSettings
  class VideoBlackFailoverSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A value used in calculating the threshold below which MediaLive
    # considers a pixel to be 'black'. For the input to be considered black,
    # every pixel in a frame must be below this threshold. The threshold is
    # calculated as a percentage (expressed as a decimal) of white.
    # Therefore .1 means 10% white (or 90% black). Note how the formula
    # works for any color depth. For example, if you set this field to 0.1
    # in 10-bit color depth: (1023*0.1=102.3), which means a pixel value of
    # 102 or less is 'black'. If you set this field to .1 in an 8-bit color
    # depth: (255*0.1=25.5), which means a pixel value of 25 or less is
    # 'black'. The range is 0.0 to 1.0, with any number of decimal places.
    member black_detect_threshold : ::Float64, "blackDetectThreshold", converter: AWS::JSON::Float64Converter

    # The amount of time (in milliseconds) that the active input must be
    # black before automatic input failover occurs.
    member video_black_threshold_msec : ::Int32, "videoBlackThresholdMsec"

    define_shape_methods
  end

  # Video Codec Settings
  class VideoCodecSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member frame_capture_settings : AWS::MediaLive::FrameCaptureSettings, "frameCaptureSettings"

    member h264_settings : AWS::MediaLive::H264Settings, "h264Settings"

    member h265_settings : AWS::MediaLive::H265Settings, "h265Settings"

    member mpeg2_settings : AWS::MediaLive::Mpeg2Settings, "mpeg2Settings"

    member av1_settings : AWS::MediaLive::Av1Settings, "av1Settings"

    define_shape_methods
  end

  # Video settings for this stream.
  class VideoDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Video codec settings.
    member codec_settings : AWS::MediaLive::VideoCodecSettings, "codecSettings"

    # Output video height, in pixels. Must be an even number. For most
    # codecs, you can leave this field and width blank in order to use the
    # height and width (resolution) from the source. Note, however, that
    # leaving blank is not recommended. For the Frame Capture codec, height
    # and width are required.
    member height : ::Int32, "height"

    # **Required.**
    # The name of this VideoDescription. Outputs will use this name to
    # uniquely identify this Description. Description names should be unique
    # within this Live Event.
    member name : ::String, "name", required: true

    # Indicates how MediaLive will respond to the AFD values that might be
    # in the input video. If you do not know what AFD signaling is, or if
    # your downstream system has not given you guidance, choose PASSTHROUGH.
    # RESPOND: MediaLive clips the input video using a formula that uses the
    # AFD values (configured in afdSignaling ), the input display aspect
    # ratio, and the output display aspect ratio. MediaLive also includes
    # the AFD values in the output, unless the codec for this encode is
    # FRAME_CAPTURE. PASSTHROUGH: MediaLive ignores the AFD values and does
    # not clip the video. But MediaLive does include the values in the
    # output. NONE: MediaLive does not clip the input video and does not
    # include the AFD values in the output
    member respond_to_afd : (AWS::MediaLive::VideoDescriptionRespondToAfd | ::String), "respondToAfd", converter: AWS::MediaLive::Converters::VideoDescriptionRespondToAfd

    # Configures how MediaLive transforms the video picture to match the
    # output frame. Use STRETCH_TO_OUTPUT to stretch the video to fill the
    # output frame. The video might get distorted. Use DEFAULT to insert
    # pillar boxes or letter boxes around the video to fill the output
    # frame. The video won't get distorted. Use SMART_CROP to enable the
    # smart crop feature that uses the Elemental Inference service to crop
    # the frame using AI - see the MediaLive User Guide for more
    # information.
    member scaling_behavior : (AWS::MediaLive::VideoDescriptionScalingBehavior | ::String), "scalingBehavior", converter: AWS::MediaLive::Converters::VideoDescriptionScalingBehavior

    # Changes the strength of the anti-alias filter used for scaling. 0 is
    # the softest setting, 100 is the sharpest. A setting of 50 is
    # recommended for most content.
    member sharpness : ::Int32, "sharpness"

    # Output video width, in pixels. Must be an even number. For most
    # codecs, you can leave this field and height blank in order to use the
    # height and width (resolution) from the source. Note, however, that
    # leaving blank is not recommended. For the Frame Capture codec, height
    # and width are required.
    member width : ::Int32, "width"

    # Region of the input video to crop before scaling. If not specified,
    # the entire input frame is used.
    #
    # Note: Unlike {@link outputPositionRectangle}, the bounds of
    # cropRectangle are validated at ingest time by the encoder/scaler
    # rather than at the API level, because the input resolution is not
    # known until the source is probed. Field-level constraints on (x, y,
    # width, height) defined on {@link VideoPositionRectangle} still apply.
    member crop_rectangle : AWS::MediaLive::VideoPositionRectangle, "cropRectangle"

    # Position of the encoded video within the output frame. The area
    # outside the rectangle is filled with black. If not specified, the
    # video fills the entire output frame. When used, both {@link width} and
    # {@link height} of the VideoDescription must be explicitly specified so
    # that the rectangle can be validated against the output frame.
    member output_position_rectangle : AWS::MediaLive::VideoPositionRectangle, "outputPositionRectangle"

    # Specifies the number of pixels of black border that will be inserted
    # around the edge of the encoded picture. Must be an even integer from 0
    # (no border, the default) up to 100. The width and height of the
    # VideoDescription must each be greater than twice this value. Cannot be
    # used together with {@link outputPositionRectangle} -- both govern the
    # position of the encoded content within the output frame.
    member border : ::Int32, "border"

    define_shape_methods
  end

  # Video Description Respond To Afd
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::VideoDescriptionRespondToAfd, VideoDescriptionRespondToAfd,
    {None, "NONE", ""},
    {Passthrough, "PASSTHROUGH", ""},
    {Respond, "RESPOND", ""},
  )

  # Video Description Scaling Behavior
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::VideoDescriptionScalingBehavior, VideoDescriptionScalingBehavior,
    {Default, "DEFAULT", ""},
    {StretchToOutput, "STRETCH_TO_OUTPUT", ""},
    {SmartCrop, "SMART_CROP", ""},
  )

  # A rectangle defined by position (x, y) and dimensions (width, height) in
  # pixels. Used for output positioning and input cropping.
  class VideoPositionRectangle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Height in pixels. Must be an even number.
    member height : ::Int32, "height", required: true

    # **Required.**
    # Width in pixels. Must be an even number.
    member width : ::Int32, "width", required: true

    # **Required.**
    # Left offset in pixels. Must be an even number.
    member x : ::Int32, "x", required: true

    # **Required.**
    # Top offset in pixels. Must be an even number.
    member y : ::Int32, "y", required: true

    define_shape_methods
  end

  # Specifies a particular video stream within an input source. An input may
  # have only a single video selector.
  class VideoSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls how MediaLive will use the color space metadata from the
    # source. Typically, choose FOLLOW, which means to use the color space
    # metadata without changing it. Or choose another value (a standard). In
    # this case, the handling is controlled by the colorspaceUsage property.
    member color_space : (AWS::MediaLive::VideoSelectorColorSpace | ::String), "colorSpace", converter: AWS::MediaLive::Converters::VideoSelectorColorSpace

    # Choose HDR10 only if the following situation applies. Firstly, you
    # specified HDR10 in ColorSpace. Secondly, the attached input is for AWS
    # Elemental Link. Thirdly, you plan to convert the content to another
    # color space. You need to specify the color space metadata that is
    # missing from the source sent from AWS Elemental Link.
    member color_space_settings : AWS::MediaLive::VideoSelectorColorSpaceSettings, "colorSpaceSettings"

    # Applies only if colorSpace is a value other than follow. This field
    # controls how the value in the colorSpace field will be used. fallback
    # means that when the input does include color space data, that data
    # will be used, but when the input has no color space data, the value in
    # colorSpace will be used. Choose fallback if your input is sometimes
    # missing color space data, but when it does have color space data, that
    # data is correct. force means to always use the value in colorSpace.
    # Choose force if your input usually has no color space data or might
    # have unreliable color space data.
    member color_space_usage : (AWS::MediaLive::VideoSelectorColorSpaceUsage | ::String), "colorSpaceUsage", converter: AWS::MediaLive::Converters::VideoSelectorColorSpaceUsage

    # The video selector settings.
    member selector_settings : AWS::MediaLive::VideoSelectorSettings, "selectorSettings"

    define_shape_methods
  end

  # Video Selector Color Space
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::VideoSelectorColorSpace, VideoSelectorColorSpace,
    {Follow, "FOLLOW", ""},
    {Hdr10, "HDR10", ""},
    {Hlg2020, "HLG_2020", ""},
    {Rec601, "REC_601", ""},
    {Rec709, "REC_709", ""},
  )

  # Video Selector Color Space Settings
  class VideoSelectorColorSpaceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member hdr10_settings : AWS::MediaLive::Hdr10Settings, "hdr10Settings"

    define_shape_methods
  end

  # Video Selector Color Space Usage
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::VideoSelectorColorSpaceUsage, VideoSelectorColorSpaceUsage,
    {Fallback, "FALLBACK", ""},
    {Force, "FORCE", ""},
  )

  # Video Selector Pid
  class VideoSelectorPid
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Selects a specific PID from within a video source.
    member pid : ::Int32, "pid"

    define_shape_methods
  end

  # Video Selector Program Id
  class VideoSelectorProgramId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Selects a specific program from within a multi-program transport
    # stream. If the program doesn't exist, the first program within the
    # transport stream will be selected by default.
    member program_id : ::Int32, "programId"

    define_shape_methods
  end

  # Video Selector Settings
  class VideoSelectorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member video_selector_pid : AWS::MediaLive::VideoSelectorPid, "videoSelectorPid"

    member video_selector_program_id : AWS::MediaLive::VideoSelectorProgramId, "videoSelectorProgramId"

    define_shape_methods
  end

  # The properties for a private VPC Output When this property is specified,
  # the output egress addresses will be created in a user specified VPC
  class VpcOutputSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of public address allocation ids to associate with ENIs that will
    # be created in Output VPC. Must specify one for SINGLE_PIPELINE, two
    # for STANDARD channels
    member public_address_allocation_ids : ::Array(::String), "publicAddressAllocationIds"

    # A list of up to 5 EC2 VPC security group IDs to attach to the Output
    # VPC network interfaces. If none are specified then the VPC default
    # security group will be used
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # **Required.**
    # A list of VPC subnet IDs from the same VPC. If STANDARD channel,
    # subnet IDs must be mapped to two unique availability zones (AZ).
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    define_shape_methods
  end

  # The properties for a private VPC Output
  class VpcOutputSettingsDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Availability Zones where the vpc subnets are located. The first
    # Availability Zone applies to the first subnet in the list of subnets.
    # The second Availability Zone applies to the second subnet.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of Elastic Network Interfaces created by MediaLive in the
    # customer's VPC
    member network_interface_ids : ::Array(::String), "networkInterfaceIds"

    # A list of up EC2 VPC security group IDs attached to the Output VPC
    # network interfaces.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A list of VPC subnet IDs from the same VPC. If STANDARD channel,
    # subnet IDs must be mapped to two unique availability zones (AZ).
    member subnet_ids : ::Array(::String), "subnetIds"

    define_shape_methods
  end

  # Wav Coding Mode
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::WavCodingMode, WavCodingMode,
    {CodingMode10, "CODING_MODE_1_0", ""},
    {CodingMode20, "CODING_MODE_2_0", ""},
    {CodingMode40, "CODING_MODE_4_0", ""},
    {CodingMode80, "CODING_MODE_8_0", ""},
  )

  # Wav Settings
  class WavSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Bits per sample.
    member bit_depth : ::Float64, "bitDepth", converter: AWS::JSON::Float64Converter

    # The audio coding mode for the WAV audio. The mode determines the
    # number of channels in the audio.
    member coding_mode : (AWS::MediaLive::WavCodingMode | ::String), "codingMode", converter: AWS::MediaLive::Converters::WavCodingMode

    # Sample rate in Hz.
    member sample_rate : ::Float64, "sampleRate", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Webvtt Destination Settings
  class WebvttDestinationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls whether the color and position of the source captions is
    # passed through to the WebVTT output captions. PASSTHROUGH - Valid only
    # if the source captions are EMBEDDED, TELETEXT, SMART SUBTITLES, or
    # WEBVTT. NO_STYLE_DATA - Don't pass through the style. The output
    # captions will not contain any font styling information. MANUAL -
    # Applies the specified styling and positioning. All other styling and
    # positioning is given default values.
    member style_control : (AWS::MediaLive::WebvttDestinationStyleControl | ::String), "styleControl", converter: AWS::MediaLive::Converters::WebvttDestinationStyleControl

    # Specifies the position of the output captions. Applies only when
    # styleControl is set to manual.
    member position : AWS::MediaLive::TextCaptionPositionSettings, "position"

    define_shape_methods
  end

  # Webvtt Destination Style Control
  ::AWS::Core.define_aws_enum(::AWS::MediaLive::WebvttDestinationStyleControl, WebvttDestinationStyleControl,
    {NoStyleData, "NO_STYLE_DATA", ""},
    {Passthrough, "PASSTHROUGH", ""},
    {Manual, "MANUAL", ""},
  )

  # Webvtt Source Settings
  class WebvttSourceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. The "GROUP-ID" attribute of the #EXT-X-MEDIA subtitle
    # rendition to use from the HLS source. Specify it together with name;
    # the pair must exactly match one rendition, otherwise this caption
    # selector produces no captions. If neither groupId nor name is
    # specified, MediaLive selects the rendition whose LANGUAGE matches the
    # caption selector's language code (case-insensitive), then the
    # DEFAULT=YES rendition, then the first subtitle rendition listed in the
    # master playlist.
    member group_id : ::String, "groupId"

    # Optional. The "NAME" attribute of the #EXT-X-MEDIA subtitle rendition
    # to use from the HLS source. Specify it together with groupId; the pair
    # must exactly match one rendition, otherwise this caption selector
    # produces no captions. If neither groupId nor name is specified,
    # MediaLive selects the rendition whose LANGUAGE matches the caption
    # selector's language code (case-insensitive), then the DEFAULT=YES
    # rendition, then the first subtitle rendition listed in the master
    # playlist.
    member name : ::String, "name"

    define_shape_methods
  end
end
