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
	PartnerWaitingManager.o \
	CoupleManager.o \
	WaitForMeet.o \
	WaitForApart.o

SRCS = $(OBJS:.o=.cpp)

TARGET = $(LIBDIR)/libCouple.a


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
PartnerWaitingManager.o: PartnerWaitingManager.cpp ../PlayerCreature.h \
  ../Creature.h ../Object.h ../../../Core/Types.h \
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
  ../../../Core/Assert.h ../../../Core/Exception.h ../EffectManager.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
  ../ObjectRegistry.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../InventorySlot.h \
  ../Item.h
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h
 ../../../Core/VSDateTime.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../PCFinder.h ../NPC.h \
  ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../couple/PartnerWaitingManager.h \
  ../../../Core/Exception.h ../../../Core/Types.h ../../Timeval.h \
  ../PlayerCreature.h
  PartnerWaitingManager.h WaitForApart.h ../Inventory.h \
  ../VariableManager.h ../Zone.h ../../../Core/Gpackets/GCNPCResponse.h
CoupleManager.o: CoupleManager.cpp ../../database/DatabaseManager.h \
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
 ../../database/Connection.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../database/Statement.h \
  ../../database/Result.h ../PlayerCreature.h ../Creature.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../EffectManager.h ../Effect.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
  ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h ../Item.h \
 ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 CoupleManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h
WaitForMeet.o: WaitForMeet.cpp ../../../Core/Assert.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Exception.h ../../../Core/StringStream.h \
 ../../../Core/Player.h \
  ../GamePlayer.h ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/Player.h ../../../Core/SocketEncryptOutputStream.h \
  ../../../Core/SocketOutputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  ../../../Core/SocketEncryptInputStream.h \
  ../../../Core/SocketInputStream.h ../../Mutex.h \
  ../../../Core/Exception.h deque \
  ../../../Core/PlayerStatus.h ../EventManager.h ../Event.h \
  ../skill/Skill.h ../../../Core/Types.h ../../PaySystem.h \
  ../../Timeval.h ../../../Core/VSDateTime.h ../Item.h ../Object.h \
  ../../../Core/Assert.h ../Effect.h ../EffectManager.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  bitset \
 ../billing/BillingPlayerInfo.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingInfo.h ../../../Core/VSDateTime.h \
  ../../../Core/Gpackets/GCReconnectLogin.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h
 ../gameguard/CSAuth.h \
  ../Slayer.h ../PlayerCreature.h ../Creature.h ../ObjectRegistry.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h queue \
 ../Inventory.h \
  ../VolumeInfo.h ../../../Core/PCSlayerInfo.h ../../../Core/PCInfo.h \
  ../../../Core/PCSlayerInfo2.h ../../../Core/PCSlayerInfo3.h \
  ../../../Core/InventoryInfo.h ../../../Core/InventorySlotInfo.h \
  ../ItemLoaderManager.h ../ItemLoader.h ../../../Core/ExtraInfo.h \
  ../../../Core/ExtraSlotInfo.h ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../skill/SlayerSkillSlot.h ../../Timeval.h \
  ../skill/Skill.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Vampire.h \
  ../../../Core/PCVampireInfo.h ../../../Core/PCVampireInfo2.h \
  ../../../Core/PCVampireInfo3.h ../../../Core/VampireSkillInfo.h \
  ../../../Core/SubVampireSkillInfo.h ../skill/VampireSkillSlot.h \
  ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h ../PacketUtil.h ../PlayerCreature.h \
  ../../../Core/ItemNameInfo.h ../../../Core/PacketFactory.h ../FlagSet.h \
  ../../../Core/StringStream.h ../StringPool.h WaitForMeet.h \
  PartnerWaitingManager.h ../../../Core/Exception.h ../../../Core/Types.h \
  ../../Timeval.h CoupleManager.h ../OptionInfo.h ../VariableManager.h \
  ../item/CoupleRing.h ../item/CoupleRingBase.h ../Item.h ../ItemInfo.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../item/VampireCoupleRing.h ../ItemFactoryManager.h ../ItemFactory.h \
  ../../../Core/Gpackets/GCCreateItem.h ../../../Core/PCItemInfo.h \
  ../../../Core/Gpackets/GCNPCResponse.h \
  ../../../Core/Gpackets/GCSystemMessage.h \
  ../../../Core/Gpackets/GCModifyInformation.h
WaitForApart.o: WaitForApart.cpp ../../../Core/Assert.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Exception.h ../../../Core/StringStream.h \
 ../../../Core/Player.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../Object.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h ../EffectManager.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
  ../ObjectRegistry.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../InventorySlot.h \
  ../Item.h
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h
 ../../../Core/VSDateTime.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../Zone.h ../Tile.h \
  ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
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
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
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
  ../skill/OustersSkillSlot.h ../PacketUtil.h ../PlayerCreature.h \
  ../../../Core/ItemNameInfo.h ../../../Core/PacketFactory.h ../FlagSet.h \
  ../StringPool.h WaitForApart.h ../Inventory.h PartnerWaitingManager.h \
  ../../../Core/Exception.h ../../../Core/Types.h ../../Timeval.h \
  CoupleManager.h ../item/CoupleRing.h ../item/CoupleRingBase.h ../Item.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../item/VampireCoupleRing.h ../item/CoupleRingBase.h \
  ../ItemFactoryManager.h ../ItemFactory.h \
  ../../../Core/Gpackets/GCDeleteInventoryItem.h \
  ../../../Core/Gpackets/GCRemoveFromGear.h \
  ../../../Core/Gpackets/GCNPCResponse.h \
  ../../../Core/Gpackets/GCSystemMessage.h
