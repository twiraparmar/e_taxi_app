import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/firebase/models/in_ride_chat_message_model.freezed.dart';

part '../../../gen/data/firebase/models/in_ride_chat_message_model.g.dart';

@freezed
class InRideChatMessage with _$InRideChatMessage {
  const factory InRideChatMessage({
    required String text,
    required String senderId,
    required int timestamp,
  }) = _InRideChatMessage;

  factory InRideChatMessage.fromJson(Map<String, dynamic> json) =>
      _$InRideChatMessageFromJson(json);

  factory InRideChatMessage.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return InRideChatMessage.fromJson(data);
  }
}
