// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Dio instance for JSONPlaceholder API

@ProviderFor(apiDio)
const apiDioProvider = ApiDioProvider._();

/// Dio instance for JSONPlaceholder API

final class ApiDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio instance for JSONPlaceholder API
  const ApiDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return apiDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$apiDioHash() => r'9e3c180bf3436df1586f342230518e82e153a51b';

/// Posts Client Provider

@ProviderFor(postsClient)
const postsClientProvider = PostsClientProvider._();

/// Posts Client Provider

final class PostsClientProvider
    extends $FunctionalProvider<PostsClient, PostsClient, PostsClient>
    with $Provider<PostsClient> {
  /// Posts Client Provider
  const PostsClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postsClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postsClientHash();

  @$internal
  @override
  $ProviderElement<PostsClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PostsClient create(Ref ref) {
    return postsClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PostsClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PostsClient>(value),
    );
  }
}

String _$postsClientHash() => r'0da61d78e414e5cf4f96aca677471c779d29a402';

/// Users Client Provider

@ProviderFor(usersClient)
const usersClientProvider = UsersClientProvider._();

/// Users Client Provider

final class UsersClientProvider
    extends $FunctionalProvider<UsersClient, UsersClient, UsersClient>
    with $Provider<UsersClient> {
  /// Users Client Provider
  const UsersClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersClientHash();

  @$internal
  @override
  $ProviderElement<UsersClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UsersClient create(Ref ref) {
    return usersClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UsersClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UsersClient>(value),
    );
  }
}

String _$usersClientHash() => r'9573715ae319b4eda20fdc92f1c524001b5ddbfe';

/// Comments Client Provider

@ProviderFor(commentsClient)
const commentsClientProvider = CommentsClientProvider._();

/// Comments Client Provider

final class CommentsClientProvider
    extends $FunctionalProvider<CommentsClient, CommentsClient, CommentsClient>
    with $Provider<CommentsClient> {
  /// Comments Client Provider
  const CommentsClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commentsClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commentsClientHash();

  @$internal
  @override
  $ProviderElement<CommentsClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CommentsClient create(Ref ref) {
    return commentsClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommentsClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommentsClient>(value),
    );
  }
}

String _$commentsClientHash() => r'bf41a44ac31c949aae20582dd6c7a2946a4dc934';

/// Fetch all posts

@ProviderFor(fetchPosts)
const fetchPostsProvider = FetchPostsProvider._();

/// Fetch all posts

final class FetchPostsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Post>>,
          List<Post>,
          FutureOr<List<Post>>
        >
    with $FutureModifier<List<Post>>, $FutureProvider<List<Post>> {
  /// Fetch all posts
  const FetchPostsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchPostsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchPostsHash();

  @$internal
  @override
  $FutureProviderElement<List<Post>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Post>> create(Ref ref) {
    return fetchPosts(ref);
  }
}

String _$fetchPostsHash() => r'15b4c6d2f98a332a1313ddbaefa6d2ab8d68f044';

/// Fetch a single post by ID

@ProviderFor(fetchPost)
const fetchPostProvider = FetchPostFamily._();

/// Fetch a single post by ID

final class FetchPostProvider
    extends $FunctionalProvider<AsyncValue<Post>, Post, FutureOr<Post>>
    with $FutureModifier<Post>, $FutureProvider<Post> {
  /// Fetch a single post by ID
  const FetchPostProvider._({
    required FetchPostFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'fetchPostProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchPostHash();

  @override
  String toString() {
    return r'fetchPostProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Post> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Post> create(Ref ref) {
    final argument = this.argument as int;
    return fetchPost(ref, id: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchPostProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchPostHash() => r'aaa6521e7fe2cc604ff8d97cc9ef25a23f39ee18';

/// Fetch a single post by ID

final class FetchPostFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Post>, int> {
  const FetchPostFamily._()
    : super(
        retry: null,
        name: r'fetchPostProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Fetch a single post by ID

  FetchPostProvider call({required int id}) =>
      FetchPostProvider._(argument: id, from: this);

  @override
  String toString() => r'fetchPostProvider';
}

/// Fetch all users

@ProviderFor(fetchUsers)
const fetchUsersProvider = FetchUsersProvider._();

/// Fetch all users

final class FetchUsersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<User>>,
          List<User>,
          FutureOr<List<User>>
        >
    with $FutureModifier<List<User>>, $FutureProvider<List<User>> {
  /// Fetch all users
  const FetchUsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchUsersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchUsersHash();

  @$internal
  @override
  $FutureProviderElement<List<User>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<User>> create(Ref ref) {
    return fetchUsers(ref);
  }
}

String _$fetchUsersHash() => r'd9d31af48b5b0ae4cb56319001f5477eacf0106c';

/// Fetch a single user by ID

@ProviderFor(fetchUser)
const fetchUserProvider = FetchUserFamily._();

/// Fetch a single user by ID

final class FetchUserProvider
    extends $FunctionalProvider<AsyncValue<User>, User, FutureOr<User>>
    with $FutureModifier<User>, $FutureProvider<User> {
  /// Fetch a single user by ID
  const FetchUserProvider._({
    required FetchUserFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'fetchUserProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchUserHash();

  @override
  String toString() {
    return r'fetchUserProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<User> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User> create(Ref ref) {
    final argument = this.argument as int;
    return fetchUser(ref, id: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchUserProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchUserHash() => r'eec74a5457d23082de7e4fe3acbe6342e5bc0dd3';

/// Fetch a single user by ID

final class FetchUserFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<User>, int> {
  const FetchUserFamily._()
    : super(
        retry: null,
        name: r'fetchUserProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Fetch a single user by ID

  FetchUserProvider call({required int id}) =>
      FetchUserProvider._(argument: id, from: this);

  @override
  String toString() => r'fetchUserProvider';
}

/// Fetch comments (optionally filtered by postId)

@ProviderFor(fetchComments)
const fetchCommentsProvider = FetchCommentsFamily._();

/// Fetch comments (optionally filtered by postId)

final class FetchCommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Comment>>,
          List<Comment>,
          FutureOr<List<Comment>>
        >
    with $FutureModifier<List<Comment>>, $FutureProvider<List<Comment>> {
  /// Fetch comments (optionally filtered by postId)
  const FetchCommentsProvider._({
    required FetchCommentsFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'fetchCommentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchCommentsHash();

  @override
  String toString() {
    return r'fetchCommentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Comment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Comment>> create(Ref ref) {
    final argument = this.argument as int?;
    return fetchComments(ref, postId: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchCommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchCommentsHash() => r'b2360d78d4bb2804d1e37c59ab0005df2c064365';

/// Fetch comments (optionally filtered by postId)

final class FetchCommentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Comment>>, int?> {
  const FetchCommentsFamily._()
    : super(
        retry: null,
        name: r'fetchCommentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Fetch comments (optionally filtered by postId)

  FetchCommentsProvider call({int? postId}) =>
      FetchCommentsProvider._(argument: postId, from: this);

  @override
  String toString() => r'fetchCommentsProvider';
}
