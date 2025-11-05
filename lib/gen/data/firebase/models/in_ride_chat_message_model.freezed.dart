// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../../../data/firebase/models/in_ride_chat_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InRideChatMessage _$InRideChatMessageFromJson(Map<String, dynamic> json) {
  return _InRideChatMessage.fromJson(json);
}

/// @nodoc
mixin _$InRideChatMessage {
  String get text => throw _privateConstructorUsedError;
  String get senderId => throw _privateConstructorUsedError;
  int get timestamp => throw _privateConstructorUsedError;

  /// Serializes this InRideChatMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InRideChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InRideChatMessageCopyWith<InRideChatMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InRideChatMessageCopyWith<$Res> {
  factory $InRideChatMessageCopyWith(
          InRideChatMessage value, $Res Function(InRideChatMessage) then) =
      _$InRideChatMessageCopyWithImpl<$Res, InRideChatMessage>;
  @useResult
  $Res call({String text, String senderId, int timestamp});
}

/// @nodoc
class _$InRideChatMessageCopyWithImpl<$Res, $Val extends InRideChatMessage>
    implements $InRideChatMessageCopyWith<$Res> {
  _$InRideChatMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InRideChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? senderId = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InRideChatMessageImplCopyWith<$Res>
    implements $InRideChatMessageCopyWith<$Res> {
  factory _$$InRideChatMessageImplCopyWith(_$InRideChatMessageImpl value,
          $Res Function(_$InRideChatMessageImpl) then) =
      __$$InRideChatMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, String senderId, int timestamp});
}

/// @nodoc
class __$$InRideChatMessageImplCopyWithImpl<$Res>
    extends _$InRideChatMessageCopyWithImpl<$Res, _$InRideChatMessageImpl>
    implements _$$InRideChatMessageImplCopyWith<$Res> {
  __$$InRideChatMessageImplCopyWithImpl(_$InRideChatMessageImpl _value,
      $Res Function(_$InRideChatMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of InRideChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? senderId = null,
    Object? timestamp = null,
  }) {
    return _then(_$InRideChatMessageImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InRideChatMessageImpl implements _InRideChatMessage {
  const _$InRideChatMessageImpl(
      {required this.text, required this.senderId, required this.timestamp});

  factory _$InRideChatMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$InRideChatMessageImplFromJson(json);

  @override
  final String text;
  @override
  final String senderId;
  @override
  final int timestamp;

  @override
  String toString() {
    return 'InRideChatMessage(text: $text, senderId: $senderId, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InRideChatMessageImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, senderId, timestamp);

  /// Create a copy of InRideChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InRideChatMessageImplCopyWith<_$InRideChatMessageImpl> get copyWith =>
      __$$InRideChatMessageImplCopyWithImpl<_$InRideChatMessageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InRideChatMessageImplToJson(
      this,
    );
  }
}

abstract class _InRideChatMessage implements InRideChatMessage {
  const factory _InRideChatMessage(
      {required final String text,
      required final String senderId,
      required final int timestamp}) = _$InRideChatMessageImpl;

  factory _InRideChatMessage.fromJson(Map<String, dynamic> json) =
      _$InRideChatMessageImpl.fromJson;

  @override
  String get text;
  @override
  String get senderId;
  @override
  int get timestamp;

  /// Create a copy of InRideChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InRideChatMessageImplCopyWith<_$InRideChatMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
