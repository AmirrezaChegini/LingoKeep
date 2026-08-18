import 'package:lingo_keep/core/utils/my_device.dart';

dynamic setPlatform({
  dynamic android,
  dynamic iOS,
  dynamic web,
}) {
  if (MyDevice.isAndroid) {
    return android;
  } else if (MyDevice.isIOS) {
    return iOS;
  } else if (MyDevice.isWeb) {
    return web;
  }
}
