import 'package:flutter/material.dart';

import '../models/post_model.dart';

class PostCard extends StatelessWidget {

  final PostModel post;

  const PostCard({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              CircleAvatar(

                backgroundColor: Colors.blue,

                backgroundImage:
                    post.avatarUrl != null

                        ? NetworkImage(
                            post.avatarUrl!,
                          )

                        : null,

                child: post.avatarUrl == null

                    ? const Icon(
                        Icons.person,
                        color: Colors.white,
                      )

                    : null,
              ),

              const SizedBox(width: 10),

              Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(

                    post.username,

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(

                    post.createdAt,

                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 15),

          if (post.content != null)

            Text(post.content!),

          if (post.projectTitle != null)

            Padding(

              padding: const EdgeInsets.only(
                top: 12,
              ),

              child: Container(

                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius:
                      BorderRadius.circular(8),
                ),

                child: Row(

                  children: [

                    const Icon(Icons.code),

                    const SizedBox(width: 8),

                    Expanded(

                      child: Text(
                        post.projectTitle!,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}