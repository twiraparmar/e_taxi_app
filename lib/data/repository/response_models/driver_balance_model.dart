import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../gen/data/repository/response_models/driver_balance_model.freezed.dart';

part '../../../gen/data/repository/response_models/driver_balance_model.g.dart';

@freezed
class DriverBalance with _$DriverBalance {
  const factory DriverBalance({
    @JsonKey(name: 'current_balance') required double currentBalance,
  }) = _DriverBalance;

  factory DriverBalance.fromJson(Map<String, dynamic> json) =>
      _$DriverBalanceFromJson(json);
}
