
FROM ubuntu:24.04

# Install application dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    cowsay \
    fortune-mod \
    fortunes \
    netcat-openbsd \
    ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Add game utilities to PATH
ENV PATH="/usr/games:${PATH}"

# Create a non-root application user
RUN useradd --create-home --shell /bin/bash wisecow \
    && mkdir -p /app \
    && chown -R wisecow:wisecow /app

# Set working directory
WORKDIR /app

# Copy application
COPY --chown=wisecow:wisecow wisecow.sh /app/wisecow.sh

# Set execution permissions
RUN chmod 755 /app/wisecow.sh

# Run application without root privileges
USER wisecow

# Application port
EXPOSE 4499

# Start Wisecow
ENTRYPOINT ["bash", "/app/wisecow.sh"]
