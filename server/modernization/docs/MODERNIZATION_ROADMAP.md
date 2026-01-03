# DarkEden v670 Server - Modernization Roadmap

**Created:** January 2025  
**Status:** 📋 **PLANNING** - Documentation Only  
**Purpose:** Comprehensive roadmap for modernizing the server's core dependencies and technologies

---

## 🎯 Executive Summary

This document outlines the long-term modernization strategy for the DarkEden v670 server. The goal is to replace outdated dependencies, upgrade programming languages, and modernize data formats to ensure the server remains maintainable, secure, and future-proof.

**Current State:**
- **Xerces-C:** Version 3.2 (2010) - Outdated XML parser
- **C++:** C++11 (2011) - Needs upgrade to C++17/C++20
- **Lua:** Version 5.1.3 (2006) - Extremely outdated scripting language
- **XML:** Primary configuration format - Consider migration to JSON

**Target State:**
- **XML Parser:** Modern header-only library (pugixml) or native C++17 solution
- **C++:** C++17 or C++20 standard
- **Scripting:** Modern Lua 5.4+ or alternative (Python/Go)
- **Data Format:** JSON for new configurations (gradual migration from XML)

---

## 📋 Phase 1: XML Parser Modernization (Xerces-C Replacement)

### Current Situation

**Xerces-C 3.2 (2010):**
- Last updated: 2010 (15+ years old)
- Large dependency (~10MB+)
- Complex API with wide character strings
- Requires separate compilation and linking
- Known compatibility issues with modern C++ standards
- Security concerns (unmaintained)

**Usage in Codebase:**
- **Primary File:** `Core/SXml.cpp` (~1000 lines)
- **Wrapper Class:** `XMLTree` (abstracts Xerces complexity)
- **Used By:** ~5 files
  - `GQuestInfo.cpp` - Quest configuration
  - `GQuestCheckPoint.cpp` - Checkpoint data
  - `MonsterInfo.cpp` - Monster data
  - `Treasure.cpp` - Treasure lists (commented out)
- **XML Files:** ~5-10 configuration files
  - `SimpleGQuest.xml`
  - `EventGQuest.xml`
  - `EventCheckPoint.xml`
  - `TravelWay.xml`
  - Monster data files

### Replacement Options

#### Option 1: pugixml (Recommended) ⭐

**Why pugixml:**
- ✅ Header-only library (no linking required)
- ✅ Modern C++ API (C++11 compatible)
- ✅ Fast and lightweight (~150KB)
- ✅ Actively maintained (2024)
- ✅ Simple API (much easier than Xerces)
- ✅ UTF-8 native (no wide character conversion)
- ✅ Zero dependencies

**Migration Effort:** Medium (2-3 days)
- Only `SXml.cpp` needs major changes
- `XMLTree` wrapper can remain mostly unchanged
- Other files using `XMLTree` don't need changes

**Example Migration:**
```cpp
// OLD (Xerces-C):
SAX2XMLReader* pParser = XMLReaderFactory::createXMLReader();
pParser->setFeature(XMLUni::fgSAX2CoreValidation, true);
pParser->parse(pURL);

// NEW (pugixml):
#include <pugixml.hpp>
pugi::xml_document doc;
pugi::xml_parse_result result = doc.load_file(filename);
if (!result) throw Error("XML parse error");
```

#### Option 2: RapidXML

**Pros:**
- Header-only
- Very fast
- Small footprint

**Cons:**
- Less maintained
- More manual memory management
- Less feature-rich than pugixml

#### Option 3: Native C++17 XML Parsing

**Pros:**
- No external dependencies
- Full control

**Cons:**
- Requires implementing XML parser from scratch
- High development time (weeks)
- Error-prone
- Not recommended

### Implementation Plan

**Step 1: Research & Preparation (1 day)**
- Study pugixml API
- Identify all XML parsing code paths
- Create test cases for existing XML files
- Document current XML file structure

**Step 2: Implementation (2-3 days)**
- Replace Xerces includes with pugixml
- Rewrite `XMLTree::LoadFromFile()` using pugixml
- Rewrite `XMLTree::LoadFromMem()` using pugixml
- Update `XMLTreeGenerator` class (if needed)
- Remove Xerces-specific code

**Step 3: Testing (1-2 days)**
- Test all XML file loading
- Verify quest system works
- Verify monster loading works
- Checkpoint system testing
- Performance comparison

**Step 4: Cleanup (0.5 days)**
- Remove Xerces from Makefiles
- Remove Xerces from Dockerfiles
- Update documentation
- Remove unused Xerces headers

**Total Estimated Time:** 4-6 days

**Risk Level:** Medium
- Well-isolated code (only `SXml.cpp`)
- Wrapper class provides abstraction layer
- Can test incrementally

---

## 📋 Phase 2: C++ Standard Upgrade (C++11 → C++17/C++20)

### Current Situation

**C++11 (2011):**
- Current standard in use
- 13+ years old
- Missing modern features
- Some deprecated features still in use

**Why Upgrade:**
- ✅ Better performance (compiler optimizations)
- ✅ Modern language features
- ✅ Better standard library
- ✅ Improved type safety
- ✅ Better error handling
- ✅ Future-proofing

### Upgrade Path Options

#### Option 1: C++17 (Recommended) ⭐

**Why C++17:**
- ✅ Stable and mature (2017)
- ✅ Widely supported by GCC 7+
- ✅ Backward compatible with C++11
- ✅ Good balance of features vs. compatibility
- ✅ Minimal breaking changes

**New Features Available:**
- `std::optional` - Null safety
- `std::variant` - Type-safe unions
- Structured bindings
- `if constexpr` - Compile-time conditionals
- `std::filesystem` - Modern file operations
- Parallel algorithms
- Fold expressions

**Migration Effort:** Low (1-2 days)
- Mostly compiler flag change
- Test for compatibility issues
- Fix any deprecated feature usage

#### Option 2: C++20

**Why C++20:**
- ✅ Latest standard (2020)
- ✅ More modern features
- ✅ Better performance

**Cons:**
- ⚠️ Requires GCC 10+ (may need compiler upgrade)
- ⚠️ More breaking changes
- ⚠️ Less tested in production
- ⚠️ Some features may not be needed

**New Features:**
- Concepts
- Ranges
- Coroutines
- Modules (partial support)
- `std::format` - Modern string formatting

**Migration Effort:** Medium (3-5 days)
- More testing required
- May need code changes for concepts
- Compiler upgrade may be needed

### Implementation Plan

**Step 1: C++17 Upgrade (1-2 days)**

1. **Update Makefiles:**
   ```makefile
   # Change:
   CCFLAGS = -Wall -std=c++11 -c -g
   
   # To:
   CCFLAGS = -Wall -std=c++17 -c -g
   ```

2. **Update Dockerfiles:**
   ```dockerfile
   # Ensure GCC 7+ is available
   # Debian Bullseye has GCC 10, which is fine
   ```

3. **Test Build:**
   - Clean build
   - Check for compilation errors
   - Check for deprecation warnings

4. **Fix Issues:**
   - `std::auto_ptr` removed (use `std::unique_ptr`)
   - Any other deprecated features
   - Test runtime behavior

**Step 2: C++20 Upgrade (Optional, 3-5 days)**

1. **Verify Compiler Support:**
   - GCC 10+ required
   - Update Dockerfiles if needed

2. **Gradual Migration:**
   - Start with C++17
   - Test thoroughly
   - Then consider C++20 features

**Total Estimated Time:**
- C++17: 1-2 days
- C++20: 3-5 days (optional)

**Risk Level:** Low (C++17) / Medium (C++20)
- C++17 is very safe (backward compatible)
- C++20 requires more testing

---

## 📋 Phase 3: Scripting Language Modernization (Lua 5.1.3 → Modern Solution)

### Current Situation

**Lua 5.1.3 (2006):**
- 18+ years old
- Security vulnerabilities (unpatched)
- Outdated API
- Limited modern features
- No active maintenance for 5.1.x

**Usage in Codebase:**
- **Primary Files:**
  - `LuaState.cpp` - Lua state management
  - `DEScript.cpp` - Dynamic zone scripting
  - `lua_tinker.h/cpp` - C++/Lua binding
- **Script Files:** ~200+ Lua scripts
  - Zone scripts (`script/zone/`)
  - Skill scripts (`script/skill/`)
  - Effect scripts (`script/effect/`)
- **API Usage:**
  - `lua_open()` - Deprecated
  - `lua_baselibopen()` - Deprecated
  - `lua_mathlibopen()` - Deprecated
  - `lua_strlibopen()` - Deprecated
  - `lua_iolibopen()` - Deprecated
  - `lua_dofile()` - Deprecated
  - `lua_dostring()` - Deprecated

### Replacement Options

#### Option 1: Lua 5.4+ (Recommended for Minimal Change) ⭐

**Why Lua 5.4:**
- ✅ Backward compatible with Lua 5.1 scripts
- ✅ Most scripts don't need changes
- ✅ Modern API
- ✅ Security updates
- ✅ Active maintenance
- ✅ Better performance

**Migration Effort:** Medium (3-5 days)
- Update API calls in C++ code
- Test all scripts
- Fix any compatibility issues

**API Changes Required:**
```cpp
// OLD (Lua 5.1):
m_pState = lua_open(stackSize);
lua_baselibopen(m_pState);
lua_mathlibopen(m_pState);
lua_strlibopen(m_pState);
lua_iolibopen(m_pState);
lua_dofile(m_pState, filename);
lua_dostring(m_pState, str);

// NEW (Lua 5.4):
m_pState = luaL_newstate();
luaL_openlibs(m_pState);  // Opens all standard libs
luaL_dofile(m_pState, filename);
luaL_dostring(m_pState, str);
```

**Files to Update:**
- `LuaState.cpp` - Main changes
- `DEScript.cpp` - Check for old API usage
- `lua_tinker.h/cpp` - May need updates
- Makefiles - Update library links

#### Option 2: Python 3 (Alternative)

**Why Python:**
- ✅ Modern, actively maintained
- ✅ Huge ecosystem
- ✅ Easy to learn
- ✅ Great for game scripting
- ✅ Excellent C++ bindings (pybind11)
- ✅ Better debugging tools

**Cons:**
- ⚠️ All 200+ scripts need rewriting
- ⚠️ Different syntax (not backward compatible)
- ⚠️ Slower than Lua (may need optimization)
- ⚠️ Larger runtime (~10MB vs ~200KB for Lua)

**Migration Effort:** High (2-4 weeks)
- Rewrite all scripts
- Update C++ bindings
- Performance testing
- Extensive testing

**Implementation:**
```cpp
// Using pybind11:
#include <pybind11/embed.h>
namespace py = pybind11;

py::scoped_interpreter guard{};
py::exec_file("script.py");
```

#### Option 3: Go (Alternative)

**Why Go:**
- ✅ Modern language
- ✅ Good performance
- ✅ Good concurrency
- ✅ Easy deployment

**Cons:**
- ⚠️ All scripts need rewriting
- ⚠️ Different paradigm (compiled vs. interpreted)
- ⚠️ C++ bindings more complex
- ⚠️ May be overkill for scripting

**Migration Effort:** Very High (1-2 months)
- Complete rewrite of scripting system
- C++/Go interop complexity
- Not recommended for this use case

#### Option 4: JavaScript/TypeScript (Alternative)

**Why JavaScript:**
- ✅ Very popular
- ✅ Huge ecosystem
- ✅ Good for game scripting
- ✅ V8 engine (fast)

**Cons:**
- ⚠️ All scripts need rewriting
- ⚠️ C++ bindings complexity
- ⚠️ Runtime overhead

**Migration Effort:** High (2-3 weeks)

### Recommended Approach: Lua 5.4

**Rationale:**
- Minimal code changes
- Scripts mostly compatible
- Best risk/reward ratio
- Can consider Python later if needed

### Implementation Plan

**Step 1: Lua 5.4 Upgrade (3-5 days)**

1. **Update Lua Installation:**
   ```bash
   # Remove old Lua 5.1
   apt-get remove liblua5.1-dev
   
   # Install Lua 5.4
   apt-get install liblua5.4-dev
   ```

2. **Update C++ Code:**
   - `LuaState.cpp` - Update API calls
   - `DEScript.cpp` - Check for old API
   - `lua_tinker.h/cpp` - Update if needed

3. **Update Makefiles:**
   ```makefile
   # Change:
   LIBS = -llua5.1
   
   # To:
   LIBS = -llua5.4
   ```

4. **Update Dockerfiles:**
   ```dockerfile
   # Change:
   liblua5.1-dev
   
   # To:
   liblua5.4-dev
   ```

5. **Test All Scripts:**
   - Zone scripts
   - Skill scripts
   - Effect scripts
   - Quest scripts

**Step 2: Future Consideration - Python Migration (Optional, 2-4 weeks)**

If Lua 5.4 proves insufficient or Python is preferred:
- Evaluate Python 3 migration
- Create proof-of-concept
- Rewrite scripts gradually
- Performance testing

**Total Estimated Time:**
- Lua 5.4: 3-5 days
- Python migration: 2-4 weeks (if chosen)

**Risk Level:** Medium
- Lua 5.4 is relatively safe (backward compatible)
- Python migration is high risk (complete rewrite)

---

## 📋 Phase 4: Data Format Migration (XML → JSON)

### Current Situation

**XML Format:**
- Used for configuration files
- ~5-10 XML files
- Human-readable but verbose
- Requires XML parser

**XML Files:**
- `SimpleGQuest.xml` - Quest configuration
- `EventGQuest.xml` - Event quests
- `EventCheckPoint.xml` - Checkpoints
- `TravelWay.xml` - Travel waypoints
- Monster data files

### Why Migrate to JSON

**Benefits:**
- ✅ Simpler syntax
- ✅ Native JavaScript/Python support
- ✅ Better tooling
- ✅ More compact
- ✅ Easier to parse
- ✅ Better for APIs
- ✅ Modern standard

**Considerations:**
- ⚠️ No comments in JSON (workaround: use `_comment` fields)
- ⚠️ Less human-readable for complex structures
- ⚠️ Migration effort

### Migration Strategy

**Approach: Gradual Migration**

1. **Phase 1: Dual Support (1-2 weeks)**
   - Add JSON parser alongside XML
   - Support both formats
   - New files use JSON
   - Old files remain XML

2. **Phase 2: Convert Files (1 week)**
   - Convert XML files to JSON
   - Test thoroughly
   - Keep XML as backup

3. **Phase 3: Remove XML (1 week)**
   - Remove XML parser
   - Remove XML support code
   - Cleanup

### Implementation Plan

**Step 1: Add JSON Support (1 week)**

1. **Choose JSON Library:**
   - `nlohmann/json` (recommended) - Header-only, modern C++
   - `rapidjson` - Fast, but more complex API
   - `jsoncpp` - Simple but slower

2. **Create JSON Parser:**
   ```cpp
   // Similar to XMLTree, create JSONTree
   class JSONTree {
       void LoadFromFile(const char* filename);
       void LoadFromMem(const char* buffer);
       // Similar API to XMLTree for compatibility
   };
   ```

3. **Update Configuration Loaders:**
   - Support both XML and JSON
   - Auto-detect format
   - Or use config flag

**Step 2: Convert XML Files (1 week)**

1. **Create Conversion Script:**
   - Python script to convert XML → JSON
   - Preserve structure
   - Test conversion

2. **Convert Files:**
   - `SimpleGQuest.xml` → `SimpleGQuest.json`
   - `EventGQuest.xml` → `EventGQuest.json`
   - etc.

3. **Test:**
   - Verify all files load correctly
   - Compare output
   - Fix any issues

**Step 3: Remove XML Support (1 week)**

1. **Update Code:**
   - Remove XML parser
   - Remove XML loading code
   - Update all references

2. **Cleanup:**
   - Remove XML files
   - Remove XML-related code
   - Update documentation

**Total Estimated Time:** 3-4 weeks

**Risk Level:** Low-Medium
- Can be done gradually
- Can keep XML as backup
- Well-isolated code

---

## 📊 Overall Modernization Timeline

### Recommended Order

1. **C++17 Upgrade** (1-2 days) - Easiest, low risk
2. **Xerces → pugixml** (4-6 days) - Medium effort, good ROI
3. **Lua 5.4 Upgrade** (3-5 days) - Security critical
4. **XML → JSON** (3-4 weeks) - Long-term improvement

### Total Timeline

**Phase 1-3 (Core Modernization):** 2-3 weeks
- C++17: 1-2 days
- pugixml: 4-6 days
- Lua 5.4: 3-5 days
- Testing & cleanup: 3-5 days

**Phase 4 (Data Format):** 3-4 weeks (can be done later)

**Grand Total:** 5-7 weeks for complete modernization

### Risk Assessment

| Phase | Risk Level | Impact | Priority |
|-------|-----------|--------|----------|
| C++17 Upgrade | Low | High | P0 |
| Xerces Replacement | Medium | Medium | P1 |
| Lua 5.4 Upgrade | Medium | High | P0 |
| XML → JSON | Low | Low | P2 |

---

## 🎯 Success Criteria

### Phase 1: XML Parser
- ✅ All XML files load correctly
- ✅ No performance regression
- ✅ Reduced binary size
- ✅ Simpler codebase

### Phase 2: C++17
- ✅ Clean compilation
- ✅ No runtime issues
- ✅ Can use modern C++ features
- ✅ Better performance

### Phase 3: Lua 5.4
- ✅ All scripts work
- ✅ Security vulnerabilities patched
- ✅ Modern API in use
- ✅ Better performance

### Phase 4: JSON Migration
- ✅ All configs in JSON
- ✅ Simpler parsing code
- ✅ Better tooling support
- ✅ XML support removed

---

## 📝 Notes & Considerations

### Dependencies Between Phases

- **C++17** should be done first (enables modern features for other phases)
- **Xerces → pugixml** can use C++17 features
- **Lua 5.4** is independent
- **XML → JSON** can be done anytime (independent)

### Testing Strategy

1. **Unit Tests:** Test each component in isolation
2. **Integration Tests:** Test with real game data
3. **Performance Tests:** Ensure no regression
4. **Compatibility Tests:** Ensure backward compatibility where needed

### Rollback Plans

- Each phase should be in a separate branch
- Keep old code commented for reference
- Maintain ability to rollback if issues arise
- Test thoroughly before merging

### Documentation Updates

- Update build instructions
- Update Docker setup
- Update developer guides
- Document new APIs
- Migration guides for each phase

---

## 🔮 Future Considerations

### Beyond This Roadmap

1. **C++20/23 Features:** After C++17 is stable
2. **Python Scripting:** If Lua proves insufficient
3. **YAML Support:** Alternative to JSON (more human-readable)
4. **Binary Formats:** For performance-critical data
5. **Configuration Management:** Centralized config system
6. **Hot Reloading:** For scripts and configs

### Long-Term Vision

- Modern, maintainable codebase
- Up-to-date dependencies
- Secure and performant
- Easy for new developers
- Future-proof architecture

---

## 📚 References

### Libraries

- **pugixml:** https://pugixml.org/
- **nlohmann/json:** https://github.com/nlohmann/json
- **Lua 5.4:** https://www.lua.org/manual/5.4/
- **pybind11:** https://pybind11.readthedocs.io/

### Documentation

- **C++17 Standard:** https://en.cppreference.com/w/cpp/17
- **C++20 Standard:** https://en.cppreference.com/w/cpp/20
- **Lua 5.4 Manual:** https://www.lua.org/manual/5.4/manual.html

---

**Document Status:** 📋 Planning Phase  
**Last Updated:** January 2025  
**Next Review:** After Phase 1 completion

