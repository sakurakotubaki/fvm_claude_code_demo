import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fvm_claude_code_demo/api/generated/export.dart';
import 'package:fvm_claude_code_demo/api/provider/api_provider.dart';

class GeneratedUsersPage extends ConsumerWidget {
  const GeneratedUsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(fetchUsersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users (Generated)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: switch (usersAsync) {
        AsyncData<List<User>>(:final value) => RefreshIndicator(
            onRefresh: () => ref.refresh(fetchUsersProvider.future),
            child: ListView.builder(
              itemCount: value.length,
              itemBuilder: (context, index) {
                final user = value[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      child: Text('${user.id}'),
                    ),
                    title: Text(user.name),
                    subtitle: Text('@${user.username}'),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow(
                              Icons.email,
                              'Email',
                              user.email,
                            ),
                            if (user.phone != null)
                              _buildInfoRow(
                                Icons.phone,
                                'Phone',
                                user.phone!,
                              ),
                            if (user.website != null)
                              _buildInfoRow(
                                Icons.language,
                                'Website',
                                user.website!,
                              ),
                            if (user.address != null) ...[
                              const Divider(),
                              const Text(
                                'Address',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${user.address!.street ?? ''}, '
                                '${user.address!.suite ?? ''}\n'
                                '${user.address!.city ?? ''} '
                                '${user.address!.zipcode ?? ''}',
                              ),
                              if (user.address!.geo != null)
                                Text(
                                  'Geo: ${user.address!.geo!.lat}, '
                                  '${user.address!.geo!.lng}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                            ],
                            if (user.company != null) ...[
                              const Divider(),
                              const Text(
                                'Company',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(user.company!.name ?? ''),
                              if (user.company!.catchPhrase != null)
                                Text(
                                  '"${user.company!.catchPhrase}"',
                                  style: const TextStyle(
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                            ],
                          ],
                        ),
                      ),
                    ],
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
                  onPressed: () => ref.invalidate(fetchUsersProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Text('$label: '),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
