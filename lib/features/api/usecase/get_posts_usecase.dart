import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/repository/post_repository.dart';

class GetPostsUseCase {
  GetPostsUseCase({required this.repository});

  final PostRepository repository;

  Future<List<Post>> call() async {
    return repository.getPosts();
  }
}
