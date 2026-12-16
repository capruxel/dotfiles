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
