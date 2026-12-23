import 'package:barcode_scanner/scanbot_barcode_sdk.dart';

BarcodeScannerScreenConfiguration rtuUiAccessibilityConfiguration() {
  // @Tag("Configuring RTU UI v2 accessibility snippet")
  // Create the default configuration object.
  var config = BarcodeScannerScreenConfiguration();

  // Show the text labels of the flip camera, flashlight and zoom buttons in the action bar.
  config.actionBar.flipCameraButton.title.visible = true;
  config.actionBar.torchButton.title.visible = true;
  config.actionBar.zoomButton.title.visible = true;
  // @EndTag("Configuring RTU UI v2 accessibility snippet")

  return config;
}

BarcodeScannerScreenConfiguration rtuUiArOverlayOutlineConfiguration() {
  // @Tag("Configuring RTU UI v2 AR overlay outline mode")
  // Create the default configuration object.
  var config = BarcodeScannerScreenConfiguration();

  // Initialize the use case for multiple scanning and show the AR overlay.
  var scanningMode = MultipleScanningMode();
  scanningMode.arOverlay.visible = true;

  // Draw the AR overlay polygons as a thin outline instead of a soft shadow.
  scanningMode.arOverlay.polygon.outlineMode = PolygonOutlineMode.STROKE;

  config.useCase = scanningMode;
  // @EndTag("Configuring RTU UI v2 AR overlay outline mode")

  return config;
}
