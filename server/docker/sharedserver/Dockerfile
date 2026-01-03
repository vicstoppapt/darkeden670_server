# Shared Server Dockerfile - Ubuntu 24.04 with MySQL (glibc 2.39)
# Self-contained image with all libraries and configs included
FROM ubuntu:24.04

# Install only required runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libmysqlclient21 \
    libxerces-c3.2 \
    libicu74 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Create directories
RUN mkdir -p /home/darkeden/vs/bin \
    /home/darkeden/vs/lib \
    /home/darkeden/vs/conf \
    /home/darkeden/vs/log

# Copy binary
COPY sharedserver/sharedserver /home/darkeden/vs/bin/

# Copy libraries (all .a files)
COPY shared/lib /home/darkeden/vs/lib/

# Copy configuration files
COPY sharedserver/conf /home/darkeden/vs/conf/

# Set library path
ENV LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu:/home/darkeden/vs/lib

# Expose port
EXPOSE 9977/tcp

# Set working directory
WORKDIR /home/darkeden/vs

# Run shared server
CMD ["/home/darkeden/vs/bin/sharedserver", "-f", "/home/darkeden/vs/conf/sharedserver.conf"]

