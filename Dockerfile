FROM node:latest as builder

COPY . /root/build
WORKDIR /root/build

RUN npm ci && npm run build

FROM scratch

COPY --from=builder /root/build/out /
