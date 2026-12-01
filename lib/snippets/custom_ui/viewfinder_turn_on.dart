import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK has its own AspectRatio, so hide the one from Flutter.
import 'package:flutter/material.dart' hide AspectRatio;

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      // Setting a finder shows the viewfinder.
      // The scanner reads only the barcodes inside it.
      finder: FinderConfiguration(
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.white),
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
