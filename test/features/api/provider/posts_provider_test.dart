import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/provider/posts_provider.dart';
import 'package:fvm_claude_code_demo/features/api/usecase/get_post_usecase.dart';
import 'package:fvm_claude_code_demo/features/api/usecase/get_posts_usecase.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'posts_provider_test.mocks.dart';

@GenerateMocks([GetPostsUseCase, GetPostUseCase])
void main() {
  group('PostsProvider', () {
    test('should call GetPostsUseCase and return List<Post>', () async {
      // Arrange
      final mockGetPostsUseCase = MockGetPostsUseCase();
      final mockPosts = [
        const Post(userId: 1, id: 1, title: 'Title 1', body: 'Body 1'),
        const Post(userId: 2, id: 2, title: 'Title 2', body: 'Body 2'),
      ];

      when(mockGetPostsUseCase.call()).thenAnswer((_) async => mockPosts);

      final container = ProviderContainer(
        overrides: [
          getPostsUseCaseProvider.overrideWithValue(mockGetPostsUseCase),
        ],
      );
      addTearDown(container.dispose);

      // Act
      final result = await container.read(postsProvider.future);

      // Assert
      expect(result, isA<List<Post>>());
      expect(result.length, 2);
      expect(result, mockPosts);
      verify(mockGetPostsUseCase.call()).called(1);
    });

    test('should return AsyncError when GetPostsUseCase throws', () async {
      // Arrange
      final mockGetPostsUseCase = MockGetPostsUseCase();
      final testException = Exception('Network error');

      // Use thenAnswer with Future.error for async exceptions
      when(mockGetPostsUseCase.call())
          .thenAnswer((_) async => throw testException);

      final container = ProviderContainer(
        overrides: [
          getPostsUseCaseProvider.overrideWithValue(mockGetPostsUseCase),
        ],
      );
      addTearDown(container.dispose);

      // Act - Listen to the provider and wait for it to complete
      final subscription = container.listen(
        postsProvider,
        (_, __) {},
        fireImmediately: true,
      );

      // Wait for the async operation to complete
      await Future<void>.delayed(const Duration(milliseconds: 10));

      // Assert
      final state = container.read(postsProvider);
      expect(state.hasError, isTrue);
      expect(state.error, isA<Exception>());
      verify(mockGetPostsUseCase.call()).called(1);

      subscription.close();
    });
  });

  group('PostProvider', () {
    test('should call GetPostUseCase with correct id and return Post',
        () async {
      // Arrange
      final mockGetPostUseCase = MockGetPostUseCase();
      const testId = 1;
      const mockPost = Post(
        userId: 1,
        id: testId,
        title: 'Test Title',
        body: 'Test Body',
      );

      when(mockGetPostUseCase.call(testId)).thenAnswer((_) async => mockPost);

      final container = ProviderContainer(
        overrides: [
          getPostUseCaseProvider.overrideWithValue(mockGetPostUseCase),
        ],
      );
      addTearDown(container.dispose);

      // Act
      final result = await container.read(postProvider(id: testId).future);

      // Assert
      expect(result, isA<Post>());
      expect(result.id, testId);
      expect(result, mockPost);
      verify(mockGetPostUseCase.call(testId)).called(1);
    });

    test('should return AsyncError when GetPostUseCase throws', () async {
      // Arrange
      final mockGetPostUseCase = MockGetPostUseCase();
      const testId = 999;
      final testException = Exception('Post not found');

      // Use thenAnswer with Future.error for async exceptions
      when(mockGetPostUseCase.call(testId))
          .thenAnswer((_) async => throw testException);

      final container = ProviderContainer(
        overrides: [
          getPostUseCaseProvider.overrideWithValue(mockGetPostUseCase),
        ],
      );
      addTearDown(container.dispose);

      // Act - Listen to the provider and wait for it to complete
      final subscription = container.listen(
        postProvider(id: testId),
        (_, __) {},
        fireImmediately: true,
      );

      // Wait for the async operation to complete
      await Future<void>.delayed(const Duration(milliseconds: 10));

      // Assert
      final state = container.read(postProvider(id: testId));
      expect(state.hasError, isTrue);
      expect(state.error, isA<Exception>());
      verify(mockGetPostUseCase.call(testId)).called(1);

      subscription.close();
    });
  });
}
