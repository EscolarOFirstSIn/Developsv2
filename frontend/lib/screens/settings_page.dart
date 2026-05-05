import 'package:flutter/material.dart';

import '../models/user_model.dart';

import '../services/user_service.dart';

import '../widgets/app_drawer.dart';

class SettingsPage extends StatefulWidget {

  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() =>
      _SettingsPageState();
}

class _SettingsPageState
    extends State<SettingsPage> {

  final bioController =
      TextEditingController();

  final locationController =
      TextEditingController();

  final websiteController =
      TextEditingController();

  bool loading = true;

  @override
  void initState() {

    super.initState();

    loadUser();
  }

  Future<void> loadUser() async {

    try {

      UserModel user =
          await UserService.getUser(1);

      bioController.text =
          user.bio ?? "";

      locationController.text =
          user.location ?? "";

      websiteController.text =
          user.website ?? "";

      setState(() {
        loading = false;
      });

    } catch (e) {

      setState(() {
        loading = false;
      });

      print(e);
    }
  }

  Future<void> saveProfile() async {

    try {

      await UserService.updateProfile(

        userId: 1,

        bio: bioController.text,

        location:
            locationController.text,

        website:
            websiteController.text,
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Perfil actualizado",
          ),
        ),
      );

    } catch (e) {

      print(e);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Error al actualizar",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text("Configuración"),
      ),

      drawer: const AppDrawer(),

      body: loading

          ? const Center(
              child:
                  CircularProgressIndicator(),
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
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        TextField(

                          controller:
                              bioController,

                          maxLines: 3,

                          decoration:
                              const InputDecoration(
                            border:
                                OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(

                          "Ubicación",

                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        TextField(

                          controller:
                              locationController,

                          decoration:
                              const InputDecoration(
                            border:
                                OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(

                          "Sitio Web",

                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        TextField(

                          controller:
                              websiteController,

                          decoration:
                              const InputDecoration(
                            border:
                                OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        SizedBox(

                          width: double.infinity,

                          child: ElevatedButton(

                            onPressed:
                                saveProfile,

                            child: const Text(
                              "Guardar",
                            ),
                          ),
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