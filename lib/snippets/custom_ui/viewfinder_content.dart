import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK has its own AspectRatio, so hide the one from Flutter.
import 'package:flutter/material.dart' hide AspectRatio;

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      finder: FinderConfiguration(
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.white),
        ),
        finderAspectRatio: AspectRatio(width: 2, height: 1),
        // Fills the space above the viewfinder
        topWidget: const Center(
          child: Text(
            'Point the camera at a barcode',
            style: TextStyle(color: Colors.white),
          ),
        ),
        // Takes the size and position of the viewfinder
        widget: Center(child: Container(height: 2, color: Colors.red)),
        // Fills the space below the viewfinder
        bottomWidget: const Center(
          child: Text(
            'Hold the device steady',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    ),
    barcodeListener: (barcodeItems) async {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
