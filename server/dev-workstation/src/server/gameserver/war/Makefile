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
	Schedule.o \
	Scheduler.o \
	War.o \
	RaceWar.o \
	GuildWar.o \
	SiegeWar.o \
	WarSchedule.o \
	WarScheduler.o \
	WarSystem.o \
	ZoneItemPosition.o \
	InventoryItemPosition.o \
	MouseItemPosition.o \
	CorpseItemPosition.o \
	RaceWarLimiter.o \
	DragonEyeManager.o \
	SubInventoryItemPosition.o

SRCS = $(OBJS:.o=.cpp)

TARGET = $(LIBDIR)/libWar.a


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
Schedule.o: Schedule.cpp ../../../Core/Exception.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/StringStream.h \
  Work.h ../../../Core/StringStream.h Schedule.h ../../../Core/Types.h \
  ../../../Core/VSDateTime.h
Scheduler.o: Scheduler.cpp Scheduler.h

 queue \
 ../../../Core/Exception.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h \
 cfloat \
 ../../../Core/types/PlayerTypes.h \
  ../../../Core/types/SystemTypes.h ../../../Core/types/ObjectTypes.h \
  ../../../Core/types/CreatureTypes.h ../../../Core/types/ItemTypes.h \
  ../../../Core/types/ZoneTypes.h ../../../Core/types/QuestTypes.h \
  ../../../Core/types/ShopTypes.h ../../../Core/types/ItemTypes.h \
  ../../../Core/types/GuildTypes.h ../../../Core/types/WarTypes.h \
  ../../../Core/types/ServerType.h ../../../Core/types/VersionType.h \
  ../../../Core/Utility.h ../../../Core/StringStream.h \
 Work.h Schedule.h ../../../Core/Types.h \
  ../../../Core/VSDateTime.h ../../../Core/Assert.h \
  ../../../Core/Exception.h
War.o: War.cpp \
 War.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h Work.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/VSDateTime.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h WarSystem.h Scheduler.h \
  queue \
  ../../../Core/Gpackets/GCWarList.h ../../../Core/Packet.h \
  ../../../Core/Exception.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  ../../../Core/PacketFactory.h ../../../Core/Packet.h \
  ../../../Core/Types.h ../../../Core/GuildWarInfo.h \
  ../../../Core/PacketFactory.h ../../../Core/WarInfo.h \
  ../../../Core/ValueList.h ../../../Core/RaceWarInfo.h \
  ../../../Core/Properties.h
 ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h \
  ../../../Core/Assert.h ../ZoneGroupManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../ZoneGroup.h ../Zone.h ../Tile.h \
 ../Object.h ../../../Core/Assert.h ../Creature.h \
  ../../../Core/EffectInfo.h algorithm \
  bitset \
 ../Item.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../../Mutex.h \
  ../Party.h ../../../Core/ModifyInfo.h ../PCManager.h \
  ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../HolyLandRaceBonus.h ../Zone.h \
  ../ZoneGroup.h ../ZoneUtil.h ../../../Core/VSDateTime.h \
  ../CastleInfoManager.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../ShrineInfoManager.h ../ZoneInfoManager.h \
  ../ZoneInfo.h ../PCManager.h ../../../Core/StringStream.h \
  ../StringPool.h ../../../Core/Gpackets/GCSystemMessage.h \
  ../../../Core/Gpackets/GCNoticeEvent.h ../../../Core/Utility.h
RaceWar.o: RaceWar.cpp \
 RaceWar.h War.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h Work.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/VSDateTime.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h WarSystem.h Scheduler.h \
  queue \
  ../../../Core/Gpackets/GCWarList.h ../../../Core/Packet.h \
  ../../../Core/Exception.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  ../../../Core/PacketFactory.h ../../../Core/Packet.h \
  ../../../Core/Types.h ../../../Core/GuildWarInfo.h \
  ../../../Core/PacketFactory.h ../../../Core/WarInfo.h \
  ../../../Core/ValueList.h ../../../Core/RaceWarInfo.h \
  ../../../Core/Properties.h
 ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h \
  ../../../Core/Assert.h ../ZoneGroupManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../ZoneGroup.h ../Zone.h ../Tile.h \
 ../Object.h ../../../Core/Assert.h ../Creature.h \
  ../../../Core/EffectInfo.h algorithm \
  bitset \
 ../Item.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../../Mutex.h \
  ../Party.h ../../../Core/ModifyInfo.h ../PCManager.h \
  ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../Zone.h ../ZoneGroup.h ../ZoneUtil.h \
  ../../../Core/VSDateTime.h ../CastleInfoManager.h ../PlayerCreature.h \
  ../InventorySlot.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../ShrineInfoManager.h ../ZoneInfoManager.h \
  ../ZoneInfo.h ../PCManager.h ../../../Core/Gpackets/GCWarScheduleList.h \
  ../../../Core/RaceWarInfo.h ../HolyLandManager.h ../VariableManager.h \
  RaceWarLimiter.h ../PCLimiter.h ../RegenZoneManager.h \
  ../MonsterCorpse.h ../ItemFactory.h ../Inventory.h ../VolumeInfo.h \
  ../Corpse.h DragonEyeManager.h ../item/WarItem.h ../Item.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../../Core/StringStream.h \
  ../../../Core/Gpackets/GCSystemMessage.h \
  ../../../Core/Gpackets/GCNoticeEvent.h ../../../Core/Utility.h \
  ../../../Core/Cpackets/CGSay.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../HeroItemManager.h ../item/WarItem.h
GuildWar.o: GuildWar.cpp \
 ../Guild.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Assert.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Exception.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../../Core/VSDateTime.h \
  ../../../Core/Types.h Work.h ../../../Core/Exception.h \
  ../../../Core/VSDateTime.h ../../Mutex.h WarSystem.h Scheduler.h \
 queue \
  ../../../Core/Gpackets/GCWarList.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h ../../../Core/PacketFactory.h \
  ../../../Core/Packet.h ../../../Core/Types.h \
  ../../../Core/GuildWarInfo.h ../../../Core/PacketFactory.h \
  ../../../Core/WarInfo.h ../../../Core/ValueList.h \
  ../../../Core/RaceWarInfo.h ../../../Core/Properties.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../../../Core/Assert.h ../ZoneGroupManager.h ../ZoneGroup.h ../Zone.h \
  ../Tile.h ../Object.h ../Creature.h \
  ../EffectManager.h ../Effect.h ../../../Core/EffectInfo.h \
  bitset \
 ../Item.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  ../../../Core/GameTime.h ../../../Core/Gpackets/GMServerInfo.h \
  ../../../Core/DatagramPacket.h ../../../Core/Datagram.h \
  ../HolyLandRaceBonus.h ../Zone.h ../ZoneGroup.h ../ZoneUtil.h \
  ../CastleInfoManager.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../CastleShrineInfoManager.h \
  ../ShrineInfoManager.h ../ZoneInfoManager.h ../ZoneInfo.h \
  ../PCManager.h ../../../Core/StringStream.h \
  ../../../Core/Gpackets/GCSystemMessage.h \
  ../../../Core/Gpackets/GCNoticeEvent.h ../../../Core/Utility.h \
  ../../../Core/Gpackets/GCWarScheduleList.h \
  ../../../Core/Cpackets/CGSay.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/GuildWarInfo.h
SiegeWar.o: SiegeWar.cpp \
 ../Guild.h \
  ../../../Core/Types.h ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h ../../../Core/Assert.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  ../../../Core/Exception.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h \
 ../../../Core/VSDateTime.h \
  ../../../Core/Types.h Work.h ../../../Core/Exception.h \
  ../../../Core/VSDateTime.h ../../Mutex.h WarSystem.h Scheduler.h \
 queue \
  ../../../Core/Gpackets/GCWarList.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h ../../../Core/PacketFactory.h \
  ../../../Core/Packet.h ../../../Core/Types.h \
  ../../../Core/GuildWarInfo.h ../../../Core/PacketFactory.h \
  ../../../Core/WarInfo.h ../../../Core/ValueList.h \
  ../../../Core/RaceWarInfo.h ../../../Core/Properties.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../../../Core/Assert.h ../ZoneGroupManager.h ../ZoneGroup.h ../Zone.h \
  ../Tile.h ../Object.h ../Creature.h \
  ../EffectManager.h ../Effect.h ../../../Core/EffectInfo.h \
  bitset \
 ../Item.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  ../../../Core/GameTime.h ../../../Core/Gpackets/GMServerInfo.h \
  ../../../Core/DatagramPacket.h ../../../Core/Datagram.h \
  ../HolyLandRaceBonus.h ../Zone.h ../ZoneGroup.h ../ZoneUtil.h \
  ../CastleInfoManager.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../ZoneInfoManager.h ../ZoneInfo.h \
  ../PCManager.h ../../../Core/StringStream.h ../SiegeManager.h \
  ../../GameServerInfoManager.h ../../GameServerInfo.h \
  ../../../Core/StringStream.h ../LoginServerManager.h ../../Thread.h \
  ../../pthreadAPI.h ../../../Core/DatagramSocket.h \
  ../../../Core/Gpackets/GCSystemMessage.h \
  ../../../Core/Gpackets/GCNoticeEvent.h ../../../Core/Utility.h \
  ../../../Core/Gpackets/GCWarScheduleList.h \
  ../../../Core/Gpackets/GCNPCResponse.h ../../../Core/Cpackets/CGSay.h \
  ../../../Core/Packet.h ../../../Core/PacketFactory.h \
  ../../../Core/Gpackets/GGCommand.h ../../../Core/GuildWarInfo.h
WarSchedule.o: WarSchedule.cpp WarSchedule.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h Work.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  Schedule.h ../../../Core/VSDateTime.h War.h ../GuildManager.h \
  ../../../Core/Types.h ../../../Core/Assert.h ../../../Core/Exception.h \
  ../../../Core/Exception.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../../Timeval.h \
 ../../../Core/Properties.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../Zone.h ../Tile.h ../Object.h ../Creature.h \
  ../EffectManager.h ../Effect.h ../../../Core/EffectInfo.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
 bitset \
 ../Item.h \
 ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../CastleInfoManager.h \
  ../PlayerCreature.h ../InventorySlot.h ../Garbage.h ../RankBonus.h \
  ../ExpFwd.h ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Packet.h ../../../Core/PacketFactory.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h GuildWar.h \
  SiegeWar.h ../../../Core/Gpackets/GCWarScheduleList.h \
  ../../../Core/Types.h ../../../Core/Gpackets/GCWarList.h \
  ../../../Core/GuildWarInfo.h ../../../Core/PacketFactory.h \
  ../../../Core/WarInfo.h ../../../Core/ValueList.h \
  ../../../Core/RaceWarInfo.h
WarScheduler.o: WarScheduler.cpp WarSchedule.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Types.h Work.h ../../../Core/Exception.h \
  ../../../Core/StringStream.h \
  Schedule.h ../../../Core/VSDateTime.h War.h WarScheduler.h Scheduler.h \
  queue \
 ../../Mutex.h \
  ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Zone.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../Tile.h \
 ../Object.h ../../../Core/Assert.h ../Creature.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
 ../Item.h \
  ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h \
  ../ObjectRegistry.h ../../Mutex.h ../Party.h ../../../Core/ModifyInfo.h \
  ../PCManager.h ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h ../../../Core/Properties.h \
  SiegeWar.h ../VariableManager.h \
  ../../../Core/Gpackets/GCWarScheduleList.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Types.h WarSystem.h \
  ../../../Core/Gpackets/GCWarList.h ../../../Core/GuildWarInfo.h \
  ../../../Core/PacketFactory.h ../../../Core/WarInfo.h \
  ../../../Core/ValueList.h ../../../Core/RaceWarInfo.h
WarSystem.o: WarSystem.cpp WarSystem.h ../../../Core/Types.h \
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
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h Scheduler.h \
  queue \
 Work.h Schedule.h \
  ../../../Core/VSDateTime.h ../../../Core/Gpackets/GCWarList.h \
  ../../../Core/Packet.h ../../../Core/Exception.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h ../../../Core/PacketFactory.h \
  ../../../Core/Packet.h ../../../Core/Types.h \
  ../../../Core/GuildWarInfo.h ../../../Core/PacketFactory.h \
  ../../../Core/WarInfo.h ../../../Core/ValueList.h \
  ../../../Core/RaceWarInfo.h ../../../Core/Assert.h War.h RaceWar.h \
  WarSchedule.h WarScheduler.h ../../../Core/Player.h ../GamePlayer.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Player.h \
  ../../../Core/SocketEncryptOutputStream.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h ../../../Core/SocketEncryptInputStream.h \
  ../../Mutex.h deque ../../../Core/Packet.h \
  ../Event.h ../skill/Skill.h ../../../Core/Types.h ../../PaySystem.h \
  ../../Timeval.h ../../../Core/VSDateTime.h ../Item.h ../Object.h \
  ../../../Core/Assert.h ../Effect.h ../EffectManager.h \
  ../../../Core/EffectInfo.h bitset \
 ../billing/BillingPlayerInfo.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingInfo.h ../../../Core/VSDateTime.h \
  ../../../Core/Gpackets/GCReconnectLogin.h ../gameguard/CSAuth.h \
  ../ZoneGroupManager.h
  ../ZoneGroup.h ../Zone.h ../Tile.h ../Creature.h \
  ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h \
  ../ObjectRegistry.h ../Party.h ../../../Core/ModifyInfo.h \
  ../PCManager.h ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/GameTime.h ../../../Core/Gpackets/GMServerInfo.h \
  ../../../Core/DatagramPacket.h ../../../Core/Datagram.h \
  ../CastleInfoManager.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
  ../../../Core/StringStream.h ../../../Core/Gpackets/GCSystemMessage.h \
  ../../../Core/Gpackets/GCWarScheduleList.h \
  ../../../Core/Gpackets/GCNoticeEvent.h ../../../Core/Utility.h \
  ../VariableManager.h GuildWar.h SiegeWar.h ../../../Core/RaceWarInfo.h \
  ../../../Core/GuildWarInfo.h ../EventRefreshHolyLandPlayer.h \
  ../ShrineInfoManager.h ../ClientManager.h ../HolyLandManager.h \
  ../StringPool.h
ZoneItemPosition.o: ZoneItemPosition.cpp ../../../Core/Assert.h \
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
 ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h bitset \
 ../Corpse.h ../Item.h ../ItemFactory.h \
  ../Zone.h ../Tile.h
  ../Creature.h ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h \
 ../ObjectRegistry.h \
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Tile.h ../ZoneGroup.h \
  ../Zone.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../../../Core/PacketFactory.h ../ZoneUtil.h \
  ../../../Core/VSDateTime.h ../../../Core/Utility.h \
  ../../../Core/StringStream.h ../Effect.h \
  ../../../Core/Gpackets/GCDeleteObject.h ../../../Core/Packet.h \
  ../../../Core/Gpackets/GCAddEffectToTile.h ../../../Core/Types.h \
  ../../../Core/Exception.h ZoneItemPosition.h ../../../Core/Types.h \
  GlobalItemPosition.h ../../../Core/Exception.h
InventoryItemPosition.o: InventoryItemPosition.cpp ../../../Core/Assert.h \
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
 ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h bitset \
 ../PlayerCreature.h ../Creature.h \
  ../ObjectRegistry.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../InventorySlot.h \
  ../Item.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h
 ../../../Core/VSDateTime.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../../../Core/Player.h \
  ../PCFinder.h ../NPC.h ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../couple/PartnerWaitingManager.h \
  ../../../Core/Exception.h ../../../Core/Types.h ../../Timeval.h \
  ../PlayerCreature.h
  ../Inventory.h ../Zone.h ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../Effect.h ../../../Core/Utility.h \
  ../CreatureUtil.h ../RelicUtil.h InventoryItemPosition.h \
  ../../../Core/Types.h GlobalItemPosition.h ../../../Core/Exception.h \
  ../../../Core/Gpackets/GCDeleteInventoryItem.h \
  ../../../Core/Gpackets/GCAddEffect.h ../../../Core/Types.h \
  ../../../Core/Exception.h
MouseItemPosition.o: MouseItemPosition.cpp ../../../Core/Assert.h \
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
 ../PlayerCreature.h ../Creature.h \
  ../Object.h ../../../Core/Types.h ../../../Core/Exception.h \
  ../../../Core/Assert.h ../EffectManager.h ../Effect.h ../../Timeval.h \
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
  ../../../Core/Assert.h ../../../Core/Player.h \
  ../PCFinder.h ../NPC.h ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../couple/PartnerWaitingManager.h \
  ../../../Core/Exception.h ../../../Core/Types.h ../../Timeval.h \
  ../PlayerCreature.h
 ../Item.h \
  ../Zone.h ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../Effect.h ../../../Core/Utility.h \
  ../ZoneUtil.h ../RelicUtil.h ../CreatureUtil.h MouseItemPosition.h \
  ../../../Core/Types.h GlobalItemPosition.h ../../../Core/Exception.h \
  ../../../Core/Gpackets/GCDeleteInventoryItem.h \
  ../../../Core/Gpackets/GCAddEffect.h ../../../Core/Types.h \
  ../../../Core/Exception.h
CorpseItemPosition.o: CorpseItemPosition.cpp ../../../Core/Assert.h \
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
 ../Zone.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../Tile.h
  ../Object.h ../../../Core/Assert.h ../Creature.h ../EffectManager.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
 ../Item.h \
  ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h \
 ../ObjectRegistry.h \
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../ZoneGroup.h ../Zone.h \
  ../../../Core/GameTime.h ../../../Core/Gpackets/GMServerInfo.h \
  ../../../Core/DatagramPacket.h ../../../Core/Datagram.h \
  ../../../Core/PacketFactory.h ../Tile.h ../Item.h ../Corpse.h \
  ../ItemFactory.h ../MonsterCorpse.h ../Inventory.h ../VolumeInfo.h \
  ../InventorySlot.h ../Corpse.h ../ZoneUtil.h ../../../Core/VSDateTime.h \
  ../ItemUtil.h ../RelicUtil.h ../../../Core/Utility.h \
  ../ItemFactoryManager.h CorpseItemPosition.h ../../../Core/Types.h \
  GlobalItemPosition.h ../../../Core/Exception.h \
  ../../../Core/Gpackets/GCAddEffectToTile.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Packet.h ../ctf/FlagManager.h \
  ../../../Core/Types.h ../war/Work.h ../../../Core/Exception.h \
  ../war/Scheduler.h ../war/Work.h ../war/Schedule.h \
  ../../../Core/Types.h ../../../Core/VSDateTime.h ../../Mutex.h \
  ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/VSDateTime.h ../../../Core/Gpackets/GCFlagWarStatus.h

RaceWarLimiter.o: RaceWarLimiter.cpp RaceWarLimiter.h ../PCLimiter.h \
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
  ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h
 ../../database/DB.h \
  ../../database/DatabaseManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h
 ../../database/Connection.h \
  ../../database/Statement.h ../../database/Result.h ../Slayer.h \
  ../PlayerCreature.h ../Creature.h ../Object.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../EffectManager.h ../Effect.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
 bitset \
  ../ObjectRegistry.h ../InventorySlot.h ../Item.h ../Garbage.h \
  ../RankBonus.h ../ExpFwd.h \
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
  ../skill/OustersSkillSlot.h ../../../Core/VSDateTime.h
DragonEyeManager.o: DragonEyeManager.cpp DragonEyeManager.h \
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
  ../item/WarItem.h ../Item.h ../Object.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../Effect.h ../../Timeval.h \
  ../../../Core/Packet.h ../../../Core/SocketInputStream.h \
  ../../../Core/Socket.h ../../../Core/SocketImpl.h \
  ../../../Core/SocketAPI.h ../../../Core/SocketOutputStream.h \
  bitset \
 ../ItemInfo.h ../Item.h \
  ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h ../../Mutex.h \
  ../../../Core/Exception.h ../ItemFactoryManager.h ../ItemFactory.h \
 ../ZoneUtil.h ../Creature.h \
  ../../../Core/VSDateTime.h ../Zone.h ../Tile.h
  ../Obstacle.h ../Portal.h ../quest/TriggerManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../quest/Trigger.h \
  ../quest/Condition.h ../quest/PropertyBuffer.h ../Sector.h \
  ../ObjectRegistry.h ../../Mutex.h ../Party.h ../../../Core/ModifyInfo.h \
  ../PCManager.h ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h queue \
 ../GlobalItemPositionLoader.h \
  GlobalItemPosition.h ../../../Core/Types.h ../../../Core/Exception.h \
  ../EffectDragonEye.h ../EffectHasRelic.h
SubInventoryItemPosition.o: SubInventoryItemPosition.cpp \
  ../../../Core/Assert.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h

 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/Exception.h ../../../Core/StringStream.h \
 ../Item.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/EffectInfo.h ../../../Core/Packet.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h bitset \
 ../PlayerCreature.h ../Creature.h \
  ../ObjectRegistry.h ../../Mutex.h
  ../../../Core/Types.h ../../../Core/Exception.h ../InventorySlot.h \
  ../Item.h ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h
 ../../../Core/VSDateTime.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../../../Core/Player.h \
  ../PCFinder.h ../NPC.h ../Zone.h ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../Party.h \
  ../../../Core/ModifyInfo.h ../PCManager.h ../CreatureManager.h \
  ../../../Core/Encrypter.h ../../../Core/EncryptUtility.h \
  queue \
 ../Inventory.h \
  ../VolumeInfo.h ../couple/PartnerWaitingManager.h \
  ../../../Core/Exception.h ../../../Core/Types.h ../../Timeval.h \
  ../PlayerCreature.h
  ../Inventory.h ../Zone.h ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../Effect.h ../item/SubInventory.h ../Item.h \
  ../ItemInfo.h ../InfoClassManager.h ../ItemFactory.h ../ItemLoader.h \
  ../../Mutex.h ../../../Core/Utility.h ../CreatureUtil.h ../RelicUtil.h \
  SubInventoryItemPosition.h ../../../Core/Types.h GlobalItemPosition.h \
  ../../../Core/Exception.h \
  ../../../Core/Gpackets/GCDeleteInventoryItem.h \
  ../../../Core/Gpackets/GCAddEffect.h ../../../Core/Types.h \
  ../../../Core/Exception.h
