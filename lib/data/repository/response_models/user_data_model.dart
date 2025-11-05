import 'package:avees/data/repository/response_models/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/user_data_model.freezed.dart';

part '../../../gen/data/repository/response_models/user_data_model.g.dart';

@freezed
class UserData with _$UserData {
  const factory UserData({
    required User user,
    @JsonKey(name: 'access_token') required String accessToken,
  }) = _UserData;

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}
