FROM ruby:3.3-slim-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential git imagemagick pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /site
