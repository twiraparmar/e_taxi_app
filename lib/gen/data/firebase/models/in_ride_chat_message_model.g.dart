// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../../data/firebase/models/in_ride_chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InRideChatMessageImpl _$$InRideChatMessageImplFromJson(
        Map<String, dynamic> json) =>
    _$InRideChatMessageImpl(
      text: json['text'] as String,
      senderId: json['senderId'] as String,
      timestamp: (json['timestamp'] as num).toInt(),
    );

Map<String, dynamic> _$$InRideChatMessageImplToJson(
        _$InRideChatMessageImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'senderId': instance.senderId,
      'timestamp': instance.timestamp,
    };
