import 'package:material_ui/material_ui.dart';

import 'package:barcode_scanner/scanbot_barcode_sdk.dart';

import '../snippets/rtuui/rtuUi_ar_overlay_usecase.dart';
import '../snippets/rtuui/rtuUi_find_and_pick_scanning_usecase.dart';
import '../snippets/rtuui/rtuUi_mapping_item_config.dart';
import '../snippets/rtuui/rtuUi_multi_scanning_usecase.dart';
import '../snippets/rtuui/rtuUi_single_scanning_usecase.dart';

import '../ui/preview/barcodes_result_preview.dart';

import '../utility/utils.dart';
import '../ui/menu_item.dart';

class BarcodeUseCasesWidget extends StatefulWidget {
  const BarcodeUseCasesWidget({super.key});

  @override
  State<BarcodeUseCasesWidget> createState() => _BarcodeUseCasesWidgetState();
}

class _BarcodeUseCasesWidgetState extends State<BarcodeUseCasesWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const TitleItemWidget(title: 'Barcode Scanners (RTU)'),
        MenuItemWidget(
          title: "Single Scan with confirmation dialog",
          onTap: () => startSingleScan(context),
        ),
        MenuItemWidget(
          title: "Multiple Scan",
          onTap: () => startMultipleScan(context),
        ),
        MenuItemWidget(
          title: "Find and Pick",
          onTap: () => startFindAndPickScan(context),
        ),
        MenuItemWidget(
          title: "Multiple Scan with AR Overlay",
          onTap: () => startAROverlayScan(context),
        ),
        MenuItemWidget(
          title: "Multiple Scan with Info Mapping",
          onTap: () => startItemMappingScan(context),
        ),
      ],
    );
  }

  Future<void> startScan({
    required BuildContext context,
    required Future<Result<BarcodeScannerUiResult>> Function() scannerFunction,
  }) async {
    if (!await checkLicenseStatus(context)) {
      return;
    }

    /// if scannerConfiguration.returnBarcodeImage = true, you must use autorelease for result object
    /// otherwise you'll get exception "AutoReleasable objects must be created within autorelease"
    // await autorelease(() async {

    var result = await scannerFunction();
    switch (result) {
      case Ok():
        // if you want to use image later, call encodeImages() to save in buffer
        // if (enableImagesInScannedBarcodesResults) result.value.encodeImages();

        final barcodeItems = result.value.items
            .map((item) => item.barcode)
            .toList();

        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BarcodesResultPreviewWidget(barcodeItems),
          ),
        );
      case Error():
        await showAlertDialog(context, title: "Error", result.error.message);
      case Cancel():
        // Handle the cancellation here if needed
        debugPrint("Operation was canceled");
    }
    // });
  }

  Future<void> startSingleScan(BuildContext context) async {
    var configuration = rtuUiSingleScanningUseCase();
    configuration.scannerConfiguration.barcodeFormatConfigurations = [
      BarcodeFormatConfigurationBase.barcodeFormatCommonConfiguration()
        ..formats = selectedFormatsNotifier.value.toList(),
    ];

    await startScan(
      context: context,
      scannerFunction: () =>
          ScanbotBarcodeSdk.barcode.startScanner(configuration),
    );
  }

  Future<void> startMultipleScan(BuildContext context) async {
    var configuration = rtuUiMultipleScanningUseCase();
    configuration.scannerConfiguration.barcodeFormatConfigurations = [
      BarcodeFormatConfigurationBase.barcodeFormatCommonConfiguration()
        ..formats = selectedFormatsNotifier.value.toList(),
    ];

    await startScan(
      context: context,
      scannerFunction: () =>
          ScanbotBarcodeSdk.barcode.startScanner(configuration),
    );
  }

  Future<void> startFindAndPickScan(BuildContext context) async {
    var configuration = rtuUiFindAndPickModeUseCase();
    configuration.scannerConfiguration.barcodeFormatConfigurations = [
      BarcodeFormatConfigurationBase.barcodeFormatCommonConfiguration()
        ..formats = selectedFormatsNotifier.value.toList(),
    ];

    await startScan(
      context: context,
      scannerFunction: () =>
          ScanbotBarcodeSdk.barcode.startScanner(configuration),
    );
  }

  Future<void> startAROverlayScan(BuildContext context) async {
    var configuration = rtuUiArOverlayUseCase();
    configuration.scannerConfiguration.barcodeFormatConfigurations = [
      BarcodeFormatConfigurationBase.barcodeFormatCommonConfiguration()
        ..formats = selectedFormatsNotifier.value.toList(),
    ];

    await startScan(
      context: context,
      scannerFunction: () =>
          ScanbotBarcodeSdk.barcode.startScanner(configuration),
    );
  }

  Future<void> startItemMappingScan(BuildContext context) async {
    var configuration = rtuUiMappingItemConfiguration();
    configuration.scannerConfiguration.barcodeFormatConfigurations = [
      BarcodeFormatConfigurationBase.barcodeFormatCommonConfiguration()
        ..formats = selectedFormatsNotifier.value.toList(),
    ];

    await startScan(
      context: context,
      scannerFunction: () =>
          ScanbotBarcodeSdk.barcode.startScanner(configuration),
    );
  }
}
