// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'clients/posts_client.dart';
import 'clients/users_client.dart';
import 'clients/comments_client.dart';

/// JSONPlaceholder API `v1.0.0`.
///
/// Free fake API for testing and prototyping.
class JsonPlaceholderClient {
  JsonPlaceholderClient(
    Dio dio, {
    String? baseUrl,
  })  : _dio = dio,
        _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => '1.0.0';

  PostsClient? _posts;
  UsersClient? _users;
  CommentsClient? _comments;

  PostsClient get posts => _posts ??= PostsClient(_dio, baseUrl: _baseUrl);

  UsersClient get users => _users ??= UsersClient(_dio, baseUrl: _baseUrl);

  CommentsClient get comments => _comments ??= CommentsClient(_dio, baseUrl: _baseUrl);
}
