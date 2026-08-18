import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/utils/auth_storage.dart';
import 'package:lingo_keep/core/routers/my_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (AuthStorage.isLogin()) {
      return const RouteSettings(name: Routes.samplePage);
    } else {
      return null;
    }
  }
}
