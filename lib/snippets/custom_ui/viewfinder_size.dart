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
        // Three times as wide as high
        finderAspectRatio: AspectRatio(width: 3, height: 1),
        // Keep at least 48 from the left and right edges
        finderInsets: const Insets(left: 48, top: 20, right: 48, bottom: 20),
      ),
    ),
    barcodeListener: (barcodeItems) async {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
