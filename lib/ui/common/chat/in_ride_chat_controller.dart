import 'package:avees/data/firebase/models/in_ride_chat_message_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/firebase/cloud_firestore_database.dart';

final List<dynamic> groupedMessages = [].obs;
final Set<String> messageIds = <String>{};
int activeRequestID = 0;
var hasUnSeenMessage = false.obs;
var isChatWindowActive = false.obs;

class InRideChatController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final messageController = TextEditingController();
  var authUserId = "".obs;
  var receiverName = "".obs;
  var receiverFUid = "".obs;
  var receiverPhoneNumber = "".obs;
  var receiverPhotoUrl = "".obs;
  var receiverSubtitle = "".obs;
  bool _isAtBottom = true;

  bool get isAtBottom => _isAtBottom;

  @override
  void onInit() {
    // Listen to scroll events
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        // Check if the user is at the bottom
        bool isBottom = scrollController.position.pixels ==
            scrollController.position.maxScrollExtent;

        _isAtBottom = isBottom;
      } else {
        // User is not at the edge (bottom)
        _isAtBottom = false;
      }
    });
    super.onInit();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void sendInRideTextMessage(int reqId) {
    if (messageController.text.isEmpty) return;
    CloudFireStoreDatabase.instance.sendInRideTextMessage(
      reqId,
      InRideChatMessage(
        senderId: authUserId.value,
        text: messageController.text,
        timestamp: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    messageController.clear();
  }
}
