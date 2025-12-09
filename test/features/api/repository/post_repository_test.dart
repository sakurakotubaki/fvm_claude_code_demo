import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/api/datasource/post_remote_data_source.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:fvm_claude_code_demo/features/api/repository/post_repository.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'post_repository_test.mocks.dart';

@GenerateMocks([PostRemoteDataSource])
void main() {
  late MockPostRemoteDataSource mockDataSource;
  late PostRepositoryImpl repository;

  setUp(() {
    mockDataSource = MockPostRemoteDataSource();
    repository = PostRepositoryImpl(remoteDataSource: mockDataSource);
  });

  group('PostRepository', () {
    group('getPosts', () {
      test('should call dataSource.getPosts once and return List<Post>',
          () async {
        // Arrange
        final mockPosts = [
          const Post(userId: 1, id: 1, title: 'Title 1', body: 'Body 1'),
          const Post(userId: 1, id: 2, title: 'Title 2', body: 'Body 2'),
        ];

        when(mockDataSource.getPosts()).thenAnswer((_) async => mockPosts);

        // Act
        final result = await repository.getPosts();

        // Assert
        expect(result, isA<List<Post>>());
        expect(result.length, 2);
        expect(result, mockPosts);
        verify(mockDataSource.getPosts()).called(1);
        verifyNoMoreInteractions(mockDataSource);
      });

      test('should propagate exception from dataSource', () async {
        // Arrange
        when(mockDataSource.getPosts()).thenThrow(Exception('Network error'));

        // Act & Assert
        expect(() => repository.getPosts(), throwsA(isA<Exception>()));
        verify(mockDataSource.getPosts()).called(1);
      });
    });

    group('getPost', () {
      test('should call dataSource.getPost once with correct id', () async {
        // Arrange
        const testId = 1;
        const mockPost = Post(
          userId: 1,
          id: testId,
          title: 'Test Title',
          body: 'Test Body',
        );

        when(mockDataSource.getPost(testId)).thenAnswer((_) async => mockPost);

        // Act
        final result = await repository.getPost(testId);

        // Assert
        expect(result, isA<Post>());
        expect(result, mockPost);
        verify(mockDataSource.getPost(testId)).called(1);
        verifyNoMoreInteractions(mockDataSource);
      });
    });
  });
}
