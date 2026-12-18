FROM rust:slim-bookworm@sha256:2894403668800b13e1f4fb1bc7ef3e24698c7521f25881f689eca511ee1a961e AS build

WORKDIR /app
COPY . /app
RUN cargo build --release

FROM gcr.io/distroless/cc-debian12:nonroot@sha256:9dac0a79194e45a7da0158a9c6da57b217585af0786db3845d1f0ec1a0dd182f

COPY --from=build /app/target/release/mirage /

ENTRYPOINT [ "/mirage" ]
