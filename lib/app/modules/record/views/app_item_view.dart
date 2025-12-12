import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:technology_comparison_showcase/app/modules/app_detail/controllers/app_detail_controller.dart';
import 'package:technology_comparison_showcase/app/routes/app_pages.dart';
import 'package:technology_comparison_showcase/network/app_item.dart';

class AppItemView extends StatelessWidget {
  const AppItemView({super.key, required this.data});

  final AppItem data;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: getColor(data.name),
        child: Text(data.name[0]),
      ),
      title: Text(data.name),
      subtitle: Text(data.description),
      onTap: () {
        Get.lazyPut(() => AppDetailController(), tag: data.id.toString());
        Get.toNamed(
          Routes.APP_DETAIL,
          arguments: data.id,
          preventDuplicates: false,
        );
      },
    );
  }

  static Color? getColor(String name) {
    switch (name) {
      case '淘宝闪购':
        return Colors.orange;
      case '美团':
        return Colors.yellow;
      case '饿了么':
        return Colors.cyanAccent;
      case '大众点评':
        return Colors.orangeAccent;
    }
    return null;
  }
}
