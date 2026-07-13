# Agent instructions

This repository contains a sanitized CS-Cart Ultimate code-only deployment example.

## Scope

- Change application code only: `app/addons`, `design/themes`, `js`, workflow and documentation files.
- Never add the database, `var/`, uploads, `images/`, `config.local.php`, `.env`, credentials, hostnames, or customer data.
- Keep the demo compatible with PHP 8.1+ and CS-Cart Ultimate conventions.

## Git workflow

- Create focused changes from `dev`.
- Open pull requests into `dev` for review and staging checks.
- Promote the tested `dev` commit to `main` through a pull request.
- Never force-push `main` or bypass a failing check.

## Definition of done

1. Run `./tools/validate.sh`.
2. Explain the user-visible effect and rollback path.
3. Do not claim deployment succeeded until the matching GitHub Actions run is green.
