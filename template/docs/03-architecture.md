# 03 · Architecture

## 1. Stack

<!-- Runtime, framework, database, cache, storage, frontend, hosting. -->

## 2. High-level structure

<!-- Directory layout and responsibilities of major modules/services. -->

## 3. Data model

<!-- Core entities, relationships, key invariants. -->

## 4. External integrations

| Service | Purpose | Failure / retry strategy |
|---|---|---|
| | | |

## 5. Security & privacy

- Authentication & authorization model:
- Secrets & configuration: via environment variables only ([05 Configuration](05-configuration.md)).
- Logging: never log secrets, tokens, credentials, or raw sensitive request bodies.
- Input validation & output escaping:
