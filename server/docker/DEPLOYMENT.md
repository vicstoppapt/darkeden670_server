# Docker Deployment Guide - Self-Contained Images

All Docker images are now **self-contained** - everything is baked into the images. No external files needed!

## 📦 What's Included in Images

### **Login Server Image**
- ✅ Binary (`loginserver`)
- ✅ Libraries (`shared/lib/*.a`)
- ✅ Configuration (`loginserver/conf/*.conf`)

### **Shared Server Image**
- ✅ Binary (`sharedserver`)
- ✅ Libraries (`shared/lib/*.a`)
- ✅ Configuration (`sharedserver/conf/*.conf`)

### **Game Server Image**
- ✅ Binary (`gameserver`)
- ✅ Libraries (`shared/lib/*.a`)
- ✅ Game Data (`shared/data/` - 2,836+ files)
- ✅ Lua Scripts (`shared/script/` - zone/skill scripts)
- ✅ Configuration (`gameserver/conf/*.conf`)

## 🚀 Building Images

### **Build All Images**
```bash
cd server/docker
docker compose build
```

### **Build Individual Images**
```bash
# Build loginserver only
docker compose build loginserver

# Build sharedserver only
docker compose build sharedserver

# Build gameserver only
docker compose build gameserver
```

## 📤 Deployment Options

### **Option 1: Save/Load Images (Simple)**

**On build machine:**
```bash
cd server/docker

# Build all images
docker compose build

# Save images to tar file
docker save -o darkeden-images.tar \
  docker-loginserver:latest \
  docker-sharedserver:latest \
  docker-gameserver:latest
```

**On server:**
```bash
# Copy darkeden-images.tar and docker-compose.yml to server
# Then:

# Load images
docker load -i darkeden-images.tar

# Start services (only need docker-compose.yml)
docker compose up -d
```

### **Option 2: Docker Registry (Recommended for Production)**

**On build machine:**
```bash
cd server/docker

# Build images
docker compose build

# Tag for registry
docker tag docker-loginserver:latest your-registry/darkeden-loginserver:latest
docker tag docker-sharedserver:latest your-registry/darkeden-sharedserver:latest
docker tag docker-gameserver:latest your-registry/darkeden-gameserver:latest

# Push to registry
docker push your-registry/darkeden-loginserver:latest
docker push your-registry/darkeden-sharedserver:latest
docker push your-registry/darkeden-gameserver:latest
```

**On server:**
```bash
# Update docker-compose.yml to use registry images:
# services:
#   loginserver:
#     image: your-registry/darkeden-loginserver:latest
#     ...

# Pull and start
docker compose pull
docker compose up -d
```

### **Option 3: Copy Entire Directory (Development/Testing)**

```bash
# Copy entire docker/ directory to server
scp -r server/docker user@server:/path/to/

# On server:
cd /path/to/docker
docker compose build
docker compose up -d
```

## 📋 What You Need on the Server

### **Minimum Required Files:**
- `docker-compose.yml` - Service orchestration
- Docker images (either loaded or pulled from registry)

### **Optional:**
- `.dockerignore` - For rebuilding (if needed)
- Individual Dockerfiles - For rebuilding (if needed)

### **NOT Needed:**
- ❌ `shared/` directory (baked into images)
- ❌ `*/conf/` directories (baked into images)
- ❌ Binaries (baked into images)
- ❌ Any source files

## ✅ Benefits

1. **Self-Contained** - Everything in the image
2. **Simple Deployment** - Just images + docker-compose.yml
3. **Portable** - Works anywhere Docker runs
4. **Immutable** - Images don't change after build
5. **Versioned** - Tag images with versions for rollback

## 🔧 Configuration Changes

If you need to change configuration:

1. **Edit config files** in `docker/*/conf/`
2. **Rebuild images**: `docker compose build`
3. **Redeploy**: Save/load or push/pull images

## 📊 Image Sizes (Approximate)

- **loginserver**: ~200-300 MB (includes libraries + config)
- **sharedserver**: ~200-300 MB (includes libraries + config)
- **gameserver**: ~1-2 GB (includes libraries + data + scripts + config)

**Total**: ~2-3 GB for all images (much larger than before, but self-contained)

## 🚀 Quick Start

```bash
# Build everything
cd server/docker
docker compose build

# Start services
docker compose up -d

# Check logs
docker compose logs -f

# Stop services
docker compose down
```

---

**Last Updated:** January 2025  
**Images:** Self-contained with all dependencies

