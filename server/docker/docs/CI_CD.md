# CI/CD Pipeline Documentation

## Overview

The DarkEden v670 server uses GitHub Actions for continuous integration and deployment. The build process runs in a Docker container to ensure reproducibility and independence from the local environment.

## Architecture

### Build Process

1. **GitHub Actions** triggers on push/PR
2. **Docker Build Container** provides consistent environment
3. **System Packages** (apt-get) install all dependencies
4. **Make** compiles all three servers
5. **Artifacts** are uploaded for download

### Dependencies

All dependencies are installed via system packages in `Dockerfile.build`:

- **Build Tools:** `build-essential`, `g++`, `gcc`, `make`
- **MySQL:** `libmysqlclient-dev`
- **Lua:** `liblua5.1-dev`
- **Xerces-C:** `libxerces-c-dev`
- **ICU:** `libicu-dev`
- **SSL:** `libssl-dev`
- **cURL:** `libcurl4-openssl-dev`
- **FreeTDS:** `freetds-dev`, `freetds-bin`
- **Compression:** `zlib1g-dev`

## Usage

### GitHub Actions (Automatic)

The workflow runs automatically on:
- Push to `main`, `develop`, or `master` branches
- Pull requests to `main`, `develop`, or `master`
- Manual trigger via GitHub UI (workflow_dispatch)

**Workflow File:** `.github/workflows/build.yml`

### Local Testing

Test the CI/CD build locally before pushing:

```bash
cd server/docker
chmod +x build-with-docker.sh
./build-with-docker.sh
```

This will:
1. Build the Docker build image
2. Run the build inside the container
3. Output binaries to `server/dev-workstation/bin/`

## Workflow Steps

1. **Checkout code** - Gets latest source code
2. **Set up Docker Buildx** - Enables advanced Docker features
3. **Build Docker build image** - Creates build environment with all dependencies
4. **Build all servers** - Compiles loginserver, sharedserver, gameserver in parallel
5. **Verify binaries** - Checks that all binaries were created
6. **Upload artifacts** - Makes binaries available for download
7. **Build runtime images** (main/master only) - Creates Docker images for deployment
8. **Save Docker images** (main/master only) - Packages images for deployment
9. **Upload Docker images** (main/master only) - Makes images available for download

## Artifacts

After a successful build, you can download:

### Always Available
- **server-binaries** - All three server executables
  - `loginserver`
  - `sharedserver`
  - `gameserver`
  - Retention: 30 days

### Main/Master Branch Only
- **docker-images** - Pre-built Docker runtime images
  - `darkeden-loginserver:latest`
  - `darkeden-sharedserver:latest`
  - `darkeden-gameserver:latest`
  - Retention: 7 days

## Downloading Artifacts

### From GitHub UI

1. Go to your repository
2. Click "Actions" tab
3. Select the workflow run
4. Scroll to "Artifacts" section
5. Click to download

### From GitHub CLI

```bash
# List artifacts
gh run list

# Download artifacts
gh run download <run-id>
```

## Benefits

✅ **Reproducible** - Same environment every time  
✅ **No WSL dependency** - Works on any platform  
✅ **System packages** - Uses standard Debian packages  
✅ **Fast** - Parallel compilation with `-j$(nproc)`  
✅ **Free** - GitHub Actions is free for public repos  
✅ **Automatic** - Runs on every push/PR  
✅ **Isolated** - Build environment doesn't affect local system  

## File Structure

```
server/
├── .github/
│   └── workflows/
│       └── build.yml              # GitHub Actions workflow
├── docker/
│   ├── Dockerfile.build          # Build environment
│   ├── build-in-docker.sh        # Build script (runs in CI)
│   ├── build-with-docker.sh      # Local testing wrapper
│   └── docs/
│       └── CI_CD.md              # This file
└── dev-workstation/
    └── bin/                       # Output binaries
        ├── loginserver
        ├── sharedserver
        └── gameserver
```

## Troubleshooting

### Build Fails

1. **Check GitHub Actions logs**
   - Go to Actions tab
   - Click on failed run
   - Review error messages

2. **Test locally first**
   ```bash
   cd server/docker
   ./build-with-docker.sh
   ```

3. **Verify dependencies**
   - Check `Dockerfile.build` has all required packages
   - Ensure package names are correct for Debian Bullseye

### Missing Dependencies

If build fails with missing library errors:

1. Identify missing package:
   ```bash
   # Example: missing libicu
   apt-cache search libicu
   ```

2. Add to `Dockerfile.build`:
   ```dockerfile
   RUN apt-get install -y --no-install-recommends \
       your-package-name \
       && rm -rf /var/lib/apt/lists/*
   ```

3. Test locally and push

### Slow Builds

- **Current:** Uses `-j$(nproc)` for parallel compilation
- **GitHub Actions:** Provides 2-core runners (free tier)
- **Options:**
  - Use self-hosted runners for faster builds
  - Cache Docker layers (future enhancement)
  - Use build matrix for parallel builds (future enhancement)

### Binary Not Found

If "Verify binaries exist" step fails:

1. Check build logs for compilation errors
2. Verify Makefiles are correct
3. Check file permissions
4. Ensure output directory exists

## Advanced Usage

### Manual Trigger

Trigger workflow manually from GitHub UI:
1. Go to Actions tab
2. Select "Build DarkEden Servers"
3. Click "Run workflow"
4. Select branch and click "Run workflow"

### Build Specific Server

Modify `build-in-docker.sh` to build only one server:

```bash
# Build only gameserver
cd src/server/gameserver
make -j$(nproc)
```

### Custom Build Flags

Add environment variables to workflow:

```yaml
env:
  CCFLAGS: "-O2 -g"
  LDFLAGS: "-static"
```

Then use in Makefiles or build script.

## Future Enhancements

- [ ] **Cache Docker layers** - Faster subsequent builds
- [ ] **Multi-stage builds** - Smaller final images
- [ ] **Automated testing** - Run unit/integration tests
- [ ] **Code quality checks** - Linting, static analysis
- [ ] **Deployment automation** - Auto-deploy to staging/production
- [ ] **Release automation** - Create releases with artifacts
- [ ] **Build matrix** - Test multiple compiler versions
- [ ] **Notification** - Slack/Discord notifications on build status

## Security Considerations

- ✅ **No secrets in code** - Use GitHub Secrets for sensitive data
- ✅ **Docker image scanning** - Consider adding vulnerability scanning
- ✅ **Dependency updates** - Regularly update base images and packages
- ✅ **Artifact retention** - Limited retention periods reduce storage

## Support

For issues or questions:
1. Check GitHub Actions logs
2. Test locally with `build-with-docker.sh`
3. Review this documentation
4. Check build logs in CI/CD output

---

**Last Updated:** January 2025  
**Workflow Version:** 1.0

