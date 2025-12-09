import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/repository/post_repository.dart';

class GetPostUseCase {
  GetPostUseCase({required this.repository});

  final PostRepository repository;

  Future<Post> call(int id) async {
    return repository.getPost(id);
  }
}
