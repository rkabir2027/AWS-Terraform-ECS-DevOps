# Stage 1: Builder
FROM alpine:3.21 AS builder

WORKDIR /app

COPY index.html .

# Create named non-root user
RUN addgroup -S -g 1001 devops && \
    adduser -S -D -u 1001 -G devops devops

# Stage 2: Runtime
FROM nginxinc/nginx-unprivileged:stable-alpine

# Copy user and group definitions
COPY --from=builder /etc/passwd /etc/passwd
COPY --from=builder /etc/group /etc/group

# Copy HTML
COPY --from=builder --chown=1001:1001 \
    /app/index.html /usr/share/nginx/html/index.html

# Run as non-root
USER devops

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
    CMD wget -q --spider http://127.0.0.1:8080/ || exit 1