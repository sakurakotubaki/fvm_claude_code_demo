// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdatePostRequest _$UpdatePostRequestFromJson(Map<String, dynamic> json) =>
    _UpdatePostRequest(
      userId: (json['userId'] as num).toInt(),
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$UpdatePostRequestToJson(_UpdatePostRequest instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
    };
