# hospital-system

Simple hospital system built with Python and MySQL.

## Requirements

- Python 3.12+
- MySQL
- Git

## Setup

Create and activate a virtual environment:

```bash
python -m venv venv
source venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Create your local environment file:

```bash
cp .env.example .env
```

Then update `.env` with your local database credentials.

## Environment Variables

| Variable | Description | Default |
| --- | --- | --- |
| `DB_HOST` | MySQL host | `localhost` |
| `DB_PORT` | MySQL port | `3306` |
| `DB_USER` | MySQL user | Required |
| `DB_PASSWORD` | MySQL password | Required |
| `DB_NAME` | MySQL database name | Required |

## Commit Standard

This project uses a local Git hook to validate commit messages with a Conventional Commits style.

Enable the hooks after cloning:

```bash
git config core.hooksPath .githooks
```

Commit messages must follow this format:

```text
tipo(escopo): descrição com pelo menos 10 caracteres
```

Examples:

```text
feat(db): add patient connection setup
fix(auth): validate user password field
docs(readme): document project setup
```

Allowed types:

```text
build, chore, ci, docs, feat, fix, perf, refactor, revert, style, test
```
