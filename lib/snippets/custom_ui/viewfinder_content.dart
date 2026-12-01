// @Tag("Add content around the viewfinder")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK provides its own AspectRatio class, so hide the Flutter widget with the same name.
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
        // Fills the space between the top edge and the viewfinder.
        topWidget: const Center(
          child: Text(
            'Point the camera at a barcode',
            style: TextStyle(color: Colors.white),
          ),
        ),
        // Takes the size and position of the viewfinder.
        widget: Center(
          child: Container(height: 2, color: Colors.red),
        ),
        // Fills the space between the viewfinder and the bottom edge.
        // None of the three areas receives taps, so don't put buttons in them.
        bottomWidget: const Center(
          child: Text(
            'Hold the device steady',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    ),
    barcodeListener: (barcodeItems) {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
// @EndTag("Add content around the viewfinder")
