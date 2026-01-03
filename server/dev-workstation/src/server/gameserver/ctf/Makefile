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
WARDIR   = ../war


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__GAME_SERVER__
INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(WARDIR) -I.
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c

.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

OBJS = \
	FlagManager.o \
	FlagWar.o \
	NewbieFlagWar.o

SRCS = $(OBJS:.o=.cpp)

TARGET = $(LIBDIR)/libCTF.a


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
FlagManager.o: FlagManager.cpp FlagManager.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../war/Work.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../war/Scheduler.h
 queue \
 ../war/Work.h \
  ../war/Schedule.h ../../../Core/Types.h ../../../Core/VSDateTime.h \
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../../../Core/VSDateTime.h \
  ../../../Core/Gpackets/GCFlagWarStatus.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h ../../../Core/PacketFactory.h \
  ../../../Core/Packet.h
  NewbieFlagWar.h ../PlayerCreature.h ../Creature.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/EffectInfo.h algorithm \
 bitset \
  ../ObjectRegistry.h ../../Mutex.h ../InventorySlot.h ../Item.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
 ../MonsterCorpse.h ../ItemFactory.h \
  ../Inventory.h ../VolumeInfo.h ../Corpse.h ../Zone.h ../Tile.h \
  ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h ../ZoneUtil.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../../../Core/Properties.h ../../../Core/Player.h ../EffectFlagInsert.h \
  ../EffectManager.h ../../../Core/NPCInfo.h \
  ../../../Core/Gpackets/GCDeleteInventoryItem.h \
  ../../../Core/Gpackets/GCAddEffect.h ../SystemAvailabilitiesManager.h \
  ../../../Core/Gpackets/GCSystemAvailabilities.h
FlagWar.o: FlagWar.cpp FlagWar.h ../war/Work.h

 cfloat \
 ../../../Core/Exception.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h \
 ../../../Core/types/PlayerTypes.h \
  ../../../Core/types/SystemTypes.h ../../../Core/types/ObjectTypes.h \
  ../../../Core/types/CreatureTypes.h ../../../Core/types/ItemTypes.h \
  ../../../Core/types/ZoneTypes.h ../../../Core/types/QuestTypes.h \
  ../../../Core/types/ShopTypes.h ../../../Core/types/ItemTypes.h \
  ../../../Core/types/GuildTypes.h ../../../Core/types/WarTypes.h \
  ../../../Core/types/ServerType.h ../../../Core/types/VersionType.h \
  ../../../Core/Utility.h ../../../Core/StringStream.h \
 ../../../Core/VSDateTime.h \
  FlagManager.h ../../../Core/Types.h ../war/Scheduler.h \
  queue \
 ../war/Work.h \
  ../war/Schedule.h ../../../Core/Types.h ../../../Core/VSDateTime.h \
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../../../Core/Gpackets/GCFlagWarStatus.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h ../../../Core/PacketFactory.h \
  ../../../Core/Packet.h
  ../ItemFactoryManager.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h ../Effect.h \
  bitset \
 ../ItemFactory.h ../Zone.h ../Tile.h \
 ../Creature.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../../Mutex.h \
  ../Party.h ../../../Core/ModifyInfo.h ../PCManager.h \
  ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h ../ZoneUtil.h ../../../Core/VSDateTime.h \
  ../ZoneInfoManager.h ../Zone.h ../ZoneInfo.h \
  ../GlobalItemPositionLoader.h ../war/GlobalItemPosition.h \
  ../MonsterSummonInfo.h ../MonsterInfoTypes.h ../ZoneGroupManager.h \
  ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../../../Core/Gpackets/GCNoticeEvent.h \
  ../../../Core/Utility.h
NewbieFlagWar.o: NewbieFlagWar.cpp NewbieFlagWar.h FlagWar.h \
  ../war/Work.h

 cfloat \
 ../../../Core/Exception.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h \
 ../../../Core/types/PlayerTypes.h \
  ../../../Core/types/SystemTypes.h ../../../Core/types/ObjectTypes.h \
  ../../../Core/types/CreatureTypes.h ../../../Core/types/ItemTypes.h \
  ../../../Core/types/ZoneTypes.h ../../../Core/types/QuestTypes.h \
  ../../../Core/types/ShopTypes.h ../../../Core/types/ItemTypes.h \
  ../../../Core/types/GuildTypes.h ../../../Core/types/WarTypes.h \
  ../../../Core/types/ServerType.h ../../../Core/types/VersionType.h \
  ../../../Core/Utility.h ../../../Core/StringStream.h \
 ../../../Core/VSDateTime.h \
  ../ZoneUtil.h ../../../Core/Types.h ../../../Core/Exception.h \
  ../Creature.h ../Object.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../EffectManager.h ../Effect.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
  ../../../Core/VSDateTime.h ../MonsterSummonInfo.h ../MonsterInfoTypes.h \
  ../Zone.h ../Tile.h
  ../Item.h ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h \
 ../ObjectRegistry.h \
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../ZoneInfoManager.h \
  ../Zone.h ../ZoneInfo.h FlagManager.h ../../../Core/Types.h \
  ../war/Scheduler.h ../war/Work.h ../war/Schedule.h \
  ../../../Core/Types.h ../../../Core/VSDateTime.h ../../Mutex.h \
  ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Gpackets/GCFlagWarStatus.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h

