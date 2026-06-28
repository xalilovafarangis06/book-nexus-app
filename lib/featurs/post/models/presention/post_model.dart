class Post {
  final int id;
  final int userId;
  final String title;
  final String body;

  const Post({
    required this.body,
    required this.id,
    required this.title,
    required this.userId,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      body: json['body'],
      id: json['id'],
      title: json['title'],
      userId: json['userId'],
    );
  }
  Map<String, dynamic> toJson() {
    return {'userId': userId, 'title': title, 'body': body};
  }
}
