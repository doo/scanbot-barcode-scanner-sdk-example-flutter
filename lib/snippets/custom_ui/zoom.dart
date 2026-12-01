// @Tag("Set the zoom")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      // Limits the zoom to the range from 1x to 4x.
      cameraZoomRange: const ZoomRange(minZoom: 1, maxZoom: 4),
      // 0.0 is the lower end of the range and 1.0 the upper end, so 0.5 is halfway.
      cameraZoomFactor: 0.5,
    ),
    barcodeListener: (barcodeItems) {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
// @EndTag("Set the zoom")
