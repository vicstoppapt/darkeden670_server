#!/usr/bin/env python3
# Script to fix makeOptionList - replace throw Error with continue

file_path = 'src/server/gameserver/ItemUtil.cpp'

with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
    lines = f.readlines()

# Line 3037 (index 3036) contains: throw Error("׷ ɼ ܴ.");
# Replace it with warning and continue
if len(lines) > 3036:
    lines[3036] = '\t\t\t// Log warning but don\'t crash - skip invalid option names\n'
    lines.insert(3037, '\t\t\tcerr << "[WARNING] makeOptionList() - Option \'" << optionName << "\' not found in OptionInfo. Skipping." << endl;\n')
    lines.insert(3038, '\t\t\t// Don\'t throw error - just skip this option and continue\n')
    lines.insert(3039, '\t\t\tcontinue;\n')
    
    # Remove the old throw Error line if it's still there
    if 'throw Error' in lines[3040]:
        lines.pop(3040)

with open(file_path, 'w', encoding='utf-8') as f:
    f.writelines(lines)

print('Fixed makeOptionList - replaced throw with continue')

