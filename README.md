# DarkEden v670 - Project Documentation

**Complete architecture and system overview of the DarkEden v670 game project.**

---

## 📋 Table of Contents

1. [System Overview](#system-overview)
2. [Server Components](#server-components)
3. [Communication Architecture](#communication-architecture)
4. [Directory Structure](#directory-structure)
5. [Data Flow](#data-flow)
6. [Network Architecture](#network-architecture)
7. [Database Architecture](#database-architecture)
8. [Build Architecture](#build-architecture)

---

## 🎮 System Overview

DarkEden v670 is a multiplayer online game server system consisting of three interconnected server processes that work together to provide a complete gaming experience.

### High-Level Architecture

```
┌─────────────┐
│   Client    │
└──────┬──────┘
       │
       │ TCP/UDP
       │
┌──────▼──────────────────────────────────────────────┐
│            Login Server (loginserver)               │
│  - Authentication & Authorization                   │
│  - Character Selection                              │
│  - Server List Management                           │
│  - Port: 9999 (TCP/UDP)                             │
└──────┬──────────────────────┬───────────────────────┘
       │                      │
       │ UDP                  │ TCP
       │                      │
┌──────▼──────────┐  ┌────────▼───────────────────────┐
│  Game Server    │  │   Shared Server                │
│  (gameserver)   │  │   (sharedserver)               │
│                 │  │                                │
│  - Game Logic   │  │  - Guild Management            │
│  - World State  │  │  - Friend System               │
│  - NPCs/Mobs    │  │  - Cross-Server Data           │
│  - Combat       │  │  - Port: 9977 (TCP)            │
│  - Items        │  │                                │
│  - Skills       │  │                                │
│  - Zones        │  │                                │
│                 │  │                                │
│  Port:          │  │                                │
│  - 9998 (TCP)   │  │                                │
│  - 9997 (UDP)   │  │                                │
└──────┬──────────┘  └────────┬───────────────────────┘
       │                      │
       └──────────┬───────────┘
                  │
                  │ MySQL/MariaDB
                  │
         ┌────────▼────────┐
         │   Database      │
         │   (DARKEDEN)    │
         └─────────────────┘
```

---

## 🖥️ Server Components

### 1. Login Server (`loginserver`)

**Purpose:** Handles player authentication, account management, and character selection.

**Responsibilities:**
- User authentication (login/logout)
- Account creation and validation
- Character list retrieval
- Server list management
- World/Zone group information
- Version checking
- Billing system integration

**Key Features:**
- TCP/UDP communication on port 9999
- Manages multiple game server connections
- Maintains server status information
- Handles player session management

**Startup Order:** **FIRST** (must be running before other servers)

**Dependencies:**
- MySQL database (DARKEDEN, USERINFO)
- Billing server (optional)

---

### 2. Shared Server (`sharedserver`)

**Purpose:** Manages shared game data that needs to be accessible across multiple game servers.

**Responsibilities:**
- Guild management (creation, deletion, member management)
- Friend system (friend lists, requests)
- Cross-server data synchronization
- String pool management
- Resurrect location management
- Game server group management

**Key Features:**
- TCP communication on port 9977
- Centralized data management
- Supports multiple game servers
- Database-backed persistence

**Startup Order:** **SECOND** (after loginserver, before gameserver)

**Dependencies:**
- MySQL database (DARKEDEN)
- Login server (for coordination)

---

### 3. Game Server (`gameserver`)

**Purpose:** Main game logic engine that handles all in-game activities.

**Responsibilities:**
- World state management
- Player movement and actions
- NPC and monster AI
- Combat system
- Item management
- Skill system
- Zone management
- Quest system
- Party system
- Trade system
- Chat system
- Event system

**Key Features:**
- TCP communication on port 9998
- UDP communication on port 9997
- Multi-threaded architecture
- Zone-based world management
- Lua scripting support
- XML data loading

**Startup Order:** **LAST** (after loginserver and sharedserver)

**Dependencies:**
- MySQL database (DARKEDEN)
- Login server connection
- Shared server connection
- Game data files (XML, binary)
- Lua scripts

---

## 🔄 Communication Architecture

### Client → Login Server

**Protocol:** TCP/UDP on port 9999

**Packets:**
- `CGLogin` - Login request
- `CGRegisterPlayer` - Account creation
- `CGSelectPC` - Character selection
- `CGVersionCheck` - Version verification

**Response Packets:**
- `LCLoginOK` / `LCLoginError` - Login result
- `LCPCList` - Character list
- `LCServerList` - Available servers
- `LCWorldList` - World/zone information

---

### Login Server → Game Server

**Protocol:** UDP on port 9999

**Communication:**
- Server registration
- Player authentication forwarding
- Server status updates
- Heartbeat messages

**Key Managers:**
- `LoginServerManager` (in gameserver)
- `GameServerManager` (in loginserver)

---

### Game Server → Shared Server

**Protocol:** TCP on port 9977

**Packets:**
- `SGAddGuild` - Create guild
- `SGAddGuildMember` - Add guild member
- `SGDeleteGuildMember` - Remove guild member
- `SGAddFriend` - Add friend
- `SGDeleteFriend` - Remove friend
- `SGRequestFriendList` - Get friend list

**Response Packets:**
- `GSAddGuildOK` / `GSAddGuildError` - Guild operation result
- `GSFriendList` - Friend list data

**Key Managers:**
- `SharedServerManager` (in gameserver)
- `GameServerManager` (in sharedserver)

---

### Game Server → Database

**Protocol:** MySQL/MariaDB

**Connections:**
- Main database connection (DARKEDEN)
- UI database connection (USERINFO, optional)
- SMS database connection (optional)

**Operations:**
- Player data save/load
- Item persistence
- Quest state
- Guild data
- Character statistics

---

## 📁 Directory Structure

### Complete Project Structure

```
server/
├── dev-workstation/          # Development Environment
│   ├── src/                  # Source code
│   │   ├── Core/            # Core game engine
│   │   │   ├── Cpackets/    # Client-to-Server packets
│   │   │   │   ├── GS/      # Game server packets
│   │   │   │   ├── LS/      # Login server packets
│   │   │   │   └── SS/      # Shared server packets
│   │   │   ├── Gpackets/    # Server-to-Client packets
│   │   │   │   ├── GS/      # Game server packets
│   │   │   │   ├── LS/      # Login server packets
│   │   │   │   └── SS/      # Shared server packets
│   │   │   ├── Lpackets/    # Login server packets
│   │   │   └── Spackets/    # Shared server packets
│   │   └── server/          # Server implementations
│   │       ├── gameserver/  # Game server source
│   │       ├── loginserver/ # Login server source
│   │       ├── sharedserver/# Shared server source
│   │       └── database/   # Database abstraction
│   ├── bin/                 # Compiled binaries
│   │   ├── gameserver
│   │   ├── loginserver
│   │   └── sharedserver
│   ├── lib/                 # Static libraries (.a files)
│   ├── conf/                # Configuration files
│   ├── data/                # Game data files
│   ├── script/              # Lua scripts
│   ├── build.sh             # Build all servers
│   ├── build_loginserver.sh # Build loginserver only
│   ├── build_sharedserver.sh# Build sharedserver only
│   ├── build_gameserver.sh  # Build gameserver only
│   ├── start_*.sh           # Startup scripts
│   ├── lua-5.1.3/           # Lua source
│   ├── xerces-c/            # Xerces-C source
│   └── soft/                # GCC 4.1.1 (reference)
│
├── prod-environment/        # Production Environment
│   ├── darkeden/
│   │   └── vs/
│   │       ├── bin/         # Server executables
│   │       ├── conf/        # Configuration files
│   │       ├── data/        # Game data
│   │       ├── lib/         # Libraries
│   │       └── script/      # Lua scripts
│   ├── start                # Start all servers
│   └── stop                 # Stop all servers
│
├── modernization/           # Modernization Documentation
│   ├── docs/                # Documentation
│   ├── scripts/             # Automation scripts
│   └── installers/          # Setup scripts and guides
│       ├── setup_fresh_ubuntu.sh
│       ├── setup_wsl.sh
│       ├── install_lua.sh
│       ├── update_makefiles.sh
│       ├── FRESH_UBUNTU_SETUP_GUIDE.md
│       ├── WSL_SETUP.md
│       └── WSL_QUICK_START.md
│
├── README.md                # Main documentation
└── ARCHITECTURE.md          # This file
```

---

## 🔀 Data Flow

### Player Login Flow

```
1. Client → LoginServer: CGLogin (username, password)
2. LoginServer → Database: Verify credentials
3. LoginServer → Client: LCLoginOK / LCLoginError
4. Client → LoginServer: CGSelectPC (character selection)
5. LoginServer → Database: Load character data
6. LoginServer → GameServer: Forward player connection
7. LoginServer → Client: LCLoginOK (redirect to gameserver)
8. Client → GameServer: Connect to gameserver
9. GameServer → SharedServer: Request guild/friend data
10. GameServer → Client: Send world state, character data
```

### In-Game Action Flow

```
1. Client → GameServer: CGPacket (action request)
2. GameServer: Process action (validate, execute)
3. GameServer → Database: Save state (if needed)
4. GameServer → SharedServer: Update shared data (if needed)
5. GameServer → Client: GCPacket (result/update)
6. GameServer → Other Clients: Broadcast updates (if needed)
```

### Guild Management Flow

```
1. Client → GameServer: CGAddGuild (create guild)
2. GameServer → SharedServer: SGAddGuild
3. SharedServer → Database: Create guild record
4. SharedServer → GameServer: GSAddGuildOK
5. GameServer → Client: GCAddGuildOK
```

---

## 🌐 Network Architecture

### Port Configuration

| Server | TCP Port | UDP Port | Purpose |
|--------|----------|----------|---------|
| LoginServer | 9999 | 9999 | Client authentication |
| GameServer | 9998 | 9997 | Game logic, player actions |
| SharedServer | 9977 | - | Cross-server data |

### Network Topology

```
Internet
   │
   ├─── LoginServer (9999) ────┐
   │                           │
   └─── GameServer (9998/9997)├─── SharedServer (9977)
                               │
                               └─── MySQL Database
```

### Connection Types

1. **Client ↔ LoginServer**: TCP/UDP for authentication
2. **Client ↔ GameServer**: TCP/UDP for game actions
3. **GameServer ↔ LoginServer**: UDP for coordination
4. **GameServer ↔ SharedServer**: TCP for shared data
5. **All Servers ↔ Database**: MySQL connections

---

## 🗄️ Database Architecture

### Database: DARKEDEN

**Purpose:** Main game database

**Key Tables:**
- Player accounts and characters
- Items and inventory
- Guilds and members
- Friends and relationships
- Quests and progress
- Zones and world data
- Skills and effects
- NPCs and monsters
- War and PvP data

### Database: USERINFO

**Purpose:** User account information

**Key Tables:**
- User accounts
- Login history
- Account settings

### Database Connections

Each server maintains its own database connection pool:
- **LoginServer**: DARKEDEN, USERINFO
- **SharedServer**: DARKEDEN
- **GameServer**: DARKEDEN, USERINFO, SMS (optional)

---

## 🔨 Build Architecture

### Build Process

```
1. Core Libraries
   └── Core/ (libCore.a)

2. Packet Libraries
   ├── Cpackets/ (client packets)
   ├── Gpackets/ (server packets)
   ├── Lpackets/ (login packets)
   └── Spackets/ (shared packets)

3. Server-Specific Libraries
   ├── GameServerPackets (libGameServerPackets.a)
   ├── LoginServerPackets (libLoginServerPackets.a)
   └── SharedServerPackets (libSharedServerPackets.a)

4. Server Binaries
   ├── loginserver
   ├── sharedserver
   └── gameserver
```

### Build Dependencies

```
gameserver depends on:
  - libCore.a
  - libGameServerPackets.a
  - libSharedServerPackets.a
  - libSkill.a
  - libItems.a
  - libQuest.a
  - ... (many more)

loginserver depends on:
  - libCore.a
  - libLoginServerPackets.a
  - libLoginServerDatabase.a

sharedserver depends on:
  - libCore.a
  - libSharedServerPackets.a
  - libDatabase.a
```

### External Dependencies

- **libmysqlclient** - MySQL/MariaDB client
- **libxerces-c** - XML parsing
- **liblua** - Lua scripting
- **libicuuc, libicudata, libicui18n** - Unicode support
- **libcurl** - HTTP requests
- **libz** - Compression
- **libssl, libcrypto** - SSL/TLS

---

## 🔐 Security Architecture

### Authentication Flow

1. Client sends credentials to LoginServer
2. LoginServer validates against database
3. LoginServer generates session token
4. Client uses token to connect to GameServer
5. GameServer validates token with LoginServer

### Data Protection

- Password hashing (stored in database)
- Session management
- Packet encryption (if configured)
- SQL injection prevention (parameterized queries)

---

## 📊 Performance Architecture

### Multi-Threading

**GameServer:**
- Main thread: Client connections
- Zone threads: Zone-specific processing
- Database thread: Database operations
- Shared server thread: Shared server communication

**LoginServer:**
- Main thread: Client connections
- Database thread: Database operations
- Game server manager thread: Server coordination

**SharedServer:**
- Main thread: Game server connections
- Database thread: Database operations

### Zone Management

GameServer divides the world into zones:
- Each zone runs in its own thread
- Zones are loaded/unloaded dynamically
- Players are distributed across zones
- Zone-to-zone transitions are handled seamlessly

---

## 🛠️ Development Architecture

### Source Code Organization

```
src/
├── Core/                    # Shared core functionality
│   ├── Types.h             # Type definitions
│   ├── Exception.h         # Exception classes
│   ├── Properties.h        # Configuration parsing
│   └── ...                 # Core utilities
│
└── server/                  # Server-specific code
    ├── gameserver/         # Game server implementation
    ├── loginserver/        # Login server implementation
    ├── sharedserver/       # Shared server implementation
    └── database/           # Database abstraction layer
```

### Packet System

**Cpackets (Client → Server):**
- Handlers process client requests
- Validation and security checks
- Business logic execution
- Response generation

**Gpackets (Server → Client):**
- Game state updates
- Action results
- Notifications
- UI updates

---

## 📝 Key Design Patterns

### Manager Pattern
- `LoginServerManager` - Manages login server connections
- `SharedServerManager` - Manages shared server connections
- `ZoneManager` - Manages game zones
- `PlayerManager` - Manages player instances
- `ItemManager` - Manages item system

### Factory Pattern
- Packet factories for creating packets
- Item factories for creating items
- Effect factories for creating effects

### Singleton Pattern
- Global managers (e.g., `g_pZoneManager`)
- Configuration objects
- Thread managers

---

## 🔄 Startup Sequence

### Correct Startup Order

1. **LoginServer** starts first
   - Initializes database connections
   - Starts listening on port 9999
   - Ready to accept client connections

2. **SharedServer** starts second
   - Initializes database connections
   - Connects to login server (if needed)
   - Starts listening on port 9977
   - Ready to accept game server connections

3. **GameServer** starts last
   - Initializes database connections
   - Connects to login server (UDP)
   - Connects to shared server (TCP)
   - Loads game data (zones, items, NPCs)
   - Starts zone threads
   - Starts listening on ports 9998/9997
   - Ready to accept client connections

### Shutdown Sequence

1. **GameServer** stops first
   - Saves all player data
   - Disconnects from login/shared servers
   - Closes client connections

2. **SharedServer** stops second
   - Saves shared data
   - Closes game server connections

3. **LoginServer** stops last
   - Closes all client connections
   - Saves session data

---

## 📚 Additional Resources

- **README.md** - Complete setup and usage guide
- **modernization/docs/** - Modernization progress and notes
- **modernization/installers/** - Setup scripts and guides
- **dev-workstation/README_BUILD.md** - Build instructions

---

**Last Updated:** December 21, 2025  
**Version:** DarkEden v670
