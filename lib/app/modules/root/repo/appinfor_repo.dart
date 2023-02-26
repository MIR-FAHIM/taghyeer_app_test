import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/root/repo/interface.dart';

class AppInfoRepository extends AppInfoRepositoryInterface {
  ///Get appinfo
  @override
  Future getAppinfo(String version) async {
    print('AppInfoRepository.getAppinfo:${version}');
    APIManager _manager = APIManager();
    final response = await _manager.get(
      '${ApiClient.appInfo}${version[0]}.0',
    );
    print(response);
    return response;
  }
}
