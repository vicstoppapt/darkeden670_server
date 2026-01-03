# DarkEden v670 Server Build - Complete Scripts List

**Date:** December 17, 2025  
**Total Scripts:** 39 (including variations and iterations)

---

## 📋 All Scripts (Numbered in Order)

### Build Infrastructure (3 scripts)
1. **`build.sh`** - Main automated build orchestrator
2. **`update_makefiles.sh`** - Modernize Makefiles for Ubuntu 24/GCC 13
3. **`fix_dependencies.sh`** - Remove malformed dependency rules

### Source Compatibility (3 scripts)
4. **`fix_source_compatibility.sh`** - Fix common source code compatibility issues (STLPort migrations)
5. **`fix_missing_implementations.sh`** - Discovery script for missing implementations
6. **`copy_all_missing_implementations.sh`** - Bulk copy missing implementations

### Constructor & Vtable Fixes (20 scripts)
7. **`fix_all_missing_constructors.sh`** - Auto-generate default constructors
8. **`remove_duplicate_constructors.sh`** - Remove duplicate constructor definitions
9. **`fix_all_duplicates.sh`** - Comprehensive duplicate removal
10. **`fix_remaining_duplicates.sh`** - Targeted duplicate fixes
11. **`fix_all_remaining.sh`** - Comprehensive cleanup
12. **`fix_final_errors.sh`** - Dynamic error fixing
13. **`fix_all_remaining_errors.sh`** - Hardcoded fixes
14. **`fix_last_duplicates.sh`** - Final cleanup
15. **`fix_final_12_errors.sh`** - Final 12 errors
16. **`fix_final_4_errors.sh`** - Fix redefinition errors (4 files)
17. **`fix_remaining_constructors_2.sh`** - Batch fix #2 (12 files)
18. **`fix_remaining_constructors_3.sh`** - Batch fix #3 (12 files)
19. **`fix_remaining_constructors_4.sh`** - Batch fix #4 (12 files)
20. **`fix_remaining_constructors_5.sh`** - Batch fix #5 (12 files)
21. **`fix_remaining_constructors_6.sh`** - Batch fix #6 (12 files)
22. **`fix_remaining_constructors_7.sh`** - Batch fix #7 (12 files)
23. **`fix_remaining_constructors_8.sh`** - Batch fix #8 (12 files)
24. **`fix_remaining_constructors_9.sh`** - Batch fix #9 (12 files)
25. **`fix_remaining_constructors_10.sh`** - Batch fix #10 (12 files)
26. **`fix_remaining_constructors_11.sh`** - Batch fix #11 (12 files)
27. **`fix_remaining_constructors_12.sh`** - Batch fix #12 (12 files)
28. **`fix_remaining_constructors_13.sh`** - Batch fix #13 (12 files)
29. **`fix_remaining_constructors_14.sh`** - Batch fix #14 (12 files)
30. **`fix_remaining_constructors_15.sh`** - Batch fix #15 (12 files)
31. **`fix_remaining_constructors_16.sh`** - Batch fix #16 (12 files)
32. **`fix_remaining_constructors_17.sh`** - Batch fix #17 (12 files)
33. **`fix_remaining_constructors_18.sh`** - Batch fix #18 (12 files)
34. **`fix_remaining_constructors_19.sh`** - Batch fix #19 (12 files)
35. **`fix_vtable_errors.sh`** - Fix vtable errors by copying implementations
36. **`fix_all_remaining_vtables.sh`** - Comprehensive vtable fix
37. **`fix_remaining_gc_vtables.sh`** - Fix remaining GC packet vtables
38. **`fix_all_remaining_vtable_errors.sh`** - Fix ALL vtable errors (931 files!)

### Handler Fixes (3 scripts)
39. **`fix_missing_handlers.sh`** - Create handler stub implementations
40. **`fix_handler_includes.sh`** - Fix handler include paths
41. **`fix_all_player_includes.sh`** - Fix Player.h include paths

### Packet Implementation Fixes (6 scripts)
42. **`fix_gm_gl_lc_packets.sh`** - Fix GM/GL/LC packet implementations
43. **`fix_remaining_cg_lc_packets.sh`** - Fix remaining CG/LC packets
44. **`copy_all_ls_implementations.sh`** - Copy ALL missing implementations
45. **`fix_all_remaining_linker_errors.sh`** - Comprehensive linker fix
46. **`fix_gg_gs_packets.sh`** - Fix GG/GS packet implementations
47. **`fix_all_remaining_vtable_errors.sh`** - Fix ALL remaining vtable errors

### Include Path Fixes (4 scripts)
48. **`fix_all_ls_includes.sh`** - Fix include paths in LS .cpp files
49. **`fix_socket_encrypt_includes.sh`** - Fix SocketEncrypt include paths
50. **`fix_all_socket_encrypt_paths.sh`** - Fix ALL SocketEncrypt paths
51. **`fix_all_socket_stream_paths.sh`** - Fix Socket stream include paths
52. **`fix_slist_in_ls_cpp.sh`** - Fix slist references in LS .cpp files

---

## 📊 Script Statistics

- **Total Scripts:** 39
- **By Category:**
  - Build Infrastructure: 3
  - Source Compatibility: 3
  - Constructor/Vtable: 20
  - Handler Fixes: 3
  - Packet Implementations: 6
  - Include Paths: 4

---

## 🎯 Most Important Scripts

### For Future Builds:
1. **`build.sh`** - Main build script (run this first!)
2. **`fix_all_remaining_vtable_errors.sh`** - Fixes ALL vtable errors (931 files)
3. **`fix_all_remaining_linker_errors.sh`** - Comprehensive linker fix
4. **`fix_all_socket_encrypt_paths.sh`** - Fixes include paths
5. **`fix_slist_in_ls_cpp.sh`** - Fixes slist references

---

**Last Updated:** December 17, 2025 - All scripts documented

