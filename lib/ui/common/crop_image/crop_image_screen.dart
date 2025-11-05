import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:avees/ui/common/crop_image/image_crop_callback.dart';
import 'package:avees/utils/dialog_utils.dart';
import 'package:avees/utils/logger.dart';
import 'package:crop_image/crop_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class ImageCropScreen extends StatefulWidget {
  final String title;
  final OnImageCropDone? cropCallback;
  final String inputImageFilePath;
  final String outFileName;
  final double? aspectRatio;
  final Rect? defaultCrop;

  const ImageCropScreen({
    super.key,
    required this.title,
    required this.inputImageFilePath,
    required this.outFileName,
    this.cropCallback,
    this.aspectRatio,
    this.defaultCrop,
  });

  @override
  State<ImageCropScreen> createState() => _ImageCropScreenState();
}

class _ImageCropScreenState extends State<ImageCropScreen> {
  late final double aspectRatio;
  late final Rect defaultCrop;
  late final CropController controller;
  late Uint8List croppedImageBytes;

  @override
  void initState() {
    controller = CropController(
      aspectRatio: widget.aspectRatio,
      defaultCrop:
          widget.defaultCrop ?? const Rect.fromLTRB(0.1, 0.1, 0.9, 0.9),
    );
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          leading: BackButton(
            onPressed: () {
              if (mounted && widget.cropCallback != null) {
                widget.cropCallback!(false, null);
              }
              Get.back();
            },
          ),
        ),
        body: Center(
          child: CropImage(
            controller: controller,
            image: Image.file(File(widget.inputImageFilePath)),
            paddingSize: 25.0,
            alwaysMove: true,
            minimumImageSize: 100,
          ),
        ),
        bottomNavigationBar: _buildButtons(),
      );

  Widget _buildButtons() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              controller.rotation = CropRotation.up;
              controller.crop = const Rect.fromLTRB(0.1, 0.1, 0.9, 0.9);
            },
          ),
          IconButton(
            icon: const Icon(Icons.rotate_90_degrees_ccw_outlined),
            onPressed: _rotateLeft,
          ),
          IconButton(
            icon: const Icon(Icons.rotate_90_degrees_cw_outlined),
            onPressed: _rotateRight,
          ),
          TextButton(
            onPressed: _finished,
            child: const Text('Done'),
          ),
        ],
      );

  Future<void> _rotateLeft() async => controller.rotateLeft();

  Future<void> _rotateRight() async => controller.rotateRight();

  Future<void> _finished() async {
    showLoadingDialog();
    bool isSuccess = false;
    File? file;
    try {
      final bitmap = await controller.croppedBitmap();
      var data = await bitmap.toByteData(format: ImageByteFormat.png);
      if (data != null) {
        croppedImageBytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        var cacheDir = await getApplicationCacheDirectory();
        file =
            File("${cacheDir.path}/${widget.outFileName.split(".").first}.png");
        await file.writeAsBytes(croppedImageBytes, flush: true);
        isSuccess = true;
      } else {
        isSuccess = false;
      }
    } catch (e) {
      Log().d("Exception in file cropping $e");
    } finally {
      dismissDialog();
      if (mounted && widget.cropCallback != null) {
        widget.cropCallback!(isSuccess, file);
      }
      Get.back();
    }
  }
}
