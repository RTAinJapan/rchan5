# Rちゃん5号

Twitch チャットの BAN 記録を取るよ

## config

```
BROADCASTTER_USERNAME=配信者のusername
MODERATOR_USERNAME=このツールを動かす自分のusername
TWITCH_CLIENT_ID=Client ID
TWITCH_CLIENT_SECRET=Client Secret
TWITCH_INIT_ACCESS_TOKEN=User Access Token
TWITCH_INIT_REFRESH_TOKEN=User Refresh Token
TWITCH_MODERATE_LOG_POSTGREST=PostgREST Endpoint URL
```

- INIT系トークンについて
  - `GET https://id.twitch.tv/oauth2/authorize?xxxx` でブラウザ経由で認証
  - `POST https://id.twitch.tv/oauth2/token?client_id=xxxx&xxx...` でAPI経由で初期値のトークンを取得。以降はリフレッシュされる。
  - `MODERATOR_USERNAME` のアカウントで認証すること。別アカウントのトークンだと起動時にエラーで終了する。
  - 取得したトークンは `data/tokens.json` に保存され、以降はこちらが環境変数より優先される。トークンを設定し直すときは `data/tokens.json` を削除する。

## 実行

```
npm run start
```

## 記録内容

- PostgREST経由でDBに登録。スキーマはSQL参照。

## 開発

- Node.js 26 系
- TypeScript 7 系
- Lint: [oxlint](https://oxc.rs/docs/guide/usage/linter) (型情報を使うルールは `oxlint-tsgolint` で実行)
- フォーマッタ: [oxfmt](https://oxc.rs/docs/guide/usage/formatter)
- 改行コードは LF に統一 (`.gitattributes` / `.editorconfig`)

```bash
npm ci                # 依存パッケージのインストール
npm run devstart      # .env を読み込んで tsx で実行
npm run build         # TypeScript(tsc)でビルド
npm run lint          # Lint
npm run lint:fix      # Lintの自動修正
npm run format        # フォーマット
npm run format:check  # フォーマットのチェック
```

## リリース

GitHub Actions の `Release` ワークフローで、タグ・GitHub Release の作成と Docker イメージの push を行う。

- 以下のどちらかで実行する
  - semver のタグ (`1.2.3` / `v1.2.3` / `1.2.3-rc.1`) を push する
  - Actions の `Release` を `workflow_dispatch` で実行し、バージョンを入力する (実行したブランチの最新コミットにタグを作成する)
- Docker イメージは `linux/amd64` と `linux/arm64` の両方をビルドし、`ghcr.io/rtainjapan/<リポジトリ名>` に以下のタグで push する
  - 正式版: `1.2.3`, `1.2`, `1` (0.x を除く), `latest`
  - プレリリース: `1.2.3-rc.1` のみ (`latest` は更新しない)
- 同じバージョンの Release が既に存在する場合はエラーになる

## Docker で起動

`compose.yaml` の環境変数を設定して起動する。

```bash
docker compose up -d
```
