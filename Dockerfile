FROM ghcr.io/jwhumphries/tailwindcss:latest@sha256:eafab9f40976c19ccc7922b0d806c2ecbb5d73d2755e9f32c7e32d2d0aed0bc0 AS tailwind

FROM oven/bun:alpine@sha256:da816670775f4c2b4e990b6b1847cf5540dcdc721a42033dd331ce7a88ba6a3b
COPY --from=tailwind /usr/local/bin/tailwindcss /usr/local/bin/
