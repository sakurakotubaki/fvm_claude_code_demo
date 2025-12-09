import 'package:fvm_claude_code_demo/features/api/datasource/post_remote_data_source.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/provider/dio_provider.dart';
import 'package:fvm_claude_code_demo/features/api/repository/post_repository.dart';
import 'package:fvm_claude_code_demo/features/api/usecase/get_post_usecase.dart';
import 'package:fvm_claude_code_demo/features/api/usecase/get_posts_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'posts_provider.g.dart';

@riverpod
PostRemoteDataSource postRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return PostRemoteDataSourceImpl(dio: dio);
}

@riverpod
PostRepository postRepository(Ref ref) {
  final dataSource = ref.watch(postRemoteDataSourceProvider);
  return PostRepositoryImpl(remoteDataSource: dataSource);
}

@riverpod
GetPostsUseCase getPostsUseCase(Ref ref) {
  final repository = ref.watch(postRepositoryProvider);
  return GetPostsUseCase(repository: repository);
}

@riverpod
GetPostUseCase getPostUseCase(Ref ref) {
  final repository = ref.watch(postRepositoryProvider);
  return GetPostUseCase(repository: repository);
}

@riverpod
Future<List<Post>> posts(Ref ref) async {
  final useCase = ref.watch(getPostsUseCaseProvider);
  return useCase();
}

@riverpod
Future<Post> post(Ref ref, {required int id}) async {
  final useCase = ref.watch(getPostUseCaseProvider);
  return useCase(id);
}
