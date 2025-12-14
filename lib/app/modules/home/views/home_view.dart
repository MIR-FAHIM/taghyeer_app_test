import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:paystation/app/modules/home/widgets/AmountWidget.dart';
import 'package:paystation/app/modules/home/widgets/home_option_widget.dart';
import 'package:paystation/app/modules/home/widgets/home_slider_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controllers/home_controller.dart';

class CustomException implements Exception {
  String? message;
  String? prefix;

  CustomException([this.message, this.prefix]);
  @override
  String toString() {
    return "$prefix$message";
  }
}

class FetchDataException extends CustomException {
  FetchDataException([String? message])
      : super(message, "Error During Communication: ");
}

class BadRequestException extends CustomException {
  BadRequestException([message]) : super(message, "Invalid Request: ");
}

class UnauthorisedException extends CustomException {
  UnauthorisedException([message]) : super(message, "Unauthorised: ");
}

class HomeView extends GetView<HomeController> {
  final _size = Get.size;
  Future callToken() async {
    Map<String, String> store = {
      'merchantId': "4101704973087",
      'password': "J@yGA3087",
    };

    final response = await postAPICall(
        "https://api.paystation.com.bd/grant-token", {},
        header: store);
    print("response token is ${response}");
    print("hlw bro ${response['status_code']}");
    if (response['status_code'] == "200") {
      callPsPayment(response['token']).then((value) {
        print("in 200 ${response['status_code']}");
        print("my payment link is ${value['payment_url']}");
        return value['payment_url'];
      });
    } else {
      return null;
    }
  }

  Future callPsPayment(String? token) async {
    print("hlw bro 1111");
    Map<String, dynamic>? payData = {
      'invoice_number': "46746555656",
      'currency': "BDT",
      'payment_amount': "200",
      'reference': "3656366565",
      'cust_name': "widget.custName!",
      'cust_phone': "widget.custPhone!",
      'cust_email': 'ff@gmail.com',
      'cust_address': "widget.custAddress!",
      'callback_url': "https://jayga.io/terms_conditions.html",
    };
    final response = await postAPICall(
        "https://api.paystation.com.bd/create-payment", payData!,
        header: {
          "token": token!,
        });
    print("my response for payment link $response");

    return response;
  }

  Future<dynamic> postAPICall(String url, var param,
      {Map<String, String>? header}) async {
    Map<String, dynamic>? responseJson;

    try {
      final response =
          await http.post(Uri.parse(url), body: param, headers: header);
      responseJson = _response(response);
    } on SocketException catch (_) {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  dynamic _response(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(response.body.toString());
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 500:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error occurred while communicating with Server with StatusCode: ${response.statusCode}');
    }
  }

  @override
  HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final value = await showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                content: const Text('Are you sure you want to exit?'),
                actions: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    //return false when click on "NO"
                    child: const Text('No'),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    //return true when click on "Yes"
                    child: const Text('Yes'),
                  ),
                ],
              );
            });
        return value == true;
      },

      child: Scaffold(
          backgroundColor: AppColors.backgroundColor,

          appBar: PreferredSize(
            preferredSize: const Size(65, 65),
            child: AppBar(
              backgroundColor: AppColors.themeAppColor,
              automaticallyImplyLeading: false,
              centerTitle: false,
              title: Padding(
                padding: const EdgeInsets.only(right: 50.0),
                child: InkWell(
                  onTap: () {
                    Get.toNamed(Routes.ACCOUNT_SETTING);
                  },
                  child: Row(
                    children: [
                      ProfileImage(),

                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            Get.find<AuthService>()
                                    .currentUser
                                    .value
                                    .outletName ??
                                '',
                            style: const TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontWeight: FontWeight.normal),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            Get.find<AuthService>()
                                    .currentUser
                                    .value
                                    .mobileNumber ??
                                '',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      // Ui.offsetPopup()
                    ],
                  ),
                ),
              ),
              elevation: 0,
              actions: [
                IconButton(
                    onPressed: () {
                      Get.toNamed(Routes.Notification_View);
                    },
                    icon: const Icon(
                      CupertinoIcons.bell,
                      color: Colors.white70,
                    )),
                IconButton(
                    onPressed: () => {Scaffold.of(context).openEndDrawer()},
                    icon: const Icon(
                      Icons.menu,
                      color: Colors.white70,
                    )),
              ],
            ),
          ),
          body: Obx(() {
            // print(controller.balance.value);
            return RefreshIndicator(
              color: AppColors.themeAppColor,
              onRefresh: () async {
                controller.refreshHome();
              },
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    // SizedBox(height: 20,),
                    // PsPaymentButton(
                    //   successFunction: () async{
                    //     print("hlw bro sucess+++++++++");
                    //   },
                    //
                    //   merchantID: "410178049730876",
                    //   storePass:"J@yGA3087",
                    //   textColor: Colors.white,
                    //   buttonColor: Colors.deepPurple,
                    //   webViewAppBarName: "PS",
                    //   invoiceNumber:DateTime.now().millisecond.toString(),
                    //   currency:"BDT",
                    //   paymentAmount:"2",
                    //   reference:DateTime.now().second.milliseconds.toString(),
                    //   custName:"Customer name",
                    //   custPhone:"customer phone",
                    //   custEmail:"customer email",
                    //   custAddress:"ccustomer address",
                    //   callbackUrl:"https://jayga.io/terms_conditions.html",
                    //
                    // ),
                    // SizedBox(height: 20,),
                    // PsPaymentButtonTest(
                    //   merchantID: "4101704973087",
                    //   storePass:"J@yGA3087",
                    //   textColor: Colors.white,
                    //   buttonColor: Colors.deepPurple,
                    //   webViewAppBarName: "Payment fromtest",
                    //   successFunction: ()async{
                    //     await controller.getBalance();
                    //   },
                    //
                    //
                    //
                    //
                    //
                    //   invoiceNumber: DateTime.now().millisecond.toString(),
                    //   currency:"BDT",
                    //   paymentAmount:"2",
                    //   reference:DateTime.now().second.toString(),
                    //   custName:"Customer name",
                    //   custPhone:"customer phone",
                    //   custEmail:"customer email",
                    //   custAddress:"ccustomer address",
                    //   callbackUrl:"https://jayga.io/terms_conditions.html",
                    // ),
                    AnimationConfiguration.staggeredList(
                      position: 0,
                      duration: const Duration(milliseconds: 375),
                      child: SlideAnimation(
                        horizontalOffset: 50.0,
                        child: FadeInAnimation(
                          child: Container(
                            //height: 180,
                            width: _size.width,
                            color: AppColors.backgroundColor,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 15, left: 20, right: 20, bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          // controller.changeState();
                                        },
                                        child: Container(
                                          height: 145,
                                          width: 145,
                                          decoration: Ui.getBoxDecoration(
                                            color: AppColors.themeAppColor,
                                            radius: 100,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(3.0),
                                            child: Container(
                                                height: 145,
                                                width: 145,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100),
                                                    color:
                                                        AppColors.themeAppColor,
                                                    border: Border.all(
                                                        width: 0,
                                                        color: Colors.white)),
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Center(
                                                          child: FittedBox(
                                                            fit:
                                                                BoxFit.fitWidth,
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                // const Image(
                                                                //   height: 15,
                                                                //   width: 15,
                                                                //   image: AssetImage('assets/images/taka.png'),
                                                                //   color: Colors.white,
                                                                // ),
                                                                Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          top:
                                                                              2.0,
                                                                          right:
                                                                              5),
                                                                  child:
                                                                      FittedBox(
                                                                    fit: BoxFit
                                                                        .fitWidth,
                                                                    child: Text(
                                                                      '$uniCodeTk ' +
                                                                          controller
                                                                              .balance
                                                                              .value
                                                                              .toString()
                                                                              .replaceAll('tk', ''),
                                                                      style: const TextStyle(
                                                                          color: Colors
                                                                              .white,
                                                                          fontSize:
                                                                              17,
                                                                          fontWeight:
                                                                              FontWeight.bold),
                                                                      maxLines:
                                                                          2,
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 3,
                                                        ),

                                                        Text(
                                                          'UtilityBalance'.tr,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 12,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ) ,
                                                        controller.pgwBalance.value == '0'
                                                            || controller.pgwBalance.value == '0.00'
                                                            || controller.pgwBalance.value == '0.0'? Container():
                                                        InkWell(
                                                          onTap: (){
                                                            Get.toNamed(Routes.PGW_HISTORY);
                                                          },
                                                          child: Container(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                              children: [
                                                                Divider(),
                                                                Center(
                                                                  child: FittedBox(
                                                                    fit:
                                                                    BoxFit.fitWidth,
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                      children: [
                                                                        const SizedBox(
                                                                          width: 5,
                                                                        ),
                                                                        // const Image(
                                                                        //   height: 15,
                                                                        //   width: 15,
                                                                        //   image: AssetImage('assets/images/taka.png'),
                                                                        //   color: Colors.white,
                                                                        // ),
                                                                        Padding(
                                                                          padding:
                                                                          const EdgeInsets
                                                                              .only(
                                                                              top:
                                                                              2.0,
                                                                              right:
                                                                              5),
                                                                          child:
                                                                          FittedBox(
                                                                            fit: BoxFit
                                                                                .fitWidth,
                                                                            child: Text(
                                                                              '$uniCodeTk ' +
                                                                                  controller
                                                                                      .pgwBalance
                                                                                      .value
                                                                                      .toString()
                                                                                      .replaceAll('tk', ''),
                                                                              style: const TextStyle(
                                                                                  color: Colors
                                                                                      .white,
                                                                                  fontSize:
                                                                                  17,
                                                                                  fontWeight:
                                                                                  FontWeight.bold),
                                                                              maxLines:
                                                                              2,
                                                                              overflow:
                                                                              TextOverflow
                                                                                  .ellipsis,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 5,
                                                                ),
                                                                Text(
                                                                  'PGWBalance'.tr,
                                                                  style: TextStyle(
                                                                    color: Colors.white,
                                                                    fontSize: 12,
                                                                  ),
                                                                  overflow: TextOverflow
                                                                      .ellipsis,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),

                                                      ],
                                                    ),
                                                  ],
                                                )),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      // InkWell(
                                      //   onTap: () {
                                      //     Get.toNamed(Routes.Add_Balance_Dashboard_View);
                                      //   },
                                      //   child: Row(
                                      //     children: [
                                      //       Text(
                                      //         'Add Balance'.tr,
                                      //         style: const TextStyle(
                                      //           fontSize: 14,
                                      //           color: AppColors.themeAppColor,
                                      //         ),
                                      //       ),
                                      //       const Icon(
                                      //         Icons.arrow_forward_ios,
                                      //         color: AppColors.themeAppColor,
                                      //         size: 14,
                                      //       ),
                                      //     ],
                                      //   ),
                                      // )
                                    ],
                                  ),
                                  //Right Side 3 Item
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AmountWidget(
                                          image: 'assets/images/hand.png',
                                          amount:
                                              '${controller.dashboardReport.value.paymentCollection}',
                                          colors: AppColors.themeAppColor,
                                          title: 'Collection'.tr,
                                          padding: "3"),
                                      const SizedBox(
                                        height: 30,
                                      ),
                                      AmountWidget(
                                        image: 'assets/device.png',
                                        amount:
                                            '${controller.dashboardReport.value.rechargeAmount}',
                                        title: 'Recharge'.tr,
                                        padding: "10",
                                        colors: AppColors.themeAppColor,
                                      ),
                                      const SizedBox(
                                        height: 30,
                                      ),
                                      AmountWidget(
                                          image: 'assets/bill.png',
                                          amount:
                                              '${controller.dashboardReport.value.billPayment}',
                                          colors: AppColors.themeAppColor,
                                          title: 'Bill'.tr,
                                          padding: "10"),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    AnimationConfiguration.staggeredList(
                        position: 2,
                        duration: const Duration(milliseconds: 375),
                        child: SlideAnimation(
                            horizontalOffset: 50.0,
                            child: FadeInAnimation(
                              child: HomeSliderWidget(),
                            ))),

                    //banner
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    //   child: Container(
                    //     width: _size.width,
                    //     color: AppColors.themeAppColor,
                    //     child: Image(
                    //       image: AssetImage('assets/banner.jpeg'),
                    //       fit: BoxFit.contain,
                    //     ),
                    //   ),
                    // ),
                    // controller.AdBannerLoad.value == true
                    //     ? ImageSlideshow(
                    //         /// Width of the [ImageSlideshow].
                    //         width: double.infinity,
                    //
                    //         /// Height of the [ImageSlideshow].
                    //         height: 110,
                    //
                    //         /// The page to show when first creating the [ImageSlideshow].
                    //         initialPage: 0,
                    //
                    //         /// The color to paint the indicator.
                    //         indicatorColor: Colors.blue,
                    //
                    //         /// The color to paint behind th indicator.
                    //         indicatorBackgroundColor: Colors.grey,
                    //
                    //         /// The widgets to display in the [ImageSlideshow].
                    //         /// Add the sample image file into the images folder
                    //         children: List.generate(controller.AdBanner.length, (index) {
                    //           return Image.network(
                    //             controller.AdBanner[index].advertisementBanner!,
                    //             fit: BoxFit.contain,
                    //           );
                    //         }),
                    //         //     [
                    //         //   Image.asset(
                    //         //     'assets/banner1.jpg',
                    //         //     fit: BoxFit.cover,
                    //         //   ),
                    //         //   // Image.asset(
                    //         //   //   'images/sample_image_3.jpg',
                    //         //   //   fit: BoxFit.cover,
                    //         //   // ),
                    //         // ],
                    //
                    //         /// Called whenever the page in the center of the viewport changes.
                    //         onPageChanged: (value) {
                    //           print('Page changed: $value');
                    //         },
                    //
                    //         /// Auto scroll interval.
                    //         /// Do not auto scroll with null or 0.
                    //         autoPlayInterval: 8000,
                    //
                    //         /// Loops back to first slide.
                    //         isLoop: true,
                    //       )
                    //     : Container(),
                    const SizedBox(
                      height: 20,
                    ),

                    //Card Option Widget
                    Container(
                      height: _size.height * .55,
                      child: AnimationConfiguration.staggeredList(
                          position: 2,
                          duration: const Duration(milliseconds: 375),
                          child: SlideAnimation(
                            horizontalOffset: 50.0,
                            child:
                                FadeInAnimation(child: HomeTopOptionWidget()),
                          )),
                    ),

                    // SizedBox(
                    //   height: 120,
                    // ),
                  ],
                ),
              ),
            );
          })),
    );
  }
}

class ProfileImage extends StatefulWidget {
  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  XFile? imageFile = null;

  String? _imagepath;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    LoadImage();
  }

  // void _openCamera(BuildContext context) async {
  //   final pickedFile = await ImagePicker().getImage(
  //     source: ImageSource.camera,
  //     maxWidth: 600,
  //   );

  //   // Ui.customLoaderDialog();

  //   setState(() {
  //     imageFile = pickedFile!;
  //   });

  //   if (pickedFile != null) {
  //     SharedPreferences saveimage = await SharedPreferences.getInstance();
  //     saveimage.setString("imagepath", imageFile!.path);
  //     print("save");
  //   }
  // }

  Future<void> PickImage(String type) async {
    // await DeleteIamge();
    var pickedFile = await ImagePicker().pickImage(
      source: type == 'camera' ? ImageSource.camera : ImageSource.gallery,
    );
    // Ui.customLoaderDialog();
    setState(() {
      imageFile = pickedFile!;
    });
    SaveImage();
    await LoadImage();
  }

  Future<void> SaveImage() async {
    SharedPreferences saveimage = await SharedPreferences.getInstance();
    saveimage.setString("imagepath", imageFile!.path);
  }

  Future<void> LoadImage() async {
    SharedPreferences saveimage = await SharedPreferences.getInstance();
    setState(() {
      _imagepath = saveimage.getString("imagepath");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            width: 2,
            color: AppColors.themeAppColor,
          ),
        ),
        child: Get.find<AuthService>().currentUser.value.orgImage!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: Get.find<AuthService>().currentUser.value.orgImage!,
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                placeholder: (context, url) => const Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Image(
                    color: Colors.white,
                    image: AssetImage('assets/icons/user.png'),
                  ),
                ),
                errorWidget: (context, url, error) => const Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Image(
                    color: Colors.white,
                    image: AssetImage('assets/icons/user.png'),
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(2.0),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Center(
                        child: Text(
                      "Add Logo",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ))),
              ));
  }

  showPopup(context) {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
            contentPadding: EdgeInsets.zero,
            //title: Text('Select '),
            content: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Get.theme.scaffoldBackgroundColor,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
              ),
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: Text('Photo Library'.tr),
                      onTap: () {
                        PickImage('photo');
                        Get.back();
                      }),
                  ListTile(
                    leading: const Icon(Icons.photo_camera),
                    title: Text('Camera'.tr),
                    onTap: () {
                      PickImage('camera');
                      Get.back();
                    },
                  ),
                ],
              ),
            )
            // actions: <Widget>[

            // ],
            );
      },
    );
  }
}
