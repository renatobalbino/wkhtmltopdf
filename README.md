# Secure wkhtmltopdf Docker Project (Alpine Based)

This project provides a hardened and efficient Docker image for `wkhtmltopdf` 0.12.6.1, running on **Alpine Linux 3.20**.

## Key Features
- **Alpine Base**: Fully compatible with other Alpine-based projects (PHP Alpine, Python Alpine, etc.).
- **Small Footprint**: Only ~127MB (compared to ~345MB for Debian-based versions).
- **Non-root user**: The container runs under the `wkhtml` user.
- **Improved Font Support**: Included DejaVu fonts and support for others.

## Usage

### Building using the script (Recommended)
O script `build.sh` facilita o build e opcionalmente o envio para o Docker Hub:
```bash
./build.sh
```

### Generating a PDF from a URL
```bash
docker run --rm -v $(pwd):/data --user $(id -u):$(id -g) wkhtmltopdf-alpine:latest https://google.com output.pdf
```

### Using in another Alpine project (Multi-stage build)
Agora é muito simples integrar com outros projetos Alpine:

```dockerfile
FROM alpine:3.20

# Instale as dependências necessárias no seu projeto
RUN apk add --no-cache \
    libstdc++ libx11 libxrender libxext libssl3 \
    ca-certificates fontconfig freetype ttf-dejavu \
    libpng libjpeg-turbo

# Copie o binário desta imagem
COPY --from=renatobalbino/wkhtmltopdf:latest /usr/bin/wkhtmltopdf /usr/bin/wkhtmltopdf
COPY --from=renatobalbino/wkhtmltopdf:latest /usr/bin/wkhtmltoimage /usr/bin/wkhtmltoimage

ENTRYPOINT ["/usr/bin/wkhtmltopdf"]
```

## Troubleshooting: "wkhtmltopdf: not found"
Se você encontrar este erro mesmo com o binário presente, verifique se a sua imagem base de destino é baseada em Alpine. Esta imagem foi feita **especificamente** para ser compatível com Alpine.

## Important Considerations
> [!WARNING]
> `wkhtmltopdf` está oficialmente sem manutenção. Use com cuidado ao processar HTML não confiável.
