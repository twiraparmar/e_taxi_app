import 'package:avees/app/colors.dart';
import 'package:avees/strings/string_keys.dart';
import 'package:avees/utils/functions_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../../../utils/logger.dart';
import 'in_ride_chat_controller.dart';

class InRideChatScreen extends StatelessWidget {
  final InRideChatController chatController = Get.put(InRideChatController());

  InRideChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width * 0.75;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isChatWindowActive.value = true;
      hasUnSeenMessage.value = false;
    });
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        Log().d("InRideChatScreen onPopInvokedWithResult $result");
        isChatWindowActive.value = false;
      },
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: Row(
            children: [
              CachedNetworkImage(
                height: 40,
                width: 40,
                imageUrl: chatController.receiverPhotoUrl.value ?? "",
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(45),
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) {
                  Log().d("Error $error");
                  return Image.asset(Assets.images.icUserPlaceholder.path);
                },
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chatController.receiverName.value ?? "",
                      style: TextStyle(
                        color: AppColor.foregroundPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      chatController.receiverSubtitle.value ?? "",
                      style: TextStyle(
                        color: AppColor.foregroundPrimary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            Visibility(
              visible: chatController.receiverPhoneNumber.value.length > 6,
              child: IconButton(
                icon: SvgPicture.asset(
                  Assets.svgs.icCallBlue,
                  height: 32,
                ),
                iconSize: 36,
                onPressed: () {
                  makePhoneCall(chatController.receiverPhoneNumber.value);
                },
              ),
            ),
            SizedBox(
              width: 10,
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (chatController.isAtBottom) {
                  Future.delayed(
                    const Duration(milliseconds: 100), // Smooth scrolling delay
                    () => chatController.scrollController.animateTo(
                      chatController.scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    ),
                  );
                }
                return ListView.separated(
                  controller: chatController.scrollController,
                  reverse: false,
                  separatorBuilder: (context, index) => SizedBox(height: 5),
                  itemCount: groupedMessages.length,
                  itemBuilder: (context, index) {
                    final message = groupedMessages[index];
                    // Check if the item is a date header
                    if (message['isDateHeader']) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            message['date'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      );
                    }
                    // Otherwise, render a message item
                    return Padding(
                      padding: EdgeInsets.only(
                        top: 10,
                      ),
                      child: Align(
                        alignment: message['isMine']
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: width),
                          child: Column(
                            crossAxisAlignment: message['isMine']
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              Card(
                                color: message['isMine']
                                    ? AppColor.secondary200
                                    : AppColor.secondary200.withAlpha(30),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    message['message'],
                                    style: TextStyle(
                                      color: message['isMine']
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  top: 0,
                                  left: 10,
                                  right: 10,
                                ),
                                child: Text(
                                  message['timestamp'] ?? "",
                                  style: TextStyle(
                                    color: AppColor.neural800,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: chatController.messageController,
                      decoration: InputDecoration(
                        hintText: writeMessage.tr,
                        isDense: true,
                        contentPadding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 8,
                          bottom: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      chatController.sendInRideTextMessage(activeRequestID);
                    },
                    child: Card(
                      color: AppColor.secondary200,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          Assets.svgs.icPaperPlaneRight,
                          height: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
