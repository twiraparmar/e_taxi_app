import 'package:avees/strings/string_keys.dart';
import 'package:avees/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

void hideSoftKeyBoard() {
  return FocusManager.instance.primaryFocus?.unfocus();
}

bool isNullOrEmpty(String? input) {
  return input == null || input.isEmpty;
}

bool isValidDate(String input) {
  final RegExp dateRegex = RegExp(r'\b\d{2}/\d{2}/\d{4}\b');
  return dateRegex.firstMatch(input) != null;
}

String formatDate(String inputDate) {
  try {
    // Parse the input date string into a DateTime object
    DateTime parsedDate = DateTime.parse(inputDate);

    // Format the DateTime into the desired format
    String formattedDate = DateFormat('dd/MM/yyyy').format(parsedDate);

    return formattedDate;
  } catch (e) {
    return "Invalid date format!";
  }
}

String formatDateTime(String isoDate) {
  // Parse the ISO 8601 string to a DateTime object
  DateTime dateTime = DateTime.parse(isoDate).toLocal();

  // Format the DateTime object as per the desired format
  String formattedDate = DateFormat('dd MMM, hh:mm a').format(dateTime);

  return formattedDate;
}

void openWhatsApp(String phoneNumber, {String message = ""}) async {
  final String whatsappAppUrl =
      "whatsapp://send?phone=$phoneNumber&text=${Uri.encodeComponent(message)}";
  final String whatsappWebUrl =
      "https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}";

  // First, try to launch WhatsApp app
  if (await canLaunchUrl(Uri.parse(whatsappAppUrl))) {
    // If WhatsApp is installed, open the app
    await launchUrl(Uri.parse(whatsappAppUrl),
        mode: LaunchMode.externalApplication);
  } else {
    // If WhatsApp is not installed, open in browser
    if (await canLaunchUrl(Uri.parse(whatsappWebUrl))) {
      await launchUrl(Uri.parse(whatsappWebUrl),
          mode: LaunchMode.externalApplication);
    } else {
      // Handle the error (e.g., show a snackbar or alert dialog)
      showErrorSnackBar(errorFailed.tr, "Could not open whatsapp");
    }
  }
}

Future<void> makePhoneCall(String phoneNumber) async {
  final Uri launchUri = Uri(
    scheme: 'tel',
    path: phoneNumber,
  );
  if (await canLaunchUrl(launchUri)) {
    await launchUrl(launchUri, mode: LaunchMode.externalApplication);
  } else {
    // Handle the error (e.g., show a snackbar or alert dialog)
    showErrorSnackBar(errorFailed.tr, "Could not make phone call");
  }
}
