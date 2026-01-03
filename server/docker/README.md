# DarkEden Docker Setup

Lightweight Docker containers for DarkEden v670 servers using Debian Slim base images.

## 🐳 Architecture

Three separate containers running on one machine:
- **loginserver** - Authentication server (512MB RAM, 0.5 CPU)
- **sharedserver** - Guild/Friend server (512MB RAM, 0.5 CPU)
- **gameserver** - Main game server (4GB RAM, 4 CPU)
- **mysql** - Database server

## 📋 Prerequisites

- Docker and Docker Compose installed
- Server binaries built (use `build-*.sh` scripts or `prepare-and-build.sh`)
- Data files in `docker/shared/data/` (already included in images)

## 🚀 Quick Start

### 1. Build Binaries (if not already built)

```bash
cd server/docker
./prepare-and-build.sh
```

This will:
- Build all server binaries
- Copy binaries to Docker directories
- Build Docker images (self-contained)

**Note:** Images are self-contained - all files (libs, data, scripts, configs) are included in the images.

```bash
docker-compose build
```

### 3. Start Services

```bash
docker-compose up -d
```

### 4. Check Status

```bash
docker-compose ps
docker-compose logs -f
```

## 📁 Directory Structure

```
docker/
├── docker-compose.yml          # Orchestration file
├── setup-docker.sh             # Setup script
├── README.md                  # This file
├── loginserver/
│   ├── Dockerfile              # Login server image
│   ├── loginserver             # Binary (copied by setup)
│   └── conf/
│       └── loginserver.conf    # Config (Docker-ready)
├── sharedserver/
│   ├── Dockerfile              # Shared server image
│   ├── sharedserver            # Binary (copied by setup)
│   └── conf/
│       └── sharedserver.conf  # Config (Docker-ready)
├── gameserver/
│   ├── Dockerfile              # Game server image
│   ├── gameserver              # Binary (copied by setup)
│   └── conf/
│       └── gameserver.conf     # Config (Docker-ready)
└── shared/
    ├── lib/                    # Shared libraries (mounted)
    ├── data/                   # Game data files (mounted)
    └── script/                 # Lua scripts (mounted)
```

## 🔧 Configuration

### Network Configuration

Containers communicate using Docker service names:
- `loginserver` → accessible at `loginserver:9999`
- `sharedserver` → accessible at `sharedserver:9977`
- `gameserver` → accessible at `gameserver:9998`
- `mysql` → accessible at `mysql:3306`

### Config Files

Config files are pre-configured for Docker:
- Database host: `mysql` (container name)
- Login server IP: `loginserver` (container name)
- Shared server IP: `sharedserver` (container name)

Edit configs in `docker/*/conf/` if needed.

## 📊 Resource Limits

Default resource limits (can be adjusted in `docker-compose.yml`):

| Service | CPU Limit | Memory Limit | CPU Reserve | Memory Reserve |
|---------|-----------|--------------|-------------|----------------|
| loginserver | 0.5 | 512MB | 0.25 | 256MB |
| sharedserver | 0.5 | 512MB | 0.25 | 256MB |
| gameserver | 4.0 | 4GB | 2.0 | 2GB |
| mysql | - | - | - | - |

## 🛠️ Common Commands

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f loginserver
docker-compose logs -f sharedserver
docker-compose logs -f gameserver
docker-compose logs -f mysql
```

### Restart Services

```bash
# All services
docker-compose restart

# Specific service
docker-compose restart gameserver
```

### Stop Services

```bash
docker-compose down
```

### Stop and Remove Volumes (⚠️ deletes database data!)

```bash
docker-compose down -v
```

### Rebuild After Changes

```bash
# Rebuild specific service
docker-compose build loginserver
docker-compose up -d loginserver

# Rebuild all
docker-compose build
docker-compose up -d
```

### Execute Commands in Containers

```bash
# Shell access
docker-compose exec gameserver /bin/bash

# Check files
docker-compose exec gameserver ls -la /home/darkeden/vs/data

# Check processes
docker-compose exec gameserver ps aux
```

## 🔍 Troubleshooting

### Container Won't Start

```bash
# Check logs
docker-compose logs [service-name]

# Check container status
docker-compose ps

# Check if ports are in use
netstat -tuln | grep -E "9999|9998|9997|9977|3306"
```

### Database Connection Issues

```bash
# Check MySQL is running
docker-compose ps mysql

# Check MySQL logs
docker-compose logs mysql

# Test connection from container
docker-compose exec gameserver mysql -h mysql -u elcastle -pelca005 DARKEDEN
```

### Missing Files

```bash
# Re-run setup
./setup-docker.sh

# Check if files exist
ls -lh docker/loginserver/loginserver
ls -lh docker/sharedserver/sharedserver
ls -lh docker/gameserver/gameserver
ls -lh docker/shared/lib/*.a | head -5
```

### Permission Issues

```bash
# Make binaries executable
chmod +x docker/*/loginserver
chmod +x docker/*/sharedserver
chmod +x docker/*/gameserver
```

## 📦 Image Sizes

Expected image sizes (after build):
- **loginserver**: ~150MB (Debian Slim + dependencies)
- **sharedserver**: ~130MB (Debian Slim + dependencies)
- **gameserver**: ~200MB (Debian Slim + dependencies)
- **mysql**: ~500MB (official MySQL image)

Total: ~980MB base images + data volumes

## 🔐 Security Notes

- Default passwords are in config files - **change them for production!**
- Database is exposed on port 3306 - consider removing port mapping for production
- Containers run as root - consider adding non-root user for production

## 🔄 CI/CD Pipeline

The server includes a complete CI/CD pipeline using GitHub Actions:

### Quick Start

**Local Testing:**
```bash
cd docker
./build-with-docker.sh
```

**GitHub Actions:**
- Automatically runs on push/PR
- Builds all three servers
- Creates downloadable artifacts
- Builds Docker images (main/master branch)

### Documentation

- **[CI/CD Guide](docs/CI_CD.md)** - Complete CI/CD documentation
- **[Build Pipeline](docs/BUILD_PIPELINE.md)** - Build process details

## 📚 Additional Resources

- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [CI/CD Pipeline](docs/CI_CD.md) - GitHub Actions workflow
- [DarkEden Architecture](../../README.md)
- [Server Startup Guide](../modernization/docs/TESTING_GUIDE.md)

---

**Last Updated:** January 2025

