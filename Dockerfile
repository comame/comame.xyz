FROM node:latest as builder

COPY . /root/build
WORKDIR /root/build

RUN npm ci && npm run tailwind:build

RUN cp -r assets out/ && \
    cp -r pages out/ && \
    cp -r tools out/ && \
    cp -r dist out/ && \
    cp index.html style.css app.js out/

FROM scratch

COPY --from=builder /root/build/out /
