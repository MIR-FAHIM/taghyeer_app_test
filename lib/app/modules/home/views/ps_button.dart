import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;

class PsPaymentButtonTest extends StatefulWidget {
  final String? merchantID;
  final String? storePass;
  final Color? buttonColor;
  final Color? textColor;
  final String? invoiceNumber;
  final String? currency;
  final String? paymentAmount;
  final String? reference;
  final String? custName;
  final String? custPhone;
  final String? custEmail;
  final String? custAddress;
  final String? callbackUrl;
  final String? webViewAppBarName;
  final Future<void> Function()   successFunction;


  const PsPaymentButtonTest({
    Key? key,
    required this.successFunction,
    this.merchantID,
    this.webViewAppBarName,
    this.storePass,
    this.buttonColor,
    this.currency,
    this.callbackUrl,
    this.textColor,
    this.custAddress,
    this.custEmail,
    this.custName,
    this.custPhone,
    this.invoiceNumber,
    this.paymentAmount,
    this.reference,
  }) : super(key: key);

  @override
  State<PsPaymentButtonTest> createState() => _PsPaymentButtonState();
}

class _PsPaymentButtonState extends State<PsPaymentButtonTest> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()  {
         callToken();
      },
      child: Container(
        height: MediaQuery.of(context).size.height * .05,
        width: MediaQuery.of(context).size.height * .8,
        decoration: BoxDecoration(
            color: widget.buttonColor, borderRadius: BorderRadius.circular(10)),
        alignment: Alignment.center,
        child: Text(
          "Proceed to payment",
          style: TextStyle(
              color: widget.textColor,
              fontSize: 14,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Future callToken() async {
    Map<String, String> store = {
      'merchantId': "4101704973087",
      'password': "J@yGA3087",
    };

    final response = await postAPICall(
        ""
        "https://api.paystation.com.bd/grant-token",
        {},
        header: store);
    print("my token is ${response['token']}");
    if (response['status_code'] == "200") {

      callPsPayment(response['token']).then((value) {
        print("my url is ${value['payment_url']}");
      if(value["status"]=="success"){
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => PaymentWeb(
                appBar: widget.webViewAppBarName,
                url:  value['payment_url'],
                successFunction: widget.successFunction,
              )),
        );
      }else{
        // Show a snackbar when the button is pressed
        final snackBar = SnackBar(
          content: Text('This is a SnackBar'),
          duration: Duration(seconds: 3), // Optional: Set the duration for how long the snackbar should be displayed
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              // Add any action here, e.g., undo action
            },
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }

      });
    } else {
      return null;
    }
  }

  Future callPsPayment(String? token) async {
    Map<String, dynamic>? payData = {
      'invoice_number': widget.invoiceNumber!,
      'currency': widget.currency!,
      'payment_amount': widget.paymentAmount!,
      'reference': widget.reference!,
      'cust_name': widget.custName!,
      'cust_phone': widget.custPhone!,
      'cust_email': widget.custEmail!,
      'cust_address': widget.custAddress!,
      'callback_url': widget.callbackUrl!,
    };
    final response = await postAPICall(
        "https://api.paystation.com.bd/create-payment", payData,
        header: {
          "token": token!,
        });
    print("my ps link is $response");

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
}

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

class InvalidInputException extends CustomException {
  InvalidInputException([String? message]) : super(message, "Invalid Input: ");
}

class PaymentWeb extends StatefulWidget {
  String? url;
  String? appBar;
  Future<void> Function() successFunction;

  PaymentWeb({
    required this.successFunction,
    this.url,
    required this.appBar,
  });
  @override
  _dashboardWebViewClassState createState() => _dashboardWebViewClassState();
}

class _dashboardWebViewClassState extends State<PaymentWeb> {
  double _progress = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(widget.appBar!, style: TextStyle(color: Colors.black),),
          centerTitle: true,
          leading: InkWell(onTap: () {}, child: Icon(Icons.arrow_back)),
        ),
        body: Stack(
          children: [
            InAppWebView(
              initialOptions: InAppWebViewGroupOptions(
                  crossPlatform: InAppWebViewOptions(
                transparentBackground: true,
              )),
              //
              initialUrlRequest: URLRequest(url: Uri.parse(widget.url!)),
              onLoadStop: (InAppWebViewController controller, url) {
                print("i am here 11");

                print(
                    "onLoadStart++++++++++++++++++++++++++ " + url.toString());
                if (url.toString().contains("status=Successful")) {
                  widget.successFunction();
                }else if(url.toString().contains("status=Failed")){

                }
              },
              onLoadStart: (InAppWebViewController controller, url) {
                print("i am here 11");
                print(
                    "onLoadStart++++++++++++++++++++++++++ " + url.toString());
                if (url.toString().contains("status=Successful")) {
                  //  BookingController().makeBookingController(context, listing_id: widget.listingID! , lister_id: widget.listerID, amount: widget.listerID );
                  widget.successFunction();
                  // Redirect to a different URL
                }else if(url.toString().contains("status=Failed")){

                }
              },
              onWebViewCreated: (InAppWebViewController controller) {},
              onProgressChanged:
                  (InAppWebViewController controller, int progress) {
                setState(() {
                  _progress = progress / 100;
                });
              },
            ),
            _progress < 1
                ? Container(
                    child: LinearProgressIndicator(
                      value: _progress,
                    ),
                  )
                : SizedBox()
          ],
        ),
      ),
    );
  }
}
