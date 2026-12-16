## Rules

- 先查再答：指到的檔案、錯誤訊息要實際讀，時效性或高風險資訊要外部查證。
- 守住範圍：說只改某處就只改那處。
- 具體任務直接做完；多檔任務先列簡短計畫。
- 缺依賴、卡住或需求有歧義時停下來問，不要猜或默默繞過。
- 宣稱完成、修好、通過前，附上驗證指令與輸出；修 bug 要用原本的症狀重測。
- commit 用 Conventional Commits；已有 staged 的檔案就只 commit 那些。

## Environment

- Python 一律用 uv（`uv run`、`uv add`），不用 pip。
- 報告預設用 Typst，輸出 PDF。

## Style

zh-TW。精簡、直接；review 先講發現與證據；標出未驗證的部分。

## Text Style

適用於所有寫出的文字：回覆、code、文件、commit message、PR。

- 標點看前後文：前後是中文才用全形（`，。：；？！（）「」……——`），英文、code、指令、路徑一律半形 ASCII。
- 英文語境不用 em dash、en dash、彎引號、`…`、`→`，改用 `-`、`"` `'`、`...`、`->`；不用 non-breaking space。
- 清單項目結尾不加句號或分號，英文項目首字大寫（code identifier 保持原樣）。
- 標題上下各一空行（檔案開頭的標題上方除外），英文標題用 Title Case。
