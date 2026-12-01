// @Tag("Switch the viewfinder shape with the barcode type")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK provides its own AspectRatio class, so hide the Flutter widget with the same name.
import 'package:flutter/material.dart' hide AspectRatio;

class ViewfinderForBarcodeType extends StatefulWidget {
  const ViewfinderForBarcodeType({super.key});

  @override
  State<ViewfinderForBarcodeType> createState() =>
      _ViewfinderForBarcodeTypeState();
}

class _ViewfinderForBarcodeTypeState extends State<ViewfinderForBarcodeType> {
  bool _scansTwoD = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BarcodeScannerCamera(
          // A new configuration object on each build sends the new shape to the camera.
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
            finder: FinderConfiguration(
              decoration: BoxDecoration(
                border: Border.all(width: 2, color: Colors.white),
              ),
              // Wide and flat for 1D barcodes, square for 2D codes.
              finderAspectRatio: _scansTwoD
                  ? AspectRatio(width: 1, height: 1)
                  : AspectRatio(width: 3, height: 1),
            ),
          ),
          barcodeListener: (barcodeItems) {
            // Handle barcode scanning results
            debugPrint(barcodeItems.toString());
          },
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(48),
            child: ElevatedButton(
              onPressed: () => setState(() => _scansTwoD = !_scansTwoD),
              child: Text(_scansTwoD ? 'Scan 1D barcodes' : 'Scan 2D codes'),
            ),
          ),
        ),
      ],
    );
  }
}
// @EndTag("Switch the viewfinder shape with the barcode type")
