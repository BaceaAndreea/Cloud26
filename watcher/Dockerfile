# Stage 1 (build stage - optional, just for requirement)
FROM alpine AS build
WORKDIR /app
COPY watcher.sh .

# Stage 2 (runtime)
FROM alpine
WORKDIR /app

RUN apk add --no-cache curl

COPY --from=build /app/watcher.sh .

CMD ["sh", "watcher.sh"]
