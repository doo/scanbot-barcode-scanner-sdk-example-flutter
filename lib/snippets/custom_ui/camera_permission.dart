import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class ScannerWithPermission extends StatefulWidget {
  const ScannerWithPermission({super.key});

  @override
  State<ScannerWithPermission> createState() => _ScannerWithPermissionState();
}

class _ScannerWithPermissionState extends State<ScannerWithPermission> {
  bool permissionGranted = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  /// The scanner doesn't request the camera permission, so the app does.
  Future<void> _checkPermission() async {
    final permissionResult = await [Permission.camera].request();
    if (!mounted) return;
    setState(() {
      permissionGranted =
          permissionResult[Permission.camera]?.isGranted ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!permissionGranted) {
      return const Center(child: Text('Camera permission not granted'));
    }
    return BarcodeScannerCamera(
      configuration: BarcodeCameraConfiguration(
        scannerConfiguration: BarcodeClassicScannerConfiguration(),
      ),
      barcodeListener: (barcodeItems) async {
        // Handle barcode scanning results
        debugPrint(barcodeItems.toString());
      },
    );
  }
}
