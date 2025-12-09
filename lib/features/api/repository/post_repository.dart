import 'package:fvm_claude_code_demo/features/api/datasource/post_remote_data_source.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';

abstract interface class PostRepository {
  Future<List<Post>> getPosts();
  Future<Post> getPost(int id);
}

class PostRepositoryImpl implements PostRepository {
  PostRepositoryImpl({required this.remoteDataSource});

  final PostRemoteDataSource remoteDataSource;

  @override
  Future<List<Post>> getPosts() async {
    return remoteDataSource.getPosts();
  }

  @override
  Future<Post> getPost(int id) async {
    return remoteDataSource.getPost(id);
  }
}
