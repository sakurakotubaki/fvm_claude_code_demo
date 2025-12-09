import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/repository/post_repository.dart';
import 'package:fvm_claude_code_demo/features/api/usecase/get_post_usecase.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_post_usecase_test.mocks.dart';

@GenerateMocks([PostRepository])
void main() {
  late MockPostRepository mockRepository;
  late GetPostUseCase useCase;

  setUp(() {
    mockRepository = MockPostRepository();
    useCase = GetPostUseCase(repository: mockRepository);
  });

  group('GetPostUseCase', () {
    test('should call repository.getPost once with correct id and return Post',
        () async {
      // Arrange
      const testId = 1;
      const mockPost = Post(
        userId: 1,
        id: testId,
        title: 'Test Title',
        body: 'Test Body',
      );

      when(mockRepository.getPost(testId)).thenAnswer((_) async => mockPost);

      // Act
      final result = await useCase(testId);

      // Assert
      expect(result, isA<Post>());
      expect(result.id, testId);
      expect(result, mockPost);
      verify(mockRepository.getPost(testId)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should call repository with different id', () async {
      // Arrange
      const testId = 42;
      const mockPost = Post(
        userId: 5,
        id: testId,
        title: 'Another Title',
        body: 'Another Body',
      );

      when(mockRepository.getPost(testId)).thenAnswer((_) async => mockPost);

      // Act
      final result = await useCase(testId);

      // Assert
      expect(result.id, testId);
      expect(result.userId, 5);
      verify(mockRepository.getPost(testId)).called(1);
    });

    test('should propagate exception from repository', () async {
      // Arrange
      const testId = 999;
      when(mockRepository.getPost(testId))
          .thenThrow(Exception('Post not found'));

      // Act & Assert
      expect(() => useCase(testId), throwsA(isA<Exception>()));
      verify(mockRepository.getPost(testId)).called(1);
    });
  });
}
