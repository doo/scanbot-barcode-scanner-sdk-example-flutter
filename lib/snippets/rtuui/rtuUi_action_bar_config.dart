import 'package:barcode_scanner/scanbot_barcode_sdk.dart';

BarcodeScannerScreenConfiguration rtuUiActionBarConfiguration() {
  // Create the default configuration object.
  var config = BarcodeScannerScreenConfiguration();

  // Configure the action bar.

  // Hide/unhide the torch button.
  config.actionBar.torchButton.visible = true;

  // Configure the inactive state of the torch button.
  config.actionBar.torchButton.backgroundColor = ScanbotColor('#0000007A');
  config.actionBar.torchButton.foregroundColor = ScanbotColor('#FFFFFF');

  // Configure the active state of the torch button.
  config.actionBar.torchButton.activeBackgroundColor = ScanbotColor('#FFCE5C');
  config.actionBar.torchButton.activeForegroundColor = ScanbotColor('#000000');

  // Hide/unhide the zoom button.
  config.actionBar.zoomButton.visible = true;

  // Configure the inactive state of the zoom button.
  config.actionBar.zoomButton.backgroundColor = ScanbotColor('#0000007A');
  config.actionBar.zoomButton.foregroundColor = ScanbotColor('#FFFFFF');
  // Zoom button has no active state - it only switches between zoom levels (for configuring those please refer to camera configuring).

  // Hide/unhide the flip camera button.
  config.actionBar.flipCameraButton.visible = true;

  // Configure the inactive state of the flip camera button.
  config.actionBar.flipCameraButton.backgroundColor = ScanbotColor('#0000007A');
  config.actionBar.flipCameraButton.foregroundColor = ScanbotColor('#FFFFFF');
  // Flip camera button has no active state - it only switches between front and back camera.

  // Configure other parameters as needed.

  return config;
}
