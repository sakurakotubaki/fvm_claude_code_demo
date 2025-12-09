// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_post_request.freezed.dart';
part 'update_post_request.g.dart';

@Freezed()
abstract class UpdatePostRequest with _$UpdatePostRequest {
  const factory UpdatePostRequest({
    required int userId,
    required int id,
    required String title,
    required String body,
  }) = _UpdatePostRequest;
  
  factory UpdatePostRequest.fromJson(Map<String, Object?> json) => _$UpdatePostRequestFromJson(json);
}
