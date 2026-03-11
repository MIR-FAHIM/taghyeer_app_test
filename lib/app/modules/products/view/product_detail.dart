import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/models/products/product_model.dart';
import 'package:taghyeer/app/modules/products/controller/products_controller.dart';


class ProductDetailPage extends GetView<ProductController> {


  @override
  Widget build(BuildContext context) {
    ProductModel product =  Get.arguments[0];
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title ?? 'Product Details'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(
              child: Image.network(
                product.thumbnail ?? '',
                height: 250,
                width: 250,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),

            // Product Name
            Text(
              product.title ?? 'No Title',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),

            // Product Price
            Text(
              '\$${product.discountPercentage}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            if (product.discountPercentage != null && product.discountPercentage! > 0)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  'Discount: ${product.discountPercentage?.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.red,
                  ),
                ),
              ),
            SizedBox(height: 16),

            // Product Rating
            Text(
              'Rating: ${product.rating?.toStringAsFixed(1) ?? 'No Rating'}',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 16),

            // Product Description
            Text(
              product.description ?? 'No description available.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            SizedBox(height: 20),

            // Add to Cart Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Implement the Add to Cart action here

                },
                child: Text('Add to Cart'),
                style: ElevatedButton.styleFrom(

                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}