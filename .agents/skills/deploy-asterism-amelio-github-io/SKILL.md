---
name: deploy-asterism-amelio-github-io
description: GitHub Pagesの本番配備を確認し、公開版とプライバシー文書を検証・復旧するときに使う。
---

変更前の正常なmainのSHAを控え、`python3 delivery/check.py` を実行する。公開対象のHTMLに秘密や内部記録を入れない。

GitHub Pagesの公開元がGitHub Actionsの場合、mainへの統合後、Deliveryが検査と成果物の作成を行う。Pages productionは、同じリポジトリのmainへのpushで成功したDeliveryの試行を検証し、既存の `github-pages` 環境を使って公開する。Actionsの実行記録から、DeliveryとPages productionの両方で対象SHAを確認する。公開された `index.html` と `privacy.html` の照合結果も確認し、ブラウザでトップからプライバシー文書を開く。

移行前に公開元が「ブランチからデプロイ」の場合、GitHub Pagesがmain直下を公開し、DeliveryはPages APIと公開中のHTMLを照合する。公開元の切り替えは、Pages productionがmainに入り、既存の環境と公開対象を確認した段階で行う。

公開元を切り替えた後は、次の通常のPRをmainへ統合し、そのpushで起動したDeliveryと、続いて起動したPages productionの完了を記録する。Deliveryの完了時刻と、同じSHAの `github-pages` 環境への配備完了時刻を照合する。

公開内容に問題がある場合は、対象変更のrevert PRを統合する。復旧版のDelivery、本番配備、公開リンクを確認する。
