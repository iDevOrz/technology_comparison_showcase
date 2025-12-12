import 'package:get/get.dart';
import 'package:technology_comparison_showcase/network/app_item.dart';
import 'package:technology_comparison_showcase/network/fake_api_repository.dart';

class RecordController extends GetxController with StateMixin<List<AppItem>> {
  @override
  void onReady() {
    super.onReady();
    fetch();
  }

  void fetch() async {
    try {
      final apps = await FakeApiRepository().getApps();
      change(apps, status: RxStatus.success());
    } catch (error) {
      change(null, status: RxStatus.error(error.toString()));
    }
  }
}
