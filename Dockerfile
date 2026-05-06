# syntax=docker/dockerfile:1.7

# ----- Stage 1: install + build the Next.js demo ------------------------
# `cone-editor` is pulled straight from GitHub via the npm `github:` dep
# in package.json, so no separate clone step is needed — `npm ci` does
# it as part of dependency install. `git` has to be present in the
# image for npm to fetch the GitHub source.
FROM node:22-alpine AS builder
RUN apk add --no-cache git
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# ----- Stage 2: runtime (serves the static export) ----------------------
FROM node:22-alpine AS runner
WORKDIR /app
RUN apk add --no-cache curl \
 && npm install -g serve@14.2.4
COPY --from=builder /app/out ./out
ENV PORT=3000
EXPOSE 3000
CMD ["sh", "-c", "serve out -l tcp://0.0.0.0:${PORT}"]
