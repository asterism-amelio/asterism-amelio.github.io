---
name: deploy-asterism-amelio-github-io
description: GitHub Pagesの公開版とプライバシー文書を検証し、表示の不具合から復旧するときに使う。
---

変更前の正常なmainのSHAを控え、python3 delivery/check.py を実行する。公開対象のHTMLに秘密や内部記録を入れない。Pagesの配備元はmain直下。既存のPagesビルドが統合時に自動で開始される。

Delivery の照合ステップは Pages API の最新ビルドが対象SHAで成功したことを確認し、公開中の index.html と privacy.html をバイト比較する。別のビルドを起動しない。新しいmainに進んだ場合は新しい版で確認する。ブラウザでトップからプライバシー文書を開いて確認する。

失敗時はビルドと配信の差を確認する。内容に問題があれば対象変更のrevert PRを統合し、新しいビルドのSHA、旧内容、公開リンクを再確認する。
