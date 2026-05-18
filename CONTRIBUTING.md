# Contributing to Walk2Dinner

Thanks for your interest in contributing. Here is everything you need to get started.

## Getting Started

1. Fork the repository and clone your fork
2. Follow the setup steps in [README.md](README.md)
3. Create a branch for your change: `git checkout -b your-feature-name`

## Making Changes

- Keep pull requests focused on a single concern
- Match the existing code style (2-space indentation, Ruby community conventions)
- Add or update tests for any behaviour you change
- Update `CHANGELOG.md` under the `[Unreleased]` section

## Commit Messages

Use the imperative mood in the subject line and keep it under 72 characters:

```
Fix email validation to reject strings without a proper domain
Add indexes on trips foreign keys
```

## Submitting a Pull Request

1. Push your branch to your fork
2. Open a pull request against `main`
3. Fill in the PR description: what you changed and why
4. A maintainer will review and either merge or request changes

## Reporting Bugs

Open a GitHub issue with:
- A clear description of the problem
- Steps to reproduce it
- What you expected to happen vs. what actually happened
- Your Ruby and Rails versions (`ruby -v`, `rails -v`)

## Security Issues

Please do not open public issues for security vulnerabilities. Email the maintainer directly so the issue can be addressed before disclosure.
