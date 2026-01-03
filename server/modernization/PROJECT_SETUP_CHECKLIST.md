# DarkEden v670 - Complete Setup Checklist

## 📋 Project Setup Progress

This checklist covers all steps needed to fully set up and understand the DarkEden v670 project.

---

## ✅ Completed Steps

- [x] **Server files organized**
  - [x] Created `dev-workstation/` folder (source code)
  - [x] Created `prod-environment/` folder (compiled binaries)
  - [x] Removed Linux system files
  - [x] Documentation created

- [x] **Windows XP VM configured**
  - [x] Language changed from Korean to English
  - [x] Service Pack 3 installed
  - [x] Browser installed (Firefox/MyPal)
  - [x] Keyboard layout changed to English

- [x] **Documentation created**
  - [x] Server README.md
  - [x] Client documentation
  - [x] Language change guides
  - [x] Software versions collection guide
  - [x] Editor comparison guide
  - [x] DevContainer setup

---

## 🔲 Remaining Steps

### Phase 1: Data Collection from VMs

#### Windows XP Client VM

- [ ] **Extract client files**
  - [ ] Boot Windows XP VM
  - [ ] Enable VMware Shared Folders
  - [ ] Copy `C:\Documents and Settings\Administrator\Desktop\client\` to host
  - [ ] Copy `client.zip` if exists
  - [ ] Verify all files copied successfully

- [ ] **Document client structure**
  - [ ] List all files in client folder
  - [ ] Document `Darkeden.exe` version (Properties → Version tab)
  - [ ] Document `interface.ini` contents
  - [ ] Document `FileListVersion.inf` contents
  - [ ] Document any other `.ini`, `.conf`, `.txt` files
  - [ ] Create client file structure documentation

- [ ] **Collect software versions**
  - [X] Document Windows XP version OK not needed
  - [ ] Document Visual Studio .NET 2003 version
  - [X] Document Firefox version OKnot needed
  - [X] Document WinRAR version Ok not needed
  - [X] Document 7-Zip version OK
  - [ ] Document Notepad++ version OK Change to cursor
  - [X] Document UltraEdit version OK  changed to cursor 
  - [X] Document Adobe Photoshop CS3 version OK not needed
  - [X] Document Nero version OK Not Needed
  - [ ] Document .NET Framework version(s) 
  - [ ] Document DirectX version 
  - [X] Document VMware Tools version (not needed)
  - [ ] Save all versions to `SOFTWARE_VERSIONS.txt`

- [ ] **Collect archive download links**
  - [ ] Find Visual Studio .NET 2003 download link
  - [ ] Find Firefox 52.9 ESR download link Not
  - [ ] Find WinRAR download link
  - [ ] Find 7-Zip download link
  - [ ] Find Notepad++ download link
  - [ ] Find Adobe Photoshop CS3 download link (if needed)
  - [ ] Find .NET Framework download links
  - [ ] Create `ARCHIVE_LINKS.md` with all links

#### Ubuntu Server VM

- [ ] **Verify source code is complete**
  - [ ] Check `dev-workstation/src/` has all files
  - [ ] Verify Core/ directory exists
  - [ ] Verify server/ directory exists
  - [ ] Count files: Should be ~15,931 files
  - [ ] Verify no missing source files

- [ ] **Document server configuration**
  - [ ] Document current server IP (from configs)
  - [ ] Document database credentials
  - [ ] Document port numbers
  - [ ] Document any custom settings

---

### Phase 2: Local Development Environment Setup

#### DevContainer Setup

- [ ] **Install Docker**
  - [ ] Download Docker Desktop
  - [ ] Install Docker Desktop
  - [ ] Verify Docker is running
  - [ ] Test: `docker --version`

- [ ] **Set up DevContainer in Cursor**
  - [ ] Open `DK670_Source/server/` in Cursor
  - [ ] Install "Dev Containers" extension (if not installed)
  - [ ] Press `F1` → "Dev Containers: Reopen in Container"
  - [ ] Wait for container to build (first time: 5-10 min)
  - [ ] Verify container starts successfully
  - [ ] Verify terminal opens in container

- [ ] **Verify DevContainer setup**
  - [ ] Check GCC is installed: `g++ --version`
  - [ ] Check MySQL is running: `sudo service mysql status`
  - [ ] Check Lua is installed: `lua -v` or check `/usr/local/lua-5.1.3/`
  - [ ] Check Xerces-C: `pkg-config --modversion xerces-c`
  - [ ] Verify source code is mounted: `ls /workspace/src`
  - [ ] Test database connection: `mysql -u elcastle -p` (password: elca005)

#### Source Code Preparation

- [ ] **Extract source code to local machine**
  - [ ] Copy `dev-workstation/src/` to local development folder
  - [ ] Or use DevContainer (source is mounted)
  - [ ] Verify all files copied

- [ ] **Update Makefile paths**
  - [ ] Check `src/Makefile` for path references
  - [ ] Check `src/server/Makefile` for paths
  - [ ] Update `STLDIR` if needed (may need to create symlink)
  - [ ] Update `MYSQLDIR` to match container paths
  - [ ] Update Lua paths: `/usr/local/lua-5.1.3/`
  - [ ] Update Xerces-C paths if needed
  - [ ] Document all path changes

- [ ] **Handle STLPort dependency**
  - [ ] Option A: Install STLPort 5.2.1 in container
  - [ ] Option B: Modify Makefiles to use modern libstdc++
  - [ ] Remove `-lstlport` from Makefiles if using Option B
  - [ ] Update include paths from `/usr/include/STL` to standard C++
  - [ ] Test compilation after changes

---

### Phase 3: Build and Compile

#### First Build Attempt

- [ ] **Navigate to source directory**
  - [ ] `cd /workspace/src` (in DevContainer)
  - [ ] Or `cd [local-path]/dev-workstation/src`

- [ ] **Clean previous builds**
  - [ ] `make cleanall` (if available)
  - [ ] Remove object files: `find . -name "*.o" -delete`

- [ ] **Test build**
  - [ ] Try: `make all`
  - [ ] Document any errors
  - [ ] Fix path issues in Makefiles
  - [ ] Fix compiler compatibility issues (GCC 4.1.1 → modern GCC)
  - [ ] Add `-std=c++98` or `-std=gnu++98` to CCFLAGS if needed

- [ ] **Build individual components**
  - [ ] `make allloginserver` - Test login server build
  - [ ] `make allgameserver` - Test game server build
  - [ ] `make allsharedserver` - Test shared server build
  - [ ] Document any component-specific issues

#### Fix Build Issues

- [ ] **Resolve compiler errors**
  - [ ] Fix deprecated C++ features
  - [ ] Update include paths
  - [ ] Fix missing header files
  - [ ] Document all fixes

- [ ] **Resolve linker errors**
  - [ ] Fix missing library paths
  - [ ] Fix library naming issues
  - [ ] Verify all `.a` files are accessible
  - [ ] Check library dependencies

- [ ] **Verify build output**
  - [ ] Check binaries created: `ls ../bin/` or `/workspace/bin/`
  - [ ] Verify `gameserver` executable exists
  - [ ] Verify `loginserver` executable exists
  - [ ] Verify `sharedserver` executable exists
  - [ ] Check file permissions: `chmod +x ../bin/*`

---

### Phase 4: Database Setup

#### MySQL Configuration

- [ ] **Set up MySQL database**
  - [ ] Create database: `CREATE DATABASE DARKEDEN;`
  - [ ] Create user: `CREATE USER 'elcastle'@'localhost' IDENTIFIED BY 'elca005';`
  - [ ] Grant privileges: `GRANT ALL ON DARKEDEN.* TO 'elcastle'@'localhost';`
  - [ ] Flush privileges: `FLUSH PRIVILEGES;`

- [ ] **Import database schema**
  - [ ] Find SQL schema files in source code
  - [ ] Or create tables based on server code
  - [ ] Import schema: `mysql -u elcastle -p DARKEDEN < schema.sql`
  - [ ] Verify tables created: `SHOW TABLES;`

- [ ] **Document database structure**
  - [ ] List all tables
  - [ ] Document table purposes
  - [ ] Create database schema documentation

---

### Phase 5: Configuration

#### Server Configuration

- [ ] **Update server config files**
  - [ ] Edit `prod-environment/darkeden/vs/conf/gameserver.conf`
  - [ ] Update `DB_HOST` to match MySQL location
  - [ ] Update `LoginServerIP` if needed
  - [ ] Update `SharedServerIP` (usually 127.0.0.1)
  - [ ] Update `BillingServerIP` if used
  - [ ] Edit `loginserver.conf` with same updates
  - [ ] Edit `sharedserver.conf` with same updates
  - [ ] Document all IP addresses and ports

- [ ] **Network configuration**
  - [ ] Determine server VM IP address (if using VM)
  - [ ] Or use localhost (127.0.0.1) for local testing
  - [ ] Update firewall rules if needed
  - [ ] Test port accessibility

#### Client Configuration

- [ ] **Extract and document client config**
  - [ ] Extract `interface.ini` from client folder
  - [ ] Extract any server connection config files
  - [ ] Document server IP and port settings
  - [ ] Create client configuration guide

---

### Phase 6: Testing

#### Server Testing

- [ ] **Test server startup**
  - [ ] Start LoginServer: `./loginserver`
  - [ ] Check for errors in output
  - [ ] Verify it connects to database
  - [ ] Start SharedServer: `./sharedserver`
  - [ ] Start GameServer: `./gameserver`
  - [ ] Check all servers start without errors

- [ ] **Test server connectivity**
  - [ ] Check ports are listening: `netstat -tulpn | grep -E "9999|9998|9997|9977"`
  - [ ] Test database connection from server
  - [ ] Check log files for errors
  - [ ] Verify servers can communicate with each other

#### Client Testing

- [ ] **Test client connection**
  - [ ] Update client config with server IP
  - [ ] Launch `Darkeden.exe` in Windows XP VM
  - [ ] Test connection to server
  - [ ] Document any connection issues
  - [ ] Test login functionality

---

### Phase 7: Documentation

#### Final Documentation

- [ ] **Create migration guide**
  - [ ] Document how to move from old Ubuntu 14.04 to new system
  - [ ] Document how to move from Windows XP to modern system
  - [ ] Create step-by-step migration instructions

- [ ] **Create troubleshooting guide**
  - [ ] Document common build errors and solutions
  - [ ] Document common runtime errors
  - [ ] Document network issues
  - [ ] Document database connection issues

- [ ] **Create development guide**
  - [ ] How to modify game code
  - [ ] How to add new features
  - [ ] How to modify Lua scripts
  - [ ] How to update game data

- [ ] **Create deployment guide**
  - [ ] Production server setup
  - [ ] Security recommendations
  - [ ] Backup procedures
  - [ ] Monitoring and maintenance

---

### Phase 8: Optimization & Modernization

#### Code Modernization (Optional)

- [ ] **Update C++ standard** (if desired)
  - [ ] Migrate from C++98 to C++11/14/17
  - [ ] Update deprecated code
  - [ ] Modernize code patterns
  - [ ] Test after each change

- [ ] **Update build system** (optional)
  - [ ] Consider migrating from Makefiles to CMake
  - [ ] Or keep Makefiles but modernize them
  - [ ] Document build system choice

- [ ] **Update dependencies** (optional)
  - [ ] Test with newer GCC versions
  - [ ] Test with newer MySQL versions
  - [ ] Update Lua if compatible
  - [ ] Document compatibility

---

## 📊 Progress Summary

### Current Status

- **Completed**: ~30%
- **In Progress**: Data collection phase
- **Remaining**: Build, test, deploy phases

### Priority Order

1. **HIGH PRIORITY** (Must do):
   - Extract client files from Windows XP VM
   - Collect software versions
   - Set up DevContainer
   - Build server successfully
   - Configure database

2. **MEDIUM PRIORITY** (Should do):
   - Test server startup
   - Test client connection
   - Document configurations
   - Create troubleshooting guide

3. **LOW PRIORITY** (Nice to have):
   - Code modernization
   - Build system updates
   - Advanced optimizations

---

## 🎯 Quick Start (Next 5 Steps)

1. **Extract client files**
   - Boot Windows XP VM
   - Enable Shared Folders
   - Copy `client` folder to host

2. **Collect software versions**
   - Use `SOFTWARE_VERSIONS_COLLECTION.md` guide
   - Document all versions
   - Save to file

3. **Set up DevContainer**
   - Install Docker Desktop
   - Open project in Cursor
   - Reopen in Container

4. **Update Makefiles**
   - Fix paths for container environment
   - Handle STLPort dependency
   - Test compilation

5. **Build server**
   - Run `make all`
   - Fix any errors
   - Verify binaries created

---

## 📝 Notes

- Check off items as you complete them
- Document any issues encountered
- Update this checklist with new findings
- Share progress with team

---

**Last Updated:** 2024
**Project:** DarkEden v670 Complete Setup

