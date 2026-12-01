import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK has its own AspectRatio, so hide the one from Flutter.
import 'package:flutter/material.dart' hide AspectRatio;

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      finder: FinderConfiguration(
        // The area around the viewfinder: dark blue at 70 % opacity
        backgroundColor: const Color(0xB30D1A4D),
        // The outline of the viewfinder
        decoration: BoxDecoration(
          border: Border.all(width: 4, color: Colors.orange),
          borderRadius: BorderRadius.circular(16),
        ),
        finderAspectRatio: AspectRatio(width: 1, height: 1),
      ),
    ),
    barcodeListener: (barcodeItems) async {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
