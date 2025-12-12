import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:technology_comparison_showcase/network/app_detail.dart';
import 'package:technology_comparison_showcase/network/fake_api_repository.dart';

class AppDetailController extends GetxController with StateMixin<AppDetail> {
  late final int id;

  final emailController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    id = Get.arguments as int;
  }

  @override
  void onReady() {
    super.onReady();
    _fetchAppDetail();
  }

  void _fetchAppDetail() async {
    try {
      final detail = await FakeApiRepository().getAppInfo(id: id);
      change(detail, status: RxStatus.success());
    } catch (error) {
      change(null, status: RxStatus.error(error.toString()));
    }
  }
}
