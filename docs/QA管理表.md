| No | 質問内容 | 背景（なぜ確認が必要か） | 回答 | 回答の出典 | 反映先 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Q-01 | 稼働率は99.9%でよいですか。またセール中の計画停止や事前増強の方針を教えてください。 | 「1分も止めたくない」と99.9%要件の妥当性・運用条件を確定するため。 | 稼働率は99.9%でよい。セール中は計画停止せず、事前に台数を増やす。 | 確認事項への回答（Q-01） | design/要件一覧.md, design/基本設計書.md |
| Q-02 | ピーク性能はアクセス集計の最大値（1分間700 req/s）基準で設計してよいですか。 | 要件定義書の「10倍」と実測集計に乖離があるため。 | アクセス集計の値（最大1分間 700 req/s）に耐える設計とする。 | 確認事項への回答（Q-02） | design/要件一覧.md, design/パラメータシート.md |
| Q-03 | 操作ログの保管期間は1年でよいですか。 | 要件定義書の「3ヶ月」とヒアリングメモの「1年」が矛盾しているため。 | 1年が正しい。NF-SC-04を「1年」に修正する。 | 確認事項への回答（Q-03） | design/要件一覧.md, design/セキュリティ運用設計書.md |
| Q-04 | 管理画面の接続元は本社グローバルIP（203.0.113.0/28）限定でよいですか。 | 公開範囲とSG/WAF制御ルールを確定するため。 | 本社のグローバルIP（203.0.113.0/28）からのみ許可する。 | 確認事項への回答（Q-04） | design/パラメータシート.md, terraform/ |
| Q-05 | 本社とのVPN接続は今回のスコープ外でよいですか。 | ネットワーク構成とコスト見積もりの範囲を確定するため。 | 今回はIPアドレスが重ならない設計にするだけでよい。 | 確認事項への回答（Q-05） | design/基本設計書.md, terraform/ |
| Q-06 | 決済代行向け固定グローバルIPは最大2つ・変更2週間前提でよいですか。 | NAT/EIP設計と運用手順の制約を確認するため。 | 固定グローバルIPを最大2つ登録可。変更は申請から2週間。 | 確認事項への回答（Q-06） | design/基本設計書.md, design/パラメータシート.md |
| Q-07 | 夜間呼び出しは「サービス停止」「注文できない」の2種別限定でよいですか。 | 運用2名体制でのアラート設計・エスカレーション基準を決めるため。 | 夜間に呼び出すのは「サービス停止」「注文できない」の2種類のみ。 | 確認事項への回答（Q-07） | design/セキュリティ運用設計書.md |
| Q-08 | 東京リージョン障害時は別リージョンへのデータ退避のみでよいですか。 | DR投資とRPO/RTOのバランスを確定するため。 | 大きな投資は不要。データだけは別リージョンに残す。 | 確認事項への回答（Q-08） | design/基本設計書.md, design/コスト試算.md |
| Q-09 | DBエンジンはMySQL 8.0互換（Aurora / RDS）から選定してよいですか。 | 移行方式・コスト・冗長化構成を比較するため。 | MySQL 8.0互換ならAuroraでもRDS for MySQLでもよい。 | 確認事項への回答（Q-09） | design/要件一覧.md, design/基本設計書.md |
```[span_3](start_span)[span_3](end_span)[span_4](start_span)[span_4](end_span)[span_5](start_span)[span_5](end_span)[span_6](start_span)[span_6](end_span)[span_7](start_span)[span_7](end_span)[span_8](start_span)[span_8](end_span)

http://googleusercontent.com/lmdx_content/bRODrfMCwiaXjNOYqTaIwufOpPknrmNhexFhYHsEBegkOEqLwtICijGRrEWtOamOPtiYEIQlmiTlkdFBTtsigzzxsrizueDIqSLazBrgmRyqAFbjVWAGOSuvCswlzHYUpIaFxotzwoqXUyyWAalAjIQuZlCVRjQqYltDRguISXHlypaqLOqRTWUCNrQCeGYTxyrMtWqJIEirjWQnIBvysgHGgDqnPMfxNcONz2618617
