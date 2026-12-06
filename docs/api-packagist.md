# S2J Package Dashboard - Packagist API 仕様

## 概要 `{@api-packagist:s-h001}`

本ドキュメントは、S2J Package Dashboard の初期設計における、Packagist API との連携を定義します。

Packagist API の仕様変更、実 API 検証、パフォーマンス検証、セキュリティ・レビュー等により変更される可能性があります。

API 仕様に重大な変更が発生した場合は、ドメイン・モデル、ストレージ、統計および UI への影響を確認します。

## 目的 `{@api-packagist:s-h002}`

本ドキュメントでは、S2J Package Dashboard が Composer パッケージ・リポジトリ「Packagist.org」の API を利用する際の仕様を定義します。

Packagist API 自体の仕様変更については、[Packagist.org > API ドキュメント](https://packagist.org/apidoc) を正本とします。

## 非目的 `{@api-packagist:s-h003}`

本仕様は、Packagist 公式 API を再定義すること、パスワード認証を導入すること、非公開 Packagist を初期対象とすることを目的としません。

## 責務 `{@api-packagist:s-h004}`

本アプリケーションが使う Packagist エンドポイント、リクエスト/レスポンスの扱い、データ転送オブジェクト (DTO) /マッピング、エラー、レート制限、認証ヘッダー方針を定義します。

## 非責務 `{@api-packagist:s-h005}`

ドメイン型 / `ApplicationError` は [`models_spec.md`](./models_spec.md)、エラー境界は [`architecture.md`](./architecture.md)、キャッシュの有効期限 (TTL) は [`cache_spec.md`](./cache_spec.md)、クレデンシャル (資格情報) 保存は [`authentication_spec.md`](./authentication_spec.md) を正本とします。

## データソース `{@api-packagist:s-h006}`

下記は、主要なデータソースです。Packagist.org の API は、下記のとおりです。Packagist は、Composer の主要な公開パッケージ・リポジトリであり、公開 PHP パッケージを集約しています。

* 検索 API
* パッケージ API
* Composer メタデータ API
* ダウンロード統計 API
* パッケージ更新 API
* 統計 API
* セキュリティ告知 API

## API ベース URL `{@api-packagist:s-api-url}`

用途に応じて、両者を使い分けます。

### Packagist API `{@api-packagist:s-packagist-api}`

`https://packagist.org/`

### Composer メタデータのリポジトリ `{@api-packagist:s-composer}`

`https://repo.packagist.org/`

## 認証の方針 `{@api-packagist:s-h010}`

どの操作が匿名でよいかは [`authentication_spec.md`](./authentication_spec.md) を正本とします。
本仕様は、「公開パッケージ情報を匿名 API で取得し、認証は必要機能に限る」ことのみを定めます。

## 認証レベル `{@api-packagist:s-h011}`

Packagist API の操作は、匿名/`SAFE` Token/`MAIN` Token の3種類に分類します。どのエンドポイントが匿名/SAFE/MAIN かは [エンドポイントの概要](#エンドポイントの概要) を正本とします。
初期バージョンでは `MAIN` Token を必要とする機能を実装しません。

### 匿名 `{@api-packagist:s-h012}`

公開情報を取得します。対象は [エンドポイントの概要](#エンドポイントの概要) の匿名行を正本とします。

### SAFE Token `{@api-packagist:s-safe-token}`

SAFE 操作に使用します。対象は [エンドポイントの概要](#エンドポイントの概要) の SAFE 行です。

### MAIN Token `{@api-packagist:s-main-token}`

UNSAFE 操作に使用します。対象は [エンドポイントの概要](#エンドポイントの概要) の MAIN 行です。

## パスワードの方針 `{@api-packagist:s-h015}`

Packagist パスワードを、S2J Package Dashboard に保存しません。

Packagist アカウントとの接続が必要な場合は、Packagist API Token を利用します。

クレデンシャル (資格情報) の保存については、下記を正本とします。

* [authentication_spec.md](./authentication_spec.md)
* [architecture.md](./architecture.md)

## パッケージ検索 API `{@api-packagist:s-api}`

### 目的 `{@api-packagist:s-h017}`

パッケージ検索 API は、ユーザーがパッケージを検索するために使用します。画面の実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-04を正本とします。

### エンドポイント `{@api-packagist:s-h018}`

`GET https://packagist.org/search.json`

### クエリー・パラメータ `{@api-packagist:s-h019}`

下記は、主なクエリー・パラメータです。

* `q`
* `tags`
* `type`
* `per_page`
* `page`

#### `q` `{@api-packagist:s-q}`

下記の例は、パッケージ名等による検索文字列です。

`?q=monolog`

#### `tags` `{@api-packagist:s-tags}`

下記の例は、タグによる検索です。

`?tags=psr-3`

#### `type` `{@api-packagist:s-type}`

下記の例は、パッケージタイプによる検索です。

`?type=symfony-bundle`

#### `per_page` `{@api-packagist:s-perpage}`

1ページあたりの結果数です。

#### `page` `{@api-packagist:s-page}`

ページ番号です。

### 複合検索 `{@api-packagist:s-h025}`

下記のように、複数の条件を組み合わせて検索できます。

`/search.json?q=monolog&type=library`

### レスポンス `{@api-packagist:s-h026}`

概念上、下記の構造を持ちます。

```json
{
  "results": [
    {
      "name": "vendor/package",
      "description": "...",
      "url": "https://packagist.org/packages/vendor/package",
      "repository": "https://github.com/vendor/package",
      "downloads": 123456,
      "favers": 123
    }
  ],
  "total": 123,
  "next": "..."
}
```

### ドメイン・マッピング `{@api-packagist:s-h027}`

検索レスポンスを、直接 `Package` にマッピングしません。検索結果は、パッケージ詳細より情報量が少ないため、`Package` ドメイン・モデルとは別モデルとして扱います。

変換は `SearchResponse` → `PackageSearchResultDTO` → `PackageSearchResult` → UI モデルです。

## 人気のパッケージ API `{@api-packagist:s-api-2}`

### 目的 `{@api-packagist:s-h029}`

人気のパッケージを取得します。

### エンドポイント `{@api-packagist:s-h030}`

`GET https://packagist.org/explore/popular.json`

### パラメータ `{@api-packagist:s-h031}`

* `per_page`
* `page`

Packagist では、人気のパッケージは、直近1週間のダウンロードを基準として並べる仕様であり、累積ダウンロードだけを基準としません。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

### ユースケース `{@api-packagist:s-h032}`

初期バージョンでは、必須機能としません。

将来的に、下記に利用します。

* 探索
* 人気のパッケージ
* トレンド・パッケージ

## パッケージ・リスト API `{@api-packagist:s-api-3}`

### 目的 `{@api-packagist:s-h034}`

パッケージ名リストを取得します。

### エンドポイント `{@api-packagist:s-h035}`

`GET https://packagist.org/packages/list.json`

### パラメータ `{@api-packagist:s-h036}`

* `vendor`
* `type`
* `fields[]`

### ユースケース `{@api-packagist:s-h037}`

パッケージ・エクスプローラーや Vendor エクスプローラー等で利用します。

ただし、全パッケージ・リストを取得して、ローカル・データベースに保持することを、初期仕様とはしません。

## パッケージ情報 API `{@api-packagist:s-api-4}`

### 目的 `{@api-packagist:s-h039}`

パッケージの詳細情報を取得します。

### エンドポイント `{@api-packagist:s-h040}`

`GET https://packagist.org/packages/{vendor}/{package}.json`

例:

`https://packagist.org/packages/monolog/monolog.json`

### レスポンス `{@api-packagist:s-h041}`

Packagist の JSON API では、パッケージ・メタデータに加え、メンテナー、ダウンロード数、依存関係、等を含む情報を取得できます。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

下記は、概念構造です。

```json
{
  "package": {
    "name": "vendor/package",
    "description": "...",
    "time": "...",
    "maintainers": [],
    "versions": [],
    "type": "library",
    "repository": "...",
    "downloads": {
      "total": 0,
      "monthly": 0,
      "daily": 0
    },
    "favers": 0
  }
}
```

## Composer メタデータ API `{@api-packagist:s-composer-api}`

Packagist は、Composer メタデータを「推奨される方法」としており、静的ファイルとして提供されるため、効率がよいです。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

### 目的 `{@api-packagist:s-h043}`

パッケージ・メタデータを効率的に取得する場合は、Composer v2メタデータを利用します。

### エンドポイント `{@api-packagist:s-h044}`

* タグ付きリリース: `GET https://repo.packagist.org/p2/{vendor}/{package}.json`
* 開発ブランチ: `GET https://repo.packagist.org/p2/{vendor}/{package}~dev.json`

### 選択方針 `{@api-packagist:s-h045}`

パッケージ・メタデータだけが必要な場合は、Composer メタデータ API を優先します。下記のような情報が必要な場合は、パッケージ API を利用します。

* メンテナー
* ダウンロード統計
* GitHub 情報
* 依存関係等、メタデータ以外の情報

## メタデータのキャッシュ `{@api-packagist:s-h046}`

Composer メタデータ API では、`Last-Modified`/`If-Modified-Since` を利用できます。

S2J Package Dashboard では、可能な場合、これを利用します。ローカル・キャッシュが `If-Modified-Since` を送り、Packagist は「304: 変更なし」、または「200: 更新済み」を返します。

## パッケージ API キャッシュ `{@api-packagist:s-api-5}`

パッケージ API は、Packagist 側で動的生成され、レスポンスが12時間キャッシュされます。したがって、S2J Package Dashboard 側でも過剰なリクエストを避けます。パッケージ詳細を表示するたびに、必ず API にリクエストする設計としません。

クライアント TTL は、この12時間を超えません。Composer メタデータの鮮度とは別です。Composer メタデータは、[メタデータのキャッシュ](#メタデータのキャッシュ) を正本とします。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

## ダウンロード統計 API `{@api-packagist:s-api-6}`

### エンドポイント `{@api-packagist:s-h049}`

`GET https://packagist.org/packages/{vendor}/{package}/stats.json`

### レスポンス `{@api-packagist:s-h050}`

下記は、概念構造です。

```json
{
  "downloads": {
    "total": 100,
    "monthly": 10,
    "daily": 1
  },
  "versions": [
    "1.0.0",
    "1.1.0"
  ],
  "date": "2026-08-01"
}
```

### ユースケース `{@api-packagist:s-h051}`

下記の表示に利用します。

* 合計
* 月別
* 日別

パッケージ API をすでに取得している場合は、そのレスポンス内の `downloads` を再利用します。

ダウンロード統計だけを必要とする場合は、統計エンドポイントを利用します。

Packagist 自身も、この使い分けを推奨しています。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

## ダウンロード統計の推移 `{@api-packagist:s-h052}`

Packagist API が提供するダウンロード統計の履歴だけでは、本アプリケーションが必要とする長期トレンドを保証できません。

そのため、S2J Package Dashboard では、取得した値をスナップショットとして保存します。

流れは、下記のとおりです。

* Packagist → ダウンロード統計→ `StatisticsSnapshot` →ローカル・ストレージ→長期チャート

スナップショット方針は [`storage_spec.md`](./storage_spec.md) / [`statistics_spec.md`](./statistics_spec.md) を正本とします。

## スナップショットの方針 `{@api-packagist:s-h053}`

行の形は [`storage_spec.md`](./storage_spec.md)、型は [`models_spec.md`](./models_spec.md)、不変条件は [`domain_rules.md`](./domain_rules.md) を正本とします。
本節は、「Packagist 取得値をスナップショット対象にする」ことのみを定めます。

## 統計コレクション `{@api-packagist:s-h054}`

統計情報を定期取得する場合、Packagist API へのリクエストを特定時刻に集中させません。

Packagist は、毎日0時や毎時 XX 分などの、特定の時間帯に集中するスケジュールジョブを避け、ランダムな時間帯の設定を推奨しています。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

本アプリケーションの定期スナップショット取得を実装する場合も、この方針を尊重します。

## パッケージ更新 API `{@api-packagist:s-api-7}`

Packagist API では、更新パッケージは、SAFE 操作として定義されています。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

### エンドポイント `{@api-packagist:s-h056}`

`POST https://packagist.org/api/update-package`

### 認証 `{@api-packagist:s-h057}`

SAFE Token または MAIN Token を利用できます。

### 初期スコープ `{@api-packagist:s-h058}`

S2J Package Dashboard では、初期バージョンに実装しません。

本アプリケーションの主要目的は、下記のとおりであり、パッケージの管理ではないためです。

* 監視
* 分析
* 可視化

## パッケージ作成 API `{@api-packagist:s-api-8}`

Packagist パッケージの新規登録は、本アプリケーションのダッシュボード機能ではありません。

### エンドポイント `{@api-packagist:s-h060}`

`POST https://packagist.org/api/create-package`

### 認証 `{@api-packagist:s-h061}`

MAIN Token が必要です。

### 初期スコープ `{@api-packagist:s-h062}`

実装しません。

## パッケージ編集 API `{@api-packagist:s-api-9}`

### エンドポイント `{@api-packagist:s-h064}`

`PUT https://packagist.org/api/packages/{vendor}/{package}

### 認証 `{@api-packagist:s-h065}`

MAIN Token が必要です。

### 初期スコープ `{@api-packagist:s-h066}`

実装しません。

## マイ・パッケージ `{@api-packagist:s-h067}`

Packagist アカウントから取得した結果を、正本とします。実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-02を正本とします。認証の設定は UC-16を正本とします。

### 目的 `{@api-packagist:s-h068}`

Packagist アカウントに関連するパッケージを、ユーザー自身のパッケージとして表示します。

### 認証 `{@api-packagist:s-h069}`

アカウント関連情報を取得する場合は、Packagist アカウント・クレデンシャル (資格情報) を使用します。

クレデンシャル (資格情報) は、Secure ストレージに保存します。

### データモデル `{@api-packagist:s-h070}`

取得結果は、Packagist アカウント→マネージド・パッケージ名→ `MyPackage` → `Package` にマッピングします。

### 手動オーバーライド `{@api-packagist:s-h071}`

ユーザーによる、「マイ・パッケージ」の手動追加は、基本としません。

## お気に入り `{@api-packagist:s-h072}`

「お気に入り」は、Packagist アカウントとは独立したユーザーデータです。

お気に入りは `PackageName` を指します。

Packagist API から取得したパッケージ自体を「お気に入り」に複製保存しません。

## セキュリティ告知 API `{@api-packagist:s-api-10}`

Packagist のセキュリティ告知 API は、匿名で利用可能です。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

### エンドポイント `{@api-packagist:s-h074}`

`GET https://packagist.org/api/security-advisories/`

### クエリー `{@api-packagist:s-h075}`

パッケージ名による検索を基本とします。

例:

`?packages[]=vendor/package`

PURL 形式も利用可能です。

`pkg:composer/vendor/package`

## セキュリティ告知のユースケース `{@api-packagist:s-h076}`

初期バージョンでは、パッケージ詳細にセキュリティ告知を出します。画面上の置き場所は [`screen_spec.md`](./screen_spec.md) の「パッケージ詳細」コンテンツを正本とします。
本節は、「有無と件数を出し、バージョン固有の影響が分かる場合は対象バージョンとの関係も出す」ことのみを定めます。

バージョン固有な影響を確認できる場合は、対象バージョンとの関係を表示します。

パッケージ詳細に、下記を表示します。

```text
セキュリティ
────────────
注意喚起: 既知の告知がない
```

または、

```text
セキュリティ
────────────
注意喚起: 3
```

## セキュリティ・データのセマンティクス `{@api-packagist:s-h077}`

API が対象パッケージを認識していない場合と、既知の告知が存在しない場合とを、同一視しません。告知なしは、データなしと同一ではありません。

## API データ転送オブジェクト (DTO) `{@api-packagist:s-api-dto}`

Packagist API レスポンスは、専用 DTO として定義します。DTO をドメイン・モデルとして公開しません。

例:

* `PackagistPackageResponse`
* `PackagistSearchResponse`
* `PackagistDownloadStatsResponse`
* `PackagistSecurityAdvisoryResponse`
* `PackagistMetadataResponse`

## マッピング `{@api-packagist:s-h079}`

下記は、基本的な変換フローです。

* HTTP レスポンス→ JSON デコーダ→ Packagist データ転送オブジェクト (DTO) →マッパー→ドメイン・モデル

例: `PackagistPackageDTO` → `PackageMapper` →パッケージ

## 不明フィールド `{@api-packagist:s-h080}`

Packagist API レスポンスに未知のフィールドが追加されても、既存アプリケーションが破綻しないこと。

原則として、未使用フィールドは、無視します。ドメイン・モデルに必要になった場合のみ、明示的に追加します。

## 欠落フィールド `{@api-packagist:s-h081}`

API レスポンスにフィールドが存在しない場合、適切な任意値にマッピングします。

下記を区別します。これらを無条件に同一視しません。

* フィールドが存在しない
* フィールドが null
* フィールドが空
* フィールドが0

## HTTP ステータス `{@api-packagist:s-http}`

少なくとも、下記を区別します。

* 200: OK
* 304: 変更なし
* 400: 不正なリクエスト
* 401: 未認証
* 403: アクセス拒否
* 404: 見つかりません
* 429: リクエスト超過
* 5xx: サーバー・エラー
* ネットワーク・エラー
* タイムアウト

## エラーのマッピング `{@api-packagist:s-h083}`

境界の分類は [`architecture.md`](./architecture.md)、`ApplicationError` は [`models_spec.md`](./models_spec.md) を正本とします。
本仕様は、「HTTP を `PackagistAPIError` に写像し、ドメイン・エラーに直接変換しない」ことのみを定めます。

| HTTP | PackagistAPIError |
| --- | --- |
| 404 | `PackageNotFound` |
| 429 | `RateLimited` |
| 401 | `AuthenticationRequired` |
| 5xx | `ServiceUnavailable` |

## レート制限/トラフィック制御 `{@api-packagist:s-h084}`

Packagist API に不要なリクエストを送信しません。下記を基本とします。

* ローカル・キャッシュ
* リクエストの重複排除
* 条件付きリクエスト
* ページネーション
* バッチ取得可能な場合の利用
* 更新操作のスロットリング

## UA (ユーザー・エージェント) `{@api-packagist:s-ua}`

Packagist API へのリクエストには、アプリケーションを識別できる UA (ユーザー・エージェント) を付与します。実際の UA のフォーマットは、リリース時に確定します。

可能であれば、下記のような連絡先情報を含めます。

`S2J-Package-Dashboard/1.0 (+mailto:...)`

Packagist は、API 利用時に UA を送信し、`mailto` による連絡先を含めることを推奨しています。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

## リクエスト・タイムアウト `{@api-packagist:s-h086}`

ネットワーク・リクエストには、タイムアウトを設定します。

タイムアウト値は、プラットフォームおよびネットワーク状態を考慮して決定します。

タイムアウト発生時には、可能であればローカル・キャッシュをフォールバックとして利用します。

## オフライン時の挙動 `{@api-packagist:s-h087}`

キャッシュ利用は [`cache_spec.md`](./cache_spec.md)、見え方は [`ui.md`](./ui.md) を正本とします。
本仕様は、「ネットワーク接続がない場合、Packagist 取得を必須にしない」ことのみを定めます。

## キャッシュの方針 `{@api-packagist:s-h088}`

有効期限 (TTL) / 鮮度 / どのレスポンスをキャッシュするかは [`cache_spec.md`](./cache_spec.md) を正本とします。
本仕様は、「Packagist 側のキャッシュ挙動」だけを定めます。

パッケージ API は Packagist 側で12時間キャッシュされます。クライアント TTL は12時間以下です。Composer メタデータは `If-Modified-Since` を利用可能とし、固定 TTL を鮮度の正本にしません。

## 更新の方針 `{@api-packagist:s-h089}`

「引っ張って更新」の横断 HOW は [`ui.md`](./ui.md)、画面ごとの更新アクションの置き場所は [`screen_spec.md`](./screen_spec.md) を正本とします。
本仕様は、「更新時に必要な Packagist API のみをリクエストし、パッケージ詳細全体を無条件で再取得しない」ことのみを定めます。

## API リクエストの重複排除 `{@api-packagist:s-api-11}`

同一パッケージについて、同時に複数のリクエストが発生した場合、可能な限り、重複リクエストを抑制します。

同一データに対する重複リクエストを避けます。

例: `PackageDetailView` がメタデータ / 統計 / セキュリティを同時に要しても、重複リクエストを抑制します。

## API ページネーション `{@api-packagist:s-api-12}`

ページネーションをサポートするエンドポイントでは、API のページネーションを利用します。UI 側で全結果を一度に取得しません。

必要になった時点で追加取得します。

例: ページ1→ページ2→ページ3

## API バージョンの互換性 `{@api-packagist:s-api-13}`

「データ転送オブジェクト (DTO) ≠ドメイン」は [`models_spec.md`](./models_spec.md) を正本とします。
本仕様は、「Packagist スキーマ変更の影響をアダプタ/DTO/マッパーに閉じる」ことのみを定めます。

## API テスト `{@api-packagist:s-api-14}`

Packagist API アダプタでは、実 API への依存を減らすため、「フィクスチャ」を利用します。

最低限、下記の「フィクスチャ」を用意します。

* `package.json`
* `package-not-found.json`
* `search.json`
* `stats.json`
* `security-advisories.json`
* `metadata.json`

## 結合テスト `{@api-packagist:s-h094}`

実 API へのリクエスト数は必要最小限とします。

確認対象は、下記とします。

* [エンドポイントの概要](#エンドポイントの概要) の初期状態が Yes の行
* エラー・レスポンス/ページネーション/条件付きリクエスト

## スナップショット・テスト `{@api-packagist:s-h095}`

「データ転送オブジェクト (DTO) ≠ドメイン」は [`models_spec.md`](./models_spec.md) を正本とします。
本仕様は、「Packagist JSON フィクスチャでマッパーのリグレッションを取る」ことのみを定めます。

## API セキュリティ `{@api-packagist:s-api-15}`

Token のマスクと漏洩面は [`security_spec.md`](./security_spec.md) を正本とします。
本仕様は、「Packagist 認可ヘッダーを HTTP ログの対象から除外する」ことのみを定めます。

## API クレデンシャル (資格情報) の分離 `{@api-packagist:s-api-16}`

認証方針は [`authentication_spec.md`](./authentication_spec.md) を正本とします。
本仕様は、「公開情報の取得に `AuthenticatedClient` を使わない」ことのみを定めます。

## 初期 API スコープ `{@api-packagist:s-api-17}`

必須/任意は、[エンドポイントの概要](#エンドポイントの概要) の初期状態列を正本とします。優先順位-2は、初期バージョンの最優先ではありません。時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) を正本とします。

### アカウント関連 `{@api-packagist:s-h099}`

* `My Packages`

### 将来 `{@api-packagist:s-h100}`

* パッケージ更新数の追跡
* パッケージ更新

### スコープ外 `{@api-packagist:s-h101}`

* パッケージ作成
* パッケージ編集

## エンドポイントの概要 `{@api-packagist:s-h102}`

Packagist 公式 API ドキュメントを基準として、実装時にエンドポイントの最新仕様を再確認します。

(参考: [Packagist.org > API ドキュメント](https://packagist.org/apidoc))

| エンドポイント | 認証 | 初期状態 |
| --- | --- | --- |
| `/search.json` | 匿名 | Yes |
| `/packages/{vendor}/{package}.json` | 匿名 | Yes |
| `/packages/{vendor}/{package}/stats.json` | 匿名 | Yes |
| `/packages/list.json` | 匿名 | 任意 |
| `/explore/popular.json` | 匿名 | 任意 |
| `/p2/{vendor}/{package}.json` | 匿名 | Yes |
| `/statistics.json` | 匿名 | 将来 |
| `/api/security-advisories/` | 匿名 | Yes |
| `/api/update-package` | SAFE/MAIN | 将来 |
| `/api/create-package` | MAIN | No |
| `/api/packages/{package}` | MAIN | No |

初期状態の Yes は、初期バージョンで使うエンドポイントです。`/search.json` の時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-04を正本とします。将来は、将来予定です。

## ドメイン・マッピングの概要 `{@api-packagist:s-h103}`

Packagist 固有のデータ転送オブジェクト (DTO) は、ドメイン層に露出させません。

Packagist からの対応は、下記のとおりです。

* 検索 → `PackageSearchResult`
* パッケージ API → パッケージ
* Composer メタデータ → `PackageVersion` / 依存関係
* ダウンロード統計 → `DownloadStatistics`
* セキュリティ告知 → `SecurityAdvisory`
