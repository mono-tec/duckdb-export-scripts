# duckdb-export-scripts

DuckDB を利用して PostgreSQL のデータを **Parquet 形式** にエクスポートするためのサンプルスクリプト集です。  
Windows 環境（cmd.exe / タスクスケジューラ）での利用を想定しています。  

⚠️ 本リポジトリは学習・検証用サンプルです。本番利用時は環境に合わせてパス・設定を修正してください。  

---

## 📂 同梱ファイル

- **export_month.sql**  
  `payment` テーブルから **1か月分のデータ** を抽出し、`C:/export/payment_2024_01.parquet` に保存するサンプル。

- **export_partition.sql**  
  `payment` テーブルを **年/月ごとにパーティション分割** して、`C:/export/payment_partitioned/` 以下に保存するサンプル。

- **export_parquet.bat**  
  上記 SQL を自動実行するバッチファイル。  
  - 実行ログを `C:/data/logs/duckdb_export.log` に出力  
  - エラー時には `FAILED` がログに記録されます  

---

## 🚀 使い方

### 1. DuckDB の準備
DuckDB CLI がインストール済みであることを確認してください。  
`winget install --id DuckDB.cli -e`

### 2. データベースファイルを準備
以下のように PostgreSQL から `temp_pagila.duckdb` を作成してください（サンプル手順）：  

```bash
duckdb C:/data/temp_pagila.duckdb
D INSTALL postgres;
D LOAD postgres;
D CREATE TABLE payment AS
  SELECT * FROM postgres_scan('host=localhost port=5432 dbname=pagila user=postgres password=***',
                              'public','payment');
.exit
```

### 3. Parquet 出力（手動実行）

```bash
duckdb C:/data/temp_pagila.duckdb -c ".read C:/data/export_month.sql"
duckdb C:/data/temp_pagila.duckdb -c ".read C:/data/export_partition.sql"
```

### 4. Parquet 出力（自動実行）
バッチファイルをタスクスケジューラに登録すれば、自動化可能です。

```bat
export_parquet.bat
```

---

## 📌 注意事項
- .bat ファイルは Shift-JIS / ANSI で保存してください。UTF-8 BOM だと誤動作する場合があります。
- SQL 内のパスは環境に応じて修正してください。特に Windows では C:/... の形式が推奨です。
- 出力先の C:/export/ フォルダは事前に作成してください。

---

## 🖥️ 動作確認環境
- Windows 11 Pro 22H2
- DuckDB CLI v1.3.2
- PostgreSQL 17 + サンプルDB Pagila
- 実行シェル：cmd.exe（PowerShell ではなく cmd を推奨）


## 📑 ログ出力例

C:/data/logs/duckdb_export.log に以下のように出力されます。

```bash
--------------------------------------------------
[2025/09/14 16:15:22.21] monthly start
[2025/09/14 16:15:22.27] monthly OK
--------------------------------------------------
[2025/09/14 16:15:22.29] partition start
[2025/09/14 16:15:22.40] partition OK
[2025/09/14 16:15:22.40] DONE
```

👉 monthly OK / partition OK が確認できれば正常終了です。
FAILED の場合は直前のログにエラー理由（パス誤り・権限不足・拡張未ロードなど）が出力されます。

---
## 📄 ライセンス

MIT License
