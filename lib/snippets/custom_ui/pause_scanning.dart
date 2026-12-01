import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class PauseAfterScan extends StatefulWidget {
  const PauseAfterScan({super.key});

  @override
  State<PauseAfterScan> createState() => _PauseAfterScanState();
}

class _PauseAfterScanState extends State<PauseAfterScan> {
  String? scannedText;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          // A new configuration object is needed to change the setting
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            // The preview keeps running, only the recognition stops
            detectionEnabled: scannedText == null,
          ),
          barcodeListener: (barcodeItems) async {
            setState(() => scannedText = barcodeItems.first.text);
          },
        ),
        if (scannedText != null)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Scanned: $scannedText'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => setState(() => scannedText = null),
                    child: const Text('Scan next'),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
