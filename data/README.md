# DuckDB Export Scripts

PostgreSQL のデータを **DuckDB** 経由で **Parquet** にエクスポートするためのサンプルスクリプトです。
 Windows 環境での実運用（タスクスケジューラによる自動化）を想定しています。

------

## 📂 フォルダ構成

```
data/
├─ export_month.sql       # 1か月分を抽出して Parquet に保存するSQL
├─ export_partition.sql   # 年/月ごとにパーティション分割して保存するSQL
├─ export_parquet.bat     # 自動化用バッチファイル
├─ temp_pagila.duckdb     # DuckDB一時ファイル（公開対象外）
└─ logs/                  # ログ出力先（公開対象外）
```

👉 公開対象は **SQL ファイルとバッチファイルのみ** です。
 `temp_pagila.duckdb` と `logs/` フォルダは環境依存のため、リポジトリには含めません。

------

## 🚀 使い方

### 1. DuckDB のインストール

```
winget install --id DuckDB.cli
```

### 2. 一時ファイルの作成

PostgreSQL から DuckDB ファイルへデータを取り込みます。

```
duckdb C:/data/temp_pagila.duckdb
```

DuckDB CLI 内で以下を実行：

```
INSTALL postgres;
LOAD postgres;

CREATE TABLE payment AS
SELECT * FROM postgres_scan('host=localhost port=5432 dbname=pagila user=postgres password=***',
                            'public','payment');
```

### 3. Parquet 出力（手動実行）

例：1か月分だけを出力する場合

```
duckdb C:/data/temp_pagila.duckdb -c ".read C:/data/export_month.sql"
```

### 4. 自動化（タスクスケジューラ）

`export_parquet.bat` を登録すれば、自動で以下を実行します：

- 月次エクスポート（`export_month.sql`）
- 年/月ごとのパーティション分割（`export_partition.sql`）

------

## 📝 注意事項

- `.bat` ファイルは **Shift-JIS/ANSI** で保存してください（UTF-8 BOM だと不可視文字が混入して動作不安定になる場合あり）。
- 出力先ディレクトリ `C:/export/` を事前に作成してください。
- ログは `C:/data/logs/duckdb_export.log` に出力されます。
- PostgreSQL 接続情報（ユーザー名/パスワード）は各環境に合わせて修正してください。