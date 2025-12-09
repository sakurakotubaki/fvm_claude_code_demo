import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/api/datasource/post_remote_data_source.dart';
import 'package:fvm_claude_code_demo/features/api/model/post.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'post_remote_data_source_test.mocks.dart';

@GenerateMocks([Dio])
void main() {
  late MockDio mockDio;
  late PostRemoteDataSourceImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = PostRemoteDataSourceImpl(dio: mockDio);
  });

  group('PostRemoteDataSource', () {
    group('getPosts', () {
      test('should return List<Post> when API call is successful', () async {
        // Arrange
        final mockResponse = Response<List<dynamic>>(
          data: [
            {
              'userId': 1,
              'id': 1,
              'title': 'Test Title',
              'body': 'Test Body',
            },
            {
              'userId': 1,
              'id': 2,
              'title': 'Test Title 2',
              'body': 'Test Body 2',
            },
          ],
          statusCode: 200,
          requestOptions: RequestOptions(path: '/posts'),
        );

        when(mockDio.get<List<dynamic>>('/posts'))
            .thenAnswer((_) async => mockResponse);

        // Act
        final result = await dataSource.getPosts();

        // Assert
        expect(result, isA<List<Post>>());
        expect(result.length, 2);
        expect(result[0].id, 1);
        expect(result[0].title, 'Test Title');
        verify(mockDio.get<List<dynamic>>('/posts')).called(1);
      });

      test('should return empty list when API returns null', () async {
        // Arrange
        final mockResponse = Response<List<dynamic>>(
          data: null,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/posts'),
        );

        when(mockDio.get<List<dynamic>>('/posts'))
            .thenAnswer((_) async => mockResponse);

        // Act
        final result = await dataSource.getPosts();

        // Assert
        expect(result, isA<List<Post>>());
        expect(result.isEmpty, true);
        verify(mockDio.get<List<dynamic>>('/posts')).called(1);
      });

      test('should throw exception when API call fails', () async {
        // Arrange
        when(mockDio.get<List<dynamic>>('/posts'))
            .thenThrow(DioException(requestOptions: RequestOptions()));

        // Act & Assert
        expect(() => dataSource.getPosts(), throwsA(isA<DioException>()));
        verify(mockDio.get<List<dynamic>>('/posts')).called(1);
      });
    });

    group('getPost', () {
      test('should return Post when API call is successful', () async {
        // Arrange
        const testId = 1;
        final mockResponse = Response<Map<String, dynamic>>(
          data: {
            'userId': 1,
            'id': testId,
            'title': 'Test Title',
            'body': 'Test Body',
          },
          statusCode: 200,
          requestOptions: RequestOptions(path: '/posts/$testId'),
        );

        when(mockDio.get<Map<String, dynamic>>('/posts/$testId'))
            .thenAnswer((_) async => mockResponse);

        // Act
        final result = await dataSource.getPost(testId);

        // Assert
        expect(result, isA<Post>());
        expect(result.id, testId);
        expect(result.title, 'Test Title');
        verify(mockDio.get<Map<String, dynamic>>('/posts/$testId')).called(1);
      });
    });
  });
}
