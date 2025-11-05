import 'package:avees/data/repository/api_request_task.dart';
import 'package:avees/data/repository/app_repository.dart';
import 'package:avees/data/repository/response_models/api_response_model.dart';
import 'package:avees/data/repository/response_models/service_request_model.dart';
import 'package:get/get.dart';

class ServiceSummaryController extends GetxController {
  double rating = 0.0;

  Future<ApiRequestTask<ApiResponse<ServiceRequest>>> completeTheTrip(
      String token, int requestId) async {
    return await AppRepository.instance
        .completeTravel(token, requestId, rating);
  }
}
