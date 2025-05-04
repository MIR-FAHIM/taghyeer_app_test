import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/notification_list_controller.dart';

class NotificationListView extends GetView<NotificationListController> {
  final _size = Get.size;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Notification'.tr),
          elevation: 0,
        ),
      ),
      body: Obx(() {
        if (controller.notificationLoaded.isTrue) {
          if (controller.notifications.value.data!.isNotEmpty) {
            return SingleChildScrollView(
              child: Column(
                children: List.generate(
                    controller.notifications.value.data!.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      width: Get.size.width,
                      decoration: Ui.getBoxDecoration(
                        color: Colors.white,
                        radius: 10,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SizedBox(
                            width: _size.width,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: _size.width * .15,
                                        width: _size.width * .15,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(50),
                                        ),
                                        child: const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Icon(
                                            Icons.notifications,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 5,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10.0, right: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              controller.notifications.value
                                                  .data![index].title!,
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: Get.theme.textTheme
                                                      .bodyMedium!.color),
                                            ),
                                            Text(
                                              controller.notifications.value
                                                  .data![index].message!,
                                              maxLines: 3,
                                              style:
                                                  const TextStyle(fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: _size.width * .15 + 10,
                                  ),
                                  child: Text(
                                    controller.notifications.value.data![index]
                                        .dateTime!,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            )),
                      ),
                    ),
                  );
                }),
              ),
            );
          } else {
            return SizedBox(
                height: Get.size.width,
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'No Notification found for you'.tr,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      GestureDetector(
                          onTap: () {
                            // Get.offAndToNamed(Routes.ROOT);
                          },
                          child: Text(
                            'Back To Home'.tr,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.themeAppColor,
                            ),
                          )),
                    ],
                  ),
                ));
          }
        } else {
          return SizedBox(
            height: Get.size.width + 150,
            width: Get.size.width,
            child: Center(
              child: Ui.customLoader(),
            ),
          );
        }
      }),
    );
  }
}
