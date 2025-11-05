// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/repository/response_models/autocomplete_place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AutocompletePlaceResponseImpl _$$AutocompletePlaceResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AutocompletePlaceResponseImpl(
      predictions: (json['predictions'] as List<dynamic>)
          .map((e) => PlacePrediction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AutocompletePlaceResponseImplToJson(
        _$AutocompletePlaceResponseImpl instance) =>
    <String, dynamic>{
      'predictions': instance.predictions,
    };

_$PlacePredictionImpl _$$PlacePredictionImplFromJson(
        Map<String, dynamic> json) =>
    _$PlacePredictionImpl(
      id: json['id'] as String,
      formattedAddress: json['formattedAddress'] as String,
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      displayName:
          DisplayName.fromJson(json['displayName'] as Map<String, dynamic>),
      plusCode: json['plusCode'] == null
          ? null
          : PlusCode.fromJson(json['plusCode'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PlacePredictionImplToJson(
        _$PlacePredictionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'formattedAddress': instance.formattedAddress,
      'location': instance.location,
      'displayName': instance.displayName,
      'plusCode': instance.plusCode,
    };

_$DisplayNameImpl _$$DisplayNameImplFromJson(Map<String, dynamic> json) =>
    _$DisplayNameImpl(
      text: json['text'] as String,
      languageCode: json['languageCode'] as String,
    );

Map<String, dynamic> _$$DisplayNameImplToJson(_$DisplayNameImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'languageCode': instance.languageCode,
    };

_$PlusCodeImpl _$$PlusCodeImplFromJson(Map<String, dynamic> json) =>
    _$PlusCodeImpl(
      globalCode: json['globalCode'] as String,
      compoundCode: json['compoundCode'] as String,
    );

Map<String, dynamic> _$$PlusCodeImplToJson(_$PlusCodeImpl instance) =>
    <String, dynamic>{
      'globalCode': instance.globalCode,
      'compoundCode': instance.compoundCode,
    };
