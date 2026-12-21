
FROM ubuntu:22.04

# Install application dependencies
RUN apt-get update && apt-get install -y \
    fortune-mod \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy application script
COPY wisecow.sh .

# Give execution permission
RUN chmod +x wisecow.sh

# Add cowsay and fortune to PATH
ENV PATH="/usr/games:${PATH}"

# Expose application port
EXPOSE 4499

# Start the application
CMD ["./wisecow.sh"]
