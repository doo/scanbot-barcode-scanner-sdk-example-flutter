import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithCameraSwitch extends StatefulWidget {
  const ScannerWithCameraSwitch({super.key});

  @override
  State<ScannerWithCameraSwitch> createState() =>
      _ScannerWithCameraSwitchState();
}

class _ScannerWithCameraSwitchState extends State<ScannerWithCameraSwitch> {
  CameraModule cameraModule = CameraModule.BACK;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            // Another camera module switches the camera
            cameraModule: cameraModule,
          ),
          barcodeListener: (barcodeItems) async {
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
                cameraModule = cameraModule == CameraModule.BACK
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
