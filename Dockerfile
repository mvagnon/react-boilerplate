FROM oven/bun:1.4.4-alpine AS manifests
WORKDIR /app
COPY package.json bun.lock ./

FROM manifests AS build
RUN SKIP_INSTALL_SIMPLE_GIT_HOOKS=1 bun install --frozen-lockfile
COPY . .
RUN bun run --bun build

FROM manifests AS production-dependencies
RUN bun install --frozen-lockfile --production

FROM oven/bun:1.4.4-alpine
WORKDIR /app
COPY --from=production-dependencies /app/node_modules ./node_modules
COPY --from=build /app/package.json ./package.json
COPY --from=build /app/build ./build
CMD ["bun", "run", "--bun", "start"]
