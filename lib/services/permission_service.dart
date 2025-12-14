import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      final status = await Permission.audio.request();
      return status.isGranted;
    }
    return true;
  }

  Future<bool> hasPermission() async {
    if (Platform.isAndroid) {
      return Permission.audio.isGranted;
    }
    return true;
  }
}
