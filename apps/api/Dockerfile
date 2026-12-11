# syntax=docker/dockerfile:1
# Build from the repo root:
#   docker build --platform linux/arm64 -f apps/api/Dockerfile -t pack-draft-api .

FROM node:24-bookworm-slim AS base
ENV PNPM_HOME=/pnpm
ENV PATH=$PNPM_HOME:$PATH
RUN corepack enable && corepack prepare pnpm@10.31.0 --activate

FROM base AS build
WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml .npmrc ./
COPY apps/api/package.json apps/api/
COPY apps/mobile/package.json apps/mobile/
RUN pnpm install --frozen-lockfile --filter @pack-draft/api...
COPY apps/api apps/api
RUN pnpm --filter @pack-draft/api build \
  && pnpm --filter @pack-draft/api deploy --prod /out \
  && cp -R apps/api/dist /out/dist \
  && cp -R apps/api/certs /out/certs \
  && mkdir -p /out/drizzle/meta \
  && cp apps/api/drizzle/meta/_journal.json /out/drizzle/meta/_journal.json

FROM node:24-bookworm-slim AS runtime
WORKDIR /app
COPY --from=build --chown=1000:1000 /out ./
ENV NODE_ENV=production
ENV DB_SSL_CA_FILE=/app/certs/rds-global-bundle.pem
USER 1000:1000
EXPOSE 3000
CMD ["node", "dist/server.js"]
