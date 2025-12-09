import 'package:dio/dio.dart';
import 'package:fvm_claude_code_demo/api/generated/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_provider.g.dart';

/// Dio instance for JSONPlaceholder API
@riverpod
Dio apiDio(Ref ref) {
  return Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );
}

/// Posts Client Provider
@riverpod
PostsClient postsClient(Ref ref) {
  final dio = ref.watch(apiDioProvider);
  return PostsClient(dio);
}

/// Users Client Provider
@riverpod
UsersClient usersClient(Ref ref) {
  final dio = ref.watch(apiDioProvider);
  return UsersClient(dio);
}

/// Comments Client Provider
@riverpod
CommentsClient commentsClient(Ref ref) {
  final dio = ref.watch(apiDioProvider);
  return CommentsClient(dio);
}

/// Fetch all posts
@riverpod
Future<List<Post>> fetchPosts(Ref ref) async {
  final client = ref.watch(postsClientProvider);
  return client.getPosts();
}

/// Fetch a single post by ID
@riverpod
Future<Post> fetchPost(Ref ref, {required int id}) async {
  final client = ref.watch(postsClientProvider);
  return client.getPost(id: id);
}

/// Fetch all users
@riverpod
Future<List<User>> fetchUsers(Ref ref) async {
  final client = ref.watch(usersClientProvider);
  return client.getUsers();
}

/// Fetch a single user by ID
@riverpod
Future<User> fetchUser(Ref ref, {required int id}) async {
  final client = ref.watch(usersClientProvider);
  return client.getUser(id: id);
}

/// Fetch comments (optionally filtered by postId)
@riverpod
Future<List<Comment>> fetchComments(Ref ref, {int? postId}) async {
  final client = ref.watch(commentsClientProvider);
  return client.getComments(postId: postId);
}
