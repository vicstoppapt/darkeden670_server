# Korean Comment Translation Proposal

## Overview
The DarkEden v670 codebase contains thousands of Korean comments that should be translated to English for better maintainability and international collaboration.

## Scope

### Estimated Statistics
- **Total Files**: ~500+ C++ source files
- **Estimated Korean Comments**: ~2,000-5,000 comment blocks
- **Types of Comments**:
  - File headers (author, description)
  - Function/class descriptions
  - Inline code explanations
  - Error messages (some are already in English)
  - TODO notes

### Categories

1. **File Headers** (High Priority)
   - Author names (may keep Korean if proper names)
   - File descriptions
   - Version history

2. **Function Comments** (High Priority)
   - Function purpose
   - Parameter descriptions
   - Return value descriptions
   - Usage examples

3. **Inline Comments** (Medium Priority)
   - Code explanations
   - Algorithm descriptions
   - Bug fixes/workarounds

4. **Error Messages** (Low Priority - mostly English already)

## Approach

### Phase 1: Critical Files (Start Here)
Translate comments in core/commonly-used files:
- Database connection files
- Server initialization files
- Packet handling files
- Common utilities

### Phase 2: Server Components
- Loginserver
- Sharedserver
- Gameserver
- Core libraries

### Phase 3: Game Logic
- Skills, Items, Quests
- NPCs, Monsters, AI
- Events, Effects

### Phase 4: Cleanup
- Review translations
- Ensure consistency
- Fix any mistranslations

## Translation Guidelines

1. **Keep Technical Terms**: Use English technical terms (e.g., "database", "socket", "thread")
2. **Preserve Code Context**: Ensure translation makes sense in code context
3. **Maintain Original Meaning**: Don't paraphrase, translate accurately
4. **Keep Author Credits**: Preserve original author names (may be Korean)
5. **Consistent Terminology**: Use same English terms throughout (e.g., always "player", not "user")

## Tools

### Manual Translation (Recommended)
- Most accurate
- Preserves context
- Allows code review during translation

### Automated Translation + Review
- Use Google Translate/Bing as baseline
- Manual review required (automated translation is often wrong for technical terms)
- More error-prone but faster

## Current Status

**Not Started** - Waiting for approval to begin

## Recommendation

**Start with a pilot project**: Translate 5-10 critical files first to:
1. Establish translation patterns
2. Create a terminology glossary
3. Get user feedback on translation quality
4. Estimate full project scope/time

Then decide whether to continue with full translation or translate on-demand as files are modified.

## Example Translations

### Before (Korean):
```cpp
// ڿ Ľؼ, ̳ ׼  Directive Ѵ.
```

### After (English):
```cpp
// Parses the string, and adds conditions or actions to the Directive.
```

---

**Status**: Proposal - Awaiting Approval  
**Next Step**: Start with pilot translation of 5-10 core files

