import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/models/customer_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:paystation/app/repositories/operators_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService {
  final currentUser = CustomerModel().obs;
  late GetStorage _box;
  final used = false.obs;
  final newAccessToken = ''.obs;
  final alreadyLogged = false.obs;
  AuthService() {
    _box = GetStorage();
  }

  @override
  void onInit() async {
    // TODO: implement onInit
    _box = GetStorage();
    isAppFirstRun();
    getCurrentUser();
    getLogged();
    getUsed();

    super.onInit();
  }

  void isAppFirstRun() {
    // Check if it's the first run using GetStorage
    bool? isFirstRun = _box.read('isFirstRun');

    // If null (first time running the app), set to true by default
    if (isFirstRun == null || isFirstRun == true) {
      alreadyLogged.value = false;
      _box.write('isFirstRun', false); // Mark the first run as completed
    }
  }

  Future<void> deleteCacheDir() async {
    var tempDir = await getTemporaryDirectory();

    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  }

  Future<void> deleteAppDir() async {
    var appDocDir = await getApplicationDocumentsDirectory();

    if (appDocDir.existsSync()) {
      appDocDir.deleteSync(recursive: true);
    }
  }

  void setFirstLoggedOrNot(data) async {
    _box.write('alreadyLogged', data);
    getLogged();
  }

  getLogged() {
    if (_box.hasData('alreadyLogged')) {
      alreadyLogged.value = _box.read('alreadyLogged');
    }
  }

  void setUser(CustomerModel customer) async {
    _box.write('current_user', customer.toJson());

    await getCurrentUser();
  }

  void setFirstUseOrNot() async {
    _box.write('used', true);
    getUsed();
  }

  Future getUsed() async {
    if (_box.hasData('used')) {
      used.value = await _box.read('used');
    }
  }

  Future getCurrentUser() async {
    if (_box.hasData('current_user')) {
      currentUser.value =
          CustomerModel.fromJson(await _box.read('current_user'));
    }
    print('customer data: ${currentUser.value.customerName}');
    print('customer data: ${currentUser.value.id}');
  }
  Future removeCurrentUser(removeLoggedIn) async {
    currentUser.value = CustomerModel();
    if(removeLoggedIn == true){
      await _box.remove('alreadyLogged');
    }

    await _box.remove('current_user');

    await _box.remove('used');
    Get.toNamed(Routes.SPLASHSCREEN);
  }


  bool get isAuth => currentUser.value.token == null ? false : true;
  //
  // bool get isAdmin => currentUser.value.userType == 'admin_api' ? true : false;
  //
  // String get apiToken => currentUser.value.accessToken!;
  logOutApi(removeLoggedIn) async {
    OperatorRepository().logOut().then((resp) {
      print("log out $resp");
      removeCurrentUser(removeLoggedIn);
    });
  }

  void updateToken(String newToken) async {
    // Update the current model in memory
    currentUser.update((user) {
      user?.token = newToken;
    });

    // Save the updated model back to GetStorage
    _box.write('current_user', currentUser.value.toJson());
  }

  refreshToken() async {
    print("refresh token 23435656");
    OperatorRepository().refreshToken().then((resp) {
      if (resp['code'] == 200) {
        print("refresh token $resp");
        newAccessToken.value = resp['access_token'];
        print("new access token is ${newAccessToken.value}");

        updateToken(newAccessToken.value);
      } else if (resp['message'] == 'Invalid or expired refresh token' ||
          resp['message'] == 'Invalid Token.') {

        logOutApi(false);
      }
    });
  }
}
