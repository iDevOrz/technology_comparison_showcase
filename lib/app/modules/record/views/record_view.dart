import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:technology_comparison_showcase/app/modules/record/views/app_item_view.dart';
import 'package:technology_comparison_showcase/network/app_item.dart';

import '../controllers/record_controller.dart';

class RecordView extends GetView<RecordController> {
  const RecordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RecordView'), centerTitle: true),
      body: controller.obx(
        (state) => _buildState(context, apps: state!),
        onEmpty: const Center(child: Text('No records')),
      ),
    );
  }

  Widget _buildState(BuildContext context, {required List<AppItem> apps}) {
    return ListView.builder(
      itemCount: apps.length,
      itemBuilder: (context, index) => AppItemView(data: apps[index]),
    );
  }
}
