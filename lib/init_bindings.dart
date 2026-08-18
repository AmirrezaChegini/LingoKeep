import 'package:get/get.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/network/http_request_impl.dart';

void initBindings() {
  /// ----- Classes -----
  Get.put<IHttpRequest>(HttpRequestImpl());
}
