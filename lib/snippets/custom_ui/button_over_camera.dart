// @Tag("Add a button over the camera view")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithCloseButton extends StatelessWidget {
  const ScannerWithCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    // A Stack draws its children in order. The button comes after the scanner,
    // so it lies on top of the camera view and receives the taps.
    return Stack(
      children: [
        BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
          ),
          barcodeListener: (barcodeItems) {
            // Handle barcode scanning results
            debugPrint(barcodeItems.toString());
          },
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('Close'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
// @EndTag("Add a button over the camera view")
