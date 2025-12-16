FROM python:3.12-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libxml2-dev \
        libxslt-dev \
        gcc \
        libc-dev && \
    pip install --no-cache-dir lxml && \
    apt-get purge -y gcc libc-dev && \
    apt-get autoremove -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

