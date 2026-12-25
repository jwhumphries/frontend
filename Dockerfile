FROM ghcr.io/jwhumphries/tailwindcss:latest@sha256:eafab9f40976c19ccc7922b0d806c2ecbb5d73d2755e9f32c7e32d2d0aed0bc0 AS tailwind

FROM oven/bun:alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645
COPY --from=tailwind /usr/local/bin/tailwindcss /usr/local/bin/
