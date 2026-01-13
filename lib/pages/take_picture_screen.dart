import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:tracking_system/helper/toaster.dart';
import '../camera_helper/camera.dart';

class TakePictureScreen extends StatefulWidget {
  const TakePictureScreen({Key key, this.onCapture, this.camera})
      : super(key: key);
  final Function(XFile file) onCapture;
  final CameraDescription camera;

  static bool cameraProblem = false;

  @override
  State<TakePictureScreen> createState() => _TakePictureScreenState();
}

class _TakePictureScreenState extends State<TakePictureScreen> {
  CameraController _controller;
  Future<void> _initializeControllerFuture;
  CameraDescription cameraDescription;

  @override
  void initState() {
    super.initState();
    initCamera(widget.camera);
  }

  initCamera(CameraDescription camera) {
    _controller = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg
    );
    _initializeControllerFuture = _controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    }).catchError((Object e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
            Toaster.error('User denied camera access.');

            //TakePictureScreen.cameraProblem = true;
            break;
          default:
            Toaster.error(
                'Failed to read camera.Press back button for punch/check without image');

            TakePictureScreen.cameraProblem = true;

            break;
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Take a selfie')),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              _controller.value.isInitialized) {
            return CameraPreview(_controller);
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: Stack(children: [
        Positioned(
          bottom: 50,
          left: 180,
          child: SizedBox(
            height: 80,
            width: 80,
            child: FloatingActionButton(
              onPressed: () async {
                if (!_controller.value.isInitialized) {
                  Toaster.error("No Camera Permission");
                  Navigator.pop(context, false);
                } else {
                  try {
                    if (!mounted) return;
                    await _initializeControllerFuture;
                    final image = await _controller.takePicture();
                    widget.onCapture(image);
                  } catch (e) {
                    Toaster.error("Camera not initialized",error: "$e");
                    print(e);
                  }
                  Navigator.pop(context, true);
                }
              },
              child: const Icon(
                Icons.camera_alt,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          right: 10,
          child: SizedBox(
            child: IconButton(
              onPressed: () async {
                CameraDescription camera;
                if (_controller.description.lensDirection ==
                    CameraLensDirection.front) {
                  camera = await MyCamera().getCamera(CameraLensDirection.back);
                } else {
                  camera =
                      await MyCamera().getCamera(CameraLensDirection.front);
                }
                setState(() {
                  if (!mounted) return;
                  initCamera(camera);
                });
              },
              icon: Icon(
                Icons.sync,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ),
      ]),
      //floatingActionButtonLocation: FloatingActionButtonLocation.centeFloat,
    );
  }

  // void onCapture(XFile image) {
  // }
}
