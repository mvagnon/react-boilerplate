# Project Technical Instructions

## Introduction

This repository is a standalone React Router application. Run commands from the repository root.

Associated services:

- `<backend-service>`: <role>
- `<other-service>`: <role>

## Architecture

```text
app/
├── api/
│   ├── generated/                    # Orval clients, hooks, types and schemas; reuse directly
│   └── http.ts                       # Optional shared transport beyond generated behavior
├── assets/                           # Shared imported assets
├── contexts/                         # Shared contexts/providers across features
├── hooks/                            # Shared non-API state and behavior across features
├── lib/                              # Cross-feature utilities; no more specific owner
├── ui/                               # Shared presentational UI; colocated props/types, no types/
├── routes/                           # Pages composing features/APIs; no feature pages/
└── features/
    └── <feature>/
        ├── components/               # Feature UI; colocated props/types, no types/
        ├── contexts/                 # Feature contexts/providers
        ├── hooks/                    # Non-API feature state and behavior
        ├── schemas/                  # UI/form validation and inferred types; not API contracts
        ├── utils/                    # Pure feature calculations/transforms
        └── constants/                # Feature constants
public/                               # Static assets
```

## Commands

### Run Locally

```bash
bun install --frozen-lockfile   # If needed
bun run dev                     # Web server at `http://localhost:5173/`
```

### Quality Checks

```bash
bun run staticchecks
bun run build # Mandatory before opening a PR
```

### Orval API Sync

```bash
OPENAPI_URL='<url-or-path>' bun run api:sync
```

Note: do not edit generated files.
