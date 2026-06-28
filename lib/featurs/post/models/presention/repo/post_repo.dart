import 'package:cosmic/featurs/post/models/presention/post_model.dart';
import 'package:dio/dio.dart';

class PostRepo {
  final Dio dio;
  PostRepo(this.dio);
  Future getPosts() async {
    final response = await Dio().get(
      'https://jsonplaceholder.typicode.com/posts',
    );
    if (response.statusCode == 200) {
      return (response.data as List).map((e) => Post.fromJson(e)).toList();
    }
  }
}
