# Security Checklist

Run this checklist before every public push.

## Files

- [ ] Only intended public files are staged.
- [ ] No original private `.mq4`, `.mqh`, `.ex4`, `.set`, CSV, model, log, or config files are present.
- [ ] No archive of the private project is present.
- [ ] No screenshots expose setup values, account numbers, broker details, file paths, or credentials.

## Source scan

- [ ] Search for `OrderSend`, `OrderClose`, `OrderModify`, `FileOpen`, `FileWrite`, `FileRead`, `WebRequest`, `#import`, `ShellExecute`, and `iCustom`.
- [ ] Search for passwords, tokens, email credentials, Telegram tokens, account numbers, machine IDs, Windows usernames, and absolute paths.
- [ ] Search for names of private includes, indicators, models, datasets, and presets.
- [ ] Confirm the public EA imports no private files and embeds no compiled resources.

## Git history

- [ ] Review `git status --short` before commit.
- [ ] Review `git diff --cached` before commit.
- [ ] Run a secret scanner on the entire repository and history.
- [ ] Confirm no prior commit contains the private archive or source.
- [ ] If private material ever entered history, rewrite history or recreate the public repository; deleting it in a later commit is insufficient.

## Release wording

- [ ] README clearly says synthetic UI demo.
- [ ] README does not claim real signals, execution, dataset generation, or performance.
- [ ] Preview image is labeled as public demo/mockup.
- [ ] Risk disclaimer is present.
