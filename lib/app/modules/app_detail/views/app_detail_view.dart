import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:technology_comparison_showcase/app/modules/record/views/app_item_view.dart';
import 'package:technology_comparison_showcase/network/app_detail.dart';
import 'package:technology_comparison_showcase/network/app_item.dart';

import '../controllers/app_detail_controller.dart';

class AppDetailView extends GetView<AppDetailController> {
  const AppDetailView({super.key, required this.id});

  final int id;

  @override
  String? get tag => id.toString();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AppDetailView'), centerTitle: true),
      body: controller.obx((state) => _buildState(context, detail: state!)),
    );
  }

  static final DateFormat _dateFormat = DateFormat("yyyy-MM-dd HH:mm:ss");

  Widget _buildState(BuildContext context, {required AppDetail detail}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 12.0,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: CircleAvatar(
              backgroundColor: AppItemView.getColor(detail.name),
              child: Text(detail.name[0]),
            ),
          ),
          _buildInfoRow(context, title: "应用名", value: detail.name),
          _buildInfoRow(
            context,
            title: "更新时间",
            value: _dateFormat.format(
              DateTime.fromMillisecondsSinceEpoch(detail.updateTime),
            ),
          ),
          _buildInfoRow(context, title: "描述", value: detail.description),
          _buildInfoRow(context, title: "开发者", value: detail.developer),
          TextField(
            decoration: InputDecoration(labelText: "订阅更新"),
            controller: controller.emailController,
          ),
          Text("相关应用"),
          Expanded(child: _buildRelatedApps(context, apps: detail.relatedApps)),
        ],
      ),
    );
  }

  Widget _buildRelatedApps(
    BuildContext context, {
    required List<AppItem> apps,
  }) {
    return ListView.builder(
      itemCount: apps.length,
      itemBuilder: (context, index) => AppItemView(data: apps[index]),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Text("$title: "),
        Expanded(child: Text(value, textAlign: TextAlign.right)),
      ],
    );
  }
}
