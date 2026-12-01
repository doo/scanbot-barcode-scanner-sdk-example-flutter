// @Tag("Change the overlay and the outline")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK provides its own AspectRatio class, so hide the Flutter widget with the same name.
import 'package:flutter/material.dart' hide AspectRatio;

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      finder: FinderConfiguration(
        // Colors the area around the viewfinder: dark blue at 70 % opacity.
        backgroundColor: const Color(0xB30D1A4D),
        // Draws an orange outline with a width of 4 and rounded corners.
        decoration: BoxDecoration(
          border: Border.all(width: 4, color: Colors.orange),
          borderRadius: BorderRadius.circular(16),
        ),
        finderAspectRatio: AspectRatio(width: 1, height: 1),
      ),
    ),
    barcodeListener: (barcodeItems) {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
// @EndTag("Change the overlay and the outline")
