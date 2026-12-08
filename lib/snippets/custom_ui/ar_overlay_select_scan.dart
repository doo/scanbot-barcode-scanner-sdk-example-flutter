import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:material_ui/material_ui.dart';

Widget buildBarcodeScannerCamera() {
  return BarcodeScannerCamera(
    configuration: BarcodeCameraConfiguration(
      scannerConfiguration: BarcodeClassicScannerConfiguration(),
      overlayConfiguration: SelectionOverlayScannerConfiguration(
        overlayEnabled: true,
        polygonColor: Colors.green,
        textColor: Colors.white,
        onBarcodeTap: (item, highlighted) {
          // Handle selected barcode
          debugPrint(item.toString());
        },
      ),
    ),
    barcodeListener: (barcodeItems) async {
      // Handle barcode scanning results
      debugPrint(barcodeItems.toString());
    },
  );
}
