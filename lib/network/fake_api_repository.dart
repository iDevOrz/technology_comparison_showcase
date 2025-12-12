import 'package:technology_comparison_showcase/network/app_detail.dart';
import 'package:technology_comparison_showcase/network/app_item.dart';

class FakeApiRepository {
  Future<List<AppItem>> getApps() async {
    await Future.delayed(Duration(seconds: 2));
    return [
      AppItem(id: 1, name: '美团', description: '你想黄袍加身吗？'),
      AppItem(id: 2, name: '饿了么', description: '饿了么饿了么饿了么饿了么饿了么'),
      AppItem(id: 3, name: '淘宝闪购', description: '淘宝闪购description'),
      AppItem(id: 4, name: '大众点评', description: '淘宝闪购description'),
    ];
  }

  Future<AppDetail> getAppInfo({required int id}) async {
    await Future.delayed(Duration(seconds: 1));
    switch (id) {
      case 1:
        return AppDetail(
          id: 1,
          name: '美团',
          description: '美团 description',
          developer: '美团技术团队',
          updateTime: DateTime.now().millisecondsSinceEpoch,
          relatedApps: [
            AppItem(id: 2, name: '饿了么', description: '饿了么饿了么饿了么饿了么饿了么'),
          ],
        );
      case 2:
        return AppDetail(
          id: 2,
          name: '饿了么',
          description: '饿了么 description',
          developer: '饿了么技术团队',
          updateTime: DateTime.now().millisecondsSinceEpoch,
          relatedApps: [AppItem(id: 1, name: '美团', description: '你想黄袍加身吗？')],
        );
      case 3:
        return AppDetail(
          id: 3,
          name: '淘宝闪购',
          description: '淘宝闪购 description',
          developer: '淘宝技术团队',
          updateTime: DateTime.now().millisecondsSinceEpoch,
          relatedApps: [],
        );
      case 4:
        return AppDetail(
          id: 4,
          name: '大众点评',
          description: '大众点评 description',
          developer: '大众点评技术团队',
          updateTime: DateTime.now().millisecondsSinceEpoch,
          relatedApps: [],
        );
      default:
        throw "未找到相关 app";
    }
  }
}
