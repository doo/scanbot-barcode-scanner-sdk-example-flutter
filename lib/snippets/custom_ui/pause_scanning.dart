// @Tag("Pause scanning after a result")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class PauseAfterScan extends StatefulWidget {
  const PauseAfterScan({super.key});

  @override
  State<PauseAfterScan> createState() => _PauseAfterScanState();
}

class _PauseAfterScanState extends State<PauseAfterScan> {
  String? _scannedText;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          // Builds a new configuration object on each build. The widget sends a configuration
          // to the camera only when it's a new object, so changing a kept object does nothing.
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            // The camera preview keeps running. Only the recognition stops.
            detectionEnabled: _scannedText == null,
          ),
          barcodeListener: (barcodeItems) {
            setState(() => _scannedText = barcodeItems.first.text);
          },
        ),
        if (_scannedText != null)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Scanned: $_scannedText'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    // Recognition resumes with the next configuration.
                    onPressed: () => setState(() => _scannedText = null),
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
// @EndTag("Pause scanning after a result")
