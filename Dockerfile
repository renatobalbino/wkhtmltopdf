# Stage 1: Get wkhtmltopdf binary
FROM surnet/alpine-wkhtmltopdf:3.23.2-024b2b2-full AS wkhtmltopdf

# Stage 2: Final image
FROM alpine:edge

# Install dependencies for wkhtmltopdf
RUN apk add --no-cache \
    libstdc++ \
    libx11 \
    libxrender \
    libxext \
    libssl3 \
    ca-certificates \
    fontconfig \
    freetype \
    ttf-dejavu \
    ttf-droid \
    ttf-freefont \
    ttf-liberation \
    # more fonts
  && apk add --no-cache --virtual .build-deps \
    msttcorefonts-installer \
  # Install microsoft fonts
  && update-ms-fonts \
  && fc-cache -f \
  # Clean up when done
  && rm -rf /tmp/* \
  && apk del .build-deps

# Copy binaries from stage 1
COPY --from=wkhtmltopdf /bin/wkhtmltopdf /bin/wkhtmltopdf
COPY --from=wkhtmltopdf /bin/wkhtmltoimage /bin/wkhtmltoimage
COPY --from=wkhtmltopdf /lib/libwkhtmltox* /lib/

# Create a non-root user
RUN addgroup -S wkhtml && adduser -S wkhtml -G wkhtml \
    && mkdir -p /data /var/cache/fontconfig \
    && chown wkhtml:wkhtml /data /var/cache/fontconfig

# Set working directory
WORKDIR /data

# Run as non-root user
USER wkhtml

# Entrypoint
ENTRYPOINT ["wkhtmltopdf"]

# Default command (help)
CMD ["--help"]
