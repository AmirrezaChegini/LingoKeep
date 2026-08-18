import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyDevice {
  static const MyDevice _i = MyDevice._internal();
  const MyDevice._internal();
  factory MyDevice() => _i;

  /// Device size
  static const double tabletWidth = 744;
  static const double tabletHeight = 1133;
  static const double desktopWidth = 1200;
  static const double desktopHeight = 720;

  /// Get Device based on width
  static bool isMobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width < 600;
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 600 && MediaQuery.sizeOf(context).width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 1200;
  }

  /// Get device size
  static double? getDeviceWidth(BuildContext context) {
    if (isMobile(context)) {
      return null;
    } else if (isTablet(context)) {
      return tabletWidth;
    } else {
      return desktopWidth;
    }
  }

  static double? getDeviceHeight(BuildContext context) {
    if (isMobile(context)) {
      return null;
    } else if (isTablet(context)) {
      return tabletHeight;
    } else {
      return desktopHeight;
    }
  }

  /// Get Device based on platform
  static bool get isIOS => defaultTargetPlatform == TargetPlatform.iOS;

  static bool get isAndroid => defaultTargetPlatform == TargetPlatform.android;

  static bool get isWeb => kIsWeb;

  /// Set Device based on orientation
  static Future<void> setPortrait() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  static Future<void> setLandscape() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);
  }

  static Future<void> setAllOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);
  }

  /// Set System UI Mode
  static Future<void> setEdgeToEdge() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  static Future<void> setImmersiveSticky() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  static Future<void> setImmersive() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  }
}
