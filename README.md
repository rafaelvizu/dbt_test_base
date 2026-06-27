# dbt + PostgreSQL com Docker

Projeto base para desenvolvimento local com **dbt Core** e **PostgreSQL** usando Docker.

## Estrutura

- `docker-compose.yml`: serviços `postgres` e `dbt`
- `docker/dbt/Dockerfile`: imagem do CLI dbt com adapter Postgres
- `profiles/profiles.yml`: perfil do dbt apontando para variáveis de ambiente
- `dbt_project.yml`: configuração do projeto dbt
- `seeds/raw_customers.csv`: dados de exemplo
- `models/`: modelos de transformação

## Pré-requisitos

- Docker
- Docker Compose (plugin `docker compose`)

## Como subir

1. Subir containers:

```bash
docker compose up -d --build
```

2. Verificar conexão dbt -> Postgres:

```bash
docker compose exec dbt dbt debug --profiles-dir /root/.dbt
```

3. Carregar seeds:

```bash
docker compose exec dbt dbt seed --profiles-dir /root/.dbt
```

4. Executar modelos:

```bash
docker compose exec dbt dbt run --profiles-dir /root/.dbt
```

5. Rodar testes:

```bash
docker compose exec dbt dbt test --profiles-dir /root/.dbt
```

## Comando único (seed + run + test)

```bash
docker compose exec dbt dbt build --profiles-dir /root/.dbt
```

## Acessar o Postgres

```bash
docker compose exec postgres psql -U dbt -d analytics
```

Exemplo de consulta:

```sql
select * from public.dim_customers;
```

## Parar ambiente

```bash
docker compose down
```

Para remover também o volume do banco:

```bash
docker compose down -v
```

## Referência

- Instalação local dbt: https://docs.getdbt.com/docs/local/install-dbt?version=2.0
