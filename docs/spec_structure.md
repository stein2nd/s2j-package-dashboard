# S2J Package Dashboard - Swift アプリケーションにおける仕様書構成・細分化方針 — ベター・プラクティス

## 概要 `{@spec_structure:s-h001}`

本ドキュメントは、S2J Package Dashboard の初期設計における、仕様書の構成および責務分担を定義します。

プロジェクトの規模、実装経験、Kotlin Multiplatform (KMP) への移行検証等に応じて、仕様書の構成を変更することがあります。

仕様書の分割自体を目的とせず、各仕様書の責務、可読性、変更容易性およびアーキテクチャーとの対応関係を優先します。

## 目的 `{@spec_structure:s-h002}`

本ドキュメントでは、仕様書の構成、責務、細分化方針および仕様書間の依存関係を定義します。適切な粒度に分割し、責務を明確にし、変更の影響範囲を限定することを目的とします。

## 非目的 `{@spec_structure:s-h003}`

仕様書の分割自体を目的としません。アプリケーション構成や個別機能の正本になることを目的としません。

## 責務 `{@spec_structure:s-h004}`

どの関心事をどの **種類** のファイルに置くか、分割基準、命名を定義します。

## 非責務 `{@spec_structure:s-h005}`

現行ファイルの名簿は [`specs.md`](./specs.md)、統合の見取り図は [`spec.md`](./spec.md)、各関心事の本文と「責務」節は各専門仕様を正本とします。

## 基本方針 `{@spec_structure:s-h006}`

仕様書は、単に「機能ごと」に分割するのではなく、**責務・変更理由・依存関係が異なるものを分離する** ことを基本とします。

たとえば、「パッケージ」という単一の概念については、下記を一つの仕様書にまとめません。

* パッケージ・モデル
* パッケージ API
* パッケージ UI
* パッケージ・ストレージ
* パッケージ統計

それぞれ、下記として責務を分離します。

* [`models_spec.md`](./models_spec.md)
* [`api-packagist.md`](./api-packagist.md)
* [`design_spec.md`](./design_spec.md)
* [`storage_spec.md`](./storage_spec.md)
* [`statistics_spec.md`](./statistics_spec.md)

## 仕様の層分類 `{@spec_structure:s-h007}`

仕様書は、下記の層に分類します。現行ファイルの割り当ては [`specs.md`](./specs.md) の「関連仕様」を正本とします。

* 仕様構成 / プロジェクト / アーキテクチャー / ドメイン / 外部連携 / アプリケーション / プレゼンテーション / 永続化 / 統計 / 認証・セキュリティ / プラットフォーム / テスト / 運用 / 実装。

## 層とファイルの対応 `{@spec_structure:s-h008}`

現行ファイルの名簿は [`specs.md`](./specs.md) を正本とします。
各ファイルの責務・非責務は、そのファイル自身を正本とします。
本節は、「どの層に何を置くか」だけを定義し、ファイルごとの記載内容を再掲しません。

たとえば、「パッケージ」は機能で1ファイルにまとめず、モデル / API / UI / ストレージ / 統計に分けます ([基本方針](#基本方針) を参照)。

| 層 | 置くもの | 置かないもの |
| --- | --- | --- |
| 仕様構成 | 分割方針、統合の優先、入口の目次 | 個別関心事の本文 |
| プロジェクト | 何を作るか、対象ユーザー、非目標 | API、画面、スキーマの詳細 |
| アーキテクチャー | 層、依存方向、共有ロジックの対象 | Kotlin Multiplatform (KMP) のソースセット / 移行手順 |
| ドメイン | 型と層境界、不変条件 | データ転送オブジェクト (DTO) スキーマ、有効期限 (TTL)、チャート |
| 外部連携 | エンドポイント、DTO、レート制限 | ドメイン型、キャッシュ TTL |
| アプリケーション | ユースケース、保持する状態、遷移 | 画面レイアウト、経路の実装、統合見取り図 |
| プレゼンテーション | 経路、ナビゲーション、画面、コンポーネント、横断 UI、Viewport、ビジュアル | ドメイン判定、永続スキーマ |
| 永続化 | 端末内保存、スナップショット行、プラットフォーム差分 | 不変条件の再定義、TTL |
| 統計 | 指標の意味、収集、可視化 | 型スキーマ、不変条件 |
| 認証 / セキュリティ | 認証ライフサイクル、脅威・権限・ログ | Keychain / Keystore の API 詳細 |
| プラットフォーム (KMP) | 実施時のモジュール配置と移行段階 | アーキテクチャー方針の上書き |
| テスト / 運用 | 何をテストするか、CI、リリース条件 | 機能の再定義 |
| 実装 | 進行中 initiative のタスクと進捗 | 仕様本文、実装時期の再定義 |

## Kotlin Multiplatform (KMP) 仕様 `{@spec_structure:s-kotlin-multiplatform-kmp}`

KMP 実施時の実装境界は [`kmp_spec.md`](./kmp_spec.md)、共有ロジック/プラットフォーム UI という方針は [`architecture.md`](./architecture.md) を正本とします。

## Kotlin Multiplatform (KMP) 移植性の原則 `{@spec_structure:s-kotlin-multiplatform-kmp-2}`

プラットフォーム独立と共有対象は [`architecture.md`](./architecture.md) を正本とします。

## 仕様の依存関係 `{@spec_structure:s-h011}`

仕様書間の依存関係を明確にします。

* 基本方向: 概要→アーキテクチャー→モデル→ドメイン・ルール→アプリケーション→プレゼンテーション。

外部連携 (`api-packagist` / `api-github` / ストレージ) は、アプリケーション/ドメインに依存します。

プレゼンテーション: 経路→ナビゲーション→画面→コンポーネント→横断 UI → Viewport →ビジュアル。

テストはすべての仕様から [`testing_spec.md`](./testing_spec.md) に向かいます。

現行ファイルの名簿およびカテゴリー内の並びは [`specs.md`](./specs.md) を正本とします。
本節は、「依存の向き」だけを定めます。

## 仕様の依存関係ルール `{@spec_structure:s-h012}`

上位仕様から下位仕様への依存を、基本とします。

ただし、仕様書間の循環依存を作りません。循環する場合は、共通概念を上位仕様に抽出します。A → B → C → A のような循環依存は、禁止です。

## 仕様の粒度 `{@spec_structure:s-h013}`

仕様書は、下記の条件のいずれかを満たす場合に分割します。

* 責務: 異なる責務を持つ。
* 変更頻度: 変更頻度が大きく異なる。
* 所有権: 異なる層/チーム/コンポーネントが管理する。
* 依存関係: 依存関係が異なる。
* サイズ: 一つの文書が過度に大きくなった。

## 焦って分割しないこと `{@spec_structure:s-h014}`

仕様書を、過度に細分化しません。

たとえば、下記のようにドメイン・モデルごとにファイルを作る必要はありません。これらが同じドメイン責務に属する場合、[`models_spec.md`](./models_spec.md) にまとめます。

* `package_name_spec.md`
* `package_version_spec.md`
* `dependency_spec.md`
* `repository_spec.md`

## 分割基準 `{@spec_structure:s-h015}`

下記を目安とします。最初から最大粒度に分割しません。

* 小は既存仕様に
* 中はセクションに
* 大/独立は独立仕様とする。

## 単一の責務 `{@spec_structure:s-h016}`

一つの仕様書は、一つの主要な質問に答えられることを基本とします。各ファイルが答える問いは、そのファイルの「概要」「責務」および [`specs.md`](./specs.md) の分類を正本とします。
本節は、「1ファイルに複数の主質問を載せない」ことのみを定めます。

## 実装漏れを防ぐ `{@spec_structure:s-h017}`

仕様書では、実装詳細を必要以上に固定しません。

たとえば、下記のような技術選択は、ストレージ仕様に記載します。

* SwiftData
* CoreData
* SQLite
* Room

ドメイン仕様では、下記の概念を定義します。

* `Package`
* `StatisticsSnapshot`
* `Favorite`

## API 実装漏れ `{@spec_structure:s-api}`

API 仕様でも、HTTP クライアントの実装方法を、ドメイン仕様に持ち込みません。

たとえば、下記は、API アダプタ/インフラストラクチャーの実装詳細です。

* URLSession
* Alamofire
* Ktor

ドメイン・モデルは、これらに依存しません。

## UI 実装漏れ `{@spec_structure:s-ui}`

画面仕様では、下記の SwiftUI 具体コンポーネントを、必須仕様として固定しません。

* VStack
* HStack
* LazyVStack
* NavigationSplitView

Android でも同じ情報設計を実現できるよう、下記を中心に定義します。

* 情報
* ナビゲーション
* インタラクション
* レイアウトの意図

具体的なウィジェット選択は、プラットフォーム実装に委ねます。

## ネイティブ UI 原則 `{@spec_structure:s-ui-2}`

S2J Package Dashboard では、UI をプラットフォームごとにネイティブ実装します。共用ロジックとネイティブ UI の分離は [`architecture.md`](./architecture.md) を正本とします。
本節は、「仕様書を UI 実装方式の正本にしない」ことのみを定めます。

初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、「iOS/iPadOS: SwiftUI」と「Android: Jetpack Compose」に分けます。時期は [`overview.md`](./overview.md) を正本とします。これは、プラットフォーム間で UI コードを無理に共有することよりも、各プラットフォームの UX の尊重を優先するためです。

Kotlin Multiplatform (KMP) でも、「共用ビジネスロジック + ネイティブ UI」という構成が公式テンプレートとして提供されています。

(参考: [Kotlin Multiplatform Wizard - JetBrains](https://kmp.jetbrains.com/templates/))

## 仕様と Kotlin Multiplatform (KMP) `{@spec_structure:s-kotlin-multiplatform-kmp-3}`

KMP 移植を容易にするため、仕様書にもプラットフォーム境界を反映します。共用対象は [`architecture.md`](./architecture.md)、KMP の HOW は [`kmp_spec.md`](./kmp_spec.md) を正本とします。
本節は、「仕様を共用仕様とプラットフォーム仕様に分ける」ことのみを定めます。

## 共用仕様 `{@spec_structure:s-h022}`

ドメイン、ユースケース、API 契約、永続方針、認証方針など、プラットフォームに依存しない関心事は共用仕様とします。実装差が出る場合だけ、プラットフォーム仕様に差分を書きます。現行のどのファイルが該当するかは [`specs.md`](./specs.md) のカテゴリーを正本とします。

## プラットフォーム仕様 `{@spec_structure:s-h023}`

ストレージの OS 差分は [`ios_spec.md`](./ios_spec.md) / [`android_spec.md`](./android_spec.md) とします。[`kmp_spec.md`](./kmp_spec.md) は移行時の実装境界であり、アーキテクチャー方針の正本ではありません。名簿は [`specs.md`](./specs.md) とします。

## 対ファイル `{@spec_structure:s-h024}`

見出しをそろえた対は、同じ関心の HOW をプラットフォームまたはプロバイダごとに切ったものです。現行の対は下記とします。

* [`ios_spec.md`](./ios_spec.md) / [`android_spec.md`](./android_spec.md)
* [`api-packagist.md`](./api-packagist.md) / [`api-github.md`](./api-github.md)

上流の不変条件 (ドメイン正しさ、有効期限 (TTL) / 鮮度、スナップショット行、型、認証方針など) を対の本文に写しません。追加・変更するなら正本に書き、対ファイルは参照だけにします。正本は関心事ごとに [`specs.md`](./specs.md) の名簿と、各ファイルの「非責務」を見ます。

対ファイルに書いてよいのは、その側だけの HOW です。

例: SwiftData レコード と Room エンティティ、Packagist の `If-Modified-Since` と GitHub の14日窓。

## 汎用 UI vs プラットフォーム固有 UI `{@spec_structure:s-ui-vs-ui}`

UI については、「汎用 UX」と「プラットフォーム UI」を分離します。

汎用 UI:

* 情報の階層構造
* ナビゲーションの意図
* ユーザーのワークフロー
* アクセシビリティの要件
* Viewport の要件

プラットフォーム固有 UI:

* SwiftUI ビュー
* Jetpack Compose コンポーザブル
* ナビゲーション API
* プラットフォーム固有のジェスチャ
* プラットフォーム固有のシステム連携

## トレーサビリティ `{@spec_structure:s-h026}`

下記のように、仕様書と実装・テストの対応関係を追跡可能にします。

* 要件→仕様→実装→テスト。

例: StatisticsSnapshot → statistics_spec.md → StatisticsRepository → StatisticsRepositoryTests。

## 要件 ID `{@spec_structure:s-id}`

仕様が大規模になった場合、下記のように、要件 ID を付与します。ただし、初期段階では、過度に要件 ID 管理をしません。

* PKG-001
* PKG-002
* STAT-001
* STAT-002
* API-PKG-001
* API-GH-001

## 決定記録 `{@spec_structure:s-h028}`

仕様上の重要な選択については、仕様書本文に長大な議論を記載しません。下記のような決定は、ADR (アーキテクチャー決定記録) として管理します。仕様書には「決定の結果」を記載し、詳細な議論は ADR に分離します。

* ADR-001: SwiftUI を採用する
* ADR-002: Kotlin Multiplatform (KMP) 移植可能なドメイン・モデルとする
* ADR-003: Packagist パスワードを保持しない
* ADR-004: GitHub トラフィックをスナップショット保存する
* ADR-005: REST API を初期 GitHub API として採用する

## 仕様の状態 `{@spec_structure:s-h029}`

各仕様書には、下記のように状態を持たせます。

* 草案
* 提案
* 承認
* 実装
* 非推奨
* アーカイブ

下記は、基本的なライフサイクルです。

* 草案→提案→承認→実装→非推奨→アーカイブ。

## 変更管理 `{@spec_structure:s-h030}`

仕様変更時には、変更対象の仕様書だけでなく、依存する仕様書への影響を確認します。

たとえば、ドメイン・モデルを変更する場合、ドメイン・ルール、API マッピング、ストレージ、統計、UI、テストへの影響を確認します。各関心事の正本はそれぞれの専門仕様、名簿は [`specs.md`](./specs.md) とします。

## バージョン管理 `{@spec_structure:s-h031}`

原則として、仕様書バージョンは、プロジェクト・バージョンとは独立して管理します。

重大な破壊的変更が発生した場合は、Git 履歴および ADR (アーキテクチャー決定記録) によって変更理由を追跡可能とします。

## 仕様テンプレート `{@spec_structure:s-h032}`

新しい仕様書を作成する場合、下記を基本テンプレートとします。すべてのセクションを、必ず埋める必要はありません。不要なセクションは、削除してかまいません。

```markdown
# S2J Package Dashboard - [仕様名]

## 1. 目的

## 2. スコープ

## 3. 定義

## 4. 要件

## 5. 設計

## 6. 制約

## 7. エラーの処理

## 8. セキュリティ/プライバシー

## 9. テスト

## 10. 関連仕様

## 11. 状態
```

## 仕様の命名規則 `{@spec_structure:s-h033}`

ファイル名は、下記の原則とします。

### 一般仕様 `{@spec_structure:s-h034}`

`<name>_spec.md`

下記は、ファイル名の例です。

* [`models_spec.md`](./models_spec.md)
* [`design_spec.md`](./design_spec.md)
* [`statistics_spec.md`](./statistics_spec.md)
* [`storage_spec.md`](./storage_spec.md)

### API 仕様 `{@spec_structure:s-api-2}`

`api-<provider>.md`

下記は、ファイル名の例です。

* [`api-packagist.md`](./api-packagist.md)
* [`api-github.md`](./api-github.md)

### プラットフォーム仕様 `{@spec_structure:s-h036}`

`<platform>_spec.md`

下記は、ファイル名の例です。

* [`ios_spec.md`](./ios_spec.md)
* [`android_spec.md`](./android_spec.md)
* [`kmp_spec.md`](./kmp_spec.md)

## 現在の仕様構造 `{@spec_structure:s-h037}`

確定した仕様は、`docs/` 直下のフラット構造を基本とします。現行ファイルの名簿は [`specs.md`](./specs.md) を正本とします。
必要になった段階で、ディレクトリ分類を検討します。

## 推奨されるドキュメント・ツリー `{@spec_structure:s-h038}`

仕様書が増加した場合は、ディレクトリによる分類も検討します。現行のファイル名簿は [`specs.md`](./specs.md) を正本とし、ここでは将来のディレクトリ案だけを示します。

```text
docs/
├── project/
├── architecture/
├── domain/
├── api/
├── application/
├── presentation/
├── storage/
├── security/
├── statistics/
├── platform/
└── ops/
```

## フラット構造の方針 `{@spec_structure:s-h039}`

仕様書が少ない段階では、下記の理由により、ディレクトリを細分化しません。

* ファイルを探しやすい
* GitHub 上で一覧性が高い
* リンクが単純
* 小規模プロジェクトでは、過剰な階層を避けられる

下記を目安とします。これは厳密な制限ではなく、プロジェクトの規模に応じて、判断します。

* 10～15件は、フラット
* 15～30件は、ディレクトリによるグループ化を検討
* 30件以上は、ドメイン/API/UI/プラットフォーム等に分類

## アーキテクチャーとしてのドキュメント `{@spec_structure:s-h040}`

仕様書の構造自体をアーキテクチャーの一部として扱います。下記のように、仕様書の構造とソフトウェア・アーキテクチャーを対応させます。

たとえば、[`models_spec.md`](./models_spec.md) がドメイン層です。

下記がインフラストラクチャー層です。

* [`api-packagist.md`](./api-packagist.md)
* [`api-github.md`](./api-github.md)

下記がプレゼンテーション層です。

* [`design_spec.md`](./design_spec.md)
* [`screen_spec.md`](./screen_spec.md)
* [`component_spec.md`](./component_spec.md)

## 仕様の品質基準 `{@spec_structure:s-h041}`

各仕様書は、下記を満たすことを基本とします。

* [ ] 「目的」が明確
* [ ] 「スコープ」が明確
* [ ] 「責務」が明確
* [ ] 「非目標」が、必要に応じて、定義されている
* [ ] 「依存関係」が明確
* [ ] 「外部の依存関係」が明確
* [ ] 「セキュリティ影響」が確認されている
* [ ] 「テスト要件」が定義されている
* [ ] 「関連仕様」が記載されている
* [ ] 「状態」が記載されている

## アンチパターン `{@spec_structure:s-h042}`

下記のような「仕様書構成」を避けます。

### 「神」仕様 `{@spec_structure:s-h043}`

すべての仕様を、一つの巨大なファイルに集約しません。

### 「API + ドメイン」の混在 `{@spec_structure:s-api-3}`

API レスポンスとドメイン・モデルを、同一仕様書に混在させません。

### 「UI + ビジネスロジック」の混在 `{@spec_structure:s-ui-3}`

ビジネス・ルールを UI 仕様書に記載しません。

### 「プラットフォーム + ドメイン」の混在 `{@spec_structure:s-h046}`

ドメイン・モデルに、プラットフォーム固有の仕様を持ち込みません。

### 「対ファイル」への上流ルールの写し `{@spec_structure:s-h047}`

[対ファイル](#対ファイル) の対に、上流の不変条件の本文を再掲しません。見出しがそろっているため、写すと対の間でフォークしてしまいます。追加するなら正本に書き、対は参照だけにします。

### 「実装」ファースト仕様 `{@spec_structure:s-h048}`

* SwiftData の使用
* URLSession の使用
* NavigationStack の使用

上記から仕様を始めません。まず、下記を定義し、その後に、「方法」を決定します。

* 何
* なぜ
* 制約
* 挙動

## Kotlin Multiplatform (KMP) 移行の準備状況 `{@spec_structure:s-kotlin-multiplatform-kmp-4}`

共有対象とプラットフォーム固有は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「各専門仕様が共用 / プラットフォーム固有 / 移行依存を明示する」ことのみを定めます。

## 移行境界 `{@spec_structure:s-h050}`

初期実装の言語と層、KMP 移行後の置き場所は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「現在の実装が Swift であることを理由に、仕様自体を Swift 固有にしない」ことのみを定めます。

## 現在の実装 vs 今後のアーキテクチャー `{@spec_structure:s-vs}`

仕様と実装の順序 (仕様が先) は本節を正本とします。
移行手順は [`kmp_spec.md`](./kmp_spec.md) を正本とします。

## 仕様レビュー `{@spec_structure:s-h052}`

新しい仕様書を追加する場合、下記を確認します。

1. 「既存仕様書」に含めるべきではないか ?
2. 「既存仕様書の責務」を侵食していないか ?
3. 新しい「境界」が必要か ?
4. 「ドメイン/アプリケーション/インフラストラクチャー/プレゼンテーション」のどこに属するか ?
5. Kotlin Multiplatform (KMP) 移植時に「共用」になるか ?
6. 「プラットフォーム固有」になるか ?
7. 「テスト仕様」と対応しているか ?

## レビューのチェックリスト `{@spec_structure:s-h053}`

仕様書をレビューする際は、下記を確認します。

### 構造 `{@spec_structure:s-h054}`

* [ ] 単一の責務
* [ ] 明確なスコープ
* [ ] 依存関係の循環がない
* [ ] 定義の重複がない

### アーキテクチャー `{@spec_structure:s-h055}`

* [ ] 層境界
* [ ] 依存関係の方向
* [ ] プラットフォーム境界

### Kotlin Multiplatform (KMP) `{@spec_structure:s-kotlin-multiplatform-kmp-5}`

* [ ] 共用ロジック候補
* [ ] プラットフォーム固有ロジック
* [ ] SwiftUI の依存関係
* [ ] Compose の依存関係

### セキュリティ `{@spec_structure:s-h057}`

* [ ] クレデンシャル (資格情報)
* [ ] 個人情報
* [ ] ロギング
* [ ] バックアップ 

### テスト `{@spec_structure:s-h058}`

* [ ] ユニットテスト
* [ ] 結合テスト
* [ ] UI テスト
* [ ] デバイス・テスト
