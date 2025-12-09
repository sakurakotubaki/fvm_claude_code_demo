import 'package:dio/dio.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';

abstract interface class PostRemoteDataSource {
  Future<List<Post>> getPosts();
  Future<Post> getPost(int id);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  PostRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<Post>> getPosts() async {
    final response = await dio.get<List<dynamic>>('/posts');
    final data = response.data ?? [];
    return data.map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<Post> getPost(int id) async {
    final response = await dio.get<Map<String, dynamic>>('/posts/$id');
    return Post.fromJson(response.data!);
  }
}
