import 'package:get/get.dart';

class DriverHomeScreenUiState {
  late Rx<DriverHomeFabType> _fabType;
  late Rx<DriverHomeBodyType> _bodyType;

  DriverHomeScreenUiState._internal() {
    _fabType = Rx(DriverHomeFabType.idle);
    _bodyType = Rx(DriverHomeBodyType.idle);
  }

  factory DriverHomeScreenUiState.fromDefaults() {
    return DriverHomeScreenUiState._internal();
  }

  factory DriverHomeScreenUiState.copyFrom(DriverHomeScreenUiState state,
      {DriverHomeFabType? fab, DriverHomeBodyType? body}) {
    if (fab != null) {
      state._fabType.value = fab;
    }
    if (body != null) {
      state._bodyType.value = body;
    }
    return state;
  }

  DriverHomeFabType get fabType => _fabType.value;

  DriverHomeBodyType get bodyType => _bodyType.value;
}

enum DriverHomeFabType {
  none,
  idle,
  ride,
}

enum DriverHomeBodyType {
  idle,
  ride,
  incomingRequest,
}
