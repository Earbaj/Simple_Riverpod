import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'posts_notifier.dart';

class PostsScreen extends ConsumerWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsState = ref.watch(postsNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Dio + Riverpod Fetch")),
      body: postsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
        data: (posts) => Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("ListView", style: TextStyle(fontSize: 20)),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (_, i) {
                  final post = posts[i];
                  return ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.body),
                  );
                },
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("GridView", style: TextStyle(fontSize: 20)),
            ),

            Expanded(
              child: GridView.builder(
                itemCount: posts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (_, i) {
                  final post = posts[i];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(post.title),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
