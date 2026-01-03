# DarkEden v670 Development Container
# Based on Ubuntu 22.04 (LTS) for modern compatibility
# Can be adjusted to Ubuntu 20.04 or 18.04 if needed

FROM ubuntu:22.04

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# Install base development tools
RUN apt-get update && apt-get install -y \
    # Build essentials
    build-essential \
    g++ \
    gcc \
    make \
    cmake \
    # MySQL
    mysql-server \
    mysql-client \
    libmysqlclient-dev \
    # Lua 5.1 (we'll compile from source for exact version)
    wget \
    curl \
    # Compression
    zlib1g-dev \
    # SSL
    libssl-dev \
    # Other utilities
    git \
    vim \
    nano \
    sudo \
    # Cleanup
    && rm -rf /var/lib/apt/lists/*

# Create vscode user (standard devcontainer user)
RUN useradd -m -s /bin/bash vscode && \
    echo "vscode ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Install Lua 5.1.3 from source
WORKDIR /tmp
RUN wget https://www.lua.org/ftp/lua-5.1.3.tar.gz && \
    tar -xzf lua-5.1.3.tar.gz && \
    cd lua-5.1.3 && \
    make linux && \
    make install INSTALL_TOP=/usr/local/lua-5.1.3 && \
    cd .. && \
    rm -rf lua-5.1.3 lua-5.1.3.tar.gz

# Install Xerces-C++ from package (or can compile from source)
RUN apt-get update && apt-get install -y \
    libxerces-c-dev \
    && rm -rf /var/lib/apt/lists/*

# Install FreeTDS for Sybase support
RUN apt-get update && apt-get install -y \
    freetds-dev \
    freetds-bin \
    && rm -rf /var/lib/apt/lists/*

# Install ICU libraries
RUN apt-get update && apt-get install -y \
    libicu-dev \
    && rm -rf /var/lib/apt/lists/*

# Try to install STLPort (may need manual compilation)
# For now, we'll use modern libstdc++ and update Makefiles
# STLPort can be added later if needed

# Set up workspace directory
WORKDIR /workspace

# Create necessary directories
RUN mkdir -p /workspace/src && \
    mkdir -p /workspace/bin && \
    mkdir -p /workspace/lib && \
    mkdir -p /workspace/log && \
    mkdir -p /home/darkeden/vs

# Set permissions
RUN chown -R vscode:vscode /workspace && \
    chown -R vscode:vscode /home/darkeden

# Switch to vscode user
USER vscode

# Set environment variables
ENV PATH="/usr/local/lua-5.1.3/bin:${PATH}"
ENV LD_LIBRARY_PATH="/usr/local/lua-5.1.3/lib:${LD_LIBRARY_PATH}"

# Default command
CMD ["/bin/bash"]

