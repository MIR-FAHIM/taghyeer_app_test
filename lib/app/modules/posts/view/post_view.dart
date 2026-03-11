import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/models/post/post_model.dart';
import 'package:taghyeer/app/modules/posts/controller/posts_controller.dart';
import 'package:taghyeer/app/routes/app_pages.dart';


class PostView extends GetView<PostsController> {
  const PostView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
      // Prevent the back button action from navigating
      return false;
    },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Posts'),
          centerTitle: true,
        ),
        body: Obx(() {
          if (controller.isLoading.value && controller.posts.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (controller.errorMessage.value.isNotEmpty &&
              controller.posts.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      controller.errorMessage.value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: controller.fetchPosts,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (controller.posts.isEmpty) {
            return const Center(
              child: Text(
                'No posts found',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.refreshPosts,
            child: ListView.builder(
              controller: controller.scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: controller.posts.length +
                  (controller.isPaginationLoading.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < controller.posts.length) {
                  final PostModel post = controller.posts[index];
                  return InkWell(
                    onTap: (){
                      Get.toNamed(Routes.POST_DETAIL, arguments: [post]);
                    },
                      child: _postCard(post));
                }

                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }

  Widget _postCard(PostModel post) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post.title ?? 'No title',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              post.body ?? 'No content',
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 12),
            if (post.tags != null && post.tags!.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: post.tags!
                    .map(
                      (tag) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '#$tag',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
            const SizedBox(height: 14),
            Row(
              children: [
                _infoChip(
                  icon: Icons.thumb_up_alt_outlined,
                  label: '${post.reactions?.likes ?? 0}',
                  color: Colors.green,
                ),
                const SizedBox(width: 10),
                _infoChip(
                  icon: Icons.thumb_down_alt_outlined,
                  label: '${post.reactions?.dislikes ?? 0}',
                  color: Colors.red,
                ),
                const SizedBox(width: 10),
                _infoChip(
                  icon: Icons.remove_red_eye_outlined,
                  label: '${post.views ?? 0}',
                  color: Colors.deepPurple,
                ),
                const Spacer(),
                Text(
                  'User ID: ${post.userId ?? 0}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}