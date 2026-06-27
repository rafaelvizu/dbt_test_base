FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/app

RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir dbt-core dbt-postgres

CMD ["bash"]
