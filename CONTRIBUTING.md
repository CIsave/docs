# Contributing

Thanks for helping improve the CIsave docs!

## How to contribute

1. Fork this repository and create a branch.
2. Edit the Markdown files. Docs live in one folder per language: `en`, `zh-CN`, `ja`, `ko`, `de`, `es`.
3. Open a pull request describing the change.

## Guidelines

- **English (`en/`) is the source of truth.** When you change facts (prices, limits, endpoints), update every language or note in the PR which ones still need updating.
- Every language folder must contain the same 12 files.
- Write natural, native phrasing — not word-for-word translation.
- Keep code blocks, runner labels, URLs and API paths unchanged.
- Use relative links between pages.
- Never include secrets, tokens or personal data.

## Checks

Run `./scripts/check.sh` before opening a PR. It verifies that every locale has all files.

## License

By contributing, you agree that your contributions are licensed under CC BY 4.0.
