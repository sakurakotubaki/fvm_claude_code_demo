import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fvm_claude_code_demo/api/generated/export.dart';
import 'package:fvm_claude_code_demo/api/provider/api_provider.dart';

class PostDetailPage extends ConsumerWidget {
  const PostDetailPage({super.key, required this.postId});

  final int postId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postAsync = ref.watch(fetchPostProvider(id: postId));
    final commentsAsync = ref.watch(fetchCommentsProvider(postId: postId));

    return Scaffold(
      appBar: AppBar(
        title: Text('Post #$postId'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: switch (postAsync) {
        AsyncData<Post>(:final value) => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          value.title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'User ID: ${value.userId}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const Divider(),
                        Text(value.body),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Comments',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                switch (commentsAsync) {
                  AsyncData<List<Comment>>(:final value) => Column(
                      children: value
                          .map(
                            (comment) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      comment.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      comment.email,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: Colors.blue),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(comment.body),
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  AsyncError(:final error) => Text('Error: $error'),
                  _ => const Center(child: CircularProgressIndicator()),
                },
              ],
            ),
          ),
        AsyncError(:final error) => Center(child: Text('Error: $error')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
