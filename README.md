# go-exercise

![CI](https://github.com/takkyuuplayer/go-exercise/actions/workflows/ci.yml/badge.svg)

Go の文法やライブラリの使い方を、テストで試すためのリポジトリです。
`tour/` に言語の基礎、`test/` にライブラリや外部サービスの使用例があります。

## 準備

- [mise](https://mise.jdx.dev/getting-started.html) をインストールし、シェルで有効にする
- 全テストを実行する場合は、Docker と Docker Compose を起動できるようにする
- サービス起動用に `bash`、`make`、`envsubst`、`lsof`、`shasum` を用意する

リポジトリのルートで Go とローカル用の golangci-lint をインストールします。

```sh
mise install go golangci-lint
```

言語の基礎だけなら、次のコマンドで試せます。

```sh
go test ./tour
```

## 全テストの実行

初回は Chromium とその実行に必要な依存をインストールします。

```sh
go run github.com/mxschmitt/playwright-go/cmd/playwright install --with-deps chromium
```

Redis クラスタの接続先を解決するため、初回のみ `/etc/hosts` に名前を追加します。
この操作には `sudo` を使います。

```sh
make load/etc/hosts/redis-cluster
```

MySQL、BigQuery emulator、Redis クラスタを起動します。
接続情報を含む `.env` は自動で生成されます。

```sh
make compose/up
make compose/diagnose
```

ログでサービスの起動と Redis クラスタの初期化完了を確認してから実行します。

```sh
make test
```

終了後はサービスを停止します。

```sh
make compose/down
```

`/etc/hosts` に追加した名前も不要になった場合、macOS では
`make unload/etc/hosts/redis-cluster` で削除できます。Linux では追加した行を直接削除してください。

## 変更後の確認

```sh
make fmt
make tparagen
make golangci-lint
go mod tidy -diff
```

`make fmt` は goimports と gci でコードと import を整形します。
`make tparagen` はテストに `t.Parallel()` を追加する修正用コマンドです。
CI は公式の golangci-lint Action で整形と `paralleltest` の検査を行い、テストファイルは書き換えません。

ローカルの golangci-lint を更新する場合は `mise upgrade golangci-lint` を実行します。
tparagen はルートの `go.mod` で管理し、Dependabot の月次更新対象にしています。
