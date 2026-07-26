# Private Source Audit Summary

The supplied private archive was reviewed only to determine product scope, interface categories, integration risk, and a safe public boundary.

## Archive profile

- 27 source files in the supplied project tree;
- 7 `.mq4` files and 20 `.mqh` files;
- approximately 89,305 decoded source lines;
- 247 `input`/`extern` declarations;
- extensive chart controls and event handling;
- modules associated with market structure, signal checks, order calculation, sessions, currency strength, watchlists, news, prediction reading, security, result calculation, and situation/dataset writing.

## Sensitive capability indicators found

Static review identified production-sensitive categories including:

- order send/close/modify operations;
- file read/write and CSV workflows;
- web requests and a DLL import;
- custom-indicator integration;
- hundreds of UI-control creation calls coupled to private runtime state;
- feature/dataset and prediction-related workflows.

These findings make direct source minimization unsafe: a small copied helper or event path could expose formulas, configuration vocabulary, file contracts, or production behavior. The public demo was therefore rebuilt independently.

## Publication conclusion

Do not publish any file from the supplied archive. Publish only the clean-room package in this ZIP, preferably through a fresh local checkout or a new orphan branch after running the security checks.
