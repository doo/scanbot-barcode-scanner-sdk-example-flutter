// @Tag("Request the camera permission")
import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class ScannerWithPermission extends StatefulWidget {
  const ScannerWithPermission({super.key});

  @override
  State<ScannerWithPermission> createState() => _ScannerWithPermissionState();
}

class _ScannerWithPermissionState extends State<ScannerWithPermission> {
  bool _permissionGranted = false;

  @override
  void initState() {
    super.initState();
    _requestPermission();
  }

  // The widget doesn't request the camera permission, so the app asks first.
  Future<void> _requestPermission() async {
    final result = await [Permission.camera].request();
    if (!mounted) return;
    setState(() {
      _permissionGranted = result[Permission.camera]?.isGranted ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_permissionGranted) {
      return const Center(child: Text('Camera permission not granted'));
    }
    // Builds the scanner only after the user has granted the permission.
    return BarcodeScannerCamera(
      configuration: BarcodeCameraConfiguration(
        scannerConfiguration: BarcodeClassicScannerConfiguration(),
      ),
      barcodeListener: (barcodeItems) {
        // Handle barcode scanning results
        debugPrint(barcodeItems.toString());
      },
    );
  }
}
// @EndTag("Request the camera permission")
