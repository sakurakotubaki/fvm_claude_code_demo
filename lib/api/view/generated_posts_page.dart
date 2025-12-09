import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fvm_claude_code_demo/api/generated/export.dart';
import 'package:fvm_claude_code_demo/api/provider/api_provider.dart';
import 'package:fvm_claude_code_demo/api/view/post_detail_page.dart';

class GeneratedPostsPage extends ConsumerWidget {
  const GeneratedPostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsAsync = ref.watch(fetchPostsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts (Generated)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: switch (postsAsync) {
        AsyncData<List<Post>>(:final value) => RefreshIndicator(
            onRefresh: () => ref.refresh(fetchPostsProvider.future),
            child: ListView.builder(
              itemCount: value.length,
              itemBuilder: (context, index) {
                final post = value[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${post.id}'),
                    ),
                    title: Text(
                      post.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      post.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text('User ${post.userId}'),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PostDetailPage(postId: post.id),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        AsyncError(:final error) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: $error'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ref.invalidate(fetchPostsProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
