import 'package:get/get.dart';

import '../modules/app_detail/bindings/app_detail_binding.dart';
import '../modules/app_detail/views/app_detail_view.dart';
import '../modules/record/bindings/record_binding.dart';
import '../modules/record/views/record_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.RECORD;

  static final routes = [
    GetPage(
      name: _Paths.RECORD,
      page: () => const RecordView(),
      binding: RecordBinding(),
    ),
    GetPage(
      name: _Paths.APP_DETAIL,
      page: () => AppDetailView(id: Get.arguments as int),
      binding: AppDetailBinding(),
    ),
  ];
}
