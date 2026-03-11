import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:taghyeer/app/routes/app_pages.dart';
import 'package:taghyeer/common/ui.dart';

class IconModel {
  String? title;
  String? image;
  VoidCallback? press;

  IconModel({this.title, this.image, this.press});
}



List<IconModel> banks = [
  IconModel(title: 'City Bank', image: "assets/city.jpeg", press: () {}),
  IconModel(title: 'DBBL', image: "assets/dbbl.jpeg", press: () {}),
  IconModel(title: 'EBL', image: "assets/ebl.jpeg", press: () {}),
  IconModel(title: 'UCB', image: "assets/ucb.jpeg", press: () {}),
];

List<IconModel> mobileBank = [
  IconModel(title: 'Bkash', image: "assets/bk.jpeg", press: () {}),
  IconModel(title: 'Nagad', image: "assets/ng.jpeg", press: () {}),
  IconModel(title: 'Rocket', image: "assets/rocket.jpeg", press: () {}),
  IconModel(title: 'Upay', image: "assets/upay.jpeg", press: () {}),

];

List<IconModel> linkShare = [
  IconModel(title: 'Bkash', image: "assets/link/phone.png", press: () {}),
  IconModel(title: 'Nagad', image: "assets/link/fb.png", press: () {}),
  IconModel(title: 'Rocket', image: "assets/link/wh.png", press: () {}),
  IconModel(title: 'Upay', image: "assets/link/imo.png", press: () {}),
];

List<IconModel> simOperators = [
  IconModel(title: '017', image: "assets/sim/gp.png", press: () {}),
  IconModel(title: '013', image: "assets/sim/gp.png", press: () {}),
  IconModel(title: '018', image: "assets/sim/robi.png", press: () {}),
  IconModel(title: '014', image: "assets/sim/bl.png", press: () {}),
  IconModel(title: '019', image: "assets/sim/bl.png", press: () {}),
  IconModel(title: '016', image: "assets/sim/art.png", press: () {}),
  IconModel(title: '015', image: "assets/sim/teletalk.png", press: () {}),
];

List<IconModel> eticket = [
  IconModel(title: 'Biman', image: "assets/eticket/plane.png", press: () {}),
  IconModel(title: 'Bus', image: "assets/eticket/bus.png", press: () {

  }),
  IconModel(title: 'Launch', image: "assets/eticket/ship.png", press: () {}),
  IconModel(title: 'Movie', image: "assets/eticket/movie.png", press: () {}),
 // IconModel(title: 'Train', image: "assets/eticket/train.png", press: () {}),
];

List<IconModel> waterBill = [
  IconModel(title: 'Khulna WASA', image: "assets/bill/dwasa.png", press: () {}),
  IconModel(title: 'Dhaka WASA', image: "assets/bill/kwasa.png", press: () {}),
  IconModel(
      title: 'Rajshahi WASA', image: "assets/bill/rwasa.jpg", press: () {}),
];

List<IconModel> gasBill = [
  IconModel(
      title: 'Jalalabad', image: "assets/bill/jalalabad.png", press: () {}),
  IconModel(
      title: 'Bakhrabad Gas', image: "assets/bill/bakhrabad.png", press: () {}),
  IconModel(
      title: 'Pashchimanchal Gas', image: "assets/bill/pgcl.png", press: () {}),
];



