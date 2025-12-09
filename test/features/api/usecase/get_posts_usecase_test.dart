import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/repository/post_repository.dart';
import 'package:fvm_claude_code_demo/features/api/usecase/get_posts_usecase.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_posts_usecase_test.mocks.dart';

@GenerateMocks([PostRepository])
void main() {
  late MockPostRepository mockRepository;
  late GetPostsUseCase useCase;

  setUp(() {
    mockRepository = MockPostRepository();
    useCase = GetPostsUseCase(repository: mockRepository);
  });

  group('GetPostsUseCase', () {
    test('should call repository.getPosts once and return Future<List<Post>>',
        () async {
      // Arrange
      final mockPosts = [
        const Post(userId: 1, id: 1, title: 'Title 1', body: 'Body 1'),
        const Post(userId: 2, id: 2, title: 'Title 2', body: 'Body 2'),
      ];

      when(mockRepository.getPosts()).thenAnswer((_) async => mockPosts);

      // Act
      final result = await useCase();

      // Assert
      expect(result, isA<List<Post>>());
      expect(result.length, 2);
      expect(result, mockPosts);
      verify(mockRepository.getPosts()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return empty list when repository returns empty', () async {
      // Arrange
      when(mockRepository.getPosts()).thenAnswer((_) async => []);

      // Act
      final result = await useCase();

      // Assert
      expect(result, isA<List<Post>>());
      expect(result.isEmpty, true);
      verify(mockRepository.getPosts()).called(1);
    });

    test('should propagate exception from repository', () async {
      // Arrange
      when(mockRepository.getPosts()).thenThrow(Exception('Repository error'));

      // Act & Assert
      expect(() => useCase(), throwsA(isA<Exception>()));
      verify(mockRepository.getPosts()).called(1);
    });
  });
}
