// @Tag("Move the viewfinder up")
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
        finderAspectRatio: AspectRatio(width: 1, height: 1),
        // The bottom inset is 300 larger than the top inset,
        // which moves the viewfinder up.
        finderInsets: const Insets(left: 20, top: 20, right: 20, bottom: 320),
      ),
    ),
    barcodeListener: (barcodeItems) {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
// @EndTag("Move the viewfinder up")
