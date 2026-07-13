# CS-Cart Ultimate — GitOps demo

[![CI](https://github.com/IT-Mikita/cscart-ultimate-gitops-demo/actions/workflows/ci.yml/badge.svg)](https://github.com/IT-Mikita/cscart-ultimate-gitops-demo/actions/workflows/ci.yml)
[![Staging](https://github.com/IT-Mikita/cscart-ultimate-gitops-demo/actions/workflows/deploy-staging.yml/badge.svg)](https://github.com/IT-Mikita/cscart-ultimate-gitops-demo/actions/workflows/deploy-staging.yml)
[![Production](https://github.com/IT-Mikita/cscart-ultimate-gitops-demo/actions/workflows/deploy-production.yml/badge.svg)](https://github.com/IT-Mikita/cscart-ultimate-gitops-demo/actions/workflows/deploy-production.yml)

Демонстрационный репозиторий для безопасной разработки и автодеплоя двух витрин на CS-Cart Ultimate. Он показывает рабочую структуру проекта без клиентского кода, базы, uploads и доступов к серверам.

## Поток изменений

```mermaid
flowchart LR
    A[Feature branch] -->|Pull request| B[dev]
    B -->|GitHub Actions| C[Staging]
    B -->|Проверено и PR одобрен| D[main]
    D -->|GitHub Actions| E[Production]
```

| Ветка | Назначение | Автоматизация |
| --- | --- | --- |
| `dev` | Интеграция и проверка доработок | Валидация + деплой на staging |
| `main` | Проверенный production-код | Валидация + деплой на production |

## Что хранится в Git

- собственные аддоны в `app/addons/`;
- шаблоны и стили темы в `design/themes/`;
- JavaScript и deploy-скрипты;
- документация, правила для LLM-агентов и GitHub Actions.

Не хранятся: база данных, `var/`, пользовательские изображения/uploads, `config.local.php`, `.env`, SSH-ключи и любые production-секреты.

## Автодеплой

- push в `dev` запускает `.github/workflows/deploy-staging.yml`;
- merge в `main` запускает `.github/workflows/deploy-production.yml`;
- деплой использует GitHub Environments, SSH и `rsync`;
- после реального деплоя Actions проверяет доступность витрины с повторами;
- одновременные деплои одной среды блокируются через `concurrency`;
- в этом публичном примере включён `DEMO_MODE`: Actions выполняет безопасный dry-run без подключения к серверу.

Для реального проекта в environments `staging` и `production` задаются секреты `DEPLOY_HOST`, `DEPLOY_USER`, `DEPLOY_SSH_KEY`, `DEPLOY_KNOWN_HOSTS` и переменная `DEPLOY_PATH`. Подробности — в [runbook](docs/deployment-runbook.md).

## Работа с Codex / Claude Code

Файл [AGENTS.md](AGENTS.md) задаёт агенту границы проекта, правила веток и обязательные проверки. Агент меняет только код, запускает `./tools/validate.sh`, а Git сохраняет понятную историю и позволяет откатить релиз.

> Это sanitized portfolio demo. Он предназначен для демонстрации процесса и не содержит код или данные реального заказчика.
