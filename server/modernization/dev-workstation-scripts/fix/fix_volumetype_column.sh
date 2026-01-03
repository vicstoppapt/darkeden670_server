#!/bin/bash
# Script to add missing VolumeType column to all *Info tables that need it
# This fixes the "Unknown column 'VolumeType' in 'field list'" errors

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Fixing Missing VolumeType Column"
echo "=========================================="
echo ""

# List of all tables that need VolumeType column
# Extracted from DBError.log and source code queries
TABLES=(
    "BombMaterialInfo"
    "ETCInfo"
    "GloveInfo"
    "HelmInfo"
    "HolyWaterInfo"
    "KeyInfo"
    "LearningItemInfo"
    "MagazineInfo"
    "MineInfo"
    "MoneyInfo"
    "MotorcycleInfo"
    "NecklaceInfo"
    "PotionInfo"
    "RingInfo"
    "SGInfo"
    "SMGInfo"
    "ShieldInfo"
    "ShoesInfo"
    "SRInfo"
    "VampireBraceletInfo"
    "VampireNecklaceInfo"
    "VampireRingInfo"
    "WaterInfo"
    "VampireCoatInfo"
    "SkullInfo"
    "MaceInfo"
    "VampireCoupleRingInfo"
    "OustersHarmonicPendentInfo"
    "OustersArmsbandInfo"
    "OustersBootsInfo"
    "OustersChakramInfo"
    "OustersCircletInfo"
    "OustersCoatInfo"
    "OustersPendentInfo"
    "OustersRingInfo"
    "OustersStoneInfo"
    "OustersWristletInfo"
    "LarvaInfo"
    "PupaInfo"
    "ComposMeiInfo"
    "OustersSummonItemInfo"
    "EffectItemInfo"
    "CodeSheetInfo"
    "MoonCardInfo"
    "SweeperInfo"
    "PetItemInfo"
    "PetFoodInfo"
    "PetEnchantItemInfo"
    "LuckyBagInfo"
    "SMSItemInfo"
    "CoreZapInfo"
    "TrapItemInfo"
    "WarItemInfo"
    "CarryingReceiverInfo"
    "ShoulderArmorInfo"
    "DermisInfo"
    "PersonaInfo"
    "FasciaInfo"
    "MittenInfo"
    "SubInventoryInfo"
    "CommonQuestItemInfo"
    "EtherealChainInfo"
    "CheckMoneyInfo"
    "CueOfAdamInfo"
    "ContractOfBloodInfo"
    "SkillBookInfo"
    "VampireWingItemInfo"
    "OustersWingItemInfo"
    "SlayerTunningItemInfo"
    "VampireTunningItemInfo"
    "OustersTunningItemInfo"
    "MixingItemInfo"
    "SlayerArmsbandInfo"
    "SlayerBootsInfo"
    "SlayerCapInfo"
    "SlayerGloveInfo"
    "SlayerVestInfo"
    "SlayerShieldInfo"
    "VampireArmsbandInfo"
    "VampireBootsInfo"
    "VampireCapInfo"
    "VampireGloveInfo"
    "VampireVestInfo"
    "VampireShieldInfo"
)

FIXED_COUNT=0
SKIPPED_COUNT=0
ERROR_COUNT=0

echo "Checking and fixing ${#TABLES[@]} tables..."
echo ""

for TABLE in "${TABLES[@]}"; do
    # Check if table exists
    TABLE_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE';" -N 2>/dev/null | grep -v Warning)
    
    if [ "$TABLE_EXISTS" != "1" ]; then
        echo "⚠️  Table $TABLE does not exist (skipping)"
        SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
        continue
    fi
    
    # Check if VolumeType column already exists
    COLUMN_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE' AND COLUMN_NAME = 'VolumeType';" -N 2>/dev/null | grep -v Warning)
    
    if [ "$COLUMN_EXISTS" == "1" ]; then
        echo "✓ $TABLE already has VolumeType column (skipping)"
        SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
        continue
    fi
    
    # Check if Price column exists (we'll add VolumeType after Price)
    PRICE_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE' AND COLUMN_NAME = 'Price';" -N 2>/dev/null | grep -v Warning)
    
    if [ "$PRICE_EXISTS" == "1" ]; then
        # Add VolumeType column after Price
        echo "Adding VolumeType column to $TABLE (after Price)..."
        ERROR_OUTPUT=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "ALTER TABLE \`$TABLE\` ADD COLUMN \`VolumeType\` TINYINT UNSIGNED NOT NULL DEFAULT 0 AFTER \`Price\`;" 2>&1)
        MYSQL_EXIT_CODE=$?
        # Filter out warnings but show actual errors
        ERROR_MSG=$(echo "$ERROR_OUTPUT" | grep -v "Warning:" | grep -v "^$" || true)
        if [ $MYSQL_EXIT_CODE -eq 0 ]; then
            echo "  ✓ Successfully added VolumeType to $TABLE"
            FIXED_COUNT=$((FIXED_COUNT + 1))
        else
            echo "  ✗ Failed to add VolumeType to $TABLE"
            if [ -n "$ERROR_MSG" ]; then
                echo "    Error: $ERROR_MSG"
            fi
            ERROR_COUNT=$((ERROR_COUNT + 1))
        fi
    else
        # Price column doesn't exist, add VolumeType at the end
        echo "Adding VolumeType column to $TABLE (at end, Price column not found)..."
        ERROR_OUTPUT=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "ALTER TABLE \`$TABLE\` ADD COLUMN \`VolumeType\` TINYINT UNSIGNED NOT NULL DEFAULT 0;" 2>&1)
        MYSQL_EXIT_CODE=$?
        # Filter out warnings but show actual errors
        ERROR_MSG=$(echo "$ERROR_OUTPUT" | grep -v "Warning:" | grep -v "^$" || true)
        if [ $MYSQL_EXIT_CODE -eq 0 ]; then
            echo "  ✓ Successfully added VolumeType to $TABLE"
            FIXED_COUNT=$((FIXED_COUNT + 1))
        else
            echo "  ✗ Failed to add VolumeType to $TABLE"
            if [ -n "$ERROR_MSG" ]; then
                echo "    Error: $ERROR_MSG"
            fi
            ERROR_COUNT=$((ERROR_COUNT + 1))
        fi
    fi
done

echo ""
echo "=========================================="
echo "Summary:"
echo "=========================================="
echo "  Fixed: $FIXED_COUNT tables"
echo "  Skipped: $SKIPPED_COUNT tables (already have column or don't exist)"
echo "  Errors: $ERROR_COUNT tables"
echo ""

if [ $ERROR_COUNT -eq 0 ] && [ $FIXED_COUNT -gt 0 ]; then
    echo "✓ All VolumeType columns added successfully!"
    echo ""
    echo "Note: The VolumeType column was added with DEFAULT 0."
    echo "You may need to update the values in your database to match"
    echo "the correct volume types for each item."
elif [ $ERROR_COUNT -gt 0 ]; then
    echo "✗ Some errors occurred. Please review the output above."
    exit 1
else
    echo "No changes were needed."
fi

echo ""

