require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Rekognition
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # You are not authorized to perform the action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Structure containing the estimated age range, in years, for a face.
  #
  # Amazon Rekognition estimates an age range for faces detected in the
  # input image. Estimated age ranges can overlap. A face of a 5-year-old
  # might have an estimated range of 4-6, while the face of a 6-year-old
  # might have an estimated range of 4-8.
  class AgeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The lowest estimated age.
    member low : ::Int32, "Low"

    # The highest estimated age.
    member high : ::Int32, "High"

    define_shape_methods
  end

  # Assets are the images that you use to train and evaluate a model
  # version. Assets can also contain validation information that you use to
  # debug a failed model training.
  class Asset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member ground_truth_manifest : AWS::Rekognition::GroundTruthManifest, "GroundTruthManifest"

    define_shape_methods
  end

  class AssociateFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection containing the UserID.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # The ID for the existing UserID.
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # An array of FaceIDs to associate with the UserID.
    member face_ids : ::Array(::String), "FaceIds", required: true

    # An optional value specifying the minimum confidence in the UserID
    # match to return. The default value is 75.
    member user_match_threshold : ::Float32, "UserMatchThreshold", converter: AWS::JSON::Float32Converter

    # Idempotent token used to identify the request to `AssociateFaces`. If
    # you use the same token with multiple `AssociateFaces` requests, the
    # same response is returned. Use ClientRequestToken to prevent the same
    # request from being processed more than once.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of AssociatedFace objects containing FaceIDs that have been
    # successfully associated with the UserID. Returned if the
    # AssociateFaces action is successful.
    member associated_faces : ::Array(AWS::Rekognition::AssociatedFace), "AssociatedFaces"

    # An array of UnsuccessfulAssociation objects containing FaceIDs that
    # are not successfully associated along with the reasons. Returned if
    # the AssociateFaces action is successful.
    member unsuccessful_face_associations : ::Array(AWS::Rekognition::UnsuccessfulFaceAssociation), "UnsuccessfulFaceAssociations"

    # The status of an update made to a UserID. Reflects if the UserID has
    # been updated for every requested change.
    member user_status : (AWS::Rekognition::UserStatus | ::String), "UserStatus", converter: AWS::Rekognition::Converters::UserStatus

    define_shape_methods
  end

  # Provides face metadata for the faces that are associated to a specific
  # UserID.
  class AssociatedFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier assigned to the face.
    member face_id : ::String, "FaceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::Attribute, Attribute,
    {Default, "DEFAULT", ""},
    {All, "ALL", ""},
    {AgeRange, "AGE_RANGE", ""},
    {Beard, "BEARD", ""},
    {Emotions, "EMOTIONS", ""},
    {EyeDirection, "EYE_DIRECTION", ""},
    {Eyeglasses, "EYEGLASSES", ""},
    {EyesOpen, "EYES_OPEN", ""},
    {Gender, "GENDER", ""},
    {MouthOpen, "MOUTH_OPEN", ""},
    {Mustache, "MUSTACHE", ""},
    {FaceOccluded, "FACE_OCCLUDED", ""},
    {Smile, "SMILE", ""},
    {Sunglasses, "SUNGLASSES", ""},
  )

  # Metadata information about an audio stream. An array of `AudioMetadata`
  # objects for the audio streams found in a stored video is returned by
  # GetSegmentDetection.
  class AudioMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The audio codec used to encode or decode the audio stream.
    member codec : ::String, "Codec"

    # The duration of the audio stream in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The sample rate for the audio stream.
    member sample_rate : ::Int64, "SampleRate"

    # The number of audio channels in the segment.
    member number_of_channels : ::Int64, "NumberOfChannels"

    define_shape_methods
  end

  # An image that is picked from the Face Liveness video and returned for
  # audit trail purposes, returned as Base64-encoded bytes.
  class AuditImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Base64-encoded bytes representing an image selected from the Face
    # Liveness video and returned for audit purposes.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ", s3_object="
      @s3_object.inspect(io)
      io << ", bounding_box="
      @bounding_box.inspect(io)
      io << ">"
    end
  end

  # Indicates whether or not the face has a beard, and the confidence level
  # in the determination.
  class Beard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the face has beard or not.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # A filter that allows you to control the black frame detection by
  # specifying the black levels and pixel coverage of black pixels in a
  # frame. As videos can come from multiple sources, formats, and time
  # periods, they may contain different standards and varying noise levels
  # for black frames that need to be accounted for. For more information,
  # see StartSegmentDetection.
  class BlackFrame
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A threshold used to determine the maximum luminance value for a pixel
    # to be considered black. In a full color range video, luminance values
    # range from 0-255. A pixel value of 0 is pure black, and the most
    # strict filter. The maximum black pixel value is computed as follows:
    # max_black_pixel_value = minimum_luminance + MaxPixelThreshold
    # *luminance_range.
    #
    # For example, for a full range video with BlackPixelThreshold = 0.1,
    # max_black_pixel_value is 0 + 0.1 * (255-0) = 25.5.
    #
    # The default value of MaxPixelThreshold is 0.2, which maps to a
    # max_black_pixel_value of 51 for a full range video. You can lower this
    # threshold to be more strict on black levels.
    member max_pixel_threshold : ::Float32, "MaxPixelThreshold", converter: AWS::JSON::Float32Converter

    # The minimum percentage of pixels in a frame that need to have a
    # luminance below the max_black_pixel_value for a frame to be considered
    # a black frame. Luminance is calculated using the BT.709 matrix.
    #
    # The default value is 99, which means at least 99% of all pixels in the
    # frame are black pixels as per the `MaxPixelThreshold` set. You can
    # reduce this value to allow more noise on the black frame.
    member min_coverage_percentage : ::Float32, "MinCoveragePercentage", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::BodyPart, BodyPart,
    {Face, "FACE", ""},
    {Head, "HEAD", ""},
    {LeftHand, "LEFT_HAND", ""},
    {RightHand, "RIGHT_HAND", ""},
  )

  # Identifies the bounding box around the label, face, text, object of
  # interest, or personal protective equipment. The `left` (x-coordinate)
  # and `top` (y-coordinate) are coordinates representing the top and left
  # sides of the bounding box. Note that the upper-left corner of the image
  # is the origin (0,0).
  #
  # The `top` and `left` values returned are ratios of the overall image
  # size. For example, if the input image is 700x200 pixels, and the
  # top-left coordinate of the bounding box is 350x50 pixels, the API
  # returns a `left` value of 0.5 (350/700) and a `top` value of 0.25
  # (50/200).
  #
  # The `width` and `height` values represent the dimensions of the bounding
  # box as a ratio of the overall image dimension. For example, if the input
  # image is 700x200 pixels, and the bounding box width is 70 pixels, the
  # width returned is 0.1.
  #
  # **Note:**
  #
  # The bounding box coordinates can have negative values. For example, if
  # Amazon Rekognition is able to detect a face that is at the image edge
  # and is only partially visible, the service can return coordinates that
  # are outside the image bounds and, depending on the image edge, you might
  # get negative values or values greater than 1 for the `left` or `top`
  # values.
  class BoundingBox
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Width of the bounding box as a ratio of the overall image width.
    member width : ::Float32, "Width", converter: AWS::JSON::Float32Converter

    # Height of the bounding box as a ratio of the overall image height.
    member height : ::Float32, "Height", converter: AWS::JSON::Float32Converter

    # Left coordinate of the bounding box as a ratio of overall image width.
    member left : ::Float32, "Left", converter: AWS::JSON::Float32Converter

    # Top coordinate of the bounding box as a ratio of overall image height.
    member top : ::Float32, "Top", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Provides information about a celebrity recognized by the
  # RecognizeCelebrities operation.
  class Celebrity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of URLs pointing to additional information about the
    # celebrity. If there is no additional information about the celebrity,
    # this list is empty.
    member urls : ::Array(::String), "Urls"

    # The name of the celebrity.
    member name : ::String, "Name"

    # A unique identifier for the celebrity.
    member id : ::String, "Id"

    # Provides information about the celebrity's face, such as its location
    # on the image.
    member face : AWS::Rekognition::ComparedFace, "Face"

    # The confidence, in percentage, that Amazon Rekognition has that the
    # recognized face is the celebrity.
    member match_confidence : ::Float32, "MatchConfidence", converter: AWS::JSON::Float32Converter

    member known_gender : AWS::Rekognition::KnownGender, "KnownGender"

    define_shape_methods
  end

  # Information about a recognized celebrity.
  class CelebrityDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of URLs pointing to additional celebrity information.
    member urls : ::Array(::String), "Urls"

    # The name of the celebrity.
    member name : ::String, "Name"

    # The unique identifier for the celebrity.
    member id : ::String, "Id"

    # The confidence, in percentage, that Amazon Rekognition has that the
    # recognized face is the celebrity.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # Bounding box around the body of a celebrity.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Face details for the recognized celebrity.
    member face : AWS::Rekognition::FaceDetail, "Face"

    # Retrieves the known gender for the celebrity.
    member known_gender : AWS::Rekognition::KnownGender, "KnownGender"

    define_shape_methods
  end

  # Information about a detected celebrity and the time the celebrity was
  # detected in a stored video. For more information, see
  # GetCelebrityRecognition in the Amazon Rekognition Developer Guide.
  class CelebrityRecognition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds from the start of the video, that the
    # celebrity was recognized. Note that `Timestamp` is not guaranteed to
    # be accurate to the individual frame where the celebrity first appears.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # Information about a recognized celebrity.
    member celebrity : AWS::Rekognition::CelebrityDetail, "Celebrity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::CelebrityRecognitionSortBy, CelebrityRecognitionSortBy,
    {Id, "ID", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  # Describes the type and version of the challenge being used for the Face
  # Liveness session.
  class Challenge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the challenge being used for the Face Liveness session.
    member type_ : (AWS::Rekognition::ChallengeType | ::String), "Type", converter: AWS::Rekognition::Converters::ChallengeType, required: true

    # **Required.**
    # The version of the challenge being used for the Face Liveness session.
    member version : ::String, "Version", required: true

    define_shape_methods
  end

  # An ordered list of preferred challenge type and versions.
  class ChallengePreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The types of challenges that have been selected for the Face Liveness
    # session.
    member type_ : (AWS::Rekognition::ChallengeType | ::String), "Type", converter: AWS::Rekognition::Converters::ChallengeType, required: true

    # The version of the challenges that have been selected for the Face
    # Liveness session.
    member versions : AWS::Rekognition::Versions, "Versions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ChallengeType, ChallengeType,
    {FaceMovementAndLightChallenge, "FaceMovementAndLightChallenge", ""},
    {FaceMovementChallenge, "FaceMovementChallenge", ""},
  )

  # Provides information about a face in a target image that matches the
  # source image face analyzed by `CompareFaces`. The `Face` property
  # contains the bounding box of the face in the target image. The
  # `Similarity` property is the confidence that the source image face
  # matches the face in the bounding box.
  class CompareFacesMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Level of confidence that the faces match.
    member similarity : ::Float32, "Similarity", converter: AWS::JSON::Float32Converter

    # Provides face metadata (bounding box and confidence that the bounding
    # box actually contains a face).
    member face : AWS::Rekognition::ComparedFace, "Face"

    define_shape_methods
  end

  class CompareFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes is not supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member source_image : AWS::Rekognition::Image, "SourceImage", required: true

    # **Required.**
    # The target image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes is not supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member target_image : AWS::Rekognition::Image, "TargetImage", required: true

    # The minimum level of confidence in the face matches that a match must
    # meet to be included in the `FaceMatches` array.
    member similarity_threshold : ::Float32, "SimilarityThreshold", converter: AWS::JSON::Float32Converter

    # A filter that specifies a quality bar for how much filtering is done
    # to identify faces. Filtered faces aren't compared. If you specify
    # `AUTO`, Amazon Rekognition chooses the quality bar. If you specify
    # `LOW`, `MEDIUM`, or `HIGH`, filtering removes all faces that don’t
    # meet the chosen quality bar. The quality bar is based on a variety of
    # common use cases. Low-quality detections can occur for a number of
    # reasons. Some examples are an object that's misidentified as a face, a
    # face that's too blurry, or a face with a pose that's too extreme to
    # use. If you specify `NONE`, no filtering is performed. The default
    # value is `NONE`.
    #
    # To use quality filtering, the collection you are using must be
    # associated with version 3 of the face model or higher.
    member quality_filter : (AWS::Rekognition::QualityFilter | ::String), "QualityFilter", converter: AWS::Rekognition::Converters::QualityFilter

    define_shape_methods
  end

  class CompareFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The face in the source image that was used for comparison.
    member source_image_face : AWS::Rekognition::ComparedSourceImageFace, "SourceImageFace"

    # An array of faces in the target image that match the source image
    # face. Each `CompareFacesMatch` object provides the bounding box, the
    # confidence level that the bounding box contains a face, and the
    # similarity score for the face in the bounding box and the face in the
    # source image.
    member face_matches : ::Array(AWS::Rekognition::CompareFacesMatch), "FaceMatches"

    # An array of faces in the target image that did not match the source
    # image face.
    member unmatched_faces : ::Array(AWS::Rekognition::ComparedFace), "UnmatchedFaces"

    # The value of `SourceImageOrientationCorrection` is always null.
    #
    # If the input image is in .jpeg format, it might contain exchangeable
    # image file format (Exif) metadata that includes the image's
    # orientation. Amazon Rekognition uses this orientation information to
    # perform image correction. The bounding box coordinates are translated
    # to represent object locations after the orientation information in the
    # Exif metadata is used to correct the image orientation. Images in .png
    # format don't contain Exif metadata.
    #
    # Amazon Rekognition doesn’t perform image correction for images in
    # .png format and .jpeg images without orientation information in the
    # image Exif metadata. The bounding box coordinates aren't translated
    # and represent the object locations before the image is rotated.
    member source_image_orientation_correction : (AWS::Rekognition::OrientationCorrection | ::String), "SourceImageOrientationCorrection", converter: AWS::Rekognition::Converters::OrientationCorrection

    # The value of `TargetImageOrientationCorrection` is always null.
    #
    # If the input image is in .jpeg format, it might contain exchangeable
    # image file format (Exif) metadata that includes the image's
    # orientation. Amazon Rekognition uses this orientation information to
    # perform image correction. The bounding box coordinates are translated
    # to represent object locations after the orientation information in the
    # Exif metadata is used to correct the image orientation. Images in .png
    # format don't contain Exif metadata.
    #
    # Amazon Rekognition doesn’t perform image correction for images in
    # .png format and .jpeg images without orientation information in the
    # image Exif metadata. The bounding box coordinates aren't translated
    # and represent the object locations before the image is rotated.
    member target_image_orientation_correction : (AWS::Rekognition::OrientationCorrection | ::String), "TargetImageOrientationCorrection", converter: AWS::Rekognition::Converters::OrientationCorrection

    define_shape_methods
  end

  # Provides face metadata for target image faces that are analyzed by
  # `CompareFaces` and `RecognizeCelebrities`.
  class ComparedFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Bounding box of the face.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Level of confidence that what the bounding box contains is a face.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # An array of facial landmarks.
    member landmarks : ::Array(AWS::Rekognition::Landmark), "Landmarks"

    # Indicates the pose of the face as determined by its pitch, roll, and
    # yaw.
    member pose : AWS::Rekognition::Pose, "Pose"

    # Identifies face image brightness and sharpness.
    member quality : AWS::Rekognition::ImageQuality, "Quality"

    # The emotions that appear to be expressed on the face, and the
    # confidence level in the determination. Valid values include "Happy",
    # "Sad", "Angry", "Confused", "Disgusted", "Surprised", "Calm",
    # "Unknown", and "Fear".
    member emotions : ::Array(AWS::Rekognition::Emotion), "Emotions"

    # Indicates whether or not the face is smiling, and the confidence level
    # in the determination.
    member smile : AWS::Rekognition::Smile, "Smile"

    define_shape_methods
  end

  # Type that describes the face Amazon Rekognition chose to compare with
  # the faces in the target. This contains a bounding box for the selected
  # face and confidence level that the bounding box contains a face. Note
  # that Amazon Rekognition selects the largest face in the source image for
  # this comparison.
  class ComparedSourceImageFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Bounding box of the face.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Confidence level that the selected bounding box contains a face.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # A User with the same Id already exists within the collection, or the
  # update or deletion of the User caused an inconsistent state. **
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Label detection settings to use on a streaming video. Defining the
  # settings is required in the request parameter for CreateStreamProcessor.
  # Including this setting in the `CreateStreamProcessor` request enables
  # you to use the stream processor for label detection. You can then select
  # what you want the stream processor to detect, such as people or pets.
  # When the stream processor has started, one notification is sent for each
  # object class specified. For example, if packages and pets are selected,
  # one SNS notification is published the first time a package is detected
  # and one SNS notification is published the first time a pet is detected,
  # as well as an end-of-session summary.
  class ConnectedHomeSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies what you want to detect in the video, such as people,
    # packages, or pets. The current valid labels you can include in this
    # list are: "PERSON", "PET", "PACKAGE", and "ALL".
    member labels : ::Array(::String), "Labels", required: true

    # The minimum confidence required to label an object in the video.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The label detection settings you want to use in your stream processor.
  # This includes the labels you want the stream processor to detect and the
  # minimum confidence level allowed to label objects.
  class ConnectedHomeSettingsForUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies what you want to detect in the video, such as people,
    # packages, or pets. The current valid labels you can include in this
    # list are: "PERSON", "PET", "PACKAGE", and "ALL".
    member labels : ::Array(::String), "Labels"

    # The minimum confidence required to label an object in the video.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ContentClassifier, ContentClassifier,
    {FreeOfPersonallyIdentifiableInformation, "FreeOfPersonallyIdentifiableInformation", ""},
    {FreeOfAdultContent, "FreeOfAdultContent", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ContentModerationAggregateBy, ContentModerationAggregateBy,
    {Timestamps, "TIMESTAMPS", ""},
    {Segments, "SEGMENTS", ""},
  )

  # Information about an inappropriate, unwanted, or offensive content label
  # detection in a stored video.
  class ContentModerationDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Time, in milliseconds from the beginning of the video, that the
    # content moderation label was detected. Note that `Timestamp` is not
    # guaranteed to be accurate to the individual frame where the moderated
    # content first appears.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # The content moderation label detected by in the stored video.
    member moderation_label : AWS::Rekognition::ModerationLabel, "ModerationLabel"

    # The time in milliseconds defining the start of the timeline segment
    # containing a continuously detected moderation label.
    member start_timestamp_millis : ::Int64, "StartTimestampMillis"

    # The time in milliseconds defining the end of the timeline segment
    # containing a continuously detected moderation label.
    member end_timestamp_millis : ::Int64, "EndTimestampMillis"

    # The time duration of a segment in milliseconds, I.e. time elapsed from
    # StartTimestampMillis to EndTimestampMillis.
    member duration_millis : ::Int64, "DurationMillis"

    # A list of predicted results for the type of content an image contains.
    # For example, the image content might be from animation, sports, or a
    # video game.
    member content_types : ::Array(AWS::Rekognition::ContentType), "ContentTypes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ContentModerationSortBy, ContentModerationSortBy,
    {Name, "NAME", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  # Contains information regarding the confidence and name of a detected
  # content type.
  class ContentType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The confidence level of the label given
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The name of the label
    member name : ::String, "Name"

    define_shape_methods
  end

  class CopyProjectVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the source project in the trusting AWS account.
    member source_project_arn : ::String, "SourceProjectArn", required: true

    # **Required.**
    # The ARN of the model version in the source project that you want to
    # copy to a destination project.
    member source_project_version_arn : ::String, "SourceProjectVersionArn", required: true

    # **Required.**
    # The ARN of the project in the trusted AWS account that you want to
    # copy the model version to.
    member destination_project_arn : ::String, "DestinationProjectArn", required: true

    # **Required.**
    # A name for the version of the model that's copied to the destination
    # project.
    member version_name : ::String, "VersionName", required: true

    # **Required.**
    # The S3 bucket and folder location where the training output for the
    # source model version is placed.
    member output_config : AWS::Rekognition::OutputConfig, "OutputConfig", required: true

    # The key-value tags to assign to the model version.
    member tags : ::Hash(::String, ::String), "Tags"

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # You can supply the Amazon Resource Name (ARN) of your KMS key, the ID
    # of your KMS key, an alias for your KMS key, or an alias ARN. The key
    # is used to encrypt training results and manifest files written to the
    # output Amazon S3 bucket (`OutputConfig`).
    #
    # If you choose to use your own KMS key, you need the following
    # permissions on the KMS key.
    #
    # - kms:CreateGrant
    # - kms:DescribeKey
    # - kms:GenerateDataKey
    # - kms:Decrypt
    #
    # If you don't specify a value for `KmsKeyId`, images copied into the
    # service are encrypted using a key that AWS owns and manages.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  class CopyProjectVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the copied model version in the destination project.
    member project_version_arn : ::String, "ProjectVersionArn"

    define_shape_methods
  end

  # Information about an item of Personal Protective Equipment covering a
  # corresponding body part. For more information, see
  # DetectProtectiveEquipment.
  class CoversBodyPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The confidence that Amazon Rekognition has in the value of `Value`.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # True if the PPE covers the corresponding body part, otherwise false.
    member value : ::Bool, "Value", default: false

    define_shape_methods
  end

  class CreateCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the collection that you are creating.
    member collection_id : ::String, "CollectionId", required: true

    # A set of tags (key-value pairs) that you want to attach to the
    # collection.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # HTTP status code indicating the result of the operation.
    member status_code : ::Int32, "StatusCode"

    # Amazon Resource Name (ARN) of the collection. You can use this to
    # manage permissions on your resources.
    member collection_arn : ::String, "CollectionArn"

    # Version number of the face detection model associated with the
    # collection you are creating.
    member face_model_version : ::String, "FaceModelVersion"

    define_shape_methods
  end

  class CreateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source files for the dataset. You can specify the ARN of an
    # existing dataset or specify the Amazon S3 bucket location of an Amazon
    # Sagemaker format manifest file. If you don't specify `datasetSource`,
    # an empty dataset is created. To add labeled images to the dataset, You
    # can use the console or call UpdateDatasetEntries.
    member dataset_source : AWS::Rekognition::DatasetSource, "DatasetSource"

    # **Required.**
    # The type of the dataset. Specify `TRAIN` to create a training dataset.
    # Specify `TEST` to create a test dataset.
    member dataset_type : (AWS::Rekognition::DatasetType | ::String), "DatasetType", converter: AWS::Rekognition::Converters::DatasetType, required: true

    # **Required.**
    # The ARN of the Amazon Rekognition Custom Labels project to which you
    # want to asssign the dataset.
    member project_arn : ::String, "ProjectArn", required: true

    # A set of tags (key-value pairs) that you want to attach to the
    # dataset.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the created Amazon Rekognition Custom Labels dataset.
    member dataset_arn : ::String, "DatasetArn"

    define_shape_methods
  end

  class CreateFaceLivenessSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # Used to encrypt audit images and reference images.
    member kms_key_id : ::String, "KmsKeyId"

    # A session settings object. It contains settings for the operation to
    # be performed. For Face Liveness, it accepts `OutputConfig` and
    # `AuditImagesLimit`.
    member settings : AWS::Rekognition::CreateFaceLivenessSessionRequestSettings, "Settings"

    # Idempotent token is used to recognize the Face Liveness request. If
    # the same token is used with multiple `CreateFaceLivenessSession`
    # requests, the same session is returned. This token is employed to
    # avoid unintentionally creating the same session multiple times.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  # A session settings object. It contains settings for the operation to be
  # performed. It accepts arguments for OutputConfig and AuditImagesLimit.
  class CreateFaceLivenessSessionRequestSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Can specify the location of an Amazon S3 bucket, where reference and
    # audit images will be stored. Note that the Amazon S3 bucket must be
    # located in the caller's AWS account and in the same region as the Face
    # Liveness end-point. Additionally, the Amazon S3 object keys are
    # auto-generated by the Face Liveness system. Requires that the caller
    # has the `s3:PutObject` permission on the Amazon S3 bucket.
    member output_config : AWS::Rekognition::LivenessOutputConfig, "OutputConfig"

    # Number of audit images to be returned back. Takes an integer between
    # 0-4. Any integer less than 0 will return 0, any integer above 4 will
    # return 4 images in the response. By default, it is set to 0. The limit
    # is best effort and is based on the actual duration of the
    # selfie-video.
    member audit_images_limit : ::Int32, "AuditImagesLimit"

    # Indicates preferred challenge types and versions for the Face Liveness
    # session to be created.
    member challenge_preferences : ::Array(AWS::Rekognition::ChallengePreference), "ChallengePreferences"

    define_shape_methods
  end

  class CreateFaceLivenessSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique 128-bit UUID identifying a Face Liveness session. A new
    # sessionID must be used for every Face Liveness check. If a given
    # sessionID is used for subsequent Face Liveness checks, the checks will
    # fail. Additionally, a SessionId expires 3 minutes after it's sent,
    # making all Liveness data associated with the session (e.g., sessionID,
    # reference image, audit images, etc.) unavailable.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class CreateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project to create.
    member project_name : ::String, "ProjectName", required: true

    # Specifies feature that is being customized. If no value is provided
    # CUSTOM_LABELS is used as a default.
    member feature : (AWS::Rekognition::CustomizationFeature | ::String), "Feature", converter: AWS::Rekognition::Converters::CustomizationFeature

    # Specifies whether automatic retraining should be attempted for the
    # versions of the project. Automatic retraining is done as a best
    # effort. Required argument for Content Moderation. Applicable only to
    # adapters.
    member auto_update : (AWS::Rekognition::ProjectAutoUpdate | ::String), "AutoUpdate", converter: AWS::Rekognition::Converters::ProjectAutoUpdate

    # A set of tags (key-value pairs) that you want to attach to the
    # project.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the new project. You can use the ARN
    # to configure IAM access to the project.
    member project_arn : ::String, "ProjectArn"

    define_shape_methods
  end

  class CreateProjectVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Rekognition project that will manage the project
    # version you want to train.
    member project_arn : ::String, "ProjectArn", required: true

    # **Required.**
    # A name for the version of the project version. This value must be
    # unique.
    member version_name : ::String, "VersionName", required: true

    # **Required.**
    # The Amazon S3 bucket location to store the results of training. The
    # bucket can be any S3 bucket in your AWS account. You need
    # `s3:PutObject` permission on the bucket.
    member output_config : AWS::Rekognition::OutputConfig, "OutputConfig", required: true

    # Specifies an external manifest that the services uses to train the
    # project version. If you specify `TrainingData` you must also specify
    # `TestingData`. The project must not have any associated datasets.
    member training_data : AWS::Rekognition::TrainingData, "TrainingData"

    # Specifies an external manifest that the service uses to test the
    # project version. If you specify `TestingData` you must also specify
    # `TrainingData`. The project must not have any associated datasets.
    member testing_data : AWS::Rekognition::TestingData, "TestingData"

    # A set of tags (key-value pairs) that you want to attach to the project
    # version.
    member tags : ::Hash(::String, ::String), "Tags"

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # You can supply the Amazon Resource Name (ARN) of your KMS key, the ID
    # of your KMS key, an alias for your KMS key, or an alias ARN. The key
    # is used to encrypt training images, test images, and manifest files
    # copied into the service for the project version. Your source images
    # are unaffected. The key is also used to encrypt training results and
    # manifest files written to the output Amazon S3 bucket
    # (`OutputConfig`).
    #
    # If you choose to use your own KMS key, you need the following
    # permissions on the KMS key.
    #
    # - kms:CreateGrant
    # - kms:DescribeKey
    # - kms:GenerateDataKey
    # - kms:Decrypt
    #
    # If you don't specify a value for `KmsKeyId`, images copied into the
    # service are encrypted using a key that AWS owns and manages.
    member kms_key_id : ::String, "KmsKeyId"

    # A description applied to the project version being created.
    member version_description : ::String, "VersionDescription"

    # Feature-specific configuration of the training job. If the job
    # configuration does not match the feature type associated with the
    # project, an InvalidParameterException is returned.
    member feature_config : AWS::Rekognition::CustomizationFeatureConfig, "FeatureConfig"

    define_shape_methods
  end

  class CreateProjectVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the model or the project version that was created. Use
    # `DescribeProjectVersion` to get the current status of the training
    # operation.
    member project_version_arn : ::String, "ProjectVersionArn"

    define_shape_methods
  end

  class CreateStreamProcessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Kinesis video stream stream that provides the source streaming video.
    # If you are using the AWS CLI, the parameter name is
    # `StreamProcessorInput`. This is required for both face search and
    # label detection stream processors.
    member input : AWS::Rekognition::StreamProcessorInput, "Input", required: true

    # **Required.**
    # Kinesis data stream stream or Amazon S3 bucket location to which
    # Amazon Rekognition Video puts the analysis results. If you are using
    # the AWS CLI, the parameter name is `StreamProcessorOutput`. This must
    # be a S3Destination of an Amazon S3 bucket that you own for a label
    # detection stream processor or a Kinesis data stream ARN for a face
    # search stream processor.
    member output : AWS::Rekognition::StreamProcessorOutput, "Output", required: true

    # **Required.**
    # An identifier you assign to the stream processor. You can use `Name`
    # to manage the stream processor. For example, you can get the current
    # status of the stream processor by calling DescribeStreamProcessor.
    # `Name` is idempotent. This is required for both face search and label
    # detection stream processors.
    member name : ::String, "Name", required: true

    # **Required.**
    # Input parameters used in a streaming video analyzed by a stream
    # processor. You can use `FaceSearch` to recognize faces in a streaming
    # video, or you can use `ConnectedHome` to detect labels.
    member settings : AWS::Rekognition::StreamProcessorSettings, "Settings", required: true

    # **Required.**
    # The Amazon Resource Number (ARN) of the IAM role that allows access to
    # the stream processor. The IAM role provides Rekognition read
    # permissions for a Kinesis stream. It also provides write permissions
    # to an Amazon S3 bucket and Amazon Simple Notification Service topic
    # for a label detection stream processor. This is required for both face
    # search and label detection stream processors.
    member role_arn : ::String, "RoleArn", required: true

    # A set of tags (key-value pairs) that you want to attach to the stream
    # processor.
    member tags : ::Hash(::String, ::String), "Tags"

    member notification_channel : AWS::Rekognition::StreamProcessorNotificationChannel, "NotificationChannel"

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # This is an optional parameter for label detection stream processors
    # and should not be used to create a face search stream processor. You
    # can supply the Amazon Resource Name (ARN) of your KMS key, the ID of
    # your KMS key, an alias for your KMS key, or an alias ARN. The key is
    # used to encrypt results and data published to your Amazon S3 bucket,
    # which includes image frames and hero images. Your source images are
    # unaffected.
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies locations in the frames where Amazon Rekognition checks for
    # objects or people. You can specify up to 10 regions of interest, and
    # each region has either a polygon or a bounding box. This is an
    # optional parameter for label detection stream processors and should
    # not be used to create a face search stream processor.
    member regions_of_interest : ::Array(AWS::Rekognition::RegionOfInterest), "RegionsOfInterest"

    # Shows whether you are sharing data with Rekognition to improve model
    # performance. You can choose this option at the account level or on a
    # per-stream basis. Note that if you opt out at the account level this
    # setting is ignored on individual streams.
    member data_sharing_preference : AWS::Rekognition::StreamProcessorDataSharingPreference, "DataSharingPreference"

    define_shape_methods
  end

  class CreateStreamProcessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Number for the newly created stream processor.
    member stream_processor_arn : ::String, "StreamProcessorArn"

    define_shape_methods
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection to which the new UserID needs to be
    # created.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # ID for the UserID to be created. This ID needs to be unique within the
    # collection.
    member user_id : ::String, "UserId", required: true

    # Idempotent token used to identify the request to `CreateUser`. If you
    # use the same token with multiple `CreateUser` requests, the same
    # response is returned. Use ClientRequestToken to prevent the same
    # request from being processed more than once.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A custom label detected in an image by a call to DetectCustomLabels.
  class CustomLabel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom label.
    member name : ::String, "Name"

    # The confidence that the model has in the detection of the custom
    # label. The range is 0-100. A higher value indicates a higher
    # confidence.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The location of the detected object on the image that corresponds to
    # the custom label. Includes an axis aligned coarse bounding box
    # surrounding the object and a finer grain polygon for more accurate
    # spatial information.
    member geometry : AWS::Rekognition::Geometry, "Geometry"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::CustomizationFeature, CustomizationFeature,
    {ContentModeration, "CONTENT_MODERATION", ""},
    {CustomLabels, "CUSTOM_LABELS", ""},
  )

  # Feature specific configuration for the training job. Configuration
  # provided for the job must match the feature type parameter associated
  # with project. If configuration and feature type do not match an
  # InvalidParameterException is returned.
  class CustomizationFeatureConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration options for Custom Moderation training.
    member content_moderation : AWS::Rekognition::CustomizationFeatureContentModerationConfig, "ContentModeration"

    define_shape_methods
  end

  # Configuration options for Content Moderation training.
  class CustomizationFeatureContentModerationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The confidence level you plan to use to identify if unsafe content is
    # present during inference.
    member confidence_threshold : ::Float32, "ConfidenceThreshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Describes updates or additions to a dataset. A Single update or addition
  # is an entry (JSON Line) that provides information about a single image.
  # To update an existing entry, you match the `source-ref` field of the
  # update entry with the `source-ref` filed of the entry that you want to
  # update. If the `source-ref` field doesn't match an existing entry, the
  # entry is added to dataset as a new entry.
  class DatasetChanges
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A Base64-encoded binary data object containing one or JSON lines that
    # either update the dataset or are additions to the dataset. You change
    # a dataset by calling UpdateDatasetEntries. If you are using an AWS SDK
    # to call `UpdateDatasetEntries`, you don't need to encode `Changes` as
    # the SDK encodes the data for you.
    #
    # For example JSON lines, see Image-Level labels in manifest files and
    # and Object localization in manifest files in the *Amazon Rekognition
    # Custom Labels Developer Guide*.
    member ground_truth : ::Bytes, "GroundTruth", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # A description for a dataset. For more information, see DescribeDataset.
  #
  # The status fields `Status`, `StatusMessage`, and `StatusMessageCode`
  # reflect the last operation on the dataset.
  class DatasetDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix timestamp for the time and date that the dataset was created.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the date and time that the dataset was last
    # updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of the dataset.
    member status : (AWS::Rekognition::DatasetStatus | ::String), "Status", converter: AWS::Rekognition::Converters::DatasetStatus

    # The status message for the dataset.
    member status_message : ::String, "StatusMessage"

    # The status message code for the dataset operation. If a service error
    # occurs, try the API call again later. If a client error occurs, check
    # the input parameters to the dataset API call that failed.
    member status_message_code : (AWS::Rekognition::DatasetStatusMessageCode | ::String), "StatusMessageCode", converter: AWS::Rekognition::Converters::DatasetStatusMessageCode

    # The status message code for the dataset.
    member dataset_stats : AWS::Rekognition::DatasetStats, "DatasetStats"

    define_shape_methods
  end

  # Describes a dataset label. For more information, see ListDatasetLabels.
  class DatasetLabelDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the label.
    member label_name : ::String, "LabelName"

    # Statistics about the label.
    member label_stats : AWS::Rekognition::DatasetLabelStats, "LabelStats"

    define_shape_methods
  end

  # Statistics about a label used in a dataset. For more information, see
  # DatasetLabelDescription.
  class DatasetLabelStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of images that use the label.
    member entry_count : ::Int32, "EntryCount"

    # The total number of images that have the label assigned to a bounding
    # box.
    member bounding_box_count : ::Int32, "BoundingBoxCount"

    define_shape_methods
  end

  # Summary information for an Amazon Rekognition Custom Labels dataset. For
  # more information, see ProjectDescription.
  class DatasetMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix timestamp for the date and time that the dataset was created.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of the dataset.
    member dataset_type : (AWS::Rekognition::DatasetType | ::String), "DatasetType", converter: AWS::Rekognition::Converters::DatasetType

    # The Amazon Resource Name (ARN) for the dataset.
    member dataset_arn : ::String, "DatasetArn"

    # The status for the dataset.
    member status : (AWS::Rekognition::DatasetStatus | ::String), "Status", converter: AWS::Rekognition::Converters::DatasetStatus

    # The status message for the dataset.
    member status_message : ::String, "StatusMessage"

    # The status message code for the dataset operation. If a service error
    # occurs, try the API call again later. If a client error occurs, check
    # the input parameters to the dataset API call that failed.
    member status_message_code : (AWS::Rekognition::DatasetStatusMessageCode | ::String), "StatusMessageCode", converter: AWS::Rekognition::Converters::DatasetStatusMessageCode

    define_shape_methods
  end

  # The source that Amazon Rekognition Custom Labels uses to create a
  # dataset. To use an Amazon Sagemaker format manifest file, specify the S3
  # bucket location in the `GroundTruthManifest` field. The S3 bucket must
  # be in your AWS account. To create a copy of an existing dataset, specify
  # the Amazon Resource Name (ARN) of an existing dataset in `DatasetArn`.
  #
  # You need to specify a value for `DatasetArn` or `GroundTruthManifest`,
  # but not both. if you supply both values, or if you don't specify any
  # values, an InvalidParameterException exception occurs.
  #
  # For more information, see CreateDataset.
  class DatasetSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member ground_truth_manifest : AWS::Rekognition::GroundTruthManifest, "GroundTruthManifest"

    # The ARN of an Amazon Rekognition Custom Labels dataset that you want
    # to copy.
    member dataset_arn : ::String, "DatasetArn"

    define_shape_methods
  end

  # Provides statistics about a dataset. For more information, see
  # DescribeDataset.
  class DatasetStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of images in the dataset that have labels.
    member labeled_entries : ::Int32, "LabeledEntries"

    # The total number of images in the dataset.
    member total_entries : ::Int32, "TotalEntries"

    # The total number of labels declared in the dataset.
    member total_labels : ::Int32, "TotalLabels"

    # The total number of entries that contain at least one error.
    member error_entries : ::Int32, "ErrorEntries"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::DatasetStatus, DatasetStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::DatasetStatusMessageCode, DatasetStatusMessageCode,
    {Success, "SUCCESS", ""},
    {ServiceError, "SERVICE_ERROR", ""},
    {ClientError, "CLIENT_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::DatasetType, DatasetType,
    {Train, "TRAIN", ""},
    {Test, "TEST", ""},
  )

  class DeleteCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the collection to delete.
    member collection_id : ::String, "CollectionId", required: true

    define_shape_methods
  end

  class DeleteCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # HTTP status code that indicates the result of the operation.
    member status_code : ::Int32, "StatusCode"

    define_shape_methods
  end

  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Rekognition Custom Labels dataset that you want
    # to delete.
    member dataset_arn : ::String, "DatasetArn", required: true

    define_shape_methods
  end

  class DeleteDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Collection from which to remove the specific faces.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # An array of face IDs to delete.
    member face_ids : ::Array(::String), "FaceIds", required: true

    define_shape_methods
  end

  class DeleteFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of strings (face IDs) of the faces that were deleted.
    member deleted_faces : ::Array(::String), "DeletedFaces"

    # An array of any faces that weren't deleted.
    member unsuccessful_face_deletions : ::Array(AWS::Rekognition::UnsuccessfulFaceDeletion), "UnsuccessfulFaceDeletions"

    define_shape_methods
  end

  class DeleteProjectPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the project that the project policy
    # you want to delete is attached to.
    member project_arn : ::String, "ProjectArn", required: true

    # **Required.**
    # The name of the policy that you want to delete.
    member policy_name : ::String, "PolicyName", required: true

    # The ID of the project policy revision that you want to delete.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class DeleteProjectPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the project that you want to delete.
    member project_arn : ::String, "ProjectArn", required: true

    define_shape_methods
  end

  class DeleteProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the delete project operation.
    member status : (AWS::Rekognition::ProjectStatus | ::String), "Status", converter: AWS::Rekognition::Converters::ProjectStatus

    define_shape_methods
  end

  class DeleteProjectVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the project version that you want to
    # delete.
    member project_version_arn : ::String, "ProjectVersionArn", required: true

    define_shape_methods
  end

  class DeleteProjectVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the deletion operation.
    member status : (AWS::Rekognition::ProjectVersionStatus | ::String), "Status", converter: AWS::Rekognition::Converters::ProjectVersionStatus

    define_shape_methods
  end

  class DeleteStreamProcessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the stream processor you want to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteStreamProcessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection from which the UserID needs to be
    # deleted.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # ID for the UserID to be deleted.
    member user_id : ::String, "UserId", required: true

    # Idempotent token used to identify the request to `DeleteUser`. If you
    # use the same token with multiple `DeleteUser`requests, the same
    # response is returned. Use ClientRequestToken to prevent the same
    # request from being processed more than once.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the collection to describe.
    member collection_id : ::String, "CollectionId", required: true

    define_shape_methods
  end

  class DescribeCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of faces that are indexed into the collection. To index
    # faces into a collection, use IndexFaces.
    member face_count : ::Int64, "FaceCount"

    # The version of the face model that's used by the collection for face
    # detection.
    #
    # For more information, see Model versioning in the Amazon Rekognition
    # Developer Guide.
    member face_model_version : ::String, "FaceModelVersion"

    # The Amazon Resource Name (ARN) of the collection.
    member collection_arn : ::String, "CollectionARN"

    # The number of milliseconds since the Unix epoch time until the
    # creation of the collection. The Unix epoch time is 00:00:00
    # Coordinated Universal Time (UTC), Thursday, 1 January 1970.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The number of UserIDs assigned to the specified colleciton.
    member user_count : ::Int64, "UserCount"

    define_shape_methods
  end

  class DescribeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset that you want to
    # describe.
    member dataset_arn : ::String, "DatasetArn", required: true

    define_shape_methods
  end

  class DescribeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description for the dataset.
    member dataset_description : AWS::Rekognition::DatasetDescription, "DatasetDescription"

    define_shape_methods
  end

  class DescribeProjectVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the project that contains the
    # model/adapter you want to describe.
    member project_arn : ::String, "ProjectArn", required: true

    # A list of model or project version names that you want to describe.
    # You can add up to 10 model or project version names to the list. If
    # you don't specify a value, all project version descriptions are
    # returned. A version name is part of a project version ARN. For
    # example, `my-model.2020-01-21T09.10.15` is the version name in the
    # following ARN.
    # `arn:aws:rekognition:us-east-1:123456789012:project/getting-started/version/my-model.2020-01-21T09.10.15/1234567890123`.
    member version_names : ::Array(::String), "VersionNames"

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 100. If you specify a value greater
    # than 100, a ValidationException error occurs. The default value is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeProjectVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of project version descriptions. The list is sorted by the
    # creation date and time of the project versions, latest to earliest.
    member project_version_descriptions : ::Array(AWS::Rekognition::ProjectVersionDescription), "ProjectVersionDescriptions"

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeProjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the previous response was incomplete (because there is more results
    # to retrieve), Rekognition returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 100. If you specify a value greater
    # than 100, a ValidationException error occurs. The default value is
    # 100.
    member max_results : ::Int32, "MaxResults"

    # A list of the projects that you want Rekognition to describe. If you
    # don't specify a value, the response includes descriptions for all the
    # projects in your AWS account.
    member project_names : ::Array(::String), "ProjectNames"

    # Specifies the type of customization to filter projects by. If no value
    # is specified, CUSTOM_LABELS is used as a default.
    member features : ::Array((AWS::Rekognition::CustomizationFeature | ::String)), "Features", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::CustomizationFeature)

    define_shape_methods
  end

  class DescribeProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of project descriptions. The list is sorted by the date and
    # time the projects are created.
    member project_descriptions : ::Array(AWS::Rekognition::ProjectDescription), "ProjectDescriptions"

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeStreamProcessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the stream processor for which you want information.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeStreamProcessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the stream processor.
    member name : ::String, "Name"

    # ARN of the stream processor.
    member stream_processor_arn : ::String, "StreamProcessorArn"

    # Current status of the stream processor.
    member status : (AWS::Rekognition::StreamProcessorStatus | ::String), "Status", converter: AWS::Rekognition::Converters::StreamProcessorStatus

    # Detailed status message about the stream processor.
    member status_message : ::String, "StatusMessage"

    # Date and time the stream processor was created
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time, in Unix format, the stream processor was last updated. For
    # example, when the stream processor moves from a running state to a
    # failed state, or when the user starts or stops the stream processor.
    member last_update_timestamp : ::Time, "LastUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Kinesis video stream that provides the source streaming video.
    member input : AWS::Rekognition::StreamProcessorInput, "Input"

    # Kinesis data stream to which Amazon Rekognition Video puts the
    # analysis results.
    member output : AWS::Rekognition::StreamProcessorOutput, "Output"

    # ARN of the IAM role that allows access to the stream processor.
    member role_arn : ::String, "RoleArn"

    # Input parameters used in a streaming video analyzed by a stream
    # processor. You can use `FaceSearch` to recognize faces in a streaming
    # video, or you can use `ConnectedHome` to detect labels.
    member settings : AWS::Rekognition::StreamProcessorSettings, "Settings"

    member notification_channel : AWS::Rekognition::StreamProcessorNotificationChannel, "NotificationChannel"

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # This is an optional parameter for label detection stream processors.
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies locations in the frames where Amazon Rekognition checks for
    # objects or people. This is an optional parameter for label detection
    # stream processors.
    member regions_of_interest : ::Array(AWS::Rekognition::RegionOfInterest), "RegionsOfInterest"

    # Shows whether you are sharing data with Rekognition to improve model
    # performance. You can choose this option at the account level or on a
    # per-stream basis. Note that if you opt out at the account level this
    # setting is ignored on individual streams.
    member data_sharing_preference : AWS::Rekognition::StreamProcessorDataSharingPreference, "DataSharingPreference"

    define_shape_methods
  end

  class DetectCustomLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the model version that you want to use. Only models
    # associated with Custom Labels projects accepted by the operation. If a
    # provided ARN refers to a model version associated with a project for a
    # different feature type, then an InvalidParameterException is returned.
    member project_version_arn : ::String, "ProjectVersionArn", required: true

    # **Required.**
    member image : AWS::Rekognition::Image, "Image", required: true

    # Maximum number of results you want the service to return in the
    # response. The service returns the specified number of highest
    # confidence labels ranked from highest confidence to lowest.
    member max_results : ::Int32, "MaxResults"

    # Specifies the minimum confidence level for the labels to return.
    # `DetectCustomLabels` doesn't return any labels with a confidence value
    # that's lower than this specified value. If you specify a value of 0,
    # `DetectCustomLabels` returns all labels, regardless of the assumed
    # threshold applied to each label. If you don't specify a value for
    # `MinConfidence`, `DetectCustomLabels` returns labels based on the
    # assumed threshold of each label.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class DetectCustomLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of custom labels detected in the input image.
    member custom_labels : ::Array(AWS::Rekognition::CustomLabel), "CustomLabels"

    define_shape_methods
  end

  class DetectFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes is not supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    # An array of facial attributes you want to be returned. A `DEFAULT`
    # subset of facial attributes - `BoundingBox`, `Confidence`, `Pose`,
    # `Quality`, and `Landmarks` - will always be returned. You can request
    # for specific facial attributes (in addition to the default list) - by
    # using [`"DEFAULT", "FACE_OCCLUDED"`] or just [`"FACE_OCCLUDED"`]. You
    # can request for all facial attributes by using [`"ALL"]`. Requesting
    # more attributes may increase response time.
    #
    # If you provide both, `["ALL", "DEFAULT"]`, the service uses a logical
    # "AND" operator to determine which attributes to return (in this case,
    # all attributes).
    #
    # Note that while the FaceOccluded and EyeDirection attributes are
    # supported when using `DetectFaces`, they aren't supported when
    # analyzing videos with `StartFaceDetection` and `GetFaceDetection`.
    member attributes : ::Array((AWS::Rekognition::Attribute | ::String)), "Attributes", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::Attribute)

    define_shape_methods
  end

  class DetectFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of each face found in the image.
    member face_details : ::Array(AWS::Rekognition::FaceDetail), "FaceDetails"

    # The value of `OrientationCorrection` is always null.
    #
    # If the input image is in .jpeg format, it might contain exchangeable
    # image file format (Exif) metadata that includes the image's
    # orientation. Amazon Rekognition uses this orientation information to
    # perform image correction. The bounding box coordinates are translated
    # to represent object locations after the orientation information in the
    # Exif metadata is used to correct the image orientation. Images in .png
    # format don't contain Exif metadata.
    #
    # Amazon Rekognition doesn’t perform image correction for images in
    # .png format and .jpeg images without orientation information in the
    # image Exif metadata. The bounding box coordinates aren't translated
    # and represent the object locations before the image is rotated.
    member orientation_correction : (AWS::Rekognition::OrientationCorrection | ::String), "OrientationCorrection", converter: AWS::Rekognition::Converters::OrientationCorrection

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::DetectLabelsFeatureName, DetectLabelsFeatureName,
    {GeneralLabels, "GENERAL_LABELS", ""},
    {ImageProperties, "IMAGE_PROPERTIES", ""},
  )

  # The background of the image with regard to image quality and dominant
  # colors.
  class DetectLabelsImageBackground
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quality of the image background as defined by brightness and
    # sharpness.
    member quality : AWS::Rekognition::DetectLabelsImageQuality, "Quality"

    # The dominant colors found in the background of an image, defined with
    # RGB values, CSS color name, simplified color name, and PixelPercentage
    # (the percentage of image pixels that have a particular color).
    member dominant_colors : ::Array(AWS::Rekognition::DominantColor), "DominantColors"

    define_shape_methods
  end

  # The foreground of the image with regard to image quality and dominant
  # colors.
  class DetectLabelsImageForeground
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quality of the image foreground as defined by brightness and
    # sharpness.
    member quality : AWS::Rekognition::DetectLabelsImageQuality, "Quality"

    # The dominant colors found in the foreground of an image, defined with
    # RGB values, CSS color name, simplified color name, and PixelPercentage
    # (the percentage of image pixels that have a particular color).
    member dominant_colors : ::Array(AWS::Rekognition::DominantColor), "DominantColors"

    define_shape_methods
  end

  # Information about the quality and dominant colors of an input image.
  # Quality and color information is returned for the entire image,
  # foreground, and background.
  class DetectLabelsImageProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quality of the image foreground as defined by
    # brightness, sharpness, and contrast. The higher the value the greater
    # the brightness, sharpness, and contrast respectively.
    member quality : AWS::Rekognition::DetectLabelsImageQuality, "Quality"

    # Information about the dominant colors found in an image, described
    # with RGB values, CSS color name, simplified color name, and
    # PixelPercentage (the percentage of image pixels that have a particular
    # color).
    member dominant_colors : ::Array(AWS::Rekognition::DominantColor), "DominantColors"

    # Information about the properties of an image’s foreground, including
    # the foreground’s quality and dominant colors, including the quality
    # and dominant colors of the image.
    member foreground : AWS::Rekognition::DetectLabelsImageForeground, "Foreground"

    # Information about the properties of an image’s background, including
    # the background’s quality and dominant colors, including the quality
    # and dominant colors of the image.
    member background : AWS::Rekognition::DetectLabelsImageBackground, "Background"

    define_shape_methods
  end

  # Settings for the IMAGE_PROPERTIES feature type.
  class DetectLabelsImagePropertiesSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of dominant colors to return when detecting labels
    # in an image. The default value is 10.
    member max_dominant_colors : ::Int32, "MaxDominantColors", default: 0

    define_shape_methods
  end

  # The quality of an image provided for label detection, with regard to
  # brightness, sharpness, and contrast.
  class DetectLabelsImageQuality
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The brightness of an image provided for label detection.
    member brightness : ::Float32, "Brightness", converter: AWS::JSON::Float32Converter

    # The sharpness of an image provided for label detection.
    member sharpness : ::Float32, "Sharpness", converter: AWS::JSON::Float32Converter

    # The contrast of an image provided for label detection.
    member contrast : ::Float32, "Contrast", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class DetectLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing image bytes
    # is not supported. Images stored in an S3 Bucket do not need to be
    # base64-encoded.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    # Maximum number of labels you want the service to return in the
    # response. The service returns the specified number of highest
    # confidence labels. Only valid when GENERAL_LABELS is specified as a
    # feature type in the Feature input parameter.
    member max_labels : ::Int32, "MaxLabels"

    # Specifies the minimum confidence level for the labels to return.
    # Amazon Rekognition doesn't return any labels with confidence lower
    # than this specified value.
    #
    # If `MinConfidence` is not specified, the operation returns labels with
    # a confidence values greater than or equal to 55 percent. Only valid
    # when GENERAL_LABELS is specified as a feature type in the Feature
    # input parameter.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    # A list of the types of analysis to perform. Specifying GENERAL_LABELS
    # uses the label detection feature, while specifying IMAGE_PROPERTIES
    # returns information regarding image color and quality. If no option is
    # specified GENERAL_LABELS is used by default.
    member features : ::Array((AWS::Rekognition::DetectLabelsFeatureName | ::String)), "Features", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::DetectLabelsFeatureName)

    # A list of the filters to be applied to returned detected labels and
    # image properties. Specified filters can be inclusive, exclusive, or a
    # combination of both. Filters can be used for individual labels or
    # label categories. The exact label names or label categories must be
    # supplied. For a full list of labels and label categories, see
    # [Detecting
    # labels](https://docs.aws.amazon.com/rekognition/latest/dg/labels.html).
    member settings : AWS::Rekognition::DetectLabelsSettings, "Settings"

    define_shape_methods
  end

  class DetectLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of labels for the real-world objects detected.
    member labels : ::Array(AWS::Rekognition::Label), "Labels"

    # The value of `OrientationCorrection` is always null.
    #
    # If the input image is in .jpeg format, it might contain exchangeable
    # image file format (Exif) metadata that includes the image's
    # orientation. Amazon Rekognition uses this orientation information to
    # perform image correction. The bounding box coordinates are translated
    # to represent object locations after the orientation information in the
    # Exif metadata is used to correct the image orientation. Images in .png
    # format don't contain Exif metadata.
    #
    # Amazon Rekognition doesn’t perform image correction for images in
    # .png format and .jpeg images without orientation information in the
    # image Exif metadata. The bounding box coordinates aren't translated
    # and represent the object locations before the image is rotated.
    member orientation_correction : (AWS::Rekognition::OrientationCorrection | ::String), "OrientationCorrection", converter: AWS::Rekognition::Converters::OrientationCorrection

    # Version number of the label detection model that was used to detect
    # labels.
    member label_model_version : ::String, "LabelModelVersion"

    # Information about the properties of the input image, such as
    # brightness, sharpness, contrast, and dominant colors.
    member image_properties : AWS::Rekognition::DetectLabelsImageProperties, "ImageProperties"

    define_shape_methods
  end

  # Settings for the DetectLabels request. Settings can include filters for
  # both GENERAL_LABELS and IMAGE_PROPERTIES. GENERAL_LABELS filters can be
  # inclusive or exclusive and applied to individual labels or label
  # categories. IMAGE_PROPERTIES filters allow specification of a maximum
  # number of dominant colors.
  class DetectLabelsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the specified filters for GENERAL_LABELS.
    member general_labels : AWS::Rekognition::GeneralLabelsSettings, "GeneralLabels"

    # Contains the chosen number of maximum dominant colors in an image.
    member image_properties : AWS::Rekognition::DetectLabelsImagePropertiesSettings, "ImageProperties"

    define_shape_methods
  end

  class DetectModerationLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes is not supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    # Specifies the minimum confidence level for the labels to return.
    # Amazon Rekognition doesn't return any labels with a confidence level
    # lower than this specified value.
    #
    # If you don't specify `MinConfidence`, the operation returns labels
    # with confidence values greater than or equal to 50 percent.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    # Sets up the configuration for human evaluation, including the
    # FlowDefinition the image will be sent to.
    member human_loop_config : AWS::Rekognition::HumanLoopConfig, "HumanLoopConfig"

    # Identifier for the custom adapter. Expects the ProjectVersionArn as a
    # value. Use the CreateProject or CreateProjectVersion APIs to create a
    # custom adapter.
    member project_version : ::String, "ProjectVersion"

    define_shape_methods
  end

  class DetectModerationLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Array of detected Moderation labels. For video operations, this
    # includes the time, in milliseconds from the start of the video, they
    # were detected.
    member moderation_labels : ::Array(AWS::Rekognition::ModerationLabel), "ModerationLabels"

    # Version number of the base moderation detection model that was used to
    # detect unsafe content.
    member moderation_model_version : ::String, "ModerationModelVersion"

    # Shows the results of the human in the loop evaluation.
    member human_loop_activation_output : AWS::Rekognition::HumanLoopActivationOutput, "HumanLoopActivationOutput"

    # Identifier of the custom adapter that was used during inference. If
    # during inference the adapter was EXPIRED, then the parameter will not
    # be returned, indicating that a base moderation detection project
    # version was used.
    member project_version : ::String, "ProjectVersion"

    # A list of predicted results for the type of content an image contains.
    # For example, the image content might be from animation, sports, or a
    # video game.
    member content_types : ::Array(AWS::Rekognition::ContentType), "ContentTypes"

    define_shape_methods
  end

  class DetectProtectiveEquipmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image in which you want to detect PPE on detected persons. The
    # image can be passed as image bytes or you can reference an image
    # stored in an Amazon S3 bucket.
    member image : AWS::Rekognition::Image, "Image", required: true

    # An array of PPE types that you want to summarize.
    member summarization_attributes : AWS::Rekognition::ProtectiveEquipmentSummarizationAttributes, "SummarizationAttributes"

    define_shape_methods
  end

  class DetectProtectiveEquipmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version number of the PPE detection model used to detect PPE in
    # the image.
    member protective_equipment_model_version : ::String, "ProtectiveEquipmentModelVersion"

    # An array of persons detected in the image (including persons not
    # wearing PPE).
    member persons : ::Array(AWS::Rekognition::ProtectiveEquipmentPerson), "Persons"

    # Summary information for the types of PPE specified in the
    # `SummarizationAttributes` input parameter.
    member summary : AWS::Rekognition::ProtectiveEquipmentSummary, "Summary"

    define_shape_methods
  end

  # A set of optional parameters that you can use to set the criteria that
  # the text must meet to be included in your response. `WordFilter` looks
  # at a word’s height, width, and minimum confidence. `RegionOfInterest`
  # lets you set a specific region of the image to look for text in.
  class DetectTextFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member word_filter : AWS::Rekognition::DetectionFilter, "WordFilter"

    # A Filter focusing on a certain area of the image. Uses a `BoundingBox`
    # object to set the region of the image.
    member regions_of_interest : ::Array(AWS::Rekognition::RegionOfInterest), "RegionsOfInterest"

    define_shape_methods
  end

  class DetectTextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input image as base64-encoded bytes or an Amazon S3 object. If you
    # use the AWS CLI to call Amazon Rekognition operations, you can't pass
    # image bytes.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    # Optional parameters that let you set the criteria that the text must
    # meet to be included in your response.
    member filters : AWS::Rekognition::DetectTextFilters, "Filters"

    define_shape_methods
  end

  class DetectTextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of text that was detected in the input image.
    member text_detections : ::Array(AWS::Rekognition::TextDetection), "TextDetections"

    # The model version used to detect text.
    member text_model_version : ::String, "TextModelVersion"

    define_shape_methods
  end

  # A set of parameters that allow you to filter out certain results from
  # your returned results.
  class DetectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sets the confidence of word detection. Words with detection confidence
    # below this will be excluded from the result. Values should be between
    # 0 and 100. The default MinConfidence is 80.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    # Sets the minimum height of the word bounding box. Words with bounding
    # box heights lesser than this value will be excluded from the result.
    # Value is relative to the video frame height.
    member min_bounding_box_height : ::Float32, "MinBoundingBoxHeight", converter: AWS::JSON::Float32Converter

    # Sets the minimum width of the word bounding box. Words with bounding
    # boxes widths lesser than this value will be excluded from the result.
    # Value is relative to the video frame width.
    member min_bounding_box_width : ::Float32, "MinBoundingBoxWidth", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class DisassociateFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection containing the UserID.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # ID for the existing UserID.
    member user_id : ::String, "UserId", required: true

    # Idempotent token used to identify the request to `DisassociateFaces`.
    # If you use the same token with multiple `DisassociateFaces` requests,
    # the same response is returned. Use ClientRequestToken to prevent the
    # same request from being processed more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # An array of face IDs to disassociate from the UserID.
    member face_ids : ::Array(::String), "FaceIds", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of DissociatedFace objects containing FaceIds that are
    # successfully disassociated with the UserID is returned. Returned if
    # the DisassociatedFaces action is successful.
    member disassociated_faces : ::Array(AWS::Rekognition::DisassociatedFace), "DisassociatedFaces"

    # An array of UnsuccessfulDisassociation objects containing FaceIds that
    # are not successfully associated, along with the reasons for the
    # failure to associate. Returned if the DisassociateFaces action is
    # successful.
    member unsuccessful_face_disassociations : ::Array(AWS::Rekognition::UnsuccessfulFaceDisassociation), "UnsuccessfulFaceDisassociations"

    # The status of an update made to a User. Reflects if the User has been
    # updated for every requested change.
    member user_status : (AWS::Rekognition::UserStatus | ::String), "UserStatus", converter: AWS::Rekognition::Converters::UserStatus

    define_shape_methods
  end

  # Provides face metadata for the faces that are disassociated from a
  # specific UserID.
  class DisassociatedFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier assigned to the face.
    member face_id : ::String, "FaceId"

    define_shape_methods
  end

  # A training dataset or a test dataset used in a dataset distribution
  # operation. For more information, see DistributeDatasetEntries.
  class DistributeDataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset that you want to use.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DistributeDatasetEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARNS for the training dataset and test dataset that you want to
    # use. The datasets must belong to the same project. The test dataset
    # must be empty.
    member datasets : ::Array(AWS::Rekognition::DistributeDataset), "Datasets", required: true

    define_shape_methods
  end

  class DistributeDatasetEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A description of the dominant colors in an image.
  class DominantColor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Red RGB value for a dominant color.
    member red : ::Int32, "Red"

    # The Blue RGB value for a dominant color.
    member blue : ::Int32, "Blue"

    # The Green RGB value for a dominant color.
    member green : ::Int32, "Green"

    # The Hex code equivalent of the RGB values for a dominant color.
    member hex_code : ::String, "HexCode"

    # The CSS color name of a dominant color.
    member css_color : ::String, "CSSColor"

    # One of 12 simplified color names applied to a dominant color.
    member simplified_color : ::String, "SimplifiedColor"

    # The percentage of image pixels that have a given dominant color.
    member pixel_percent : ::Float32, "PixelPercent", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The API returns a prediction of an emotion based on a person's facial
  # expressions, along with the confidence level for the predicted emotion.
  # It is not a determination of the person’s internal emotional state and
  # should not be used in such a way. For example, a person pretending to
  # have a sad face might not be sad emotionally. The API is not intended to
  # be used, and you may not use it, in a manner that violates the EU
  # Artificial Intelligence Act or any other applicable law.
  class Emotion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of emotion detected.
    member type_ : (AWS::Rekognition::EmotionName | ::String), "Type", converter: AWS::Rekognition::Converters::EmotionName

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::EmotionName, EmotionName,
    {Happy, "HAPPY", ""},
    {Sad, "SAD", ""},
    {Angry, "ANGRY", ""},
    {Confused, "CONFUSED", ""},
    {Disgusted, "DISGUSTED", ""},
    {Surprised, "SURPRISED", ""},
    {Calm, "CALM", ""},
    {Unknown, "UNKNOWN", ""},
    {Fear, "FEAR", ""},
  )

  # Information about an item of Personal Protective Equipment (PPE)
  # detected by DetectProtectiveEquipment. For more information, see
  # DetectProtectiveEquipment.
  class EquipmentDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A bounding box surrounding the item of detected PPE.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # The confidence that Amazon Rekognition has that the bounding box
    # (`BoundingBox`) contains an item of PPE.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The type of detected PPE.
    member type_ : (AWS::Rekognition::ProtectiveEquipmentType | ::String), "Type", converter: AWS::Rekognition::Converters::ProtectiveEquipmentType

    # Information about the body part covered by the detected PPE.
    member covers_body_part : AWS::Rekognition::CoversBodyPart, "CoversBodyPart"

    define_shape_methods
  end

  # The evaluation results for the training of a model.
  class EvaluationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The F1 score for the evaluation of all labels. The F1 score metric
    # evaluates the overall precision and recall performance of the model as
    # a single value. A higher value indicates better precision and recall
    # performance. A lower score indicates that precision, recall, or both
    # are performing poorly.
    member f1_score : ::Float32, "F1Score", converter: AWS::JSON::Float32Converter

    # The S3 bucket that contains the training summary.
    member summary : AWS::Rekognition::Summary, "Summary"

    define_shape_methods
  end

  # Indicates the direction the eyes are gazing in (independent of the head
  # pose) as determined by its pitch and yaw.
  class EyeDirection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Value representing eye direction on the yaw axis.
    member yaw : ::Float32, "Yaw", converter: AWS::JSON::Float32Converter

    # Value representing eye direction on the pitch axis.
    member pitch : ::Float32, "Pitch", converter: AWS::JSON::Float32Converter

    # The confidence that the service has in its predicted eye direction.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Indicates whether or not the eyes on the face are open, and the
  # confidence level in the determination.
  class EyeOpen
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the eyes on the face are open.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Indicates whether or not the face is wearing eye glasses, and the
  # confidence level in the determination.
  class Eyeglasses
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the face is wearing eye glasses
    # or not.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Describes the face properties such as the bounding box, face ID, image
  # ID of the input image, and external image ID that you assigned.
  class Face
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier that Amazon Rekognition assigns to the face.
    member face_id : ::String, "FaceId"

    # Bounding box of the face.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Unique identifier that Amazon Rekognition assigns to the input image.
    member image_id : ::String, "ImageId"

    # Identifier that you assign to all the faces in the input image.
    member external_image_id : ::String, "ExternalImageId"

    # Confidence level that the bounding box contains a face (and not a
    # different object such as a tree).
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The version of the face detect and storage model that was used when
    # indexing the face vector.
    member index_faces_model_version : ::String, "IndexFacesModelVersion"

    # Unique identifier assigned to the user.
    member user_id : ::String, "UserId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::FaceAttributes, FaceAttributes,
    {Default, "DEFAULT", ""},
    {All, "ALL", ""},
  )

  # Structure containing attributes of the face that the algorithm detected.
  #
  # A `FaceDetail` object contains either the default facial attributes or
  # all facial attributes. The default attributes are `BoundingBox`,
  # `Confidence`, `Landmarks`, `Pose`, and `Quality`.
  #
  # GetFaceDetection is the only Amazon Rekognition Video stored video
  # operation that can return a `FaceDetail` object with all attributes. To
  # specify which attributes to return, use the `FaceAttributes` input
  # parameter for StartFaceDetection. The following Amazon Rekognition Video
  # operations return only the default attributes. The corresponding Start
  # operations don't have a `FaceAttributes` input parameter:
  #
  # - GetCelebrityRecognition
  # - GetPersonTracking
  # - GetFaceSearch
  #
  # The Amazon Rekognition Image DetectFaces and IndexFaces operations can
  # return all facial attributes. To specify which attributes to return, use
  # the `Attributes` input parameter for `DetectFaces`. For `IndexFaces`,
  # use the `DetectAttributes` input parameter.
  class FaceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Bounding box of the face. Default attribute.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # The estimated age range, in years, for the face. Low represents the
    # lowest estimated age and High represents the highest estimated age.
    member age_range : AWS::Rekognition::AgeRange, "AgeRange"

    # Indicates whether or not the face is smiling, and the confidence level
    # in the determination.
    member smile : AWS::Rekognition::Smile, "Smile"

    # Indicates whether or not the face is wearing eye glasses, and the
    # confidence level in the determination.
    member eyeglasses : AWS::Rekognition::Eyeglasses, "Eyeglasses"

    # Indicates whether or not the face is wearing sunglasses, and the
    # confidence level in the determination.
    member sunglasses : AWS::Rekognition::Sunglasses, "Sunglasses"

    # The predicted gender of a detected face.
    member gender : AWS::Rekognition::Gender, "Gender"

    # Indicates whether or not the face has a beard, and the confidence
    # level in the determination.
    member beard : AWS::Rekognition::Beard, "Beard"

    # Indicates whether or not the face has a mustache, and the confidence
    # level in the determination.
    member mustache : AWS::Rekognition::Mustache, "Mustache"

    # Indicates whether or not the eyes on the face are open, and the
    # confidence level in the determination.
    member eyes_open : AWS::Rekognition::EyeOpen, "EyesOpen"

    # Indicates whether or not the mouth on the face is open, and the
    # confidence level in the determination.
    member mouth_open : AWS::Rekognition::MouthOpen, "MouthOpen"

    # The emotions that appear to be expressed on the face, and the
    # confidence level in the determination. The API is only making a
    # determination of the physical appearance of a person's face. It is not
    # a determination of the person’s internal emotional state and should
    # not be used in such a way. For example, a person pretending to have a
    # sad face might not be sad emotionally.
    member emotions : ::Array(AWS::Rekognition::Emotion), "Emotions"

    # Indicates the location of landmarks on the face. Default attribute.
    member landmarks : ::Array(AWS::Rekognition::Landmark), "Landmarks"

    # Indicates the pose of the face as determined by its pitch, roll, and
    # yaw. Default attribute.
    member pose : AWS::Rekognition::Pose, "Pose"

    # Identifies image brightness and sharpness. Default attribute.
    member quality : AWS::Rekognition::ImageQuality, "Quality"

    # Confidence level that the bounding box contains a face (and not a
    # different object such as a tree). Default attribute.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # `FaceOccluded` should return "true" with a high confidence score if a
    # detected face’s eyes, nose, and mouth are partially captured or if
    # they are covered by masks, dark sunglasses, cell phones, hands, or
    # other objects. `FaceOccluded` should return "false" with a high
    # confidence score if common occurrences that do not impact face
    # verification are detected, such as eye glasses, lightly tinted
    # sunglasses, strands of hair, and others.
    member face_occluded : AWS::Rekognition::FaceOccluded, "FaceOccluded"

    # Indicates the direction the eyes are gazing in, as defined by pitch
    # and yaw.
    member eye_direction : AWS::Rekognition::EyeDirection, "EyeDirection"

    define_shape_methods
  end

  # Information about a face detected in a video analysis request and the
  # time the face was detected in the video.
  class FaceDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Time, in milliseconds from the start of the video, that the face was
    # detected. Note that `Timestamp` is not guaranteed to be accurate to
    # the individual frame where the face first appears.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # The face properties for the detected face.
    member face : AWS::Rekognition::FaceDetail, "Face"

    define_shape_methods
  end

  # Provides face metadata. In addition, it also provides the confidence in
  # the match of this face with the input face.
  class FaceMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Confidence in the match of this face with the input face.
    member similarity : ::Float32, "Similarity", converter: AWS::JSON::Float32Converter

    # Describes the face properties such as the bounding box, face ID, image
    # ID of the source image, and external image ID that you assigned.
    member face : AWS::Rekognition::Face, "Face"

    define_shape_methods
  end

  # `FaceOccluded` should return "true" with a high confidence score if a
  # detected face’s eyes, nose, and mouth are partially captured or if
  # they are covered by masks, dark sunglasses, cell phones, hands, or other
  # objects. `FaceOccluded` should return "false" with a high confidence
  # score if common occurrences that do not impact face verification are
  # detected, such as eye glasses, lightly tinted sunglasses, strands of
  # hair, and others.
  #
  # You can use `FaceOccluded` to determine if an obstruction on a face
  # negatively impacts using the image for face matching.
  class FaceOccluded
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if a detected face’s eyes, nose, and mouth are partially
    # captured or if they are covered by masks, dark sunglasses, cell
    # phones, hands, or other objects. False if common occurrences that do
    # not impact face verification are detected, such as eye glasses,
    # lightly tinted sunglasses, strands of hair, and others.
    member value : ::Bool, "Value", default: false

    # The confidence that the service has detected the presence of a face
    # occlusion.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Object containing both the face metadata (stored in the backend
  # database), and facial attributes that are detected but aren't stored in
  # the database.
  class FaceRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the face properties such as the bounding box, face ID, image
    # ID of the input image, and external image ID that you assigned.
    member face : AWS::Rekognition::Face, "Face"

    # Structure containing attributes of the face that the algorithm
    # detected.
    member face_detail : AWS::Rekognition::FaceDetail, "FaceDetail"

    define_shape_methods
  end

  # Input face recognition parameters for an Amazon Rekognition stream
  # processor. Includes the collection to use for face recognition and the
  # face attributes to detect. Defining the settings is required in the
  # request parameter for CreateStreamProcessor.
  class FaceSearchSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a collection that contains faces that you want to search
    # for.
    member collection_id : ::String, "CollectionId"

    # Minimum face match confidence score that must be met to return a
    # result for a recognized face. The default is 80. 0 is the lowest
    # confidence. 100 is the highest confidence. Values between 0 and 100
    # are accepted, and values lower than 80 are set to 80.
    member face_match_threshold : ::Float32, "FaceMatchThreshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::FaceSearchSortBy, FaceSearchSortBy,
    {Index, "INDEX", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::FeedbackCode, FeedbackCode,
    {FaceNotVisible, "FACE_NOT_VISIBLE", ""},
    {FaceObstructionDetected, "FACE_OBSTRUCTION_DETECTED", ""},
    {LowVideoQualityDetected, "LOW_VIDEO_QUALITY_DETECTED", ""},
    {FaceNotAligned, "FACE_NOT_ALIGNED", ""},
    {EyesClosedDetected, "EYES_CLOSED_DETECTED", ""},
    {LowLightingDetected, "LOW_LIGHTING_DETECTED", ""},
    {HighLightingDetected, "HIGH_LIGHTING_DETECTED", ""},
  )

  # Describes a condition that was detected in the Face Liveness video and
  # that contributed to the confidence score returned for the session.
  class FeedbackItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A code identifying the condition that was detected during the Face
    # Liveness session.
    member code : (AWS::Rekognition::FeedbackCode | ::String), "Code", converter: AWS::Rekognition::Converters::FeedbackCode, required: true

    # **Required.**
    # A human-readable description of the detected condition, suitable for
    # displaying to an end user before they retry a Face Liveness check. Use
    # `Code` rather than this message for programmatic decisions, because
    # the message text can change.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # The predicted gender of a detected face.
  #
  # Amazon Rekognition makes gender binary (male/female) predictions based
  # on the physical appearance of a face in a particular image. This kind of
  # prediction is not designed to categorize a person’s gender identity,
  # and you shouldn't use Amazon Rekognition to make such a determination.
  # For example, a male actor wearing a long-haired wig and earrings for a
  # role might be predicted as female.
  #
  # Using Amazon Rekognition to make gender binary predictions is best
  # suited for use cases where aggregate gender distribution statistics need
  # to be analyzed without identifying specific users. For example, the
  # percentage of female users compared to male users on a social media
  # platform.
  #
  # We don't recommend using gender binary predictions to make decisions
  # that impact an individual's rights, privacy, or access to services.
  class Gender
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The predicted gender of the face.
    member value : (AWS::Rekognition::GenderType | ::String), "Value", converter: AWS::Rekognition::Converters::GenderType

    # Level of confidence in the prediction.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::GenderType, GenderType,
    {Male, "Male", ""},
    {Female, "Female", ""},
  )

  # Contains filters for the object labels returned by DetectLabels. Filters
  # can be inclusive, exclusive, or a combination of both and can be applied
  # to individual labels or entire label categories. To see a list of label
  # categories, see [Detecting
  # Labels](https://docs.aws.amazon.com/rekognition/latest/dg/labels.html).
  class GeneralLabelsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The labels that should be included in the return from DetectLabels.
    member label_inclusion_filters : ::Array(::String), "LabelInclusionFilters"

    # The labels that should be excluded from the return from DetectLabels.
    member label_exclusion_filters : ::Array(::String), "LabelExclusionFilters"

    # The label categories that should be included in the return from
    # DetectLabels.
    member label_category_inclusion_filters : ::Array(::String), "LabelCategoryInclusionFilters"

    # The label categories that should be excluded from the return from
    # DetectLabels.
    member label_category_exclusion_filters : ::Array(::String), "LabelCategoryExclusionFilters"

    define_shape_methods
  end

  # Information about where an object (DetectCustomLabels) or text
  # (DetectText) is located on an image.
  class Geometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An axis-aligned coarse representation of the detected item's location
    # on the image.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Within the bounding box, a fine-grained polygon around the detected
    # item.
    member polygon : ::Array(AWS::Rekognition::Point), "Polygon"

    define_shape_methods
  end

  class GetCelebrityInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the celebrity. You get the celebrity ID from a call to the
    # RecognizeCelebrities operation, which recognizes celebrities in an
    # image.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetCelebrityInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of URLs pointing to additional celebrity information.
    member urls : ::Array(::String), "Urls"

    # The name of the celebrity.
    member name : ::String, "Name"

    # Retrieves the known gender for the celebrity.
    member known_gender : AWS::Rekognition::KnownGender, "KnownGender"

    define_shape_methods
  end

  class GetCelebrityRecognitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Job identifier for the required celebrity recognition analysis. You
    # can get the job identifer from a call to `StartCelebrityRecognition`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000. If you specify a value greater than
    # 1000, a maximum of 1000 results is returned. The default value is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there is more
    # recognized celebrities to retrieve), Amazon Rekognition Video returns
    # a pagination token in the response. You can use this pagination token
    # to retrieve the next set of celebrities.
    member next_token : ::String, "NextToken"

    # Sort to use for celebrities returned in `Celebrities` field. Specify
    # `ID` to sort by the celebrity identifier, specify `TIMESTAMP` to sort
    # by the time the celebrity was recognized.
    member sort_by : (AWS::Rekognition::CelebrityRecognitionSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::CelebrityRecognitionSortBy

    define_shape_methods
  end

  class GetCelebrityRecognitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the celebrity recognition job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # Information about a video that Amazon Rekognition Video analyzed.
    # `Videometadata` is returned in every page of paginated responses from
    # a Amazon Rekognition Video operation.
    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of celebrities.
    member next_token : ::String, "NextToken"

    # Array of celebrities recognized in the video.
    member celebrities : ::Array(AWS::Rekognition::CelebrityRecognition), "Celebrities"

    # Job identifier for the celebrity recognition operation for which you
    # want to obtain results. The job identifer is returned by an initial
    # call to StartCelebrityRecognition.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartCelebrityRecognition
    # and returned in the job completion notification sent to your Amazon
    # Simple Notification Service topic.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class GetContentModerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the inappropriate, unwanted, or offensive content
    # moderation job. Use `JobId` to identify the job in a subsequent call
    # to `GetContentModeration`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000. If you specify a value greater than
    # 1000, a maximum of 1000 results is returned. The default value is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Rekognition returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of content moderation labels.
    member next_token : ::String, "NextToken"

    # Sort to use for elements in the `ModerationLabelDetections` array. Use
    # `TIMESTAMP` to sort array elements by the time labels are detected.
    # Use `NAME` to alphabetically group elements for a label together.
    # Within each label group, the array element are sorted by detection
    # confidence. The default sort is by `TIMESTAMP`.
    member sort_by : (AWS::Rekognition::ContentModerationSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::ContentModerationSortBy

    # Defines how to aggregate results of the StartContentModeration
    # request. Default aggregation option is TIMESTAMPS. SEGMENTS mode
    # aggregates moderation labels over time.
    member aggregate_by : (AWS::Rekognition::ContentModerationAggregateBy | ::String), "AggregateBy", converter: AWS::Rekognition::Converters::ContentModerationAggregateBy

    define_shape_methods
  end

  # Contains metadata about a content moderation request, including the
  # SortBy and AggregateBy options.
  class GetContentModerationRequestMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sorting method chosen for a GetContentModeration request.
    member sort_by : (AWS::Rekognition::ContentModerationSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::ContentModerationSortBy

    # The aggregation method chosen for a GetContentModeration request.
    member aggregate_by : (AWS::Rekognition::ContentModerationAggregateBy | ::String), "AggregateBy", converter: AWS::Rekognition::Converters::ContentModerationAggregateBy

    define_shape_methods
  end

  class GetContentModerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the content moderation analysis job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # Information about a video that Amazon Rekognition analyzed.
    # `Videometadata` is returned in every page of paginated responses from
    # `GetContentModeration`.
    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # The detected inappropriate, unwanted, or offensive content moderation
    # labels and the time(s) they were detected.
    member moderation_labels : ::Array(AWS::Rekognition::ContentModerationDetection), "ModerationLabels"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of content moderation labels.
    member next_token : ::String, "NextToken"

    # Version number of the moderation detection model that was used to
    # detect inappropriate, unwanted, or offensive content.
    member moderation_model_version : ::String, "ModerationModelVersion"

    # Job identifier for the content moderation operation for which you want
    # to obtain results. The job identifer is returned by an initial call to
    # StartContentModeration.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartContentModeration and
    # returned in the job completion notification sent to your Amazon Simple
    # Notification Service topic.
    member job_tag : ::String, "JobTag"

    # Information about the paramters used when getting a response. Includes
    # information on aggregation and sorting methods.
    member get_request_metadata : AWS::Rekognition::GetContentModerationRequestMetadata, "GetRequestMetadata"

    define_shape_methods
  end

  class GetFaceDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the face detection job. The `JobId` is returned
    # from `StartFaceDetection`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000. If you specify a value greater than
    # 1000, a maximum of 1000 results is returned. The default value is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more faces
    # to retrieve), Amazon Rekognition Video returns a pagination token in
    # the response. You can use this pagination token to retrieve the next
    # set of faces.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetFaceDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the face detection job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # Information about a video that Amazon Rekognition Video analyzed.
    # `Videometadata` is returned in every page of paginated responses from
    # a Amazon Rekognition video operation.
    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # If the response is truncated, Amazon Rekognition returns this token
    # that you can use in the subsequent request to retrieve the next set of
    # faces.
    member next_token : ::String, "NextToken"

    # An array of faces detected in the video. Each element contains a
    # detected face's details and the time, in milliseconds from the start
    # of the video, the face was detected.
    member faces : ::Array(AWS::Rekognition::FaceDetection), "Faces"

    # Job identifier for the face detection operation for which you want to
    # obtain results. The job identifer is returned by an initial call to
    # StartFaceDetection.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartFaceDetection and
    # returned in the job completion notification sent to your Amazon Simple
    # Notification Service topic.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class GetFaceLivenessSessionResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique 128-bit UUID. This is used to uniquely identify the session
    # and also acts as an idempotency token for all operations associated
    # with the session.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class GetFaceLivenessSessionResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sessionId for which this request was called.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # Represents a status corresponding to the state of the session.
    # Possible statuses are: CREATED, IN_PROGRESS, SUCCEEDED, FAILED,
    # EXPIRED.
    member status : (AWS::Rekognition::LivenessSessionStatus | ::String), "Status", converter: AWS::Rekognition::Converters::LivenessSessionStatus, required: true

    # Probabalistic confidence score for if the person in the given video
    # was live, represented as a float value between 0 to 100.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # A high-quality image from the Face Liveness video that can be used for
    # face comparison or search. It includes a bounding box of the face and
    # the Base64-encoded bytes that return an image. If the
    # CreateFaceLivenessSession request included an OutputConfig argument,
    # the image will be uploaded to an S3Object specified in the output
    # configuration. In case the reference image is not returned, it's
    # recommended to retry the Liveness check.
    member reference_image : AWS::Rekognition::AuditImage, "ReferenceImage"

    # A set of images from the Face Liveness video that can be used for
    # audit purposes. It includes a bounding box of the face and the
    # Base64-encoded bytes that return an image. If the
    # CreateFaceLivenessSession request included an OutputConfig argument,
    # the image will be uploaded to an S3Object specified in the output
    # configuration. If no Amazon S3 bucket is defined, raw bytes are sent
    # instead.
    member audit_images : ::Array(AWS::Rekognition::AuditImage), "AuditImages"

    # Contains information regarding the challenge type used for the Face
    # Liveness check.
    member challenge : AWS::Rekognition::Challenge, "Challenge"

    # A list of conditions that were detected in the Face Liveness video and
    # that contributed to the returned `Confidence` score. Each item
    # contains a code and a human-readable message. Feedback is returned
    # only for sessions with a `Status` of `SUCCEEDED`, and the list is
    # empty when no such conditions were detected.
    member feedback : ::Array(AWS::Rekognition::FeedbackItem), "Feedback"

    # Metadata about the client that streamed the video for the Face
    # Liveness session.
    member metadata : AWS::Rekognition::SessionMetadata, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", confidence="
      @confidence.inspect(io)
      io << ", reference_image="
      io << "[REDACTED]"
      io << ", audit_images="
      io << "[REDACTED]"
      io << ", challenge="
      @challenge.inspect(io)
      io << ", feedback="
      @feedback.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  class GetFaceSearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job identifer for the search request. You get the job identifier
    # from an initial call to `StartFaceSearch`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000. If you specify a value greater than
    # 1000, a maximum of 1000 results is returned. The default value is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there is more search
    # results to retrieve), Amazon Rekognition Video returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of search results.
    member next_token : ::String, "NextToken"

    # Sort to use for grouping faces in the response. Use `TIMESTAMP` to
    # group faces by the time that they are recognized. Use `INDEX` to sort
    # by recognized faces.
    member sort_by : (AWS::Rekognition::FaceSearchSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::FaceSearchSortBy

    define_shape_methods
  end

  class GetFaceSearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the face search job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of search results.
    member next_token : ::String, "NextToken"

    # Information about a video that Amazon Rekognition analyzed.
    # `Videometadata` is returned in every page of paginated responses from
    # a Amazon Rekognition Video operation.
    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # An array of persons, PersonMatch, in the video whose face(s) match the
    # face(s) in an Amazon Rekognition collection. It also includes time
    # information for when persons are matched in the video. You specify the
    # input collection in an initial call to `StartFaceSearch`. Each
    # `Persons` element includes a time the person was matched, face match
    # details (`FaceMatches`) for matching faces in the collection, and
    # person information (`Person`) for the matched person.
    member persons : ::Array(AWS::Rekognition::PersonMatch), "Persons"

    # Job identifier for the face search operation for which you want to
    # obtain results. The job identifer is returned by an initial call to
    # StartFaceSearch.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartFaceSearch and returned
    # in the job completion notification sent to your Amazon Simple
    # Notification Service topic.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class GetLabelDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Job identifier for the label detection operation for which you want
    # results returned. You get the job identifer from an initial call to
    # `StartlabelDetection`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000. If you specify a value greater than
    # 1000, a maximum of 1000 results is returned. The default value is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more labels
    # to retrieve), Amazon Rekognition Video returns a pagination token in
    # the response. You can use this pagination token to retrieve the next
    # set of labels.
    member next_token : ::String, "NextToken"

    # Sort to use for elements in the `Labels` array. Use `TIMESTAMP` to
    # sort array elements by the time labels are detected. Use `NAME` to
    # alphabetically group elements for a label together. Within each label
    # group, the array element are sorted by detection confidence. The
    # default sort is by `TIMESTAMP`.
    member sort_by : (AWS::Rekognition::LabelDetectionSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::LabelDetectionSortBy

    # Defines how to aggregate the returned results. Results can be
    # aggregated by timestamps or segments.
    member aggregate_by : (AWS::Rekognition::LabelDetectionAggregateBy | ::String), "AggregateBy", converter: AWS::Rekognition::Converters::LabelDetectionAggregateBy

    define_shape_methods
  end

  # Contains metadata about a label detection request, including the SortBy
  # and AggregateBy options.
  class GetLabelDetectionRequestMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sorting method chosen for a GetLabelDetection request.
    member sort_by : (AWS::Rekognition::LabelDetectionSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::LabelDetectionSortBy

    # The aggregation method chosen for a GetLabelDetection request.
    member aggregate_by : (AWS::Rekognition::LabelDetectionAggregateBy | ::String), "AggregateBy", converter: AWS::Rekognition::Converters::LabelDetectionAggregateBy

    define_shape_methods
  end

  class GetLabelDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the label detection job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # Information about a video that Amazon Rekognition Video analyzed.
    # `Videometadata` is returned in every page of paginated responses from
    # a Amazon Rekognition video operation.
    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of labels.
    member next_token : ::String, "NextToken"

    # An array of labels detected in the video. Each element contains the
    # detected label and the time, in milliseconds from the start of the
    # video, that the label was detected.
    member labels : ::Array(AWS::Rekognition::LabelDetection), "Labels"

    # Version number of the label detection model that was used to detect
    # labels.
    member label_model_version : ::String, "LabelModelVersion"

    # Job identifier for the label detection operation for which you want to
    # obtain results. The job identifer is returned by an initial call to
    # StartLabelDetection.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartLabelDetection and
    # returned in the job completion notification sent to your Amazon Simple
    # Notification Service topic.
    member job_tag : ::String, "JobTag"

    # Information about the paramters used when getting a response. Includes
    # information on aggregation and sorting methods.
    member get_request_metadata : AWS::Rekognition::GetLabelDetectionRequestMetadata, "GetRequestMetadata"

    define_shape_methods
  end

  class GetMediaAnalysisJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the media analysis job for which you want to
    # retrieve results.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class GetMediaAnalysisJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the media analysis job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Operation configurations that were provided during job creation.
    member operations_config : AWS::Rekognition::MediaAnalysisOperationsConfig, "OperationsConfig", required: true

    # **Required.**
    # The current status of the media analysis job.
    member status : (AWS::Rekognition::MediaAnalysisJobStatus | ::String), "Status", converter: AWS::Rekognition::Converters::MediaAnalysisJobStatus, required: true

    # **Required.**
    # The Unix date and time when the job was started.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Reference to the input manifest that was provided in the job creation
    # request.
    member input : AWS::Rekognition::MediaAnalysisInput, "Input", required: true

    # **Required.**
    # Output configuration that was provided in the creation request.
    member output_config : AWS::Rekognition::MediaAnalysisOutputConfig, "OutputConfig", required: true

    # The name of the media analysis job.
    member job_name : ::String, "JobName"

    # Details about the error that resulted in failure of the job.
    member failure_details : AWS::Rekognition::MediaAnalysisJobFailureDetails, "FailureDetails"

    # The Unix date and time when the job finished.
    member completion_timestamp : ::Time, "CompletionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # KMS Key that was provided in the creation request.
    member kms_key_id : ::String, "KmsKeyId"

    # Output manifest that contains prediction results.
    member results : AWS::Rekognition::MediaAnalysisResults, "Results"

    # The summary manifest provides statistics on input manifest and errors
    # identified in the input manifest.
    member manifest_summary : AWS::Rekognition::MediaAnalysisManifestSummary, "ManifestSummary"

    define_shape_methods
  end

  class GetPersonTrackingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for a job that tracks persons in a video. You get the
    # `JobId` from a call to `StartPersonTracking`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000. If you specify a value greater than
    # 1000, a maximum of 1000 results is returned. The default value is
    # 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more
    # persons to retrieve), Amazon Rekognition Video returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of persons.
    member next_token : ::String, "NextToken"

    # Sort to use for elements in the `Persons` array. Use `TIMESTAMP` to
    # sort array elements by the time persons are detected. Use `INDEX` to
    # sort by the tracked persons. If you sort by `INDEX`, the array
    # elements for each person are sorted by detection confidence. The
    # default sort is by `TIMESTAMP`.
    member sort_by : (AWS::Rekognition::PersonTrackingSortBy | ::String), "SortBy", converter: AWS::Rekognition::Converters::PersonTrackingSortBy

    define_shape_methods
  end

  class GetPersonTrackingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the person tracking job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # Information about a video that Amazon Rekognition Video analyzed.
    # `Videometadata` is returned in every page of paginated responses from
    # a Amazon Rekognition Video operation.
    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of persons.
    member next_token : ::String, "NextToken"

    # An array of the persons detected in the video and the time(s) their
    # path was tracked throughout the video. An array element will exist for
    # each time a person's path is tracked.
    member persons : ::Array(AWS::Rekognition::PersonDetection), "Persons"

    # Job identifier for the person tracking operation for which you want to
    # obtain results. The job identifer is returned by an initial call to
    # StartPersonTracking.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartCelebrityRecognition
    # and returned in the job completion notification sent to your Amazon
    # Simple Notification Service topic.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class GetSegmentDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Job identifier for the text detection operation for which you want
    # results returned. You get the job identifer from an initial call to
    # `StartSegmentDetection`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000.
    member max_results : ::Int32, "MaxResults"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of text.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetSegmentDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Current status of the segment detection job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    # Currently, Amazon Rekognition Video returns a single object in the
    # `VideoMetadata` array. The object contains information about the video
    # stream in the input file that Amazon Rekognition Video chose to
    # analyze. The `VideoMetadata` object includes the video codec, video
    # format and other information. Video metadata is returned in each page
    # of information returned by `GetSegmentDetection`.
    member video_metadata : ::Array(AWS::Rekognition::VideoMetadata), "VideoMetadata"

    # An array of objects. There can be multiple audio streams. Each
    # `AudioMetadata` object contains metadata for a single audio stream.
    # Audio information in an `AudioMetadata` objects includes the audio
    # codec, the number of audio channels, the duration of the audio stream,
    # and the sample rate. Audio metadata is returned in each page of
    # information returned by `GetSegmentDetection`.
    member audio_metadata : ::Array(AWS::Rekognition::AudioMetadata), "AudioMetadata"

    # If the previous response was incomplete (because there are more labels
    # to retrieve), Amazon Rekognition Video returns a pagination token in
    # the response. You can use this pagination token to retrieve the next
    # set of text.
    member next_token : ::String, "NextToken"

    # An array of segments detected in a video. The array is sorted by the
    # segment types (TECHNICAL_CUE or SHOT) specified in the `SegmentTypes`
    # input parameter of `StartSegmentDetection`. Within each segment type
    # the array is sorted by timestamp values.
    member segments : ::Array(AWS::Rekognition::SegmentDetection), "Segments"

    # An array containing the segment types requested in the call to
    # `StartSegmentDetection`.
    member selected_segment_types : ::Array(AWS::Rekognition::SegmentTypeInfo), "SelectedSegmentTypes"

    # Job identifier for the segment detection operation for which you want
    # to obtain results. The job identifer is returned by an initial call to
    # StartSegmentDetection.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartSegmentDetection and
    # returned in the job completion notification sent to your Amazon Simple
    # Notification Service topic.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class GetTextDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Job identifier for the text detection operation for which you want
    # results returned. You get the job identifer from an initial call to
    # `StartTextDetection`.
    member job_id : ::String, "JobId", required: true

    # Maximum number of results to return per paginated call. The largest
    # value you can specify is 1000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more labels
    # to retrieve), Amazon Rekognition Video returns a pagination token in
    # the response. You can use this pagination token to retrieve the next
    # set of text.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTextDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Current status of the text detection job.
    member job_status : (AWS::Rekognition::VideoJobStatus | ::String), "JobStatus", converter: AWS::Rekognition::Converters::VideoJobStatus

    # If the job fails, `StatusMessage` provides a descriptive error
    # message.
    member status_message : ::String, "StatusMessage"

    member video_metadata : AWS::Rekognition::VideoMetadata, "VideoMetadata"

    # An array of text detected in the video. Each element contains the
    # detected text, the time in milliseconds from the start of the video
    # that the text was detected, and where it was detected on the screen.
    member text_detections : ::Array(AWS::Rekognition::TextDetectionResult), "TextDetections"

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of text.
    member next_token : ::String, "NextToken"

    # Version number of the text detection model that was used to detect
    # text.
    member text_model_version : ::String, "TextModelVersion"

    # Job identifier for the text detection operation for which you want to
    # obtain results. The job identifer is returned by an initial call to
    # StartTextDetection.
    member job_id : ::String, "JobId"

    member video : AWS::Rekognition::Video, "Video"

    # A job identifier specified in the call to StartTextDetection and
    # returned in the job completion notification sent to your Amazon Simple
    # Notification Service topic.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  # The S3 bucket that contains an Amazon Sagemaker Ground Truth format
  # manifest file.
  class GroundTruthManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    define_shape_methods
  end

  # Shows the results of the human in the loop evaluation. If there is no
  # HumanLoopArn, the input did not trigger human review.
  class HumanLoopActivationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the HumanLoop created.
    member human_loop_arn : ::String, "HumanLoopArn"

    # Shows if and why human review was needed.
    member human_loop_activation_reasons : ::Array(::String), "HumanLoopActivationReasons"

    # Shows the result of condition evaluations, including those conditions
    # which activated a human review.
    member human_loop_activation_conditions_evaluation_results : ::String, "HumanLoopActivationConditionsEvaluationResults"

    define_shape_methods
  end

  # Sets up the flow definition the image will be sent to if one of the
  # conditions is met. You can also set certain attributes of the image
  # before review.
  class HumanLoopConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the human review used for this image. This should be kept
    # unique within a region.
    member human_loop_name : ::String, "HumanLoopName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow definition. You can create
    # a flow definition by using the Amazon Sagemaker
    # [CreateFlowDefinition](https://docs.aws.amazon.com/sagemaker/latest/dg/API_CreateFlowDefinition.html)
    # Operation.
    member flow_definition_arn : ::String, "FlowDefinitionArn", required: true

    # Sets attributes of the input data.
    member data_attributes : AWS::Rekognition::HumanLoopDataAttributes, "DataAttributes"

    define_shape_methods
  end

  # Allows you to set attributes of the image. Currently, you can declare an
  # image as free of personally identifiable information.
  class HumanLoopDataAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sets whether the input image is free of personally identifiable
    # information.
    member content_classifiers : ::Array((AWS::Rekognition::ContentClassifier | ::String)), "ContentClassifiers", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::ContentClassifier)

    define_shape_methods
  end

  struct HumanLoopQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The quota code.
    member quota_code : ::String, "QuotaCode"

    # The service code.
    member service_code : ::String, "ServiceCode"

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The number of in-progress human reviews you have has exceeded the number
  # allowed.
  class HumanLoopQuotaExceededException < ServiceError
    json_error HumanLoopQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # A `ClientRequestToken` input parameter was reused with an operation, but
  # at least one of the other input parameters is different from the
  # previous call to the operation.
  class IdempotentParameterMismatchException < ServiceError
    json_error IdempotentParameterMismatchExceptionPayload, message: message, message_key: "Message"
  end

  # Provides the input image either as bytes or an S3 object.
  #
  # You pass image bytes to an Amazon Rekognition API operation by using the
  # `Bytes` property. For example, you would use the `Bytes` property to
  # pass an image loaded from a local file system. Image bytes passed by
  # using the `Bytes` property must be base64-encoded. Your code may not
  # need to encode image bytes if you are using an AWS SDK to call Amazon
  # Rekognition API operations.
  #
  # For more information, see Analyzing an Image Loaded from a Local File
  # System in the Amazon Rekognition Developer Guide.
  #
  # You pass images stored in an S3 bucket to an Amazon Rekognition API
  # operation by using the `S3Object` property. Images stored in an S3
  # bucket do not need to be base64-encoded.
  #
  # The region for the S3 bucket containing the S3 object must match the
  # region you use for Amazon Rekognition operations.
  #
  # If you use the AWS CLI to call Amazon Rekognition operations, passing
  # image bytes using the Bytes property is not supported. You must first
  # upload the image to an Amazon S3 bucket and then call the operation
  # using the S3Object property.
  #
  # For Amazon Rekognition to process an S3 object, the user must have
  # permission to access the S3 object. For more information, see How Amazon
  # Rekognition works with IAM in the Amazon Rekognition Developer Guide.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Blob of image bytes up to 5 MBs. Note that the maximum image size you
    # can pass to `DetectCustomLabels` is 4MB.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # Identifies an S3 object as the image source.
    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    define_shape_methods
  end

  # Identifies face image brightness and sharpness.
  class ImageQuality
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Value representing brightness of the face. The service returns a value
    # between 0 and 100 (inclusive). A higher value indicates a brighter
    # face image.
    member brightness : ::Float32, "Brightness", converter: AWS::JSON::Float32Converter

    # Value representing sharpness of the face. The service returns a value
    # between 0 and 100 (inclusive). A higher value indicates a sharper face
    # image.
    member sharpness : ::Float32, "Sharpness", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  struct ImageTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The input image size exceeds the allowed limit. If you are calling
  # DetectProtectiveEquipment, the image size or resolution exceeds the
  # allowed limit. For more information, see Guidelines and quotas in Amazon
  # Rekognition in the Amazon Rekognition Developer Guide.
  class ImageTooLargeException < ServiceError
    json_error ImageTooLargeExceptionPayload, message: message, message_key: "Message"
  end

  class IndexFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection to which you want to add the faces
    # that are detected in the input images.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes isn't supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    # The ID you want to assign to all the faces detected in the image.
    member external_image_id : ::String, "ExternalImageId"

    # An array of facial attributes you want to be returned. A `DEFAULT`
    # subset of facial attributes - `BoundingBox`, `Confidence`, `Pose`,
    # `Quality`, and `Landmarks` - will always be returned. You can request
    # for specific facial attributes (in addition to the default list) - by
    # using `["DEFAULT", "FACE_OCCLUDED"]` or just `["FACE_OCCLUDED"]`. You
    # can request for all facial attributes by using `["ALL"]`. Requesting
    # more attributes may increase response time.
    #
    # If you provide both, `["ALL", "DEFAULT"]`, the service uses a logical
    # AND operator to determine which attributes to return (in this case,
    # all attributes).
    member detection_attributes : ::Array((AWS::Rekognition::Attribute | ::String)), "DetectionAttributes", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::Attribute)

    # The maximum number of faces to index. The value of `MaxFaces` must be
    # greater than or equal to 1. `IndexFaces` returns no more than 100
    # detected faces in an image, even if you specify a larger value for
    # `MaxFaces`.
    #
    # If `IndexFaces` detects more faces than the value of `MaxFaces`, the
    # faces with the lowest quality are filtered out first. If there are
    # still more faces than the value of `MaxFaces`, the faces with the
    # smallest bounding boxes are filtered out (up to the number that's
    # needed to satisfy the value of `MaxFaces`). Information about the
    # unindexed faces is available in the `UnindexedFaces` array.
    #
    # The faces that are returned by `IndexFaces` are sorted by the largest
    # face bounding box size to the smallest size, in descending order.
    #
    # `MaxFaces` can be used with a collection associated with any version
    # of the face model.
    member max_faces : ::Int32, "MaxFaces"

    # A filter that specifies a quality bar for how much filtering is done
    # to identify faces. Filtered faces aren't indexed. If you specify
    # `AUTO`, Amazon Rekognition chooses the quality bar. If you specify
    # `LOW`, `MEDIUM`, or `HIGH`, filtering removes all faces that don’t
    # meet the chosen quality bar. The default value is `AUTO`. The quality
    # bar is based on a variety of common use cases. Low-quality detections
    # can occur for a number of reasons. Some examples are an object that's
    # misidentified as a face, a face that's too blurry, or a face with a
    # pose that's too extreme to use. If you specify `NONE`, no filtering is
    # performed.
    #
    # To use quality filtering, the collection you are using must be
    # associated with version 3 of the face model or higher.
    member quality_filter : (AWS::Rekognition::QualityFilter | ::String), "QualityFilter", converter: AWS::Rekognition::Converters::QualityFilter

    define_shape_methods
  end

  class IndexFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of faces detected and added to the collection. For more
    # information, see Searching Faces in a Collection in the Amazon
    # Rekognition Developer Guide.
    member face_records : ::Array(AWS::Rekognition::FaceRecord), "FaceRecords"

    # If your collection is associated with a face detection model that's
    # later than version 3.0, the value of `OrientationCorrection` is always
    # null and no orientation information is returned.
    #
    # If your collection is associated with a face detection model that's
    # version 3.0 or earlier, the following applies:
    #
    # - If the input image is in .jpeg format, it might contain exchangeable
    #   image file format (Exif) metadata that includes the image's
    #   orientation. Amazon Rekognition uses this orientation information to
    #   perform image correction - the bounding box coordinates are
    #   translated to represent object locations after the orientation
    #   information in the Exif metadata is used to correct the image
    #   orientation. Images in .png format don't contain Exif metadata. The
    #   value of `OrientationCorrection` is null.
    # - If the image doesn't contain orientation information in its Exif
    #   metadata, Amazon Rekognition returns an estimated orientation
    #   (ROTATE_0, ROTATE_90, ROTATE_180, ROTATE_270). Amazon Rekognition
    #   doesn’t perform image correction for images. The bounding box
    #   coordinates aren't translated and represent the object locations
    #   before the image is rotated.
    #
    # Bounding box information is returned in the `FaceRecords` array. You
    # can get the version of the face detection model by calling
    # DescribeCollection.
    member orientation_correction : (AWS::Rekognition::OrientationCorrection | ::String), "OrientationCorrection", converter: AWS::Rekognition::Converters::OrientationCorrection

    # The version number of the face detection model that's associated with
    # the input collection (`CollectionId`).
    member face_model_version : ::String, "FaceModelVersion"

    # An array of faces that were detected in the image but weren't indexed.
    # They weren't indexed because the quality filter identified them as low
    # quality, or the `MaxFaces` request parameter filtered them out. To use
    # the quality filter, you specify the `QualityFilter` request parameter.
    member unindexed_faces : ::Array(AWS::Rekognition::UnindexedFace), "UnindexedFaces"

    define_shape_methods
  end

  # An instance of a label returned by Amazon Rekognition Image
  # (DetectLabels) or by Amazon Rekognition Video (GetLabelDetection).
  class Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position of the label instance on the image.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # The confidence that Amazon Rekognition has in the accuracy of the
    # bounding box.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The dominant colors found in an individual instance of a label.
    member dominant_colors : ::Array(AWS::Rekognition::DominantColor), "DominantColors"

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Amazon Rekognition experienced a service issue. Try your call again.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidImageFormatExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The provided image format is not supported.
  class InvalidImageFormatException < ServiceError
    json_error InvalidImageFormatExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidManifestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Indicates that a provided manifest file is empty or larger than the
  # allowed limit.
  class InvalidManifestException < ServiceError
    json_error InvalidManifestExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPaginationTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Pagination token in the request is not valid.
  class InvalidPaginationTokenException < ServiceError
    json_error InvalidPaginationTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Input parameter violated a constraint. Validate your parameter before
  # calling the API operation again.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPolicyRevisionIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The supplied revision id for the project policy is invalid.
  class InvalidPolicyRevisionIdException < ServiceError
    json_error InvalidPolicyRevisionIdExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidS3ObjectExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Amazon Rekognition is unable to access the S3 object specified in the
  # request.
  class InvalidS3ObjectException < ServiceError
    json_error InvalidS3ObjectExceptionPayload, message: message, message_key: "Message"
  end

  # The Kinesis data stream Amazon Rekognition to which the analysis results
  # of a Amazon Rekognition stream processor are streamed. For more
  # information, see CreateStreamProcessor in the Amazon Rekognition
  # Developer Guide.
  class KinesisDataStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the output Amazon Kinesis Data Streams stream.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Kinesis video stream stream that provides the source streaming video for
  # a Amazon Rekognition Video stream processor. For more information, see
  # CreateStreamProcessor in the Amazon Rekognition Developer Guide.
  class KinesisVideoStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the Kinesis video stream stream that streams the source video.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Specifies the starting point in a Kinesis stream to start processing.
  # You can use the producer timestamp or the fragment number. One of either
  # producer timestamp or fragment number is required. If you use the
  # producer timestamp, you must put the time in milliseconds. For more
  # information about fragment numbers, see
  # [Fragment](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/API_reader_Fragment.html).
  class KinesisVideoStreamStartSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp from the producer corresponding to the fragment, in
    # milliseconds, expressed in unix time format.
    member producer_timestamp : ::Int64, "ProducerTimestamp"

    # The unique identifier of the fragment. This value monotonically
    # increases based on the ingestion order.
    member fragment_number : ::String, "FragmentNumber"

    define_shape_methods
  end

  # The known gender identity for the celebrity that matches the provided
  # ID. The known gender identity can be Male, Female, Nonbinary, or
  # Unlisted.
  class KnownGender
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string value of the KnownGender info about the Celebrity.
    member type_ : (AWS::Rekognition::KnownGenderType | ::String), "Type", converter: AWS::Rekognition::Converters::KnownGenderType

    define_shape_methods
  end

  # A list of enum string of possible gender values that Celebrity returns.
  ::AWS::Core.define_aws_enum(::AWS::Rekognition::KnownGenderType, KnownGenderType,
    {Male, "Male", ""},
    {Female, "Female", ""},
    {Nonbinary, "Nonbinary", ""},
    {Unlisted, "Unlisted", ""},
  )

  # Structure containing details about the detected label, including the
  # name, detected instances, parent labels, and level of confidence.
  class Label
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name (label) of the object or scene.
    member name : ::String, "Name"

    # Level of confidence.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # If `Label` represents an object, `Instances` contains the bounding
    # boxes for each instance of the detected object. Bounding boxes are
    # returned for common object labels such as people, cars, furniture,
    # apparel or pets.
    member instances : ::Array(AWS::Rekognition::Instance), "Instances"

    # The parent labels for a label. The response includes all ancestor
    # labels.
    member parents : ::Array(AWS::Rekognition::Parent), "Parents"

    # A list of potential aliases for a given label.
    member aliases : ::Array(AWS::Rekognition::LabelAlias), "Aliases"

    # A list of the categories associated with a given label.
    member categories : ::Array(AWS::Rekognition::LabelCategory), "Categories"

    define_shape_methods
  end

  # A potential alias of for a given label.
  class LabelAlias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an alias for a given label.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The category that applies to a given label.
  class LabelCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a category that applies to a given label.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Information about a label detected in a video analysis request and the
  # time the label was detected in the video.
  class LabelDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Time, in milliseconds from the start of the video, that the label was
    # detected. Note that `Timestamp` is not guaranteed to be accurate to
    # the individual frame where the label first appears.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # Details about the detected label.
    member label : AWS::Rekognition::Label, "Label"

    # The time in milliseconds defining the start of the timeline segment
    # containing a continuously detected label.
    member start_timestamp_millis : ::Int64, "StartTimestampMillis"

    # The time in milliseconds defining the end of the timeline segment
    # containing a continuously detected label.
    member end_timestamp_millis : ::Int64, "EndTimestampMillis"

    # The time duration of a segment in milliseconds, I.e. time elapsed from
    # StartTimestampMillis to EndTimestampMillis.
    member duration_millis : ::Int64, "DurationMillis"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::LabelDetectionAggregateBy, LabelDetectionAggregateBy,
    {Timestamps, "TIMESTAMPS", ""},
    {Segments, "SEGMENTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::LabelDetectionFeatureName, LabelDetectionFeatureName,
    {GeneralLabels, "GENERAL_LABELS", ""},
  )

  # Contains the specified filters that should be applied to a list of
  # returned GENERAL_LABELS.
  class LabelDetectionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member general_labels : AWS::Rekognition::GeneralLabelsSettings, "GeneralLabels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::LabelDetectionSortBy, LabelDetectionSortBy,
    {Name, "NAME", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  # Indicates the location of the landmark on the face.
  class Landmark
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of landmark.
    member type_ : (AWS::Rekognition::LandmarkType | ::String), "Type", converter: AWS::Rekognition::Converters::LandmarkType

    # The x-coordinate of the landmark expressed as a ratio of the width of
    # the image. The x-coordinate is measured from the left-side of the
    # image. For example, if the image is 700 pixels wide and the
    # x-coordinate of the landmark is at 350 pixels, this value is 0.5.
    member x : ::Float32, "X", converter: AWS::JSON::Float32Converter

    # The y-coordinate of the landmark expressed as a ratio of the height of
    # the image. The y-coordinate is measured from the top of the image. For
    # example, if the image height is 200 pixels and the y-coordinate of the
    # landmark is at 50 pixels, this value is 0.25.
    member y : ::Float32, "Y", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::LandmarkType, LandmarkType,
    {EyeLeft, "eyeLeft", ""},
    {EyeRight, "eyeRight", ""},
    {Nose, "nose", ""},
    {MouthLeft, "mouthLeft", ""},
    {MouthRight, "mouthRight", ""},
    {LeftEyeBrowLeft, "leftEyeBrowLeft", ""},
    {LeftEyeBrowRight, "leftEyeBrowRight", ""},
    {LeftEyeBrowUp, "leftEyeBrowUp", ""},
    {RightEyeBrowLeft, "rightEyeBrowLeft", ""},
    {RightEyeBrowRight, "rightEyeBrowRight", ""},
    {RightEyeBrowUp, "rightEyeBrowUp", ""},
    {LeftEyeLeft, "leftEyeLeft", ""},
    {LeftEyeRight, "leftEyeRight", ""},
    {LeftEyeUp, "leftEyeUp", ""},
    {LeftEyeDown, "leftEyeDown", ""},
    {RightEyeLeft, "rightEyeLeft", ""},
    {RightEyeRight, "rightEyeRight", ""},
    {RightEyeUp, "rightEyeUp", ""},
    {RightEyeDown, "rightEyeDown", ""},
    {NoseLeft, "noseLeft", ""},
    {NoseRight, "noseRight", ""},
    {MouthUp, "mouthUp", ""},
    {MouthDown, "mouthDown", ""},
    {LeftPupil, "leftPupil", ""},
    {RightPupil, "rightPupil", ""},
    {UpperJawlineLeft, "upperJawlineLeft", ""},
    {MidJawlineLeft, "midJawlineLeft", ""},
    {ChinBottom, "chinBottom", ""},
    {MidJawlineRight, "midJawlineRight", ""},
    {UpperJawlineRight, "upperJawlineRight", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # An Amazon Rekognition service limit was exceeded. For example, if you
  # start too many jobs concurrently, subsequent calls to start operations
  # (ex: `StartLabelDetection`) will raise a `LimitExceededException`
  # exception (HTTP status code: 400) until the number of concurrently
  # running jobs is below the Amazon Rekognition service limit.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListCollectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token from the previous response.
    member next_token : ::String, "NextToken"

    # Maximum number of collection IDs to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCollectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of collection IDs.
    member collection_ids : ::Array(::String), "CollectionIds"

    # If the result is truncated, the response provides a `NextToken` that
    # you can use in the subsequent request to fetch the next set of
    # collection IDs.
    member next_token : ::String, "NextToken"

    # Version numbers of the face detection models associated with the
    # collections in the array `CollectionIds`. For example, the value of
    # `FaceModelVersions[2]` is the version number for the face detection
    # model used by the collection in `CollectionId[2]`.
    member face_model_versions : ::Array(::String), "FaceModelVersions"

    define_shape_methods
  end

  class ListDatasetEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the dataset that you want to use.
    member dataset_arn : ::String, "DatasetArn", required: true

    # Specifies a label filter for the response. The response includes an
    # entry only if one or more of the labels in `ContainsLabels` exist in
    # the entry.
    member contains_labels : ::Array(::String), "ContainsLabels"

    # Specify `true` to get only the JSON Lines where the image is labeled.
    # Specify `false` to get only the JSON Lines where the image isn't
    # labeled. If you don't specify `Labeled`, `ListDatasetEntries` returns
    # JSON Lines for labeled and unlabeled images.
    member labeled : ::Bool, "Labeled"

    # If specified, `ListDatasetEntries` only returns JSON Lines where the
    # value of `SourceRefContains` is part of the `source-ref` field. The
    # `source-ref` field contains the Amazon S3 location of the image. You
    # can use `SouceRefContains` for tasks such as getting the JSON Line for
    # a single image, or gettting JSON Lines for all images within a
    # specific folder.
    member source_ref_contains : ::String, "SourceRefContains"

    # Specifies an error filter for the response. Specify `True` to only
    # include entries that have errors.
    member has_errors : ::Bool, "HasErrors"

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition Custom Labels returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 100. If you specify a value greater
    # than 100, a ValidationException error occurs. The default value is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatasetEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of entries (images) in the dataset.
    member dataset_entries : ::Array(::String), "DatasetEntries"

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition Custom Labels returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDatasetLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset that you want to use.
    member dataset_arn : ::String, "DatasetArn", required: true

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition Custom Labels returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 100. If you specify a value greater
    # than 100, a ValidationException error occurs. The default value is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatasetLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the labels in the dataset.
    member dataset_label_descriptions : ::Array(AWS::Rekognition::DatasetLabelDescription), "DatasetLabelDescriptions"

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition Custom Labels returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the collection from which to list the faces.
    member collection_id : ::String, "CollectionId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Rekognition returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of faces.
    member next_token : ::String, "NextToken"

    # Maximum number of faces to return.
    member max_results : ::Int32, "MaxResults"

    # An array of user IDs to filter results with when listing faces in a
    # collection.
    member user_id : ::String, "UserId"

    # An array of face IDs to filter results with when listing faces in a
    # collection.
    member face_ids : ::Array(::String), "FaceIds"

    define_shape_methods
  end

  class ListFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `Face` objects.
    member faces : ::Array(AWS::Rekognition::Face), "Faces"

    # If the response is truncated, Amazon Rekognition returns this token
    # that you can use in the subsequent request to retrieve the next set of
    # faces.
    member next_token : ::String, "NextToken"

    # Version number of the face detection model associated with the input
    # collection (`CollectionId`).
    member face_model_version : ::String, "FaceModelVersion"

    define_shape_methods
  end

  class ListMediaAnalysisJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token, if the previous response was incomplete.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per paginated call. The
    # largest value user can specify is 100. If user specifies a value
    # greater than 100, an `InvalidParameterException` error occurs. The
    # default value is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMediaAnalysisJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of all media analysis jobs.
    member media_analysis_jobs : ::Array(AWS::Rekognition::MediaAnalysisJobDescription), "MediaAnalysisJobs", required: true

    # Pagination token, if the previous response was incomplete.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProjectPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the project for which you want to list the project
    # policies.
    member project_arn : ::String, "ProjectArn", required: true

    # If the previous response was incomplete (because there is more results
    # to retrieve), Amazon Rekognition Custom Labels returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 5. If you specify a value greater
    # than 5, a ValidationException error occurs. The default value is 5.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListProjectPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of project policies attached to the project.
    member project_policies : ::Array(AWS::Rekognition::ProjectPolicy), "ProjectPolicies"

    # If the response is truncated, Amazon Rekognition returns this token
    # that you can use in the subsequent request to retrieve the next set of
    # project policies.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStreamProcessorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the previous response was incomplete (because there are more stream
    # processors to retrieve), Amazon Rekognition Video returns a pagination
    # token in the response. You can use this pagination token to retrieve
    # the next set of stream processors.
    member next_token : ::String, "NextToken"

    # Maximum number of stream processors you want Amazon Rekognition Video
    # to return in the response. The default is 1000.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListStreamProcessorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Rekognition Video returns this
    # token that you can use in the subsequent request to retrieve the next
    # set of stream processors.
    member next_token : ::String, "NextToken"

    # List of stream processors that you have created.
    member stream_processors : ::Array(AWS::Rekognition::StreamProcessor), "StreamProcessors"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the model, collection, or stream
    # processor that contains the tags that you want a list of.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of key-value tags assigned to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection.
    member collection_id : ::String, "CollectionId", required: true

    # Maximum number of UsersID to return.
    member max_results : ::Int32, "MaxResults"

    # Pagingation token to receive the next set of UsersID.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of UsersID associated with the specified collection.
    member users : ::Array(AWS::Rekognition::User), "Users"

    # A pagination token to be used with the subsequent request if the
    # response is truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains settings that specify the location of an Amazon S3 bucket used
  # to store the output of a Face Liveness session. Note that the S3 bucket
  # must be located in the caller's AWS account and in the same region as
  # the Face Liveness end-point. Additionally, the Amazon S3 object keys are
  # auto-generated by the Face Liveness system.
  class LivenessOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to an AWS Amazon S3 bucket used to store Face Liveness
    # session results.
    member s3_bucket : ::String, "S3Bucket", required: true

    # The prefix prepended to the output files for the Face Liveness session
    # results.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::LivenessSessionStatus, LivenessSessionStatus,
    {Created, "CREATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Expired, "EXPIRED", ""},
  )

  struct MalformedPolicyDocumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The format of the project policy document that you supplied to
  # `PutProjectPolicy` is incorrect.
  class MalformedPolicyDocumentException < ServiceError
    json_error MalformedPolicyDocumentExceptionPayload, message: message, message_key: "Message"
  end

  # Contains metadata for a UserID matched with a given face.
  class MatchedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A provided ID for the UserID. Unique within the collection.
    member user_id : ::String, "UserId"

    # The status of the user matched to a provided FaceID.
    member user_status : (AWS::Rekognition::UserStatus | ::String), "UserStatus", converter: AWS::Rekognition::Converters::UserStatus

    define_shape_methods
  end

  # Configuration for Moderation Labels Detection.
  class MediaAnalysisDetectModerationLabelsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the minimum confidence level for the moderation labels to
    # return. Amazon Rekognition doesn't return any labels with a confidence
    # level lower than this specified value.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    # Specifies the custom moderation model to be used during the label
    # detection job. If not provided the pre-trained model is used.
    member project_version : ::String, "ProjectVersion"

    define_shape_methods
  end

  # Contains input information for a media analysis job.
  class MediaAnalysisInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member s3_object : AWS::Rekognition::S3Object, "S3Object", required: true

    define_shape_methods
  end

  # Description for a media analysis job.
  class MediaAnalysisJobDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for a media analysis job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Operation configurations that were provided during job creation.
    member operations_config : AWS::Rekognition::MediaAnalysisOperationsConfig, "OperationsConfig", required: true

    # **Required.**
    # The status of the media analysis job being retrieved.
    member status : (AWS::Rekognition::MediaAnalysisJobStatus | ::String), "Status", converter: AWS::Rekognition::Converters::MediaAnalysisJobStatus, required: true

    # **Required.**
    # The Unix date and time when the job was started.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Reference to the input manifest that was provided in the job creation
    # request.
    member input : AWS::Rekognition::MediaAnalysisInput, "Input", required: true

    # **Required.**
    # Output configuration that was provided in the creation request.
    member output_config : AWS::Rekognition::MediaAnalysisOutputConfig, "OutputConfig", required: true

    # The name of a media analysis job.
    member job_name : ::String, "JobName"

    # Details about the error that resulted in failure of the job.
    member failure_details : AWS::Rekognition::MediaAnalysisJobFailureDetails, "FailureDetails"

    # The Unix date and time when the job finished.
    member completion_timestamp : ::Time, "CompletionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # KMS Key that was provided in the creation request.
    member kms_key_id : ::String, "KmsKeyId"

    # Output manifest that contains prediction results.
    member results : AWS::Rekognition::MediaAnalysisResults, "Results"

    # Provides statistics on input manifest and errors identified in the
    # input manifest.
    member manifest_summary : AWS::Rekognition::MediaAnalysisManifestSummary, "ManifestSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::MediaAnalysisJobFailureCode, MediaAnalysisJobFailureCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {InvalidS3Object, "INVALID_S3_OBJECT", ""},
    {InvalidManifest, "INVALID_MANIFEST", ""},
    {InvalidOutputConfig, "INVALID_OUTPUT_CONFIG", ""},
    {InvalidKmsKey, "INVALID_KMS_KEY", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {ResourceNotReady, "RESOURCE_NOT_READY", ""},
    {Throttled, "THROTTLED", ""},
  )

  # Details about the error that resulted in failure of the job.
  class MediaAnalysisJobFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error code for the failed job.
    member code : (AWS::Rekognition::MediaAnalysisJobFailureCode | ::String), "Code", converter: AWS::Rekognition::Converters::MediaAnalysisJobFailureCode

    # Human readable error message.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::MediaAnalysisJobStatus, MediaAnalysisJobStatus,
    {Created, "CREATED", ""},
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Summary that provides statistics on input manifest and errors identified
  # in the input manifest.
  class MediaAnalysisManifestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    define_shape_methods
  end

  # Object containing information about the model versions of selected
  # features in a given job.
  class MediaAnalysisModelVersions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Moderation base model version.
    member moderation : ::String, "Moderation"

    define_shape_methods
  end

  # Configuration options for a media analysis job. Configuration is
  # operation-specific.
  class MediaAnalysisOperationsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains configuration options for a DetectModerationLabels job.
    member detect_moderation_labels : AWS::Rekognition::MediaAnalysisDetectModerationLabelsConfig, "DetectModerationLabels"

    define_shape_methods
  end

  # Output configuration provided in the job creation request.
  class MediaAnalysisOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the Amazon S3 bucket to contain the output of the media
    # analysis job.
    member s3_bucket : ::String, "S3Bucket", required: true

    # Specifies the Amazon S3 key prefix that comes after the name of the
    # bucket you have designated for storage.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    define_shape_methods
  end

  # Contains the results for a media analysis job created with
  # StartMediaAnalysisJob.
  class MediaAnalysisResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    # Information about the model versions for the features selected in a
    # given job.
    member model_versions : AWS::Rekognition::MediaAnalysisModelVersions, "ModelVersions"

    define_shape_methods
  end

  # Provides information about a single type of inappropriate, unwanted, or
  # offensive content found in an image or video. Each type of moderated
  # content has a label within a hierarchical taxonomy. For more
  # information, see Content moderation in the Amazon Rekognition Developer
  # Guide.
  class ModerationLabel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the confidence that Amazon Rekognition has that the label
    # has been correctly identified.
    #
    # If you don't specify the `MinConfidence` parameter in the call to
    # `DetectModerationLabels`, the operation returns labels with a
    # confidence value greater than or equal to 50 percent.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The label name for the type of unsafe content detected in the image.
    member name : ::String, "Name"

    # The name for the parent label. Labels at the top level of the
    # hierarchy have the parent label `""`.
    member parent_name : ::String, "ParentName"

    # The level of the moderation label with regard to its taxonomy, from 1
    # to 3.
    member taxonomy_level : ::Int32, "TaxonomyLevel"

    define_shape_methods
  end

  # Indicates whether or not the mouth on the face is open, and the
  # confidence level in the determination.
  class MouthOpen
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the mouth on the face is open or
    # not.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Indicates whether or not the face has a mustache, and the confidence
  # level in the determination.
  class Mustache
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the face has mustache or not.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The Amazon Simple Notification Service topic to which Amazon Rekognition
  # publishes the completion status of a video analysis operation. For more
  # information, see [Calling Amazon Rekognition Video
  # operations](https://docs.aws.amazon.com/rekognition/latest/dg/api-video.html).
  # Note that the Amazon SNS topic must have a topic name that begins with
  # *AmazonRekognition* if you are using the AmazonRekognitionServiceRole
  # permissions policy to access the topic. For more information, see
  # [Giving access to multiple Amazon SNS
  # topics](https://docs.aws.amazon.com/rekognition/latest/dg/api-video-roles.html#api-video-roles-all-topics).
  class NotificationChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon SNS topic to which Amazon Rekognition posts the completion
    # status.
    member sns_topic_arn : ::String, "SNSTopicArn", required: true

    # **Required.**
    # The ARN of an IAM role that gives Amazon Rekognition publishing
    # permissions to the Amazon SNS topic.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::OrientationCorrection, OrientationCorrection,
    {Rotate0, "ROTATE_0", ""},
    {Rotate90, "ROTATE_90", ""},
    {Rotate180, "ROTATE_180", ""},
    {Rotate270, "ROTATE_270", ""},
  )

  # The S3 bucket and folder location where training output is placed.
  class OutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 bucket where training output is placed.
    member s3_bucket : ::String, "S3Bucket"

    # The prefix applied to the training output files.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    define_shape_methods
  end

  # A parent label for a label. A label can have 0, 1, or more parents.
  class Parent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parent label.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Details about a person detected in a video analysis request.
  class PersonDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier for the person detected person within a video. Use to keep
    # track of the person throughout the video. The identifier is not stored
    # by Amazon Rekognition.
    member index : ::Int64, "Index", default: 0_i64

    # Bounding box around the detected person.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Face details for the detected person.
    member face : AWS::Rekognition::FaceDetail, "Face"

    define_shape_methods
  end

  # Details and path tracking information for a single time a person's path
  # is tracked in a video. Amazon Rekognition operations that track people's
  # paths return an array of `PersonDetection` objects with elements for
  # each time a person's path is tracked in a video.
  #
  # For more information, see GetPersonTracking in the Amazon Rekognition
  # Developer Guide.
  class PersonDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds from the start of the video, that the
    # person's path was tracked. Note that `Timestamp` is not guaranteed to
    # be accurate to the individual frame where the person's path first
    # appears.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # Details about a person whose path was tracked in a video.
    member person : AWS::Rekognition::PersonDetail, "Person"

    define_shape_methods
  end

  # Information about a person whose face matches a face(s) in an Amazon
  # Rekognition collection. Includes information about the faces in the
  # Amazon Rekognition collection (FaceMatch), information about the person
  # (PersonDetail), and the time stamp for when the person was detected in a
  # video. An array of `PersonMatch` objects is returned by GetFaceSearch.
  class PersonMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds from the beginning of the video, that the
    # person was matched in the video.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # Information about the matched person.
    member person : AWS::Rekognition::PersonDetail, "Person"

    # Information about the faces in the input collection that match the
    # face of a person in the video.
    member face_matches : ::Array(AWS::Rekognition::FaceMatch), "FaceMatches"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::PersonTrackingSortBy, PersonTrackingSortBy,
    {Index, "INDEX", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  # The X and Y coordinates of a point on an image or video frame. The X and
  # Y values are ratios of the overall image size or video resolution. For
  # example, if an input image is 700x200 and the values are X=0.5 and
  # Y=0.25, then the point is at the (350,50) pixel coordinate on the image.
  #
  # An array of `Point` objects makes up a `Polygon`. A `Polygon` is
  # returned by DetectText and by DetectCustomLabels `Polygon` represents a
  # fine-grained polygon around a detected item. For more information, see
  # Geometry in the Amazon Rekognition Developer Guide.
  class Point
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the X coordinate for a point on a `Polygon`.
    member x : ::Float32, "X", converter: AWS::JSON::Float32Converter

    # The value of the Y coordinate for a point on a `Polygon`.
    member y : ::Float32, "Y", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Indicates the pose of the face as determined by its pitch, roll, and
  # yaw.
  class Pose
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Value representing the face rotation on the roll axis.
    member roll : ::Float32, "Roll", converter: AWS::JSON::Float32Converter

    # Value representing the face rotation on the yaw axis.
    member yaw : ::Float32, "Yaw", converter: AWS::JSON::Float32Converter

    # Value representing the face rotation on the pitch axis.
    member pitch : ::Float32, "Pitch", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ProjectAutoUpdate, ProjectAutoUpdate,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A description of an Amazon Rekognition Custom Labels project. For more
  # information, see DescribeProjects.
  class ProjectDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the project.
    member project_arn : ::String, "ProjectArn"

    # The Unix timestamp for the date and time that the project was created.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the project.
    member status : (AWS::Rekognition::ProjectStatus | ::String), "Status", converter: AWS::Rekognition::Converters::ProjectStatus

    # Information about the training and test datasets in the project.
    member datasets : ::Array(AWS::Rekognition::DatasetMetadata), "Datasets"

    # Specifies the project that is being customized.
    member feature : (AWS::Rekognition::CustomizationFeature | ::String), "Feature", converter: AWS::Rekognition::Converters::CustomizationFeature

    # Indicates whether automatic retraining will be attempted for the
    # versions of the project. Applies only to adapters.
    member auto_update : (AWS::Rekognition::ProjectAutoUpdate | ::String), "AutoUpdate", converter: AWS::Rekognition::Converters::ProjectAutoUpdate

    define_shape_methods
  end

  # Describes a project policy in the response from ListProjectPolicies.
  class ProjectPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the project to which the project
    # policy is attached.
    member project_arn : ::String, "ProjectArn"

    # The name of the project policy.
    member policy_name : ::String, "PolicyName"

    # The revision ID of the project policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    # The JSON document for the project policy.
    member policy_document : ::String, "PolicyDocument"

    # The Unix datetime for the creation of the project policy.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The Unix datetime for when the project policy was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ProjectStatus, ProjectStatus,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
  )

  # A description of a version of a Amazon Rekognition project version.
  class ProjectVersionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the project version.
    member project_version_arn : ::String, "ProjectVersionArn"

    # The Unix datetime for the date and time that training started.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The minimum number of inference units used by the model. Applies only
    # to Custom Labels projects. For more information, see
    # StartProjectVersion.
    member min_inference_units : ::Int32, "MinInferenceUnits"

    # The current status of the model version.
    member status : (AWS::Rekognition::ProjectVersionStatus | ::String), "Status", converter: AWS::Rekognition::Converters::ProjectVersionStatus

    # A descriptive message for an error or warning that occurred.
    member status_message : ::String, "StatusMessage"

    # The duration, in seconds, that you were billed for a successful
    # training of the model version. This value is only returned if the
    # model version has been successfully trained.
    member billable_training_time_in_seconds : ::Int64, "BillableTrainingTimeInSeconds"

    # The Unix date and time that training of the model ended.
    member training_end_timestamp : ::Time, "TrainingEndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The location where training results are saved.
    member output_config : AWS::Rekognition::OutputConfig, "OutputConfig"

    # Contains information about the training results.
    member training_data_result : AWS::Rekognition::TrainingDataResult, "TrainingDataResult"

    # Contains information about the testing results.
    member testing_data_result : AWS::Rekognition::TestingDataResult, "TestingDataResult"

    # The training results. `EvaluationResult` is only returned if training
    # is successful.
    member evaluation_result : AWS::Rekognition::EvaluationResult, "EvaluationResult"

    # The location of the summary manifest. The summary manifest provides
    # aggregate data validation results for the training and test datasets.
    member manifest_summary : AWS::Rekognition::GroundTruthManifest, "ManifestSummary"

    # The identifer for the AWS Key Management Service key (AWS KMS key)
    # that was used to encrypt the model during training.
    member kms_key_id : ::String, "KmsKeyId"

    # The maximum number of inference units Amazon Rekognition uses to
    # auto-scale the model. Applies only to Custom Labels projects. For more
    # information, see StartProjectVersion.
    member max_inference_units : ::Int32, "MaxInferenceUnits"

    # If the model version was copied from a different project,
    # `SourceProjectVersionArn` contains the ARN of the source model
    # version.
    member source_project_version_arn : ::String, "SourceProjectVersionArn"

    # A user-provided description of the project version.
    member version_description : ::String, "VersionDescription"

    # The feature that was customized.
    member feature : (AWS::Rekognition::CustomizationFeature | ::String), "Feature", converter: AWS::Rekognition::Converters::CustomizationFeature

    # The base detection model version used to create the project version.
    member base_model_version : ::String, "BaseModelVersion"

    # Feature specific configuration that was applied during training.
    member feature_config : AWS::Rekognition::CustomizationFeatureConfig, "FeatureConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ProjectVersionStatus, ProjectVersionStatus,
    {TrainingInProgress, "TRAINING_IN_PROGRESS", ""},
    {TrainingCompleted, "TRAINING_COMPLETED", ""},
    {TrainingFailed, "TRAINING_FAILED", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Deleting, "DELETING", ""},
    {CopyingInProgress, "COPYING_IN_PROGRESS", ""},
    {CopyingCompleted, "COPYING_COMPLETED", ""},
    {CopyingFailed, "COPYING_FAILED", ""},
    {Deprecated, "DEPRECATED", ""},
    {Expired, "EXPIRED", ""},
  )

  # Information about a body part detected by DetectProtectiveEquipment that
  # contains PPE. An array of `ProtectiveEquipmentBodyPart` objects is
  # returned for each person detected by `DetectProtectiveEquipment`.
  class ProtectiveEquipmentBodyPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detected body part.
    member name : (AWS::Rekognition::BodyPart | ::String), "Name", converter: AWS::Rekognition::Converters::BodyPart

    # The confidence that Amazon Rekognition has in the detection accuracy
    # of the detected body part.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # An array of Personal Protective Equipment items detected around a body
    # part.
    member equipment_detections : ::Array(AWS::Rekognition::EquipmentDetection), "EquipmentDetections"

    define_shape_methods
  end

  # A person detected by a call to DetectProtectiveEquipment. The API
  # returns all persons detected in the input image in an array of
  # `ProtectiveEquipmentPerson` objects.
  class ProtectiveEquipmentPerson
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of body parts detected on a person's body (including body
    # parts without PPE).
    member body_parts : ::Array(AWS::Rekognition::ProtectiveEquipmentBodyPart), "BodyParts"

    # A bounding box around the detected person.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # The confidence that Amazon Rekognition has that the bounding box
    # contains a person.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The identifier for the detected person. The identifier is only unique
    # for a single call to `DetectProtectiveEquipment`.
    member id : ::Int32, "Id"

    define_shape_methods
  end

  # Specifies summary attributes to return from a call to
  # DetectProtectiveEquipment. You can specify which types of PPE to
  # summarize. You can also specify a minimum confidence value for
  # detections. Summary information is returned in the `Summary`
  # (ProtectiveEquipmentSummary) field of the response from
  # `DetectProtectiveEquipment`. The summary includes which persons in an
  # image were detected wearing the requested types of person protective
  # equipment (PPE), which persons were detected as not wearing PPE, and the
  # persons in which a determination could not be made. For more
  # information, see ProtectiveEquipmentSummary.
  class ProtectiveEquipmentSummarizationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum confidence level for which you want summary information.
    # The confidence level applies to person detection, body part detection,
    # equipment detection, and body part coverage. Amazon Rekognition
    # doesn't return summary information with a confidence than this
    # specified value. There isn't a default value.
    #
    # Specify a `MinConfidence` value that is between 50-100% as
    # `DetectProtectiveEquipment` returns predictions only where the
    # detection confidence is between 50% - 100%. If you specify a value
    # that is less than 50%, the results are the same specifying a value of
    # 50%.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # An array of personal protective equipment types for which you want
    # summary information. If a person is detected wearing a required
    # requipment type, the person's ID is added to the
    # `PersonsWithRequiredEquipment` array field returned in
    # ProtectiveEquipmentSummary by `DetectProtectiveEquipment`.
    member required_equipment_types : ::Array((AWS::Rekognition::ProtectiveEquipmentType | ::String)), "RequiredEquipmentTypes", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::ProtectiveEquipmentType), required: true

    define_shape_methods
  end

  # Summary information for required items of personal protective equipment
  # (PPE) detected on persons by a call to DetectProtectiveEquipment. You
  # specify the required type of PPE in the `SummarizationAttributes`
  # (ProtectiveEquipmentSummarizationAttributes) input parameter. The
  # summary includes which persons were detected wearing the required
  # personal protective equipment (`PersonsWithRequiredEquipment`), which
  # persons were detected as not wearing the required PPE
  # (`PersonsWithoutRequiredEquipment`), and the persons in which a
  # determination could not be made (`PersonsIndeterminate`).
  #
  # To get a total for each category, use the size of the field array. For
  # example, to find out how many people were detected as wearing the
  # specified PPE, use the size of the `PersonsWithRequiredEquipment` array.
  # If you want to find out more about a person, such as the location
  # (BoundingBox) of the person on the image, use the person ID in each
  # array element. Each person ID matches the ID field of a
  # ProtectiveEquipmentPerson object returned in the `Persons` array by
  # `DetectProtectiveEquipment`.
  class ProtectiveEquipmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of IDs for persons who are wearing detected personal
    # protective equipment.
    member persons_with_required_equipment : ::Array(::Int32), "PersonsWithRequiredEquipment"

    # An array of IDs for persons who are not wearing all of the types of
    # PPE specified in the `RequiredEquipmentTypes` field of the detected
    # personal protective equipment.
    member persons_without_required_equipment : ::Array(::Int32), "PersonsWithoutRequiredEquipment"

    # An array of IDs for persons where it was not possible to determine if
    # they are wearing personal protective equipment.
    member persons_indeterminate : ::Array(::Int32), "PersonsIndeterminate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::ProtectiveEquipmentType, ProtectiveEquipmentType,
    {FaceCover, "FACE_COVER", ""},
    {HandCover, "HAND_COVER", ""},
    {HeadCover, "HEAD_COVER", ""},
  )

  struct ProvisionedThroughputExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The number of requests exceeded your throughput limit. If you want to
  # increase this limit, contact Amazon Rekognition.
  class ProvisionedThroughputExceededException < ServiceError
    json_error ProvisionedThroughputExceededExceptionPayload, message: message, message_key: "Message"
  end

  class PutProjectPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the project that the project policy
    # is attached to.
    member project_arn : ::String, "ProjectArn", required: true

    # **Required.**
    # A name for the policy.
    member policy_name : ::String, "PolicyName", required: true

    # The revision ID for the Project Policy. Each time you modify a policy,
    # Amazon Rekognition Custom Labels generates and assigns a new
    # `PolicyRevisionId` and then deletes the previous version of the
    # policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    # **Required.**
    # A resource policy to add to the model. The policy is a JSON structure
    # that contains one or more statements that define the policy. The
    # policy must follow the IAM syntax. For more information about the
    # contents of a JSON policy document, see [IAM JSON policy
    # reference](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html).
    member policy_document : ::String, "PolicyDocument", required: true

    define_shape_methods
  end

  class PutProjectPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the project policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::QualityFilter, QualityFilter,
    {None, "NONE", ""},
    {Auto, "AUTO", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::Reason, Reason,
    {ExceedsMaxFaces, "EXCEEDS_MAX_FACES", ""},
    {ExtremePose, "EXTREME_POSE", ""},
    {LowBrightness, "LOW_BRIGHTNESS", ""},
    {LowSharpness, "LOW_SHARPNESS", ""},
    {LowConfidence, "LOW_CONFIDENCE", ""},
    {SmallBoundingBox, "SMALL_BOUNDING_BOX", ""},
    {LowFaceQuality, "LOW_FACE_QUALITY", ""},
  )

  class RecognizeCelebritiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes is not supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    define_shape_methods
  end

  class RecognizeCelebritiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each celebrity found in the image. Amazon Rekognition
    # can detect a maximum of 64 celebrities in an image. Each celebrity
    # object includes the following attributes: `Face`, `Confidence`,
    # `Emotions`, `Landmarks`, `Pose`, `Quality`, `Smile`, `Id`,
    # `KnownGender`, `MatchConfidence`, `Name`, `Urls`.
    member celebrity_faces : ::Array(AWS::Rekognition::Celebrity), "CelebrityFaces"

    # Details about each unrecognized face in the image.
    member unrecognized_faces : ::Array(AWS::Rekognition::ComparedFace), "UnrecognizedFaces"

    # **Note:**
    #
    # Support for estimating image orientation using the the
    # OrientationCorrection field has ceased as of August 2021. Any returned
    # values for this field included in an API response will always be NULL.
    #
    # The orientation of the input image (counterclockwise direction). If
    # your application displays the image, you can use this value to correct
    # the orientation. The bounding box coordinates returned in
    # `CelebrityFaces` and `UnrecognizedFaces` represent face locations
    # before the image orientation is corrected.
    #
    # **Note:**
    #
    # If the input image is in .jpeg format, it might contain exchangeable
    # image (Exif) metadata that includes the image's orientation. If so,
    # and the Exif metadata for the input image populates the orientation
    # field, the value of `OrientationCorrection` is null. The
    # `CelebrityFaces` and `UnrecognizedFaces` bounding box coordinates
    # represent face locations after Exif metadata is used to correct the
    # image orientation. Images in .png format don't contain Exif metadata.
    member orientation_correction : (AWS::Rekognition::OrientationCorrection | ::String), "OrientationCorrection", converter: AWS::Rekognition::Converters::OrientationCorrection

    define_shape_methods
  end

  # Specifies a location within the frame that Rekognition checks for
  # objects of interest such as text, labels, or faces. It uses a
  # `BoundingBox` or `Polygon` to set a region of the screen.
  #
  # A word, face, or label is included in the region if it is more than half
  # in that region. If there is more than one region, the word, face, or
  # label is compared with all regions of the screen. Any object of interest
  # that is more than half in a region is kept in the results.
  class RegionOfInterest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The box representing a region of interest on screen.
    member bounding_box : AWS::Rekognition::BoundingBox, "BoundingBox"

    # Specifies a shape made up of up to 10 `Point` objects to define a
    # region of interest.
    member polygon : ::Array(AWS::Rekognition::Point), "Polygon"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # A resource with the specified ID already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The specified resource is already being used.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The resource specified in the request cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The requested resource isn't ready. For example, this exception occurs
  # when you call `DetectCustomLabels` with a model version that isn't
  # deployed.
  class ResourceNotReadyException < ServiceError
    json_error ResourceNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  # The Amazon S3 bucket location to which Amazon Rekognition publishes the
  # detailed inference results of a video analysis operation. These results
  # include the name of the stream processor resource, the session ID of the
  # stream processing session, and labeled timestamps and bounding boxes for
  # detected labels.
  class S3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon S3 bucket you want to associate with the
    # streaming video project. You must be the owner of the Amazon S3
    # bucket.
    member bucket : ::String, "Bucket"

    # The prefix value of the location within the bucket that you want the
    # information to be published to. For more information, see [Using
    # prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html).
    member key_prefix : ::String, "KeyPrefix"

    define_shape_methods
  end

  # Provides the S3 bucket name and object name.
  #
  # The region for the S3 bucket containing the S3 object must match the
  # region you use for Amazon Rekognition operations.
  #
  # For Amazon Rekognition to process an S3 object, the user must have
  # permission to access the S3 object. For more information, see How Amazon
  # Rekognition works with IAM in the Amazon Rekognition Developer Guide.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the S3 bucket.
    member bucket : ::String, "Bucket"

    # S3 object key name.
    member name : ::String, "Name"

    # If the bucket is versioning enabled, you can specify the object
    # version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class SearchFacesByImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the collection to search.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # The input image as base64-encoded bytes or an S3 object. If you use
    # the AWS CLI to call Amazon Rekognition operations, passing
    # base64-encoded image bytes is not supported.
    #
    # If you are using an AWS SDK to call Amazon Rekognition, you might not
    # need to base64-encode image bytes passed using the `Bytes` field. For
    # more information, see Images in the Amazon Rekognition developer
    # guide.
    member image : AWS::Rekognition::Image, "Image", required: true

    # Maximum number of faces to return. The operation returns the maximum
    # number of faces with the highest confidence in the match.
    member max_faces : ::Int32, "MaxFaces"

    # (Optional) Specifies the minimum confidence in the face match to
    # return. For example, don't return any matches where confidence in
    # matches is less than 70%. The default value is 80%.
    member face_match_threshold : ::Float32, "FaceMatchThreshold", converter: AWS::JSON::Float32Converter

    # A filter that specifies a quality bar for how much filtering is done
    # to identify faces. Filtered faces aren't searched for in the
    # collection. If you specify `AUTO`, Amazon Rekognition chooses the
    # quality bar. If you specify `LOW`, `MEDIUM`, or `HIGH`, filtering
    # removes all faces that don’t meet the chosen quality bar. The
    # quality bar is based on a variety of common use cases. Low-quality
    # detections can occur for a number of reasons. Some examples are an
    # object that's misidentified as a face, a face that's too blurry, or a
    # face with a pose that's too extreme to use. If you specify `NONE`, no
    # filtering is performed. The default value is `NONE`.
    #
    # To use quality filtering, the collection you are using must be
    # associated with version 3 of the face model or higher.
    member quality_filter : (AWS::Rekognition::QualityFilter | ::String), "QualityFilter", converter: AWS::Rekognition::Converters::QualityFilter

    define_shape_methods
  end

  class SearchFacesByImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bounding box around the face in the input image that Amazon
    # Rekognition used for the search.
    member searched_face_bounding_box : AWS::Rekognition::BoundingBox, "SearchedFaceBoundingBox"

    # The level of confidence that the `searchedFaceBoundingBox`, contains a
    # face.
    member searched_face_confidence : ::Float32, "SearchedFaceConfidence", converter: AWS::JSON::Float32Converter

    # An array of faces that match the input face, along with the confidence
    # in the match.
    member face_matches : ::Array(AWS::Rekognition::FaceMatch), "FaceMatches"

    # Version number of the face detection model associated with the input
    # collection (`CollectionId`).
    member face_model_version : ::String, "FaceModelVersion"

    define_shape_methods
  end

  class SearchFacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the collection the face belongs to.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    # ID of a face to find matches for in the collection.
    member face_id : ::String, "FaceId", required: true

    # Maximum number of faces to return. The operation returns the maximum
    # number of faces with the highest confidence in the match.
    member max_faces : ::Int32, "MaxFaces"

    # Optional value specifying the minimum confidence in the face match to
    # return. For example, don't return any matches where confidence in
    # matches is less than 70%. The default value is 80%.
    member face_match_threshold : ::Float32, "FaceMatchThreshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class SearchFacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the face that was searched for matches in a collection.
    member searched_face_id : ::String, "SearchedFaceId"

    # An array of faces that matched the input face, along with the
    # confidence in the match.
    member face_matches : ::Array(AWS::Rekognition::FaceMatch), "FaceMatches"

    # Version number of the face detection model associated with the input
    # collection (`CollectionId`).
    member face_model_version : ::String, "FaceModelVersion"

    define_shape_methods
  end

  class SearchUsersByImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection containing the UserID.
    member collection_id : ::String, "CollectionId", required: true

    # **Required.**
    member image : AWS::Rekognition::Image, "Image", required: true

    # Specifies the minimum confidence in the UserID match to return.
    # Default value is 80.
    member user_match_threshold : ::Float32, "UserMatchThreshold", converter: AWS::JSON::Float32Converter

    # Maximum number of UserIDs to return.
    member max_users : ::Int32, "MaxUsers"

    # A filter that specifies a quality bar for how much filtering is done
    # to identify faces. Filtered faces aren't searched for in the
    # collection. The default value is NONE.
    member quality_filter : (AWS::Rekognition::QualityFilter | ::String), "QualityFilter", converter: AWS::Rekognition::Converters::QualityFilter

    define_shape_methods
  end

  class SearchUsersByImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of UserID objects that matched the input face, along with the
    # confidence in the match. The returned structure will be empty if there
    # are no matches. Returned if the SearchUsersByImageResponse action is
    # successful.
    member user_matches : ::Array(AWS::Rekognition::UserMatch), "UserMatches"

    # Version number of the face detection model associated with the input
    # collection CollectionId.
    member face_model_version : ::String, "FaceModelVersion"

    # A list of FaceDetail objects containing the BoundingBox for the
    # largest face in image, as well as the confidence in the bounding box,
    # that was searched for matches. If no valid face is detected in the
    # image the response will contain no SearchedFace object.
    member searched_face : AWS::Rekognition::SearchedFaceDetails, "SearchedFace"

    # List of UnsearchedFace objects. Contains the face details infered from
    # the specified image but not used for search. Contains reasons that
    # describe why a face wasn't used for Search.
    member unsearched_faces : ::Array(AWS::Rekognition::UnsearchedFace), "UnsearchedFaces"

    define_shape_methods
  end

  class SearchUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an existing collection containing the UserID, used with a
    # UserId or FaceId. If a FaceId is provided, UserId isn’t required to
    # be present in the Collection.
    member collection_id : ::String, "CollectionId", required: true

    # ID for the existing User.
    member user_id : ::String, "UserId"

    # ID for the existing face.
    member face_id : ::String, "FaceId"

    # Optional value that specifies the minimum confidence in the matched
    # UserID to return. Default value of 80.
    member user_match_threshold : ::Float32, "UserMatchThreshold", converter: AWS::JSON::Float32Converter

    # Maximum number of identities to return.
    member max_users : ::Int32, "MaxUsers"

    define_shape_methods
  end

  class SearchUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of UserMatch objects that matched the input face along with
    # the confidence in the match. Array will be empty if there are no
    # matches.
    member user_matches : ::Array(AWS::Rekognition::UserMatch), "UserMatches"

    # Version number of the face detection model associated with the input
    # CollectionId.
    member face_model_version : ::String, "FaceModelVersion"

    # Contains the ID of a face that was used to search for matches in a
    # collection.
    member searched_face : AWS::Rekognition::SearchedFace, "SearchedFace"

    # Contains the ID of the UserID that was used to search for matches in a
    # collection.
    member searched_user : AWS::Rekognition::SearchedUser, "SearchedUser"

    define_shape_methods
  end

  # Provides face metadata such as FaceId, BoundingBox, Confidence of the
  # input face used for search.
  class SearchedFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier assigned to the face.
    member face_id : ::String, "FaceId"

    define_shape_methods
  end

  # Contains data regarding the input face used for a search.
  class SearchedFaceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member face_detail : AWS::Rekognition::FaceDetail, "FaceDetail"

    define_shape_methods
  end

  # Contains metadata about a User searched for within a collection.
  class SearchedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A provided ID for the UserID. Unique within the collection.
    member user_id : ::String, "UserId"

    define_shape_methods
  end

  # A technical cue or shot detection segment detected in a video. An array
  # of `SegmentDetection` objects containing all segments detected in a
  # stored video is returned by GetSegmentDetection.
  class SegmentDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the segment. Valid values are `TECHNICAL_CUE` and `SHOT`.
    member type_ : (AWS::Rekognition::SegmentType | ::String), "Type", converter: AWS::Rekognition::Converters::SegmentType

    # The start time of the detected segment in milliseconds from the start
    # of the video. This value is rounded down. For example, if the actual
    # timestamp is 100.6667 milliseconds, Amazon Rekognition Video returns a
    # value of 100 millis.
    member start_timestamp_millis : ::Int64, "StartTimestampMillis", default: 0_i64

    # The end time of the detected segment, in milliseconds, from the start
    # of the video. This value is rounded down.
    member end_timestamp_millis : ::Int64, "EndTimestampMillis", default: 0_i64

    # The duration of the detected segment in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The frame-accurate SMPTE timecode, from the start of a video, for the
    # start of a detected segment. `StartTimecode` is in *HH:MM:SS:fr*
    # format (and *;fr* for drop frame-rates).
    member start_timecode_smpte : ::String, "StartTimecodeSMPTE"

    # The frame-accurate SMPTE timecode, from the start of a video, for the
    # end of a detected segment. `EndTimecode` is in *HH:MM:SS:fr* format
    # (and *;fr* for drop frame-rates).
    member end_timecode_smpte : ::String, "EndTimecodeSMPTE"

    # The duration of the timecode for the detected segment in SMPTE format.
    member duration_smpte : ::String, "DurationSMPTE"

    # If the segment is a technical cue, contains information about the
    # technical cue.
    member technical_cue_segment : AWS::Rekognition::TechnicalCueSegment, "TechnicalCueSegment"

    # If the segment is a shot detection, contains information about the
    # shot detection.
    member shot_segment : AWS::Rekognition::ShotSegment, "ShotSegment"

    # The frame number of the start of a video segment, using a frame index
    # that starts with 0.
    member start_frame_number : ::Int64, "StartFrameNumber"

    # The frame number at the end of a video segment, using a frame index
    # that starts with 0.
    member end_frame_number : ::Int64, "EndFrameNumber"

    # The duration of a video segment, expressed in frames.
    member duration_frames : ::Int64, "DurationFrames"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::SegmentType, SegmentType,
    {TechnicalCue, "TECHNICAL_CUE", ""},
    {Shot, "SHOT", ""},
  )

  # Information about the type of a segment requested in a call to
  # StartSegmentDetection. An array of `SegmentTypeInfo` objects is returned
  # by the response from GetSegmentDetection.
  class SegmentTypeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of a segment (technical cue or shot detection).
    member type_ : (AWS::Rekognition::SegmentType | ::String), "Type", converter: AWS::Rekognition::Converters::SegmentType

    # The version of the model used to detect segments.
    member model_version : ::String, "ModelVersion"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The size of the collection exceeds the allowed limit. For more
  # information, see Guidelines and quotas in Amazon Rekognition in the
  # Amazon Rekognition Developer Guide.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Contains metadata about the client that streamed the video for a Face
  # Liveness session.
  class SessionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of SDK that was used to stream the video for the Face
    # Liveness session.
    #
    # **Note:**
    #
    # This value is self-reported by the client that streamed the session,
    # and Amazon Rekognition doesn't verify it. Don't rely on it for
    # authentication, authorization, or any other security decision.
    member sdk_type : ::String, "SDKType", required: true

    define_shape_methods
  end

  struct SessionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Occurs when a given sessionId is not found.
  class SessionNotFoundException < ServiceError
    json_error SessionNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a shot detection segment detected in a video. For more
  # information, see SegmentDetection.
  class ShotSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Identifier for a shot detection segment detected in a video.
    member index : ::Int64, "Index"

    # The confidence that Amazon Rekognition Video has in the accuracy of
    # the detected segment.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Indicates whether or not the face is smiling, and the confidence level
  # in the determination.
  class Smile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the face is smiling or not.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class StartCelebrityRecognitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The video in which you want to recognize celebrities. The video must
    # be stored in an Amazon S3 bucket.
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartCelebrityRecognition` requests, the
    # same `JobId` is returned. Use `ClientRequestToken` to prevent the same
    # job from being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The Amazon SNS topic ARN that you want Amazon Rekognition Video to
    # publish the completion status of the celebrity recognition analysis
    # to. The Amazon SNS topic must have a topic name that begins with
    # *AmazonRekognition* if you are using the AmazonRekognitionServiceRole
    # permissions policy.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class StartCelebrityRecognitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the celebrity recognition analysis job. Use `JobId`
    # to identify the job in a subsequent call to `GetCelebrityRecognition`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartContentModerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The video in which you want to detect inappropriate, unwanted, or
    # offensive content. The video must be stored in an Amazon S3 bucket.
    member video : AWS::Rekognition::Video, "Video", required: true

    # Specifies the minimum confidence that Amazon Rekognition must have in
    # order to return a moderated content label. Confidence represents how
    # certain Amazon Rekognition is that the moderated content is correctly
    # identified. 0 is the lowest confidence. 100 is the highest confidence.
    # Amazon Rekognition doesn't return any moderated content labels with a
    # confidence level lower than this specified value. If you don't specify
    # `MinConfidence`, `GetContentModeration` returns labels with confidence
    # values greater than or equal to 50 percent.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartContentModeration` requests, the same
    # `JobId` is returned. Use `ClientRequestToken` to prevent the same job
    # from being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The Amazon SNS topic ARN that you want Amazon Rekognition Video to
    # publish the completion status of the content analysis to. The Amazon
    # SNS topic must have a topic name that begins with *AmazonRekognition*
    # if you are using the AmazonRekognitionServiceRole permissions policy
    # to access the topic.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class StartContentModerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the content analysis job. Use `JobId` to identify
    # the job in a subsequent call to `GetContentModeration`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartFaceDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The video in which you want to detect faces. The video must be stored
    # in an Amazon S3 bucket.
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartFaceDetection` requests, the same
    # `JobId` is returned. Use `ClientRequestToken` to prevent the same job
    # from being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The ARN of the Amazon SNS topic to which you want Amazon Rekognition
    # Video to publish the completion status of the face detection
    # operation. The Amazon SNS topic must have a topic name that begins
    # with *AmazonRekognition* if you are using the
    # AmazonRekognitionServiceRole permissions policy.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # The face attributes you want returned.
    #
    # `DEFAULT` - The following subset of facial attributes are returned:
    # BoundingBox, Confidence, Pose, Quality and Landmarks.
    #
    # `ALL` - All facial attributes are returned.
    member face_attributes : (AWS::Rekognition::FaceAttributes | ::String), "FaceAttributes", converter: AWS::Rekognition::Converters::FaceAttributes

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class StartFaceDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the face detection job. Use `JobId` to identify the
    # job in a subsequent call to `GetFaceDetection`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartFaceSearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The video you want to search. The video must be stored in an Amazon S3
    # bucket.
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartFaceSearch` requests, the same `JobId`
    # is returned. Use `ClientRequestToken` to prevent the same job from
    # being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The minimum confidence in the person match to return. For example,
    # don't return any matches where confidence in matches is less than 70%.
    # The default value is 80%.
    member face_match_threshold : ::Float32, "FaceMatchThreshold", converter: AWS::JSON::Float32Converter

    # **Required.**
    # ID of the collection that contains the faces you want to search for.
    member collection_id : ::String, "CollectionId", required: true

    # The ARN of the Amazon SNS topic to which you want Amazon Rekognition
    # Video to publish the completion status of the search. The Amazon SNS
    # topic must have a topic name that begins with *AmazonRekognition* if
    # you are using the AmazonRekognitionServiceRole permissions policy to
    # access the topic.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class StartFaceSearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the search job. Use `JobId` to identify the job in
    # a subsequent call to `GetFaceSearch`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartLabelDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The video in which you want to detect labels. The video must be stored
    # in an Amazon S3 bucket.
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartLabelDetection` requests, the same
    # `JobId` is returned. Use `ClientRequestToken` to prevent the same job
    # from being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # Specifies the minimum confidence that Amazon Rekognition Video must
    # have in order to return a detected label. Confidence represents how
    # certain Amazon Rekognition is that a label is correctly identified.0
    # is the lowest confidence. 100 is the highest confidence. Amazon
    # Rekognition Video doesn't return any labels with a confidence level
    # lower than this specified value.
    #
    # If you don't specify `MinConfidence`, the operation returns labels and
    # bounding boxes (if detected) with confidence values greater than or
    # equal to 50 percent.
    member min_confidence : ::Float32, "MinConfidence", converter: AWS::JSON::Float32Converter

    # The Amazon SNS topic ARN you want Amazon Rekognition Video to publish
    # the completion status of the label detection operation to. The Amazon
    # SNS topic must have a topic name that begins with *AmazonRekognition*
    # if you are using the AmazonRekognitionServiceRole permissions policy.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    # The features to return after video analysis. You can specify that
    # GENERAL_LABELS are returned.
    member features : ::Array((AWS::Rekognition::LabelDetectionFeatureName | ::String)), "Features", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::LabelDetectionFeatureName)

    # The settings for a StartLabelDetection request.Contains the specified
    # parameters for the label detection request of an asynchronous label
    # analysis operation. Settings can include filters for GENERAL_LABELS.
    member settings : AWS::Rekognition::LabelDetectionSettings, "Settings"

    define_shape_methods
  end

  class StartLabelDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the label detection job. Use `JobId` to identify
    # the job in a subsequent call to `GetLabelDetection`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartMediaAnalysisJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Idempotency token used to prevent the accidental creation of duplicate
    # versions. If you use the same token with multiple
    # `StartMediaAnalysisJobRequest` requests, the same response is
    # returned. Use `ClientRequestToken` to prevent the same request from
    # being processed more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The name of the job. Does not have to be unique.
    member job_name : ::String, "JobName"

    # **Required.**
    # Configuration options for the media analysis job to be created.
    member operations_config : AWS::Rekognition::MediaAnalysisOperationsConfig, "OperationsConfig", required: true

    # **Required.**
    # Input data to be analyzed by the job.
    member input : AWS::Rekognition::MediaAnalysisInput, "Input", required: true

    # **Required.**
    # The Amazon S3 bucket location to store the results.
    member output_config : AWS::Rekognition::MediaAnalysisOutputConfig, "OutputConfig", required: true

    # The identifier of customer managed AWS KMS key (name or ARN). The key
    # is used to encrypt images copied into the service. The key is also
    # used to encrypt results and manifest files written to the output
    # Amazon S3 bucket.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartMediaAnalysisJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier for the created job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StartPersonTrackingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The video in which you want to detect people. The video must be stored
    # in an Amazon S3 bucket.
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartPersonTracking` requests, the same
    # `JobId` is returned. Use `ClientRequestToken` to prevent the same job
    # from being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The Amazon SNS topic ARN you want Amazon Rekognition Video to publish
    # the completion status of the people detection operation to. The Amazon
    # SNS topic must have a topic name that begins with *AmazonRekognition*
    # if you are using the AmazonRekognitionServiceRole permissions policy.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    define_shape_methods
  end

  class StartPersonTrackingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the person detection job. Use `JobId` to identify
    # the job in a subsequent call to `GetPersonTracking`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartProjectVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name(ARN) of the model version that you want to
    # start.
    member project_version_arn : ::String, "ProjectVersionArn", required: true

    # **Required.**
    # The minimum number of inference units to use. A single inference unit
    # represents 1 hour of processing.
    #
    # Use a higher number to increase the TPS throughput of your model. You
    # are charged for the number of inference units that you use.
    member min_inference_units : ::Int32, "MinInferenceUnits", required: true

    # The maximum number of inference units to use for auto-scaling the
    # model. If you don't specify a value, Amazon Rekognition Custom Labels
    # doesn't auto-scale the model.
    member max_inference_units : ::Int32, "MaxInferenceUnits"

    define_shape_methods
  end

  class StartProjectVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current running status of the model.
    member status : (AWS::Rekognition::ProjectVersionStatus | ::String), "Status", converter: AWS::Rekognition::Converters::ProjectVersionStatus

    define_shape_methods
  end

  # Filters applied to the technical cue or shot detection segments. For
  # more information, see StartSegmentDetection.
  class StartSegmentDetectionFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters that are specific to technical cues.
    member technical_cue_filter : AWS::Rekognition::StartTechnicalCueDetectionFilter, "TechnicalCueFilter"

    # Filters that are specific to shot detections.
    member shot_filter : AWS::Rekognition::StartShotDetectionFilter, "ShotFilter"

    define_shape_methods
  end

  class StartSegmentDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartSegmentDetection` requests, the same
    # `JobId` is returned. Use `ClientRequestToken` to prevent the same job
    # from being accidently started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    # The ARN of the Amazon SNS topic to which you want Amazon Rekognition
    # Video to publish the completion status of the segment detection
    # operation. Note that the Amazon SNS topic must have a topic name that
    # begins with *AmazonRekognition* if you are using the
    # AmazonRekognitionServiceRole permissions policy to access the topic.
    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier you specify that's returned in the completion
    # notification that's published to your Amazon Simple Notification
    # Service topic. For example, you can use `JobTag` to group related jobs
    # and identify them in the completion notification.
    member job_tag : ::String, "JobTag"

    # Filters for technical cue or shot detection.
    member filters : AWS::Rekognition::StartSegmentDetectionFilters, "Filters"

    # **Required.**
    # An array of segment types to detect in the video. Valid values are
    # TECHNICAL_CUE and SHOT.
    member segment_types : ::Array((AWS::Rekognition::SegmentType | ::String)), "SegmentTypes", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::SegmentType), required: true

    define_shape_methods
  end

  class StartSegmentDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the segment detection job. The `JobId` is
    # returned from `StartSegmentDetection`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  # Filters for the shot detection segments returned by
  # `GetSegmentDetection`. For more information, see
  # StartSegmentDetectionFilters.
  class StartShotDetectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the minimum confidence that Amazon Rekognition Video must
    # have in order to return a detected segment. Confidence represents how
    # certain Amazon Rekognition is that a segment is correctly identified.
    # 0 is the lowest confidence. 100 is the highest confidence. Amazon
    # Rekognition Video doesn't return any segments with a confidence level
    # lower than this specified value.
    #
    # If you don't specify `MinSegmentConfidence`, the `GetSegmentDetection`
    # returns segments with confidence values greater than or equal to 50
    # percent.
    member min_segment_confidence : ::Float32, "MinSegmentConfidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class StartStreamProcessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the stream processor to start processing.
    member name : ::String, "Name", required: true

    # Specifies the starting point in the Kinesis stream to start
    # processing. You can use the producer timestamp or the fragment number.
    # If you use the producer timestamp, you must put the time in
    # milliseconds. For more information about fragment numbers, see
    # [Fragment](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/API_reader_Fragment.html).
    #
    # This is a required parameter for label detection stream processors and
    # should not be used to start a face search stream processor.
    member start_selector : AWS::Rekognition::StreamProcessingStartSelector, "StartSelector"

    # Specifies when to stop processing the stream. You can specify a
    # maximum amount of time to process the video.
    #
    # This is a required parameter for label detection stream processors and
    # should not be used to start a face search stream processor.
    member stop_selector : AWS::Rekognition::StreamProcessingStopSelector, "StopSelector"

    define_shape_methods
  end

  class StartStreamProcessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the stream processing session.
    member session_id : ::String, "SessionId"

    define_shape_methods
  end

  # Filters for the technical segments returned by GetSegmentDetection. For
  # more information, see StartSegmentDetectionFilters.
  class StartTechnicalCueDetectionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the minimum confidence that Amazon Rekognition Video must
    # have in order to return a detected segment. Confidence represents how
    # certain Amazon Rekognition is that a segment is correctly identified.
    # 0 is the lowest confidence. 100 is the highest confidence. Amazon
    # Rekognition Video doesn't return any segments with a confidence level
    # lower than this specified value.
    #
    # If you don't specify `MinSegmentConfidence`, `GetSegmentDetection`
    # returns segments with confidence values greater than or equal to 50
    # percent.
    member min_segment_confidence : ::Float32, "MinSegmentConfidence", converter: AWS::JSON::Float32Converter

    # A filter that allows you to control the black frame detection by
    # specifying the black levels and pixel coverage of black pixels in a
    # frame. Videos can come from multiple sources, formats, and time
    # periods, with different standards and varying noise levels for black
    # frames that need to be accounted for.
    member black_frame : AWS::Rekognition::BlackFrame, "BlackFrame"

    define_shape_methods
  end

  # Set of optional parameters that let you set the criteria text must meet
  # to be included in your response. `WordFilter` looks at a word's height,
  # width and minimum confidence. `RegionOfInterest` lets you set a specific
  # region of the screen to look for text in.
  class StartTextDetectionFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters focusing on qualities of the text, such as confidence or size.
    member word_filter : AWS::Rekognition::DetectionFilter, "WordFilter"

    # Filter focusing on a certain area of the frame. Uses a `BoundingBox`
    # object to set the region of the screen.
    member regions_of_interest : ::Array(AWS::Rekognition::RegionOfInterest), "RegionsOfInterest"

    define_shape_methods
  end

  class StartTextDetectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member video : AWS::Rekognition::Video, "Video", required: true

    # Idempotent token used to identify the start request. If you use the
    # same token with multiple `StartTextDetection` requests, the same
    # `JobId` is returned. Use `ClientRequestToken` to prevent the same job
    # from being accidentaly started more than once.
    member client_request_token : ::String, "ClientRequestToken"

    member notification_channel : AWS::Rekognition::NotificationChannel, "NotificationChannel"

    # An identifier returned in the completion status published by your
    # Amazon Simple Notification Service topic. For example, you can use
    # `JobTag` to group related jobs and identify them in the completion
    # notification.
    member job_tag : ::String, "JobTag"

    # Optional parameters that let you set criteria the text must meet to be
    # included in your response.
    member filters : AWS::Rekognition::StartTextDetectionFilters, "Filters"

    define_shape_methods
  end

  class StartTextDetectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier for the text detection job. Use `JobId` to identify the job
    # in a subsequent call to `GetTextDetection`.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StopProjectVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the model version that you want to
    # stop.
    #
    # This operation requires permissions to perform the
    # `rekognition:StopProjectVersion` action.
    member project_version_arn : ::String, "ProjectVersionArn", required: true

    define_shape_methods
  end

  class StopProjectVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the stop operation.
    member status : (AWS::Rekognition::ProjectVersionStatus | ::String), "Status", converter: AWS::Rekognition::Converters::ProjectVersionStatus

    define_shape_methods
  end

  class StopStreamProcessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a stream processor created by CreateStreamProcessor.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class StopStreamProcessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # This is a required parameter for label detection stream processors and
  # should not be used to start a face search stream processor.
  class StreamProcessingStartSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the starting point in the stream to start processing. This
    # can be done with a producer timestamp or a fragment number in a
    # Kinesis stream.
    member kvs_stream_start_selector : AWS::Rekognition::KinesisVideoStreamStartSelector, "KVSStreamStartSelector"

    define_shape_methods
  end

  # Specifies when to stop processing the stream. You can specify a maximum
  # amount of time to process the video.
  class StreamProcessingStopSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the maximum amount of time in seconds that you want the
    # stream to be processed. The largest amount of time is 2 minutes. The
    # default is 10 seconds.
    member max_duration_in_seconds : ::Int64, "MaxDurationInSeconds"

    define_shape_methods
  end

  # An object that recognizes faces or labels in a streaming video. An
  # Amazon Rekognition stream processor is created by a call to
  # CreateStreamProcessor. The request parameters for
  # `CreateStreamProcessor` describe the Kinesis video stream source for the
  # streaming video, face recognition parameters, and where to stream the
  # analysis resullts.
  class StreamProcessor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the Amazon Rekognition stream processor.
    member name : ::String, "Name"

    # Current status of the Amazon Rekognition stream processor.
    member status : (AWS::Rekognition::StreamProcessorStatus | ::String), "Status", converter: AWS::Rekognition::Converters::StreamProcessorStatus

    define_shape_methods
  end

  # Allows you to opt in or opt out to share data with Rekognition to
  # improve model performance. You can choose this option at the account
  # level or on a per-stream basis. Note that if you opt out at the account
  # level this setting is ignored on individual streams.
  class StreamProcessorDataSharingPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If this option is set to true, you choose to share data with
    # Rekognition to improve model performance.
    member opt_in : ::Bool, "OptIn", default: false, required: true

    define_shape_methods
  end

  # Information about the source streaming video.
  class StreamProcessorInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Kinesis video stream input stream for the source streaming video.
    member kinesis_video_stream : AWS::Rekognition::KinesisVideoStream, "KinesisVideoStream"

    define_shape_methods
  end

  # The Amazon Simple Notification Service topic to which Amazon Rekognition
  # publishes the object detection results and completion status of a video
  # analysis operation.
  #
  # Amazon Rekognition publishes a notification the first time an object of
  # interest or a person is detected in the video stream. For example, if
  # Amazon Rekognition detects a person at second 2, a pet at second 4, and
  # a person again at second 5, Amazon Rekognition sends 2 object class
  # detected notifications, one for a person at second 2 and one for a pet
  # at second 4.
  #
  # Amazon Rekognition also publishes an an end-of-session notification with
  # a summary when the stream processing session is complete.
  class StreamProcessorNotificationChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the Amazon Amazon Simple
    # Notification Service topic to which Amazon Rekognition posts the
    # completion status.
    member sns_topic_arn : ::String, "SNSTopicArn", required: true

    define_shape_methods
  end

  # Information about the Amazon Kinesis Data Streams stream to which a
  # Amazon Rekognition Video stream processor streams the results of a video
  # analysis. For more information, see CreateStreamProcessor in the Amazon
  # Rekognition Developer Guide.
  class StreamProcessorOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Kinesis Data Streams stream to which the Amazon Rekognition
    # stream processor streams the analysis results.
    member kinesis_data_stream : AWS::Rekognition::KinesisDataStream, "KinesisDataStream"

    # The Amazon S3 bucket location to which Amazon Rekognition publishes
    # the detailed inference results of a video analysis operation.
    member s3_destination : AWS::Rekognition::S3Destination, "S3Destination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::StreamProcessorParameterToDelete, StreamProcessorParameterToDelete,
    {ConnectedHomeMinConfidence, "ConnectedHomeMinConfidence", ""},
    {RegionsOfInterest, "RegionsOfInterest", ""},
  )

  # Input parameters used in a streaming video analyzed by a Amazon
  # Rekognition stream processor. You can use `FaceSearch` to recognize
  # faces in a streaming video, or you can use `ConnectedHome` to detect
  # labels.
  class StreamProcessorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Face search settings to use on a streaming video.
    member face_search : AWS::Rekognition::FaceSearchSettings, "FaceSearch"

    member connected_home : AWS::Rekognition::ConnectedHomeSettings, "ConnectedHome"

    define_shape_methods
  end

  # The stream processor settings that you want to update. `ConnectedHome`
  # settings can be updated to detect different labels with a different
  # minimum confidence.
  class StreamProcessorSettingsForUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The label detection settings you want to use for your stream
    # processor.
    member connected_home_for_update : AWS::Rekognition::ConnectedHomeSettingsForUpdate, "ConnectedHomeForUpdate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::StreamProcessorStatus, StreamProcessorStatus,
    {Stopped, "STOPPED", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Updating, "UPDATING", ""},
  )

  # The S3 bucket that contains the training summary. The training summary
  # includes aggregated evaluation metrics for the entire testing dataset
  # and metrics for each individual label.
  #
  # You get the training summary S3 bucket location by calling
  # DescribeProjectVersions.
  class Summary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    define_shape_methods
  end

  # Indicates whether or not the face is wearing sunglasses, and the
  # confidence level in the determination.
  class Sunglasses
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean value that indicates whether the face is wearing sunglasses or
    # not.
    member value : ::Bool, "Value", default: false

    # Level of confidence in the determination.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the model, collection, or stream
    # processor that you want to assign the tags to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The key-value tags to assign to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a technical cue segment. For more information, see
  # SegmentDetection.
  class TechnicalCueSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the technical cue.
    member type_ : (AWS::Rekognition::TechnicalCueType | ::String), "Type", converter: AWS::Rekognition::Converters::TechnicalCueType

    # The confidence that Amazon Rekognition Video has in the accuracy of
    # the detected segment.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::TechnicalCueType, TechnicalCueType,
    {ColorBars, "ColorBars", ""},
    {EndCredits, "EndCredits", ""},
    {BlackFrames, "BlackFrames", ""},
    {OpeningCredits, "OpeningCredits", ""},
    {StudioLogo, "StudioLogo", ""},
    {Slate, "Slate", ""},
    {Content, "Content", ""},
  )

  # The dataset used for testing. Optionally, if `AutoCreate` is set, Amazon
  # Rekognition uses the training dataset to create a test dataset with a
  # temporary split of the training dataset.
  class TestingData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assets used for testing.
    member assets : ::Array(AWS::Rekognition::Asset), "Assets"

    # If specified, Rekognition splits training dataset to create a test
    # dataset for the training job.
    member auto_create : ::Bool, "AutoCreate", default: false

    define_shape_methods
  end

  # Sagemaker Groundtruth format manifest files for the input, output and
  # validation datasets that are used and created during testing.
  class TestingDataResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The testing dataset that was supplied for training.
    member input : AWS::Rekognition::TestingData, "Input"

    # The subset of the dataset that was actually tested. Some images
    # (assets) might not be tested due to file formatting and other issues.
    member output : AWS::Rekognition::TestingData, "Output"

    # The location of the data validation manifest. The data validation
    # manifest is created for the test dataset during model training.
    member validation : AWS::Rekognition::ValidationData, "Validation"

    define_shape_methods
  end

  # Information about a word or line of text detected by DetectText.
  #
  # The `DetectedText` field contains the text that Amazon Rekognition
  # detected in the image.
  #
  # Every word and line has an identifier (`Id`). Each word belongs to a
  # line and has a parent identifier (`ParentId`) that identifies the line
  # of text in which the word appears. The word `Id` is also an index for
  # the word within a line of words.
  #
  # For more information, see Detecting text in the Amazon Rekognition
  # Developer Guide.
  class TextDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The word or line of text recognized by Amazon Rekognition.
    member detected_text : ::String, "DetectedText"

    # The type of text that was detected.
    member type_ : (AWS::Rekognition::TextTypes | ::String), "Type", converter: AWS::Rekognition::Converters::TextTypes

    # The identifier for the detected text. The identifier is only unique
    # for a single call to `DetectText`.
    member id : ::Int32, "Id"

    # The Parent identifier for the detected text identified by the value of
    # `ID`. If the type of detected text is `LINE`, the value of `ParentId`
    # is `Null`.
    member parent_id : ::Int32, "ParentId"

    # The confidence that Amazon Rekognition has in the accuracy of the
    # detected text and the accuracy of the geometry points around the
    # detected text.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The location of the detected text on the image. Includes an axis
    # aligned coarse bounding box surrounding the text and a finer grain
    # polygon for more accurate spatial information.
    member geometry : AWS::Rekognition::Geometry, "Geometry"

    define_shape_methods
  end

  # Information about text detected in a video. Incudes the detected text,
  # the time in milliseconds from the start of the video that the text was
  # detected, and where it was detected on the screen.
  class TextDetectionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds from the start of the video, that the text
    # was detected. Note that `Timestamp` is not guaranteed to be accurate
    # to the individual frame where the text first appears.
    member timestamp : ::Int64, "Timestamp", default: 0_i64

    # Details about text detected in a video.
    member text_detection : AWS::Rekognition::TextDetection, "TextDetection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::TextTypes, TextTypes,
    {Line, "LINE", ""},
    {Word, "WORD", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # Amazon Rekognition is temporarily unable to process the request. Try
  # your call again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # The dataset used for training.
  class TrainingData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A manifest file that contains references to the training images and
    # ground-truth annotations.
    member assets : ::Array(AWS::Rekognition::Asset), "Assets"

    define_shape_methods
  end

  # The data validation manifest created for the training dataset during
  # model training.
  class TrainingDataResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The training data that you supplied.
    member input : AWS::Rekognition::TrainingData, "Input"

    # Reference to images (assets) that were actually used during training
    # with trained model predictions.
    member output : AWS::Rekognition::TrainingData, "Output"

    # A manifest that you supplied for training, with validation results for
    # each line.
    member validation : AWS::Rekognition::ValidationData, "Validation"

    define_shape_methods
  end

  # A face that IndexFaces detected, but didn't index. Use the `Reasons`
  # response attribute to determine why a face wasn't indexed.
  class UnindexedFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of reasons that specify why a face wasn't indexed.
    #
    # - EXTREME_POSE - The face is at a pose that can't be detected. For
    #   example, the head is turned too far away from the camera.
    # - EXCEEDS_MAX_FACES - The number of faces detected is already higher
    #   than that specified by the `MaxFaces` input parameter for
    #   `IndexFaces`.
    # - LOW_BRIGHTNESS - The image is too dark.
    # - LOW_SHARPNESS - The image is too blurry.
    # - LOW_CONFIDENCE - The face was detected with a low confidence.
    # - SMALL_BOUNDING_BOX - The bounding box around the face is too small.
    member reasons : ::Array((AWS::Rekognition::Reason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::Reason)

    # The structure that contains attributes of a face that
    # `IndexFaces`detected, but didn't index.
    member face_detail : AWS::Rekognition::FaceDetail, "FaceDetail"

    define_shape_methods
  end

  # Face details inferred from the image but not used for search. The
  # response attribute contains reasons for why a face wasn't used for
  # Search.
  class UnsearchedFace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member face_details : AWS::Rekognition::FaceDetail, "FaceDetails"

    # Reasons why a face wasn't used for Search.
    member reasons : ::Array((AWS::Rekognition::UnsearchedFaceReason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::UnsearchedFaceReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::UnsearchedFaceReason, UnsearchedFaceReason,
    {FaceNotLargest, "FACE_NOT_LARGEST", ""},
    {ExceedsMaxFaces, "EXCEEDS_MAX_FACES", ""},
    {ExtremePose, "EXTREME_POSE", ""},
    {LowBrightness, "LOW_BRIGHTNESS", ""},
    {LowSharpness, "LOW_SHARPNESS", ""},
    {LowConfidence, "LOW_CONFIDENCE", ""},
    {SmallBoundingBox, "SMALL_BOUNDING_BOX", ""},
    {LowFaceQuality, "LOW_FACE_QUALITY", ""},
  )

  # Contains metadata like FaceId, UserID, and Reasons, for a face that was
  # unsuccessfully associated.
  class UnsuccessfulFaceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier assigned to the face.
    member face_id : ::String, "FaceId"

    # A provided ID for the UserID. Unique within the collection.
    member user_id : ::String, "UserId"

    # Match confidence with the UserID, provides information regarding if a
    # face association was unsuccessful because it didn't meet
    # UserMatchThreshold.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The reason why the association was unsuccessful.
    member reasons : ::Array((AWS::Rekognition::UnsuccessfulFaceAssociationReason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::UnsuccessfulFaceAssociationReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::UnsuccessfulFaceAssociationReason, UnsuccessfulFaceAssociationReason,
    {FaceNotFound, "FACE_NOT_FOUND", ""},
    {AssociatedToADifferentUser, "ASSOCIATED_TO_A_DIFFERENT_USER", ""},
    {LowMatchConfidence, "LOW_MATCH_CONFIDENCE", ""},
  )

  # Contains metadata like FaceId, UserID, and Reasons, for a face that was
  # unsuccessfully deleted.
  class UnsuccessfulFaceDeletion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier assigned to the face.
    member face_id : ::String, "FaceId"

    # A provided ID for the UserID. Unique within the collection.
    member user_id : ::String, "UserId"

    # The reason why the deletion was unsuccessful.
    member reasons : ::Array((AWS::Rekognition::UnsuccessfulFaceDeletionReason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::UnsuccessfulFaceDeletionReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::UnsuccessfulFaceDeletionReason, UnsuccessfulFaceDeletionReason,
    {AssociatedToAnExistingUser, "ASSOCIATED_TO_AN_EXISTING_USER", ""},
    {FaceNotFound, "FACE_NOT_FOUND", ""},
  )

  # Contains metadata like FaceId, UserID, and Reasons, for a face that was
  # unsuccessfully disassociated.
  class UnsuccessfulFaceDisassociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier assigned to the face.
    member face_id : ::String, "FaceId"

    # A provided ID for the UserID. Unique within the collection.
    member user_id : ::String, "UserId"

    # The reason why the deletion was unsuccessful.
    member reasons : ::Array((AWS::Rekognition::UnsuccessfulFaceDisassociationReason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::UnsuccessfulFaceDisassociationReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::UnsuccessfulFaceDisassociationReason, UnsuccessfulFaceDisassociationReason,
    {FaceNotFound, "FACE_NOT_FOUND", ""},
    {AssociatedToADifferentUser, "ASSOCIATED_TO_A_DIFFERENT_USER", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the model, collection, or stream
    # processor that you want to remove the tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of the tags that you want to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDatasetEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset that you want to update.
    member dataset_arn : ::String, "DatasetArn", required: true

    # **Required.**
    # The changes that you want to make to the dataset.
    member changes : AWS::Rekognition::DatasetChanges, "Changes", required: true

    define_shape_methods
  end

  class UpdateDatasetEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateStreamProcessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the stream processor that you want to update.
    member name : ::String, "Name", required: true

    # The stream processor settings that you want to update. Label detection
    # settings can be updated to detect different labels with a different
    # minimum confidence.
    member settings_for_update : AWS::Rekognition::StreamProcessorSettingsForUpdate, "SettingsForUpdate"

    # Specifies locations in the frames where Amazon Rekognition checks for
    # objects or people. This is an optional parameter for label detection
    # stream processors.
    member regions_of_interest_for_update : ::Array(AWS::Rekognition::RegionOfInterest), "RegionsOfInterestForUpdate"

    # Shows whether you are sharing data with Rekognition to improve model
    # performance. You can choose this option at the account level or on a
    # per-stream basis. Note that if you opt out at the account level this
    # setting is ignored on individual streams.
    member data_sharing_preference_for_update : AWS::Rekognition::StreamProcessorDataSharingPreference, "DataSharingPreferenceForUpdate"

    # A list of parameters you want to delete from the stream processor.
    member parameters_to_delete : ::Array((AWS::Rekognition::StreamProcessorParameterToDelete | ::String)), "ParametersToDelete", converter: ::JSON::ArrayConverter(AWS::Rekognition::Converters::StreamProcessorParameterToDelete)

    define_shape_methods
  end

  class UpdateStreamProcessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Metadata of the user stored in a collection.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A provided ID for the User. Unique within the collection.
    member user_id : ::String, "UserId"

    # Communicates if the UserID has been updated with latest set of faces
    # to be associated with the UserID.
    member user_status : (AWS::Rekognition::UserStatus | ::String), "UserStatus", converter: AWS::Rekognition::Converters::UserStatus

    define_shape_methods
  end

  # Provides UserID metadata along with the confidence in the match of this
  # UserID with the input face.
  class UserMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the UserID metadata.
    member similarity : ::Float32, "Similarity", converter: AWS::JSON::Float32Converter

    # Confidence in the match of this UserID with the input face.
    member user : AWS::Rekognition::MatchedUser, "User"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::UserStatus, UserStatus,
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
  )

  # Contains the Amazon S3 bucket location of the validation data for a
  # model training job.
  #
  # The validation data includes error information for individual JSON Lines
  # in the dataset. For more information, see *Debugging a Failed Model
  # Training* in the Amazon Rekognition Custom Labels Developer Guide.
  #
  # You get the `ValidationData` object for the training dataset
  # (TrainingDataResult) and the test dataset (TestingDataResult) by calling
  # DescribeProjectVersions.
  #
  # The assets array contains a single Asset object. The GroundTruthManifest
  # field of the Asset object contains the S3 bucket location of the
  # validation data.
  class ValidationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assets that comprise the validation data.
    member assets : ::Array(AWS::Rekognition::Asset), "Assets"

    define_shape_methods
  end

  # Object specifying the acceptable range of challenge versions.
  class Versions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired minimum version for the challenge.
    member minimum : ::String, "Minimum"

    # The desired maximum version for the challenge.
    member maximum : ::String, "Maximum"

    define_shape_methods
  end

  # Video file stored in an Amazon S3 bucket. Amazon Rekognition video start
  # operations such as StartLabelDetection use `Video` to specify a video
  # for analysis. The supported file formats are .mp4, .mov and .avi.
  class Video
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket name and file name for the video.
    member s3_object : AWS::Rekognition::S3Object, "S3Object"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::VideoColorRange, VideoColorRange,
    {Full, "FULL", ""},
    {Limited, "LIMITED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Rekognition::VideoJobStatus, VideoJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Information about a video that Amazon Rekognition analyzed.
  # `Videometadata` is returned in every page of paginated responses from a
  # Amazon Rekognition video operation.
  class VideoMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of compression used in the analyzed video.
    member codec : ::String, "Codec"

    # Length of the video in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # Format of the analyzed video. Possible values are MP4, MOV and AVI.
    member format : ::String, "Format"

    # Number of frames per second in the video.
    member frame_rate : ::Float32, "FrameRate", converter: AWS::JSON::Float32Converter

    # Vertical pixel dimension of the video.
    member frame_height : ::Int64, "FrameHeight"

    # Horizontal pixel dimension of the video.
    member frame_width : ::Int64, "FrameWidth"

    # A description of the range of luminance values in a video, either
    # LIMITED (16 to 235) or FULL (0 to 255).
    member color_range : (AWS::Rekognition::VideoColorRange | ::String), "ColorRange", converter: AWS::Rekognition::Converters::VideoColorRange

    define_shape_methods
  end

  struct VideoTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # A universally unique identifier (UUID) for the request.
    member logref : ::String, "Logref"

    define_shape_methods
  end

  # The file size or duration of the supplied media is too large. The
  # maximum file size is 10GB. The maximum duration is 6 hours.
  class VideoTooLargeException < ServiceError
    json_error VideoTooLargeExceptionPayload, message: message, message_key: "Message"
  end
end
