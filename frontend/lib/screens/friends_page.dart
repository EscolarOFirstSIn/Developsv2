import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {

  final TextEditingController searchController =
      TextEditingController();

  String query = "";

  @override
  void initState() {

    super.initState();

    searchController.addListener(() {

      setState(() {
        query = searchController.text.trim();
      });
    });
  }

  @override
  void dispose() {

    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Amigos"),
      ),

      drawer: const AppDrawer(),

      body: Container(

        color: const Color(0xFFF0F2F5),

        child: ListView(

          padding: const EdgeInsets.all(10),

          children: [

            Container(

              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),

              child: TextField(

                controller: searchController,

                decoration: const InputDecoration(
                  hintText: "Buscar amigos",
                  border: InputBorder.none,
                ),
              ),
            ),

            if (query.isNotEmpty)

              Padding(

                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                ),

                child: Text(

                  'No se encontraron resultados para "$query"',

                  style: const TextStyle(
                    color: Colors.grey,
                  ),

                  textAlign: TextAlign.center,
                ),
              ),

            const SizedBox(height: 10),

            Container(

              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),

              child: const Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    "Mensajes",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    "No tienes mensajes",
                    style: TextStyle(
                      color: Colors.grey,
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