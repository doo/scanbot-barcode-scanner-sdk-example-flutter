// @Tag("Change the size and shape of the viewfinder")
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
        // Makes the viewfinder three times as wide as it's high.
        finderAspectRatio: AspectRatio(width: 3, height: 1),
        // Keeps a distance of at least 48 between the viewfinder
        // and the left and right edges of the camera view.
        finderInsets: const Insets(left: 48, top: 20, right: 48, bottom: 20),
      ),
    ),
    barcodeListener: (barcodeItems) {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
// @EndTag("Change the size and shape of the viewfinder")
