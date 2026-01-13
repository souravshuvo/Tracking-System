import 'package:camera/camera.dart';
import 'package:tracking_system/helper/toaster.dart';

class MyCamera {
  XFile image = null;
  Future getCamera(CameraLensDirection direction) async {
    var cameras = await availableCameras().catchError((error) {
      Toaster.error("Camera Error", error: "$error");
    });
    if (cameras.isEmpty) {
      Toaster.error("No Camera detected!");
    } else {
      for (CameraDescription camera in cameras) {
        if (camera.lensDirection == direction) {
          return camera;
        }
      }
      for (CameraDescription camera in cameras) {
        if (camera.lensDirection == CameraLensDirection.back) {
          return camera;
        }
      }
      for (CameraDescription camera in cameras) {
        if (camera.lensDirection == CameraLensDirection.front) {
          return camera;
        }
      }
      for (CameraDescription camera in cameras) {
        if (camera.lensDirection == CameraLensDirection.external) {
          return camera;
        }
      }
    }
    return null;
  }
}
