[![portfolio](https://img.shields.io/website?url=https%3A%2F%2Fmvagnon.dev&up_message=Visit&label=Portfolio&color=%23007fff)](https://mvagnon.dev)
[![buymeacoffee](https://img.shields.io/badge/Buy%20me%20a%20coffee-Support-yellow?logo=buymeacoffee)](https://buymeacoffee.com/mvagnon)

# React Boilerplate

## Introduction

Standalone React Router application using Vite, Tailwind CSS, and TanStack Query.

## Commands

| Command                                        | Purpose                                          |
| ---------------------------------------------- | ------------------------------------------------ |
| `bun install --frozen-lockfile`                | Install dependencies from the lockfile           |
| `OPENAPI_URL='<url-or-path>' bun run api:sync` | Regenerate API clients, hooks, types and schemas |
| `bun run dev`                                  | Start the React development server               |
| `bun run staticchecks <test-path-or-pattern>`  | Run lint, TypeScript and Knip checks             |
| `bun run lint:fix`                             | Apply automatic lint fixes                       |
| `bun run build`                                | Build the React web app for production           |
| `bun run start`                                | Serve the production build                       |

## Environment Variables

```bash
VITE_API_URL=       # API base URL. If unset, requests use the same origin.
OPENAPI_URL=        # OpenAPI URL or local path. Required only for generation.
```
