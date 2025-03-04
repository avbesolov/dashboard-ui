FROM jitesoft/node-yarn:16-slim AS builder

WORKDIR /app

COPY . .

RUN yarn install && \
    yarn build

FROM jitesoft/node-yarn:16-slim

WORKDIR /app

COPY --from=builder /app/build ./build

RUN yarn global add serve

EXPOSE 3000

CMD ["serve", "-s", "build"]
