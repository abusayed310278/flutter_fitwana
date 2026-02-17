import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

Future<File?> pickImage(BuildContext context) async {
  final ImagePicker picker = ImagePicker();

  return showModalBottomSheet<File?>(
    context: context,
    builder: (context) => SafeArea(
      child: Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Take Photo'),
            onTap: () async {
              final XFile? image = await picker.pickImage(source: ImageSource.camera,imageQuality: 25);
              Navigator.pop(context, image != null ? File(image.path) : null);
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Choose from Gallery'),
            onTap: () async {
              final XFile? image = await picker.pickImage(source: ImageSource.gallery,imageQuality: 25);
              Navigator.pop(context, image != null ? File(image.path) : null);
            },
          ),
        ],
      ),
    ),
  );
}

class FullScreenImagePage extends StatelessWidget {
  final ImageProvider imageProvider;

  const FullScreenImagePage({super.key, required this.imageProvider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          InteractiveViewer(
            maxScale: 5.0,
            minScale: 0.5,
            child: Center(
              child: Image(image: imageProvider),
            ),
          ),
          Positioned(
            top: 40,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
