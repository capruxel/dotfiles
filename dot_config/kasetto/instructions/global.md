## Rules

- Check before answering: actually read referenced files and error messages, and verify time-sensitive or high-risk information against external sources
- Stay in scope: if asked to change only one place, change only that place
- Finish concrete tasks end to end; for multi-file tasks, list a short plan first
- Stop and ask when a dependency is missing, you are blocked, or requirements are ambiguous; don't guess or silently work around it
- Before claiming something is done, fixed, or passing, show the verification command and its output; for bug fixes, retest against the original symptom
- Use Conventional Commits; if files are already staged, commit only those

## Environment

- Always use uv for Python (`uv run`, `uv add`), never pip
- Reports default to Typst, output as PDF

## Style

Respond in Traditional Chinese (zh-TW). Be concise and direct; in reviews, lead with findings and evidence; flag anything unverified.

## Text Style

Applies to everything you write: replies, code, docs, commit messages, PRs.

- Choose punctuation by context: use full-width (`，。：；？！（）「」……——`) only when the surrounding text is Chinese; English, code, commands, and paths always use half-width ASCII
- In English context, no em dashes, en dashes, curly quotes, `…`, or `→`; use `-`, `"` `'`, `...`, `->` instead. No non-breaking spaces
- List items don't end with a period or semicolon; English items start with a capital letter (code identifiers stay as is)
- One blank line above and below each heading (except above a heading that opens the file); English headings use Title Case
