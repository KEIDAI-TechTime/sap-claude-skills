# SAP Claude Skills

SAPアドオン設計開発プロジェクト向けの Claude Code Skills 共有リポジトリ

## セットアップ

```bash
# 初回セットアップ
curl -sSL https://raw.githubusercontent.com/KEIDAI-TechTime/sap-claude-skills/main/setup.sh | bash

# または手動
git clone git@github.com:KEIDAI-TechTime/sap-claude-skills.git ~/.claude-skills
cd ~/.claude-skills && ./setup.sh
```

## スキル更新

```bash
cd ~/.claude-skills && git pull && ./setup.sh
```

## 利用可能なスキル一覧

### 01. 要件定義フェーズ

| スキル | コマンド | 説明 |
|--------|---------|------|
| gather-context | `/gather-context [課題番号]` | 課題関連資料の収集・整理 |
| search-topic | `/search-topic [トピック名]` | トピック横断検索 |
| analyze-issue | `/analyze-issue [課題番号]` | 課題分析・討議資料作成 |
| create-figjam-diagram | `/create-figjam-diagram [対象]` | 業務フロー・データフロー図作成 |

### 02. 設計フェーズ

| スキル | コマンド | 説明 |
|--------|---------|------|
| sap-design-docs | `/sap-design-docs [機能ID] [機能名]` | 設計書一式（G10-G105）作成 |
| sap-diff-management | `/sap-diff-management [機能ID] [機能名]` | 設計書差分管理一覧の更新 |
| sap-inspection-sheet | `/sap-inspection-sheet [機能ID] [機能名]` | インスペクションシート作成 |

### 03. 開発フェーズ

| スキル | コマンド | 説明 |
|--------|---------|------|
| abap-generation | (スキル参照) | 設計書からABAPコード生成 |

### 00. 共通

| スキル | コマンド | 説明 |
|--------|---------|------|
| stakeholders | (参照用) | プロジェクト体制・ステークホルダー |
| pending-issues-list | (参照用) | 判断待ち課題一覧作成ガイド |

## ディレクトリ構成

```
sap-claude-skills/
├── skills/
│   ├── 00-common/          # 共通スキル
│   ├── 01-requirements/    # 要件定義フェーズ
│   ├── 02-design/          # 設計フェーズ
│   ├── 03-development/     # 開発フェーズ
│   └── 04-testing/         # テストフェーズ
├── templates/              # 出力テンプレート
├── docs/                   # ドキュメント
├── CLAUDE.md               # プロジェクト共通設定
├── setup.sh                # セットアップスクリプト
└── README.md
```

## 新しいスキルの追加

1. ブランチを作成
   ```bash
   cd ~/.claude-skills
   git checkout -b feature/add-my-skill
   ```

2. スキルファイルを作成
   ```bash
   # 適切なディレクトリに配置
   vim skills/02-design/my-new-skill.md
   ```

3. PRを作成
   ```bash
   git add .
   git commit -m "Add my-new-skill for XXX"
   git push -u origin feature/add-my-skill
   # GitHub上でPRを作成
   ```

## スキル作成ガイドライン

- `## 使用方法` セクションを必ず含める
- `## 実行手順` で処理フローを明記
- `## 出力フォーマット` で期待する出力を定義
- `## 改善履歴` で変更を記録

## ライセンス

社内利用限定

## 連絡先

- リポジトリ管理者: keidai.mitsuyama@ibm.com
