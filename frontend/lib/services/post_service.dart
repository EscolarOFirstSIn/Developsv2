import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post_model.dart';
import 'api_service.dart';

class PostService {

  static Future<List<PostModel>> getPosts() async {

    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}/posts",
      ),
    );

    if (response.statusCode == 200) {

      final List data =
          jsonDecode(response.body);

      return data
          .map((post) => PostModel.fromJson(post))
          .toList();
    }

    throw Exception("Error al cargar posts");
  }

  static Future<void> createPost(
    String content,
  ) async {

    final response = await http.post(

      Uri.parse(
        "${ApiService.baseUrl}/posts",
      ),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "user_id": 1,
        "content": content,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception("Error al crear post");
    }
  }
}