// @Tag("Turn on the viewfinder")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK provides its own AspectRatio class, so hide the Flutter widget with the same name.
import 'package:flutter/material.dart' hide AspectRatio;

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      // A finder configuration turns on the viewfinder.
      // The scanner then reads only the barcodes inside the viewfinder.
      finder: FinderConfiguration(
        // Draws a white outline along the edge of the viewfinder.
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.white),
        ),
        // Sets the shape as width to height, here a square.
        finderAspectRatio: AspectRatio(width: 1, height: 1),
      ),
    ),
    barcodeListener: (barcodeItems) {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
// @EndTag("Turn on the viewfinder")
