class PostResponseModel {
  List<PostModel>? posts;
  int? total;
  int? skip;
  int? limit;

  PostResponseModel({
    this.posts,
    this.total,
    this.skip,
    this.limit,
  });

  factory PostResponseModel.fromJson(Map<String, dynamic> json) {
    return PostResponseModel(
      posts: (json['posts'] as List?)
          ?.map((e) => PostModel.fromJson(e))
          .toList(),
      total: json['total'],
      skip: json['skip'],
      limit: json['limit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "posts": posts?.map((e) => e.toJson()).toList(),
      "total": total,
      "skip": skip,
      "limit": limit,
    };
  }
}

class PostModel {
  int? id;
  String? title;
  String? body;
  List<String>? tags;
  ReactionModel? reactions;
  int? views;
  int? userId;

  PostModel({
    this.id,
    this.title,
    this.body,
    this.tags,
    this.reactions,
    this.views,
    this.userId,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      tags: json['tags'] != null
          ? List<String>.from(json['tags'])
          : [],
      reactions: json['reactions'] != null
          ? ReactionModel.fromJson(json['reactions'])
          : null,
      views: json['views'],
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "body": body,
      "tags": tags,
      "reactions": reactions?.toJson(),
      "views": views,
      "userId": userId,
    };
  }
}

class ReactionModel {
  int? likes;
  int? dislikes;

  ReactionModel({
    this.likes,
    this.dislikes,
  });

  factory ReactionModel.fromJson(Map<String, dynamic> json) {
    return ReactionModel(
      likes: json['likes'],
      dislikes: json['dislikes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "likes": likes,
      "dislikes": dislikes,
    };
  }
}