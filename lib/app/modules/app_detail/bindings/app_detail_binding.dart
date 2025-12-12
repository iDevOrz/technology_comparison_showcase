import 'package:get/get.dart';

import '../controllers/app_detail_controller.dart';

class AppDetailBinding extends Bindings {
  AppDetailBinding();

  @override
  void dependencies() {
    Get.lazyPut<AppDetailController>(() => AppDetailController());
  }
}
