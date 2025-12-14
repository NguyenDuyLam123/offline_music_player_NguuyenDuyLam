import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'dart:io';

class AlbumArt extends StatelessWidget {
  final String? imagePath;
  final double size;

  const AlbumArt({super.key, this.imagePath, this.size = 200});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: imagePath != null
              ? FileImage(File(imagePath!)) as ImageProvider
              : const AssetImage(AppConstants.defaultAlbumArt),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
