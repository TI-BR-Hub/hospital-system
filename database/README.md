# Database

Esta pasta guarda os arquivos SQL versionados do projeto.

## Arquivos

- `schema.sql`: estrutura do banco, como tabelas, índices e relacionamentos.
- `seeds.sql`: dados iniciais ou dados de teste para desenvolvimento local.

## Como Aplicar o Schema

Com o MySQL do Docker rodando, aplique o schema:

```bash
docker exec -i hospital_mysql mysql -u hospital_user -phospital_password hospital_system < database/schema.sql
```

## Como Aplicar os Seeds

```bash
docker exec -i hospital_mysql mysql -u hospital_user -phospital_password hospital_system < database/seeds.sql
```

## Fluxo Recomendado

1. Crie ou altere tabelas em `schema.sql`.
2. Aplique o arquivo no banco local.
3. Teste a aplicação.
4. Faça commit das mudanças SQL junto com o código relacionado.
