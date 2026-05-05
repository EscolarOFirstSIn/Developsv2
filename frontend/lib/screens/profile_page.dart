import 'package:flutter/material.dart';

import '../models/project_model.dart';
import '../models/user_model.dart';

import '../services/user_service.dart';

import '../widgets/app_drawer.dart';

class ProfilePage extends StatefulWidget {

  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState
    extends State<ProfilePage> {

  UserModel? user;

  List<ProjectModel> projects = [];

  bool loading = true;

  @override
  void initState() {

    super.initState();

    fetchProfile();
  }

  Future<void> fetchProfile() async {

    try {

      final userData =
          await UserService.getUser(1);

      final projectsData =
          await UserService
              .getUserProjects(1);

      setState(() {

        user = userData;

        projects = projectsData;

        loading = false;
      });

    } catch (e) {

      print(e);

      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Perfil"),
      ),

      drawer: const AppDrawer(),

      body: loading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : user == null

              ? const Center(
                  child: Text(
                    "No se pudo cargar el perfil",
                  ),
                )

              : Container(

                  color:
                      const Color(0xFFF0F2F5),

                  child: ListView(

                    padding:
                        const EdgeInsets.all(10),

                    children: [

                      Container(

                        padding:
                            const EdgeInsets.all(20),

                        decoration: BoxDecoration(

                          color: Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                            10,
                          ),
                        ),

                        child: Column(

                          children: [

                            CircleAvatar(

                              radius: 45,

                              backgroundColor:
                                  Colors.blue,

                              backgroundImage:
                                  user!.avatarUrl !=
                                          null
                                      ? NetworkImage(
                                          user!
                                              .avatarUrl!,
                                        )
                                      : null,

                              child: user!
                                          .avatarUrl ==
                                      null

                                  ? const Icon(
                                      Icons.person,
                                      size: 50,
                                      color:
                                          Colors.white,
                                    )

                                  : null,
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Text(

                              user!.username,

                              style:
                                  const TextStyle(

                                fontSize: 20,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            Text(

                              user!.email,

                              style:
                                  const TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(

                        padding:
                            const EdgeInsets.all(15),

                        decoration: BoxDecoration(

                          color: Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                            10,
                          ),
                        ),

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            const Text(

                              "Bio",

                              style: TextStyle(

                                fontSize: 16,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            Text(
                              user!.bio ??
                                  "Sin bio",
                            ),

                            const SizedBox(
                              height: 15,
                            ),

                            Text(
                              "📍 ${user!.location ?? "Sin ubicación"}",
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            Text(
                              "🌐 ${user!.website ?? "Sin sitio web"}",
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(

                        padding:
                            const EdgeInsets.all(15),

                        decoration: BoxDecoration(

                          color: Colors.white,

                          borderRadius:
                              BorderRadius.circular(
                            10,
                          ),
                        ),

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            const Text(

                              "Proyectos",

                              style: TextStyle(

                                fontSize: 16,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 12,
                            ),

                            if (projects.isEmpty)

                              const Text(
                                "Sin proyectos",
                              ),

                            ...projects.map(

                              (project) {

                                return Container(

                                  margin:
                                      const EdgeInsets
                                          .only(
                                    bottom: 10,
                                  ),

                                  padding:
                                      const EdgeInsets
                                          .all(10),

                                  decoration:
                                      BoxDecoration(

                                    color: Colors
                                        .blue
                                        .shade50,

                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                      8,
                                    ),
                                  ),

                                  child: Column(

                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(

                                        project.title,

                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),

                                      const SizedBox(
                                        height: 5,
                                      ),

                                      Text(
                                        project.description ??
                                            "",
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}