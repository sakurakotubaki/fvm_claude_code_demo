// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_post_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdatePostRequest {

 int get userId; int get id; String get title; String get body;
/// Create a copy of UpdatePostRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePostRequestCopyWith<UpdatePostRequest> get copyWith => _$UpdatePostRequestCopyWithImpl<UpdatePostRequest>(this as UpdatePostRequest, _$identity);

  /// Serializes this UpdatePostRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePostRequest&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,id,title,body);

@override
String toString() {
  return 'UpdatePostRequest(userId: $userId, id: $id, title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class $UpdatePostRequestCopyWith<$Res>  {
  factory $UpdatePostRequestCopyWith(UpdatePostRequest value, $Res Function(UpdatePostRequest) _then) = _$UpdatePostRequestCopyWithImpl;
@useResult
$Res call({
 int userId, int id, String title, String body
});




}
/// @nodoc
class _$UpdatePostRequestCopyWithImpl<$Res>
    implements $UpdatePostRequestCopyWith<$Res> {
  _$UpdatePostRequestCopyWithImpl(this._self, this._then);

  final UpdatePostRequest _self;
  final $Res Function(UpdatePostRequest) _then;

/// Create a copy of UpdatePostRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? id = null,Object? title = null,Object? body = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdatePostRequest].
extension UpdatePostRequestPatterns on UpdatePostRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatePostRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatePostRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatePostRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdatePostRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatePostRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatePostRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  int id,  String title,  String body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatePostRequest() when $default != null:
return $default(_that.userId,_that.id,_that.title,_that.body);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  int id,  String title,  String body)  $default,) {final _that = this;
switch (_that) {
case _UpdatePostRequest():
return $default(_that.userId,_that.id,_that.title,_that.body);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  int id,  String title,  String body)?  $default,) {final _that = this;
switch (_that) {
case _UpdatePostRequest() when $default != null:
return $default(_that.userId,_that.id,_that.title,_that.body);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatePostRequest implements UpdatePostRequest {
  const _UpdatePostRequest({required this.userId, required this.id, required this.title, required this.body});
  factory _UpdatePostRequest.fromJson(Map<String, dynamic> json) => _$UpdatePostRequestFromJson(json);

@override final  int userId;
@override final  int id;
@override final  String title;
@override final  String body;

/// Create a copy of UpdatePostRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePostRequestCopyWith<_UpdatePostRequest> get copyWith => __$UpdatePostRequestCopyWithImpl<_UpdatePostRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePostRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePostRequest&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,id,title,body);

@override
String toString() {
  return 'UpdatePostRequest(userId: $userId, id: $id, title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class _$UpdatePostRequestCopyWith<$Res> implements $UpdatePostRequestCopyWith<$Res> {
  factory _$UpdatePostRequestCopyWith(_UpdatePostRequest value, $Res Function(_UpdatePostRequest) _then) = __$UpdatePostRequestCopyWithImpl;
@override @useResult
$Res call({
 int userId, int id, String title, String body
});




}
/// @nodoc
class __$UpdatePostRequestCopyWithImpl<$Res>
    implements _$UpdatePostRequestCopyWith<$Res> {
  __$UpdatePostRequestCopyWithImpl(this._self, this._then);

  final _UpdatePostRequest _self;
  final $Res Function(_UpdatePostRequest) _then;

/// Create a copy of UpdatePostRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? id = null,Object? title = null,Object? body = null,}) {
  return _then(_UpdatePostRequest(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
