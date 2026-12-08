import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:material_ui/material_ui.dart';

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(
        engineMode: BarcodeScannerEngineMode.NEXT_GEN_FAR_DISTANCE,
      ),
      finder: FinderConfiguration(
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.white),
        ),
      ),
      cameraZoomFactor: 0.3,
    ),
    barcodeListener: (barcodeItems) async {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
