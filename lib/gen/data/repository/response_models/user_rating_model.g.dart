// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/user_rating_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserRatingImpl _$$UserRatingImplFromJson(Map<String, dynamic> json) =>
    _$UserRatingImpl(
      ratingAsUser: (json['rating_as_user'] as num).toDouble(),
      ratingAsDriver: (json['rating_as_driver'] as num).toDouble(),
    );

Map<String, dynamic> _$$UserRatingImplToJson(_$UserRatingImpl instance) =>
    <String, dynamic>{
      'rating_as_user': instance.ratingAsUser,
      'rating_as_driver': instance.ratingAsDriver,
    };
