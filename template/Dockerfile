# Stage 1: Builder
FROM python:3.10-slim AS builder
WORKDIR /build
COPY pyproject.toml .
COPY src/__init__.py src/__init__.py
RUN pip install --no-cache-dir --prefix=/install .

# Stage 2: Runtime
FROM nvidia/cuda:12.1.0-runtime-ubuntu22.04 AS runtime
RUN apt-get update && apt-get install -y --no-install-recommends python3.10 python3-pip && \
    apt-get clean && rm -rf /var/lib/apt/lists/*
RUN useradd --create-home researcher
USER researcher
WORKDIR /home/researcher/app
COPY --from=builder /install /usr/local
COPY --chown=researcher src/ src/
COPY --chown=researcher configs/ configs/
HEALTHCHECK --interval=30s --timeout=5s CMD python3 -c "import torch; print('OK')" || exit 1
ENTRYPOINT ["python3", "-m", "my_ai_project"]
