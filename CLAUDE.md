# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application using FVM (Flutter Version Manager) for version management.

## Development Setup

This project uses FVM to manage Flutter SDK versions. The pinned version is Flutter 3.38.1.

All Flutter commands should be prefixed with `fvm`:

```bash
fvm flutter pub get     # Install dependencies
fvm flutter run         # Run the app
fvm flutter build apk   # Build Android APK
fvm flutter build ios   # Build iOS
```

## Common Commands

```bash
fvm flutter analyze                    # Run static analysis (uses flutter_lints)
fvm flutter test                       # Run all tests
fvm flutter test test/widget_test.dart # Run a specific test file
```

## Project Structure

- `lib/` - Application source code, entry point is `main.dart`
- `test/` - Test files
- `android/` - Android platform-specific code
- `ios/` - iOS platform-specific code

## SDK Requirements

- Dart SDK: ^3.10.0
- Flutter: 3.38.1 (managed via FVM)

新しいRiverpodのRefについてですが、引数にはRefと書くだけで良くなりました。

⭕️これが正しい

```dart
@riverpod
Future<String> boredSuggestion(Ref ref) async {
  final response = await http.get(
    Uri.https('boredapi.com', '/api/activity'),
  );
  final json = jsonDecode(response.body);
  return json['activity']! as String;
}
```

❌これは間違い。もう古いコードです。

```dart
@riverpod
Future<String> boredSuggestion(BoredSuggestionRef ref) async {
  final response = await http.get(
    Uri.https('boredapi.com', '/api/activity'),
  );
  final json = jsonDecode(response.body);
  return json['activity']! as String;
}
```

freezed3.0.0から`abstract`修飾子が必要になったのでつける。書き方の例は以下のようにする。

```dart
@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    required String name,
    required String email,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

.whenは非推奨なので使用しないでください。switchが推奨です。

```dart
// body: todosAsync.when(
      //   data: (todos) => ListView.builder(
      //     itemCount: todos.length,
      //     itemBuilder: (context, index) {
      //       final todo = todos[index];
      //       return ListTile(
      //         title: Text(todo.description),
      //         leading: Checkbox(
      //           value: todo.completed,
      //           onChanged: (value) {
      //             ref.read(todosProvider.notifier).toggle(todo.id);
      //           },
      //         ),
      //         trailing: IconButton(
      //           icon: const Icon(Icons.delete),
      //           onPressed: () {
      //             ref.read(todosProvider.notifier).remove(todo.id);
      //           },
      //         ),
      //       );
      //     },
      //   ),
      //   loading: () => const Center(child: CircularProgressIndicator()),
      //   error: (error, stack) => Center(child: Text('Error: $error')),
      // ),
```