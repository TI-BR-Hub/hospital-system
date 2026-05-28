# hospital-system

Sistema hospitalar simples desenvolvido com Python e MySQL.

## Requisitos

- Python 3.12+
- Docker
- Git

## Configuração

Crie e ative um ambiente virtual:

```bash
python -m venv venv
source venv/bin/activate
```

Instale as dependências:

```bash
pip install -r requirements.txt
```

Crie o arquivo local de variáveis de ambiente:

```bash
cp .env.example .env
```

Depois, atualize o `.env` com as credenciais do seu banco de dados local.

## Banco de Dados com Docker

Este projeto usa Docker para subir um MySQL local de desenvolvimento.

Inicie o banco:

```bash
docker compose up -d
```

Verifique se o container está rodando:

```bash
docker compose ps
```

Pare o banco:

```bash
docker compose down
```

Pare o banco e apague os dados locais:

```bash
docker compose down -v
```

Use `docker compose down -v` apenas quando quiser recriar o banco do zero.

## Schema do Banco

As mudanças de estrutura do banco devem ficar versionadas na pasta `database/`.

- `database/schema.sql`: criação e alteração de tabelas.
- `database/seeds.sql`: dados iniciais ou dados de teste.

Com o MySQL do Docker rodando, aplique o schema:

```bash
docker exec -i hospital_mysql mysql -u hospital_user -phospital_password hospital_system < database/schema.sql
```

Para aplicar dados de teste:

```bash
docker exec -i hospital_mysql mysql -u hospital_user -phospital_password hospital_system < database/seeds.sql
```

## Variáveis de Ambiente

| Variável | Descrição | Padrão |
| --- | --- | --- |
| `DB_HOST` | Host do MySQL | `localhost` |
| `DB_PORT` | Porta local do MySQL via Docker | `3307` |
| `DB_USER` | Usuário do MySQL | `hospital_user` |
| `DB_PASSWORD` | Senha do MySQL | `hospital_password` |
| `DB_NAME` | Nome do banco de dados MySQL | `hospital_system` |

## Padrão de Commit

Este projeto usa um hook local do Git para validar mensagens de commit no estilo Conventional Commits.

Ative os hooks depois de clonar o projeto:

```bash
git config core.hooksPath .githooks
```

As mensagens de commit devem seguir este formato:

```text
tipo(escopo): descrição com pelo menos 10 caracteres
```

Exemplos:

```text
feat(db): add patient connection setup
fix(auth): validate user password field
docs(readme): document project setup
```

Tipos permitidos:

```text
build, chore, ci, docs, feat, fix, perf, refactor, revert, style, test
```

## GitHub Actions

Este projeto usa GitHub Actions para automação de CI e organização de issues.

### Continuous Integration

O workflow `Continuous Integration` roda automaticamente em:

- `push` para `main`, `develop`, `feature/**` e `fix/**`.
- `pull_request` para `main` e `develop`.

Ele executa as seguintes validações:

- instala as dependências do `requirements.txt`;
- compila os arquivos Python;
- sobe um MySQL temporário;
- aplica `database/schema.sql`;
- aplica `database/seeds.sql`.

O objetivo é garantir que o projeto continua funcionando em um ambiente limpo, não apenas na máquina local.

### Auto Assign Issues

O workflow `Auto Assign Issues` roda quando uma nova issue é aberta.

Ele tenta atribuir automaticamente a issue para a pessoa que a criou. Isso ajuda a evitar issues sem responsável.

Esse workflow precisa estar na branch `main` para funcionar com eventos de issues.

## Issues e Milestones

As issues devem ser usadas para organizar tarefas pequenas e objetivas.

Exemplos:

```text
Criar função para atualizar paciente
Criar queries para médicos
Adicionar testes para queries de pacientes
Criar menu inicial no terminal
```

Use a milestone `v0.1 - Base funcional` para tarefas relacionadas à primeira versão funcional do sistema.

## Fluxo de Branches

Este projeto usa um fluxo simples de branches:

- `main`: branch estável, com código pronto para entrega.
- `develop`: branch de integração para trabalhos concluídos antes de irem para `main`.
- `feature/*`: branches para novas funcionalidades.
- `fix/*`: branches para correções de bugs.

Crie uma nova branch de funcionalidade a partir da `develop`:

```bash
git checkout develop
git checkout -b feature/patient-registration
```

Faça o merge do trabalho concluído de volta na `develop`:

```bash
git checkout develop
git merge feature/patient-registration
```

Faça o merge da `develop` na `main` quando o código estiver estável:

```bash
git checkout main
git merge develop
```
