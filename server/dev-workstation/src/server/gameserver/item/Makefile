#----------------------------------------------------------------------
#
# Filename    : Makefile
# Written By  : Reiot
# Description :
#
#----------------------------------------------------------------------

#----------------------------------------------------------------------
# Directories Setting
#----------------------------------------------------------------------
VSHOME   = ../../../..
# STLDIR removed - using standard C++ headers
BINDIR   = $(VSHOME)/bin
LIBDIR   = $(VSHOME)/lib
LOGDIR   = $(VSHOME)/log
SRCDIR   = ../../..
COREDIR  = ../../../Core
SERVDIR  = ../..
DBDIR    = ../../database
GSDIR    = ..


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__GAME_SERVER__
INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I.
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c

.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

OBJS = \
	ItemIDRegistry.o \
	AR.o \
	Belt.o \
	Blade.o \
	Bomb.o \
	BombMaterial.o \
	Bracelet.o \
	Coat.o \
	Cross.o \
	Mace.o \
	ETC.o \
	Glove.o \
	Sword.o \
	Helm.o \
	HolyWater.o \
	Key.o \
	LearningItem.o \
	Magazine.o \
	Mine.o \
	Money.o \
	Motorcycle.o \
	Necklace.o \
	Potion.o \
	Ring.o \
	SG.o \
	SMG.o \
	Shield.o \
	Shoes.o \
	SR.o \
	Trouser.o \
	VampireBracelet.o \
	VampireRing.o \
	VampireNecklace.o \
	VampireCoat.o \
	Water.o \
	Skull.o \
	Serum.o \
	VampireETC.o \
	SlayerPortalItem.o \
	VampirePortalItem.o \
	EventGiftBox.o \
	EventStar.o	\
	VampireEarring.o \
	Relic.o \
	VampireWeapon.o \
	VampireAmulet.o \
	QuestItem.o \
	Gun.o \
	EventTree.o \
	EventETC.o \
	BloodBible.o \
	CastleSymbol.o \
	CoupleRing.o \
	VampireCoupleRing.o \
	CoupleRingBase.o \
	EventItem.o \
	DyePotion.o \
	ResurrectItem.o \
	MixingItem.o \
	OustersArmsband.o \
	OustersBoots.o \
	OustersChakram.o \
	OustersCirclet.o \
	OustersCoat.o \
	OustersPendent.o \
	OustersRing.o \
	OustersStone.o \
	OustersWristlet.o \
	Larva.o \
	Pupa.o \
	ComposMei.o \
	OustersSummonItem.o \
	EffectItem.o \
	CodeSheet.o \
	MoonCard.o \
	Sweeper.o \
	PetItem.o \
	PetFood.o \
	PetEnchantItem.o \
	LuckyBag.o \
	SMSItem.o \
	CoreZap.o \
	TrapItem.o \
	WarItem.o \
	CarryingReceiver.o \
	ShoulderArmor.o \
	Dermis.o \
	Persona.o \
	Fascia.o \
	Mitten.o \
	SubInventory.o \
	CommonQuestItem.o \
	EtherealChain.o \
	OustersCoupleRing.o \
	CheckMoney.o \
	CueOfAdam.o \
	ContractOfBlood.o \
	SkillBook.o \
	VampireWingItem.o \
	OustersWingItem.o \
	SlayerTunningItem.o \
	VampireTunningItem.o \
	OustersTunningItem.o \
	CallNPCCard.o \
	RankGem.o

SRCS = $(OBJS:.o=.cpp)

TARGET = $(LIBDIR)/libItems.a


#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
all : $(TARGET)

$(TARGET) : $(OBJS)
	ar rc $@ $^

clean :
	rm -rf *.o

cleanall :
	rm -rf *.o $(TARGET)

depall :
	gccmakedep $(SRCS) $(INCLUDES)

dep :
	gccmakedep $(SRCS) $(INCLUDES)
# DO NOT DELETE
ItemIDRegistry.o: ItemIDRegistry.cpp ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemInfoManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../Item.h ../Object.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../Effect.h ../../Timeval.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../InfoClassManager.h \
  Motorcycle.h ../Item.h ../ItemInfo.h ../InfoClassManager.h \
  ../ItemFactory.h ../ItemLoader.h ../../Mutex.h Potion.h \
  ../ConcreteItem.h ../ItemInfoManager.h ../../database/DB.h \
  ../ItemPolicies.h ../ItemPolicies.h Water.h HolyWater.h Magazine.h \
  BombMaterial.h ETC.h Key.h Ring.h Bracelet.h Necklace.h Coat.h \
  Trouser.h Shoes.h Sword.h Blade.h Shield.h Cross.h Mace.h Glove.h \
  Helm.h SG.h SMG.h AR.h SR.h Bomb.h Mine.h Belt.h LearningItem.h Money.h \
  VampireRing.h VampireBracelet.h VampireNecklace.h VampireCoat.h Skull.h \
  Serum.h VampireETC.h SlayerPortalItem.h VampirePortalItem.h \
  EventGiftBox.h EventStar.h VampireEarring.h Relic.h VampireWeapon.h \
  VampireAmulet.h QuestItem.h EventTree.h EventETC.h BloodBible.h \
  CastleSymbol.h CoupleRing.h CoupleRingBase.h VampireCoupleRing.h \
  EventItem.h DyePotion.h ResurrectItem.h MixingItem.h OustersArmsband.h \
  OustersBoots.h OustersChakram.h OustersCirclet.h OustersCoat.h \
  OustersPendent.h OustersRing.h OustersStone.h OustersWristlet.h Larva.h \
  Pupa.h ComposMei.h OustersSummonItem.h OustersCoupleRing.h EffectItem.h \
  CodeSheet.h MoonCard.h Sweeper.h PetItem.h ../../../Core/PetInfo.h \
  ../../../Core/types/PetTypes.h ../../../Core/VSDateTime.h PetFood.h \
  ../../../Core/types/PetTypes.h PetEnchantItem.h LuckyBag.h SMSItem.h \
  CoreZap.h ../OptionInfo.h TrapItem.h WarItem.h CarryingReceiver.h \
  ShoulderArmor.h Dermis.h Persona.h Fascia.h Mitten.h SubInventory.h \
  CommonQuestItem.h EtherealChain.h CheckMoney.h CueOfAdam.h \
  ContractOfBlood.h SkillBook.h VampireWingItem.h OustersWingItem.h \
  SlayerTunningItem.h VampireTunningItem.h OustersTunningItem.h \
  CallNPCCard.h RankGem.h
AR.o: AR.cpp AR.h ../ConcreteItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../Item.h Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Belt.o: Belt.cpp Belt.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  ../../../Core/PCItemInfo.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Blade.o: Blade.cpp Blade.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Bomb.o: Bomb.cpp Bomb.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
BombMaterial.o: BombMaterial.cpp BombMaterial.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Bracelet.o: Bracelet.cpp Bracelet.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Coat.o: Coat.cpp Coat.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Cross.o: Cross.cpp Cross.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Mace.o: Mace.cpp Mace.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
ETC.o: ETC.cpp ETC.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Glove.o: Glove.cpp Glove.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Sword.o: Sword.cpp Sword.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Helm.o: Helm.cpp Helm.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
HolyWater.o: HolyWater.cpp HolyWater.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../ItemInfoManager.h ../Stash.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Key.o: Key.cpp Key.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../ParkingCenter.h ../item/Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemFactoryManager.h ../ItemFactory.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
LearningItem.o: LearningItem.cpp LearningItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Magazine.o: Magazine.cpp Magazine.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Mine.o: Mine.cpp Mine.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Money.o: Money.cpp Money.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Motorcycle.o: Motorcycle.cpp Motorcycle.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../ParkingCenter.h ../Zone.h ../Tile.h \
 ../Creature.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h
 ../ObjectRegistry.h \
  ../../Mutex.h ../Party.h ../../../Core/ModifyInfo.h ../PCManager.h \
  ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h queue \
 ../item/Motorcycle.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../Slayer.h ../PlayerCreature.h ../InventorySlot.h ../Garbage.h \
  ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfoManager.h ../Stash.h ../ItemUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Necklace.o: Necklace.cpp Necklace.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Potion.o: Potion.cpp Potion.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../Stash.h ../../../Core/Utility.h ../ItemInfoManager.h \
  ../ItemUtil.h ../ZoneGroupManager.h
 ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Ring.o: Ring.cpp Ring.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
SG.o: SG.cpp SG.h ../ConcreteItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../Item.h Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
SMG.o: SMG.cpp SMG.h ../ConcreteItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../Item.h Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Shield.o: Shield.cpp Shield.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Shoes.o: Shoes.cpp Shoes.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
SR.o: SR.cpp SR.h ../ConcreteItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../Item.h Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Trouser.o: Trouser.cpp Trouser.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireBracelet.o: VampireBracelet.cpp VampireBracelet.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireRing.o: VampireRing.cpp VampireRing.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireNecklace.o: VampireNecklace.cpp VampireNecklace.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireCoat.o: VampireCoat.cpp VampireCoat.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Water.o: Water.cpp Water.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Skull.o: Skull.cpp Skull.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Serum.o: Serum.cpp Serum.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireETC.o: VampireETC.cpp VampireETC.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
SlayerPortalItem.o: SlayerPortalItem.cpp SlayerPortalItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampirePortalItem.o: VampirePortalItem.cpp VampirePortalItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h \
  ../skill/EffectVampirePortal.h ../Effect.h ../EffectLoader.h ../Tile.h \
  ../../Mutex.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
EventGiftBox.o: EventGiftBox.cpp EventGiftBox.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
EventStar.o: EventStar.cpp EventStar.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireEarring.o: VampireEarring.cpp VampireEarring.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Relic.o: Relic.cpp Relic.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../ItemInfoManager.h ../Stash.h ../ItemUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
VampireWeapon.o: VampireWeapon.cpp VampireWeapon.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireAmulet.o: VampireAmulet.cpp VampireAmulet.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
QuestItem.o: QuestItem.cpp QuestItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Gun.o: Gun.cpp Gun.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemUtil.h ../Item.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h
EventTree.o: EventTree.cpp EventTree.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
EventETC.o: EventETC.cpp EventETC.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h OustersArmsband.h Motorcycle.h ../Stash.h \
  ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
BloodBible.o: BloodBible.cpp \
 BloodBible.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
  ../ItemInfo.h ../Item.h ../InfoClassManager.h ../ItemFactory.h \
  ../ItemLoader.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../ItemInfoManager.h ../Stash.h ../ItemUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
CastleSymbol.o: CastleSymbol.cpp \
 CastleSymbol.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
  ../ItemInfo.h ../Item.h ../InfoClassManager.h ../ItemFactory.h \
  ../ItemLoader.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../ItemInfoManager.h ../Stash.h ../ItemUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
CoupleRing.o: CoupleRing.cpp CoupleRing.h CoupleRingBase.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h ../PlayerCreature.h \
  ../FlagSet.h ../couple/CoupleManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireCoupleRing.o: VampireCoupleRing.cpp VampireCoupleRing.h \
  CoupleRingBase.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h ../PlayerCreature.h \
  ../FlagSet.h ../couple/CoupleManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
CoupleRingBase.o: CoupleRingBase.cpp CoupleRingBase.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 CoupleRing.h ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h VampireCoupleRing.h OustersCoupleRing.h \
  ../ItemUtil.h ../../../Core/StringStream.h
EventItem.o: EventItem.cpp EventItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h ../Party.h SubInventory.h \
  ../BalloonHeadbandUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
DyePotion.o: DyePotion.cpp DyePotion.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../Stash.h \
  ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
ResurrectItem.o: ResurrectItem.cpp ResurrectItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
MixingItem.o: MixingItem.cpp MixingItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
OustersArmsband.o: OustersArmsband.cpp OustersArmsband.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersBoots.o: OustersBoots.cpp OustersBoots.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersChakram.o: OustersChakram.cpp OustersChakram.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersCirclet.o: OustersCirclet.cpp OustersCirclet.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersCoat.o: OustersCoat.cpp OustersCoat.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersPendent.o: OustersPendent.cpp OustersPendent.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersRing.o: OustersRing.cpp OustersRing.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersStone.o: OustersStone.cpp OustersStone.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersWristlet.o: OustersWristlet.cpp OustersWristlet.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Larva.o: Larva.cpp Larva.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h ../ZoneGroupManager.h \
  ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Pupa.o: Pupa.cpp Pupa.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h OustersArmsband.h Motorcycle.h ../Stash.h \
  ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  ../ZoneGroupManager.h
  ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
ComposMei.o: ComposMei.cpp ComposMei.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h OustersArmsband.h Motorcycle.h \
  ../Stash.h ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  ../ZoneGroupManager.h
  ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersSummonItem.o: OustersSummonItem.cpp OustersSummonItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
EffectItem.o: EffectItem.cpp EffectItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../Stash.h \
  ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
CodeSheet.o: CodeSheet.cpp CodeSheet.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../ItemInfoManager.h ../Stash.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
MoonCard.o: MoonCard.cpp MoonCard.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Sweeper.o: Sweeper.cpp \
 Sweeper.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
  ../ItemInfo.h ../Item.h ../InfoClassManager.h ../ItemFactory.h \
  ../ItemLoader.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../ItemInfoManager.h ../Stash.h ../ItemUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
PetItem.o: PetItem.cpp PetItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../../Core/PetInfo.h \
  ../../../Core/types/PetTypes.h ../../../Core/VSDateTime.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h ../PetUtil.h \
  ../../../Core/types/PetTypes.h ../EffectHasPet.h ../GamePlayer.h \
  ../../../Core/Player.h ../../../Core/SocketEncryptOutputStream.h \
  ../../../Core/Encrypter.h ../../../Core/SocketEncryptInputStream.h \
  deque ../../../Core/Packet.h \
  ../../../Core/PlayerStatus.h ../EventManager.h ../Event.h \
  ../../PaySystem.h ../../Timeval.h ../../../Core/VSDateTime.h \
  ../billing/BillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingInfo.h ../../../Core/VSDateTime.h \
  ../../../Core/Gpackets/GCReconnectLogin.h ../gameguard/CSAuth.h \
  ../CreatureUtil.h ../PetTypeInfo.h SubInventory.h \
  ../../DBExecuteManager.h
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
PetFood.o: PetFood.cpp PetFood.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../../Core/types/PetTypes.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
PetEnchantItem.o: PetEnchantItem.cpp PetEnchantItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../../Core/types/PetTypes.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
LuckyBag.o: LuckyBag.cpp LuckyBag.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
SMSItem.o: SMSItem.cpp SMSItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../Stash.h \
  ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
CoreZap.o: CoreZap.cpp CoreZap.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../OptionInfo.h ../../database/DB.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
TrapItem.o: TrapItem.cpp TrapItem.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
WarItem.o: WarItem.cpp \
 WarItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
  ../ItemInfo.h ../Item.h ../InfoClassManager.h ../ItemFactory.h \
  ../ItemLoader.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../ItemInfoManager.h \
  ../ItemInfo.h ../InfoClassManager.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
CarryingReceiver.o: CarryingReceiver.cpp CarryingReceiver.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
ShoulderArmor.o: ShoulderArmor.cpp ShoulderArmor.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Dermis.o: Dermis.cpp Dermis.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Persona.o: Persona.cpp Persona.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  Motorcycle.h ../ItemInfoManager.h ../Stash.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
Fascia.o: Fascia.cpp Fascia.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
Mitten.o: Mitten.cpp Mitten.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../database/DB.h ../Slayer.h ../PlayerCreature.h \
  ../Creature.h ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
SubInventory.o: SubInventory.cpp SubInventory.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
CommonQuestItem.o: CommonQuestItem.cpp CommonQuestItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h ../Creature.h Belt.h ../ConcreteItem.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h ../Stash.h \
  ../../../Core/Utility.h ../ItemInfoManager.h ../ItemUtil.h \
  SubInventory.h ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
EtherealChain.o: EtherealChain.cpp EtherealChain.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../OptionInfo.h ../../database/DB.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
OustersCoupleRing.o: OustersCoupleRing.cpp OustersCoupleRing.h \
  CoupleRingBase.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Ousters.h \
  ../../../Core/PCOustersInfo.h ../../../Core/PCOustersInfo2.h \
  ../../../Core/PCOustersInfo3.h ../../../Core/OustersSkillInfo.h \
  ../../../Core/SubOustersSkillInfo.h ../skill/OustersSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h ../PlayerCreature.h \
  ../FlagSet.h ../couple/CoupleManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
CheckMoney.o: CheckMoney.cpp CheckMoney.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
CueOfAdam.o: CueOfAdam.cpp CueOfAdam.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../OptionInfo.h ../../database/DB.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
ContractOfBlood.o: ContractOfBlood.cpp ContractOfBlood.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../OptionInfo.h ../../database/DB.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
SkillBook.o: SkillBook.cpp SkillBook.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
VampireWingItem.o: VampireWingItem.cpp VampireWingItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h Belt.h \
  ../ConcreteItem.h ../ItemInfo.h ../ItemInfoManager.h \
  ../InfoClassManager.h ../ItemPolicies.h ../ItemPolicies.h Motorcycle.h \
  ../Stash.h ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
OustersWingItem.o: OustersWingItem.cpp OustersWingItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../ItemInfoManager.h \
  ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
SlayerTunningItem.o: SlayerTunningItem.cpp SlayerTunningItem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
VampireTunningItem.o: VampireTunningItem.cpp VampireTunningItem.h \
  ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
OustersTunningItem.o: OustersTunningItem.cpp OustersTunningItem.h \
  ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
CallNPCCard.o: CallNPCCard.cpp CallNPCCard.h ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../skill/Skill.h \
  ../../../Core/Types.h ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h ../ConcreteItem.h ../ItemInfo.h \
  ../ItemInfoManager.h ../InfoClassManager.h ../ItemPolicies.h \
  ../ItemPolicies.h Motorcycle.h ../Stash.h ../../../Core/Utility.h \
  ../ItemInfoManager.h ../ItemUtil.h SubInventory.h \
  ../../DBExecuteManager.h deque \
 ../../Thread.h ../../pthreadAPI.h \
  ../../CondVar.h ../../CondVarAttr.h ../../Mutex.h ../../database/DB.h
RankGem.o: RankGem.cpp RankGem.h ../Item.h \
  ../Object.h ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Assert.h ../../../Core/Exception.h ../Effect.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ConcreteItem.h ../Item.h \
  ../ItemInfo.h ../ItemInfoManager.h ../InfoClassManager.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/Statement.h \
  ../../database/Result.h ../ItemPolicies.h ../ItemPolicies.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../OptionInfo.h ../../database/DB.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h ../../Mutex.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../skill/Skill.h ../../../Core/Types.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h ../skill/Skill.h \
  ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h Belt.h Motorcycle.h ../ItemInfoManager.h \
  ../Stash.h ../ItemUtil.h SubInventory.h ../../DBExecuteManager.h \
  deque
  ../../Thread.h ../../pthreadAPI.h ../../CondVar.h ../../CondVarAttr.h \
  ../../Mutex.h ../../database/DB.h
