import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/user/result_scan.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({Key? key}) : super(key: key);

  @override
  State<CameraPage> createState() => _CameraPageState();
} 
class _CameraPageState extends State<CameraPage> {
  CameraController? controller;
  List<CameraDescription>? cameras;
  bool isCameraReady = false;
  bool _isFlashOn = false;

  @override
  void initState() {
    super.initState();
    initializeCamera();
    
  }

  Future<void> initializeCamera() async {
    cameras = await availableCameras();
    controller = CameraController(cameras![0], ResolutionPreset.medium);
    cameras!.first;
    await controller!.initialize();
    setState(() {
      isCameraReady = true;
    });
  }
  void toggleFlash() async {
    if (controller == null) return;

    setState(() {
      _isFlashOn = !_isFlashOn;
    });

    await controller!.setFlashMode(
      _isFlashOn ? FlashMode.torch : FlashMode.off,
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  Future<void> captureImage() async {
    if (!controller!.value.isInitialized) return;
    final image = await controller!.takePicture();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(imagePath: image.path),
      ),
    );
  }

  

  @override
  Widget build(BuildContext context) {
    if (!isCameraReady) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: studeal,
        centerTitle: true,
        toolbarHeight: kToolbarHeight,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () {
            Navigator.pushReplacementNamed(context, '/jual');
          },

          child: Icon(Icons.close, color: Colors.white),
        ),
        title: Text(
          'Eco-Detect',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [Icon(
                _isFlashOn ? Icons.flash_on : Icons.flash_off,
                color: Colors.white,
              ),],
      ),
      body: Stack(
        children: [
          Positioned.fill(child: CameraPreview(controller!)),

          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  captureImage();
                },
                child: Icon(Icons.photo_camera, size: 70, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

