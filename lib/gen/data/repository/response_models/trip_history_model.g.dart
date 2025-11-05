// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/trip_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TripHistoryResponseImpl _$$TripHistoryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TripHistoryResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => ServiceRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentPage: (json['current_page'] as num).toInt(),
      lastPage: (json['last_page'] as num).toInt(),
    );

Map<String, dynamic> _$$TripHistoryResponseImplToJson(
        _$TripHistoryResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
    };
