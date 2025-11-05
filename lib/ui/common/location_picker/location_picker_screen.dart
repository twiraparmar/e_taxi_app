import 'package:avees/strings/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../app/colors.dart';
import 'location_picker_controller.dart';

class LocationPickerScreen extends StatelessWidget {
  final LocationPickerController locationController =
      Get.put(LocationPickerController());

  LocationPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick a Location'),
      ),
      body: Stack(
        children: [
          // Google Map Widget
          Obx(() => GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: locationController.currentLocation.value,
                  zoom: 14.0,
                ),
                onMapCreated: locationController.onMapCreated,
                onCameraMove: locationController.onCameraMove,
              )),

          // Center Pin
          const Center(
            child: Icon(
              Icons.location_pin,
              size: 50,
              color: AppColor.primary,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          locationController.getUserLocation();
        },
        backgroundColor: Colors.white,
        mini: true,
        heroTag: "floating_my_location_button",
        child: const Icon(
          Icons.my_location,
          color: Colors.black,
        ),
      ),
      bottomSheet: Padding(
        padding: EdgeInsets.only(
          top: 25,
        ),
        child: BottomSheet(
          onClosing: () {},
          builder: (context) {
            return Container(
              padding: const EdgeInsets.all(16.0),
              height: 150,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Obx(() => TextField(
                        controller: TextEditingController(
                          text: locationController.address.value.isNotEmpty
                              ? locationController.address.value
                              : 'Lat: ${locationController.selectedLocation.value.latitude}, '
                                  'Lng: ${locationController.selectedLocation.value.longitude}',
                        ),
                        readOnly: true,
                        decoration: const InputDecoration(
                          hintText: 'Selected Location',
                          border: OutlineInputBorder(),
                        ),
                      )),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () async {
                      locationController.confirmLocation();
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith<Color>(
                          (Set<WidgetState> states) {
                        if (states.contains(WidgetState.disabled)) {
                          return AppColor.neural300; // Disabled state color
                        }
                        return AppColor.primary; // Normal state color
                      }),
                      padding: WidgetStateProperty.all(
                        EdgeInsets.only(
                          top: 7.5,
                          bottom: 7.5,
                        ),
                      ),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    child: Text(
                      continueTxt.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
