// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/create_post_request.dart';
import '../models/post.dart';
import '../models/update_post_request.dart';

part 'posts_client.g.dart';

@RestApi()
abstract class PostsClient {
  factory PostsClient(Dio dio, {String? baseUrl}) = _PostsClient;

  /// Get all posts
  @GET('/posts')
  Future<List<Post>> getPosts();

  /// Create a new post
  @POST('/posts')
  Future<Post> createPost({
    @Body() required CreatePostRequest body,
  });

  /// Get a post by ID
  @GET('/posts/{id}')
  Future<Post> getPost({
    @Path('id') required int id,
  });

  /// Update a post
  @PUT('/posts/{id}')
  Future<Post> updatePost({
    @Path('id') required int id,
    @Body() required UpdatePostRequest body,
  });

  /// Delete a post
  @DELETE('/posts/{id}')
  Future<void> deletePost({
    @Path('id') required int id,
  });
}
