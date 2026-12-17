FROM node:22@sha256:a9d1a8d55c021ed343f07bf360b214da01a663c00e1ea1ab925e64b296611a31 AS build

# CI sets this to true so a missing npm_auth secret fails the build instead of
# silently installing from the public registry. scripts/build-docker.sh leaves
# it false so local builds keep working without a secret.
ARG REQUIRE_NPM_AUTH=false

COPY . /app
WORKDIR /app

RUN corepack enable

# Install through the Takumi Guard registry. ~/.npmrc is written and removed
# inside this single RUN so no credential lands in an image layer.
RUN --mount=type=secret,id=npm_auth \
    REGISTRY_HOST="npm.flatt.tech" && \
    NPM_AUTH=$(cat /run/secrets/npm_auth 2>/dev/null || true) && \
    if [ -z "$NPM_AUTH" ] && [ "$REQUIRE_NPM_AUTH" = "true" ]; then \
        echo "npm_auth secret is required but missing" >&2 && exit 1; \
    fi && \
    if [ -n "$NPM_AUTH" ]; then \
        echo "registry=https://${REGISTRY_HOST}/" > ~/.npmrc && \
        echo "//${REGISTRY_HOST}/:_authToken=${NPM_AUTH}" >> ~/.npmrc; \
    fi && \
    pnpm install --frozen-lockfile && \
    rm -f ~/.npmrc

RUN BUILD_TYPE=docker pnpm run build

# The Release workflow sets this to the release version so that an image
# reporting another version fails to build. It is empty for other builds,
# which report the placeholder version of the repository.
ARG EXPECTED_VERSION=""
RUN if [ -n "$EXPECTED_VERSION" ]; then \
        node scripts/verify-build-version.js "$EXPECTED_VERSION"; \
    fi
# generate NOTICE file
RUN pnpm run license:extract

RUN --mount=type=secret,id=npm_auth \
    REGISTRY_HOST="npm.flatt.tech" && \
    NPM_AUTH=$(cat /run/secrets/npm_auth 2>/dev/null || true) && \
    if [ -z "$NPM_AUTH" ] && [ "$REQUIRE_NPM_AUTH" = "true" ]; then \
        echo "npm_auth secret is required but missing" >&2 && exit 1; \
    fi && \
    if [ -n "$NPM_AUTH" ]; then \
        echo "registry=https://${REGISTRY_HOST}/" > ~/.npmrc && \
        echo "//${REGISTRY_HOST}/:_authToken=${NPM_AUTH}" >> ~/.npmrc; \
    fi && \
    pnpm install --prod && \
    rm -f ~/.npmrc

FROM gcr.io/distroless/nodejs22-debian13:nonroot@sha256:985b7a195968208e02e7af9713e0941b395b71a0cc861f218991076a73a28533
LABEL org.opencontainers.image.source=https://github.com/garoon/garoon-mcp-server

WORKDIR /app
COPY --from=build /app/dist ./dist
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/package.json ./package.json
COPY --from=build /app/LICENSE ./LICENSE
COPY --from=build /app/NOTICE ./NOTICE

# ref. https://github.com/GoogleContainerTools/distroless/tree/main/nodejs#usage
# > The entrypoint of this image is set to "node", so this image expects users to supply a path to a .js file in the CMD.
CMD ["dist/index.js"]
