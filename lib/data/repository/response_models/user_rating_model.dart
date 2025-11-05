import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/user_rating_model.freezed.dart';

part '../../../gen/data/repository/response_models/user_rating_model.g.dart';

@freezed
class UserRating with _$UserRating {
  const factory UserRating({
    @JsonKey(name: 'rating_as_user') required double ratingAsUser,
    @JsonKey(name: 'rating_as_driver') required double ratingAsDriver,
  }) = _UserRating;

  factory UserRating.fromJson(Map<String, dynamic> json) =>
      _$UserRatingFromJson(json);
}
