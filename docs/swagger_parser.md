# swagger_parser 使い方ガイド

## 概要

`swagger_parser` は、OpenAPI (Swagger) 仕様ファイルから Dart/Flutter 用の REST クライアントとデータクラスを自動生成するパッケージです。

### 主な特徴

- OpenAPI v2, v3.0, v3.1 対応
- JSON / YAML 形式のスキーマをサポート
- 複数のシリアライザ選択: `json_serializable`, `freezed`, `dart_mappable`
- Retrofit クライアント生成
- Freezed v3.0.0 の `abstract class` 構文対応

## 仕組み

```
┌─────────────────────┐
│  OpenAPI Spec       │  (YAML/JSON)
│  schemes/*.yaml     │
└─────────┬───────────┘
          │
          ▼
┌─────────────────────┐
│  swagger_parser     │  dart run swagger_parser
│  (コード生成)        │
└─────────┬───────────┘
          │
          ▼
┌─────────────────────┐
│  Generated Code     │
│  - Models (Freezed) │  lib/api/generated/models/*.dart
│  - Clients (Retrofit)│  lib/api/generated/clients/*.dart
└─────────┬───────────┘
          │
          ▼
┌─────────────────────┐
│  build_runner       │  fvm flutter pub run build_runner build
│  (追加生成)          │
└─────────┬───────────┘
          │
          ▼
┌─────────────────────┐
│  Final Generated    │
│  - *.freezed.dart   │  Freezed生成コード
│  - *.g.dart         │  JSON serialization + Retrofit実装
└─────────────────────┘
```

## セットアップ

### 1. 依存関係の追加

```yaml
# pubspec.yaml
dependencies:
  dio: ^5.9.0
  retrofit: ^4.9.1
  freezed_annotation: ^3.1.0
  json_annotation: ^4.9.0

dev_dependencies:
  build_runner: ^2.10.4
  swagger_parser: ^1.37.0
  retrofit_generator: ^10.2.0
  freezed: ^3.2.3
  json_serializable: ^6.11.2
```

### 2. OpenAPI スキーマファイルの作成

`schemes/` ディレクトリに OpenAPI 仕様ファイルを配置:

```yaml
# schemes/api.yaml
openapi: 3.0.3
info:
  title: My API
  version: 1.0.0
servers:
  - url: https://api.example.com
paths:
  /users:
    get:
      operationId: getUsers
      responses:
        '200':
          description: Success
          content:
            application/json:
              schema:
                type: array
                items:
                  $ref: '#/components/schemas/User'
components:
  schemas:
    User:
      type: object
      required:
        - id
        - name
      properties:
        id:
          type: integer
        name:
          type: string
```

### 3. swagger_parser.yaml の設定

プロジェクトルートに `swagger_parser.yaml` を作成:

```yaml
swagger_parser:
  # OpenAPI スキーマファイルのパス
  schema_path: schemes/api.yaml

  # 生成先ディレクトリ
  output_directory: lib/api/generated

  # 言語 (dart / kotlin)
  language: dart

  # シリアライザ (json_serializable / freezed / dart_mappable)
  json_serializer: freezed

  # Freezed v3.0.0 対応 (abstract class を使用)
  use_freezed3: true

  # ルートクライアント生成
  root_client: true
  root_client_name: ApiClient

  # エクスポートファイル生成
  export_file: true

  # クライアントをフォルダに分割
  put_clients_in_folder: true
  clients_folder: clients
```

### 4. build.yaml の設定

生成順序を制御:

```yaml
# build.yaml
global_options:
  freezed:
    runs_before:
      - json_serializable
  json_serializable:
    runs_before:
      - retrofit_generator
```

## コード生成の実行

### Step 1: swagger_parser でコード生成

```bash
dart run swagger_parser
```

出力例:
```
Generate...
> api v1.0.0:
    3 rest clients, 8 requests, 8 data classes.
    13 files with 314 lines of code.
    Success (0.012 seconds)
```

### Step 2: build_runner で追加生成

```bash
fvm flutter pub run build_runner build --delete-conflicting-outputs
```

## 生成されるファイル構造

```
lib/api/generated/
├── clients/
│   ├── posts_client.dart         # Retrofit クライアント (抽象クラス)
│   ├── posts_client.g.dart       # Retrofit 実装 (自動生成)
│   ├── users_client.dart
│   └── users_client.g.dart
├── models/
│   ├── post.dart                 # Freezed モデル
│   ├── post.freezed.dart         # Freezed 生成コード
│   ├── post.g.dart               # JSON serialization
│   ├── user.dart
│   ├── user.freezed.dart
│   └── user.g.dart
├── api_client.dart               # ルートクライアント
└── export.dart                   # 全エクスポート
```

## 生成されるコード例

### モデル (Freezed v3.0.0)

```dart
// lib/api/generated/models/post.dart
@Freezed()
abstract class Post with _$Post {
  const factory Post({
    required int userId,
    required int id,
    required String title,
    required String body,
  }) = _Post;

  factory Post.fromJson(Map<String, Object?> json) => _$PostFromJson(json);
}
```

### クライアント (Retrofit)

```dart
// lib/api/generated/clients/posts_client.dart
@RestApi()
abstract class PostsClient {
  factory PostsClient(Dio dio, {String? baseUrl}) = _PostsClient;

  @GET('/posts')
  Future<List<Post>> getPosts();

  @GET('/posts/{id}')
  Future<Post> getPost({@Path('id') required int id});

  @POST('/posts')
  Future<Post> createPost({@Body() required CreatePostRequest body});
}
```

## Riverpod との統合

```dart
// lib/api/provider/api_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_provider.g.dart';

@riverpod
Dio apiDio(Ref ref) {
  return Dio(BaseOptions(baseUrl: 'https://api.example.com'));
}

@riverpod
PostsClient postsClient(Ref ref) {
  return PostsClient(ref.watch(apiDioProvider));
}

@riverpod
Future<List<Post>> fetchPosts(Ref ref) async {
  final client = ref.watch(postsClientProvider);
  return client.getPosts();
}
```

## UI での使用

```dart
class PostsPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsAsync = ref.watch(fetchPostsProvider);

    return switch (postsAsync) {
      AsyncData(:final value) => ListView.builder(
        itemCount: value.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(value[index].title),
        ),
      ),
      AsyncError(:final error) => Text('Error: $error'),
      _ => const CircularProgressIndicator(),
    };
  }
}
```

## 設定オプション一覧

| オプション | 説明 | デフォルト |
|-----------|------|-----------|
| `schema_path` | OpenAPI スキーマファイルパス | 必須 |
| `output_directory` | 出力ディレクトリ | `lib/api` |
| `language` | 言語 (dart/kotlin) | `dart` |
| `json_serializer` | シリアライザ | `json_serializable` |
| `use_freezed3` | Freezed v3.0.0 対応 | `false` |
| `root_client` | ルートクライアント生成 | `false` |
| `root_client_name` | ルートクライアント名 | `RestClient` |
| `export_file` | エクスポートファイル生成 | `false` |
| `put_clients_in_folder` | クライアントをフォルダ分割 | `false` |
| `clients_folder` | クライアントフォルダ名 | `clients` |
| `squish_clients` | 1タグ1クライアント | `false` |

## コマンドラインオプション

```bash
# スキーマパスを指定
dart run swagger_parser --schema_path schemes/api.yaml

# 出力先を指定
dart run swagger_parser --output_directory lib/api/generated

# シリアライザを指定
dart run swagger_parser --json_serializer freezed
```

## トラブルシューティング

### Freezed v3.0.0 で `abstract class` が生成されない

`swagger_parser.yaml` に `use_freezed3: true` を追加:

```yaml
swagger_parser:
  json_serializer: freezed
  use_freezed3: true  # これを追加
```

### 依存関係の競合

`openapi_generator` と `json_serializable` は `source_gen` のバージョン競合があります。
代わりに `swagger_parser` を使用してください。

### build_runner エラー

```bash
# キャッシュをクリアして再生成
fvm flutter pub run build_runner clean
fvm flutter pub run build_runner build --delete-conflicting-outputs
```

## 参考リンク

- [swagger_parser (pub.dev)](https://pub.dev/packages/swagger_parser)
- [retrofit (pub.dev)](https://pub.dev/packages/retrofit)
- [freezed (pub.dev)](https://pub.dev/packages/freezed)
- [OpenAPI Specification](https://swagger.io/specification/)
