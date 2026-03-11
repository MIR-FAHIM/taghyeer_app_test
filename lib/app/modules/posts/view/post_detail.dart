import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/models/post/post_model.dart';
import 'package:taghyeer/app/modules/posts/controller/posts_controller.dart';


class PostDetailPage extends GetView<PostsController> {
  @override
  Widget build(BuildContext context) {
    PostModel post = Get.arguments[0];
    return Scaffold(
      appBar: AppBar(
        title: Text('Post Details'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Title
            Text(
              post.title ?? 'No Title',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),

            // Post Body
            Text(
              post.body ?? 'No description available.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 16),

            // Tags
            if (post.tags != null && post.tags!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: post.tags!
                      .map((tag) => Chip(label: Text(tag)))
                      .toList(),
                ),
              ),

            // Reactions
            if (post.reactions != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    Icon(Icons.thumb_up, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Likes: ${post.reactions?.likes ?? 0}'),
                    SizedBox(width: 16),
                    Icon(Icons.thumb_down, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Dislikes: ${post.reactions?.dislikes ?? 0}'),
                  ],
                ),
              ),

            // Views
            if (post.views != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  'Views: ${post.views}',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ),

            // Add to Cart Button (or similar action)
            ElevatedButton(
              onPressed: () {
                // Implement an action when button is pressed, for now show a Snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Post details loaded')),
                );
              },
              child: Text('Action Button'), // Change this button text as per your needs
              style: ElevatedButton.styleFrom(

                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                textStyle: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}