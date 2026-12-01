import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithFlashlight extends StatefulWidget {
  const ScannerWithFlashlight({super.key});

  @override
  State<ScannerWithFlashlight> createState() => _ScannerWithFlashlightState();
}

class _ScannerWithFlashlightState extends State<ScannerWithFlashlight> {
  bool flashAvailable = false;
  bool flashEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            flashEnabled: flashEnabled,
          ),
          onCameraPreviewStarted: (isFlashAvailable) {
            setState(() => flashAvailable = isFlashAvailable);
          },
          barcodeListener: (barcodeItems) async {
            // Handle barcode scanning results
            debugPrint(barcodeItems.toString());
          },
        ),
        if (flashAvailable)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: ElevatedButton(
                onPressed: () => setState(() => flashEnabled = !flashEnabled),
                child: Text(flashEnabled ? 'Flash off' : 'Flash on'),
              ),
            ),
          ),
      ],
    );
  }
}
