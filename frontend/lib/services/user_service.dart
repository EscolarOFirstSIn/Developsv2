import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/project_model.dart';
import '../models/user_model.dart';

import 'api_service.dart';

class UserService {

  static Future<UserModel> getUser(
    int id,
  ) async {

    final response = await http.get(

      Uri.parse(
        "${ApiService.baseUrl}/users/$id",
      ),
    );

    if (response.statusCode == 200) {

      final data =
          jsonDecode(response.body);

      return UserModel.fromJson(data);
    }

    throw Exception(
      "Error al cargar usuario",
    );
  }

  static Future<List<ProjectModel>>
      getUserProjects(
    int userId,
  ) async {

    final response = await http.get(

      Uri.parse(
        "${ApiService.baseUrl}/users/$userId/projects",
      ),
    );

    if (response.statusCode == 200) {

      final List data =
          jsonDecode(response.body);

      return data
          .map(
            (project) =>
                ProjectModel.fromJson(project),
          )
          .toList();
    }

    throw Exception(
      "Error al cargar proyectos",
    );
  }

  static Future<void> updateProfile({

    required int userId,

    required String bio,

    required String location,

    required String website,

  }) async {

    final response = await http.put(

      Uri.parse(
        "${ApiService.baseUrl}/users/$userId",
      ),

      headers: {
        "Content-Type":
            "application/json",
      },

      body: jsonEncode({

        "bio": bio,

        "location": location,

        "website": website,
      }),
    );

    if (response.statusCode != 200) {

      throw Exception(
        "Error al actualizar perfil",
      );
    }
  }
}