// @Tag("Turn the flashlight on and off")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithFlashlight extends StatefulWidget {
  const ScannerWithFlashlight({super.key});

  @override
  State<ScannerWithFlashlight> createState() => _ScannerWithFlashlightState();
}

class _ScannerWithFlashlightState extends State<ScannerWithFlashlight> {
  bool _flashAvailable = false;
  bool _flashEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            // The widget provides no getter for the flashlight, so keep the state yourself.
            flashEnabled: _flashEnabled,
          ),
          // Reports whether a flashlight is available.
          onCameraPreviewStarted: (isFlashAvailable) {
            setState(() => _flashAvailable = isFlashAvailable);
          },
          barcodeListener: (barcodeItems) {
            // Handle barcode scanning results
            debugPrint(barcodeItems.toString());
          },
        ),
        if (_flashAvailable)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: ElevatedButton(
                onPressed: () => setState(() => _flashEnabled = !_flashEnabled),
                child: Text(_flashEnabled ? 'Flash off' : 'Flash on'),
              ),
            ),
          ),
      ],
    );
  }
}
// @EndTag("Turn the flashlight on and off")
