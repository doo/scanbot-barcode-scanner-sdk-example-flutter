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
        finderAspectRatio: AspectRatio(width: 1, height: 1),
        // A larger bottom inset moves the viewfinder up
        finderInsets: const Insets(left: 20, top: 20, right: 20, bottom: 320),
      ),
    ),
    barcodeListener: (barcodeItems) async {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
