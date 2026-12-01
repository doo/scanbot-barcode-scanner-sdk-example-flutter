import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithCloseButton extends StatelessWidget {
  const ScannerWithCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    // A Stack draws its children in order, so the button lies on top
    return Stack(
      children: [
        BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
          ),
          barcodeListener: (barcodeItems) async {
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
