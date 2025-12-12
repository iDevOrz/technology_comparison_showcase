
import 'package:technology_comparison_showcase/network/app_item.dart';

class AppDetail {

  final int id;
  final String name;
  final String description;
  final String developer;
  final int updateTime;

  final List<AppItem> relatedApps;

  AppDetail({required this.id, required this.name, required this.description, required this.developer, required this.updateTime, required this.relatedApps});
}