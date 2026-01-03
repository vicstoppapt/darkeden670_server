# Game Server Dockerfile - Ubuntu 24.04 with MySQL (glibc 2.39)
# Self-contained image with all libraries, data, scripts, and configs included
FROM ubuntu:24.04

# Install only required runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libmysqlclient21 \
    liblua5.1-0 \
    libxerces-c3.2 \
    libicu74 \
    libcurl4 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Create directories
RUN mkdir -p /home/darkeden/vs/bin \
    /home/darkeden/vs/lib \
    /home/darkeden/vs/conf \
    /home/darkeden/vs/log \
    /home/darkeden/vs/data \
    /home/darkeden/vs/script

# Copy binary
COPY gameserver/gameserver /home/darkeden/vs/bin/

# Copy libraries (all .a files)
COPY shared/lib /home/darkeden/vs/lib/

# Copy game data files (zones, items, NPCs, etc.)
COPY shared/data /home/darkeden/vs/data/

# Copy Lua scripts (zone scripts, skill scripts)
COPY shared/script /home/darkeden/vs/script/

# Copy configuration files
COPY gameserver/conf /home/darkeden/vs/conf/

# Set library path
ENV LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu:/home/darkeden/vs/lib

# Expose ports
EXPOSE 9998/tcp 9997/udp

# Set working directory
WORKDIR /home/darkeden/vs

# Run game server
CMD ["/home/darkeden/vs/bin/gameserver", "-f", "/home/darkeden/vs/conf/gameserver.conf"]

