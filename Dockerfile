FROM python:3.10-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir "cython<3.0" wheel \
    && pip install --no-cache-dir --no-build-isolation pyyaml==5.4.1 \
    && pip install --no-cache-dir -r requirements.txt

COPY . .

ENV FLASK_APP=market
EXPOSE 5000
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]