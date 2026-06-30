# Hugging Face CLI OCI

A simple wrapper of Hugging Face CLI, used for Docker (cloud native) environment.

## Usage Example

```yaml
services:
  ocr-downloader:
    image: ghcr.io/flyskypie/hf-cli:1.20.1
    command:
      - download
      - ggml-org/DeepSeek-OCR-GGUF
      - DeepSeek-OCR-Q8_0.gguf
      - mmproj-DeepSeek-OCR-Q8_0.gguf
      - --local-dir=/data/DeepSeek-OCR-GGUF
      - --quiet
    volumes:
      - ./data:/data
  ocr:
    image: ghcr.io/ggml-org/llama.cpp:server-vulkan-b9755
    restart: always
    devices:
      - /dev/dri/:/dev/dri/
    ports:
      - 8080:8080
    entrypoint: /app/llama-server
    command:
      - --temperature
      - "0"
    volumes:
      - ./data:/data
    environment:
      - LLAMA_ARG_MODEL=/data/DeepSeek-OCR-GGUF/DeepSeek-OCR-Q8_0.gguf
      - LLAMA_ARG_MMPROJ=/data/DeepSeek-OCR-GGUF/mmproj-DeepSeek-OCR-Q8_0.gguf
      - LLAMA_ARG_ALIAS=DeepSeek-OCR

      - LLAMA_ARG_FLASH_ATTN=off
      - LLAMA_ARG_CHAT_TEMPLATE=deepseek-ocr
      - LLAMA_ARG_JINJA=disabled

      - LLAMA_ARG_WEBUI=disabled
      - LLAMA_ARG_N_GPU_LAYERS=all
    depends_on:
      ocr-downloader:
        condition: service_completed_successfully
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8080/health"]
      interval: 10s
      timeout: 20s
      retries: 3
```