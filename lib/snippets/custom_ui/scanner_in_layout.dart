// @Tag("Place the scanner in a layout")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

Widget buildScannerInLayout() {
  return SafeArea(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text('Scan the code on the package'),
        ),
        // The scanner takes the size that its parent gives it, here a height of 300.
        SizedBox(
          height: 300,
          child: BarcodeScannerCamera(
            configuration: BarcodeCameraConfiguration(
              scannerConfiguration: BarcodeClassicScannerConfiguration(),
            ),
            barcodeListener: (barcodeItems) {
              // Handle barcode scanning results
              debugPrint(barcodeItems.toString());
            },
          ),
        ),
      ],
    ),
  );
}
// @EndTag("Place the scanner in a layout")
