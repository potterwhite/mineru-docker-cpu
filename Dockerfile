FROM python:3.12-slim

RUN pip install --no-cache-dir uv && \
    uv pip install --system -U "mineru[all]"

EXPOSE 8888
CMD ["mineru-api", "--host", "0.0.0.0", "--port", "8888"]
