FROM node:22-bookworm AS frontend

WORKDIR /app
RUN npm install -g pnpm@10
COPY web/ ./web/
RUN pnpm --dir web install --frozen-lockfile
RUN pnpm --dir web build

FROM golang:1.26-bookworm AS builder

WORKDIR /app
COPY . .
COPY --from=frontend /app/web/dist ./internal/webassets/dist

RUN CGO_ENABLED=0 go build -tags release \
    -o /sa-mp-pilot ./cmd/sa-mp-pilot

FROM node:22-bookworm-slim

WORKDIR /app
COPY --from=builder /sa-mp-pilot /app/sa-mp-pilot

RUN mkdir -p /app/data

EXPOSE 8080

CMD ["/app/sa-mp-pilot", "-addr", "0.0.0.0:8080", "-data", "/app/data"]
