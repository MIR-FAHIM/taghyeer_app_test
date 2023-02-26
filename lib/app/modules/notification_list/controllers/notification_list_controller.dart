import 'package:get/get.dart';
import 'package:paystation/app/models/notification_model.dart';
import 'package:paystation/app/modules/notification_list/repo/notification_repository.dart';

class NotificationListController extends GetxController {
  //TODO: Implement NotificationListController

  final notifications = NotificationModel().obs;
  final notificationLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
  getNotifications() async {
    notificationLoaded.value = false;
    NotificationRepository().getNotifications().then((resp) {
      if (resp.result == 'success') {
        notifications.value = resp;
      }
      notificationLoaded.value = true;
    });
  }
}
