import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SquareCard extends StatelessWidget {
  SquareCard(
      {Key? key,
        this.image,
        this.name = '',
        this.imageColor,
        this.cardColor,
        this.textColor,
        this.width = 40,
        this.aspectRetio = 1.02,
        this.radius = 10.0,
        this.allpadding = 0.0})
      : super(key: key);
  final String? image, name;
  final double? width, aspectRetio;
  final double radius, allpadding;
  final imageColor, cardColor, textColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(

          decoration: BoxDecoration(
              color: cardColor, borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
                child: SizedBox(
                  height: width,
                  width: width,
                  child: image!.substring(0, 2) == "ht"
                      ? CachedNetworkImage(
                    imageUrl: image!,
                    placeholder: (context, url) =>
                    new CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                    new Icon(Icons.error, color: Colors.grey,),
                  )
                      : ClipRRect(
                    // borderRadius: BorderRadius.circular(radius),
                    child: Image(
                      image: AssetImage(image!),
                    ),
                  ),
                ),
              ),
              // Container(
              //   height: 15,
              //   child: name == "Grameen phone"  ?Text(
              //     "GP",
              //     // maxLines: 2,
              //     style: TextStyle(fontSize: 10),
              //   ) : Text(
              //     name!,
              //     // maxLines: 2,
              //     style: TextStyle(fontSize: 10),
              //   ),
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
