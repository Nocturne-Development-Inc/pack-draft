# syntax=docker/dockerfile:1
# Build from the repo root:
#   docker buildx build --platform linux/arm64 --provenance=false \
#     -f apps/api/lambdas/migrate/Dockerfile -t pack-draft-migrate .

FROM --platform=$BUILDPLATFORM node:24-bookworm-slim AS build
ENV PNPM_HOME=/pnpm
ENV PATH=$PNPM_HOME:$PATH
RUN corepack enable && corepack prepare pnpm@10.31.0 --activate
WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml .npmrc ./
COPY apps/api/package.json apps/api/
COPY apps/mobile/package.json apps/mobile/
RUN pnpm install --frozen-lockfile --filter @pack-draft/api...
COPY apps/api apps/api
RUN pnpm --filter @pack-draft/api exec tsc -p lambdas/tsconfig.build.json \
  && pnpm --filter @pack-draft/api deploy --prod /out \
  && cp -R apps/api/dist-lambdas/. /out/ \
  && cp -R apps/api/drizzle /out/drizzle \
  && cp -R apps/api/certs /out/certs

FROM --platform=linux/arm64 public.ecr.aws/lambda/nodejs:24
COPY --from=build /out/ ${LAMBDA_TASK_ROOT}/
ENV NODE_ENV=production
ENV DB_SSL_CA_FILE=${LAMBDA_TASK_ROOT}/certs/rds-global-bundle.pem
CMD ["lambdas/migrate/handler.handler"]
