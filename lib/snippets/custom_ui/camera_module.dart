// @Tag("Switch between the front and back camera")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithCameraSwitch extends StatefulWidget {
  const ScannerWithCameraSwitch({super.key});

  @override
  State<ScannerWithCameraSwitch> createState() =>
      _ScannerWithCameraSwitchState();
}

class _ScannerWithCameraSwitchState extends State<ScannerWithCameraSwitch> {
  CameraModule _cameraModule = CameraModule.BACK;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            // A new configuration with another camera module switches the camera.
            cameraModule: _cameraModule,
          ),
          barcodeListener: (barcodeItems) {
            // Handle barcode scanning results
            debugPrint(barcodeItems.toString());
          },
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(48),
            child: ElevatedButton(
              onPressed: () => setState(() {
                _cameraModule = _cameraModule == CameraModule.BACK
                    ? CameraModule.FRONT
                    : CameraModule.BACK;
              }),
              child: const Text('Switch camera'),
            ),
          ),
        ),
      ],
    );
  }
}
// @EndTag("Switch between the front and back camera")
