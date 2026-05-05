import 'package:flutter/material.dart';

import '../models/post_model.dart';
import '../services/post_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/post_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final TextEditingController controller =
      TextEditingController();

  List<PostModel> posts = [];

  bool loading = true;

  @override
  void initState() {

    super.initState();

    fetchPosts();
  }

  Future<void> fetchPosts() async {

    try {

      final data =
          await PostService.getPosts();

      setState(() {

        posts = data;
        loading = false;
      });

    } catch (e) {

      setState(() {
        loading = false;
      });

      print(e);
    }
  }

  Future<void> addPost() async {

    if (controller.text.trim().isEmpty) {
      return;
    }

    try {

      await PostService.createPost(
        controller.text,
      );

      controller.clear();

      fetchPosts();

    } catch (e) {

      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("MyDevelops"),
      ),

      drawer: const AppDrawer(),

      body: Container(

        color: const Color(0xFFF0F2F5),

        child: Column(

          children: [

            Container(

              margin: const EdgeInsets.all(10),

              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(10),
              ),

              child: Column(

                children: [

                  TextField(

                    controller: controller,

                    decoration:
                        const InputDecoration(
                      hintText:
                          "¿Qué estás pensando?",
                      border: InputBorder.none,
                    ),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: addPost,
                    child: const Text("Publicar"),
                  )
                ],
              ),
            ),

            Expanded(

              child: loading

                  ? const Center(
                      child:
                          CircularProgressIndicator(),
                    )

                  : ListView.builder(

                      itemCount: posts.length,

                      itemBuilder:
                          (context, index) {

                        final post =
                            posts[index];

                        return PostCard(
                            post: post,
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}