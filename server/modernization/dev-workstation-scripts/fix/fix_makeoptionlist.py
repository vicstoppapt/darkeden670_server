#!/usr/bin/env python3
# Script to fix makeOptionList to handle invalid option names gracefully

file_path = 'src/server/gameserver/ItemUtil.cpp'

with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
    content = f.read()

# Replace the catch block that throws Error
old_catch = """		} catch (NoSuchElementException&) {
			throw Error("׷ ɼ ܴ.");
		}

		optionList.push_back( optionType );"""

new_catch = """		} catch (NoSuchElementException&) {
			// Log warning but don't crash - skip invalid option names
			cerr << "[WARNING] makeOptionList() - Option '" << optionName << "' not found in OptionInfo. Skipping." << endl;
			// Don't throw error - just skip this option and continue
			// This allows items with invalid option names to still load
			continue;
		}

		optionList.push_back( optionType );"""

# Also need to move optionList.push_back inside try block
old_try = """		try {
			optionType = g_pOptionInfoManager->getOptionType(optionName);
		} catch (NoSuchElementException&) {"""

new_try = """		try {
			optionType = g_pOptionInfoManager->getOptionType(optionName);
			optionList.push_back( optionType );
		} catch (NoSuchElementException&) {"""

# First replace the try block structure
content = content.replace(old_try, new_try)

# Then replace the catch block
content = content.replace(
    '		} catch (NoSuchElementException&) {\n			throw Error("׷ ɼ ܴ.");',
    '		} catch (NoSuchElementException&) {\n			// Log warning but don\'t crash - skip invalid option names\n			cerr << "[WARNING] makeOptionList() - Option \'" << optionName << "\' not found in OptionInfo. Skipping." << endl;\n			// Don\'t throw error - just skip this option and continue\n			continue;'
)

# Remove duplicate optionList.push_back if it exists outside try
content = content.replace('\n\n		optionList.push_back( optionType );\n\n		a = b+1;', '\n\n		a = b+1;')

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)

print('Fixed makeOptionList to handle invalid options gracefully')
