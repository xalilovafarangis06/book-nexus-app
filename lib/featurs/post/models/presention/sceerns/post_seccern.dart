import 'package:cosmic/core/routes/network/dio_client.dart';
import 'package:cosmic/featurs/post/models/presention/repo/post_repo.dart';
import 'package:flutter/material.dart';

class PostSeccern extends StatefulWidget {
  const PostSeccern({super.key});

  @override
  State<PostSeccern> createState() => _PostSeccernState();
}

class _PostSeccernState extends State<PostSeccern> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          PostRepo(DioClient().dio).getPosts();
        },
      ),
    );
  }
}
