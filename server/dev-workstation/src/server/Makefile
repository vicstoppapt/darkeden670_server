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
VSHOME  = ../..
# STLDIR removed - using standard C++ headers
BINDIR  = $(VSHOME)/bin
LIBDIR  = $(VSHOME)/lib
LOGDIR  = $(VSHOME)/log
SRCDIR  = ..
COREDIR = ../Core
DBDIR    = ./database


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__DEBUG__
INCLUDES =  -I$(COREDIR) -I$(DBDIR) -I.
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c

.cpp.o : 
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<


#----------------------------------------------------------------------
# Server Core Library
#----------------------------------------------------------------------
SERVER_CORE_OBJS = CondVar.o LogData.o LogClient.o Mutex.o PlayerManager.o GameWorldInfoManager.o SystemAPI.o Thread.o ThreadAttr.o Timeval.o pthreadAPI.o Profile.o PacketProfile.o GameServerInfoManager.o PaySystem.o DBExecuteManager.o
SERVER_CORE_LIB  = $(LIBDIR)/libServerCore.a

SERVER_CORE_SRCS = $(SERVER_CORE_OBJS:.o=.cpp)

#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
all : $(SERVER_CORE_LIB)
	$(MAKE) -C database
	$(MAKE) -C chinabilling
	$(MAKE) -C loginserver
	$(MAKE) -C gameserver
#	$(MAKE) -C updateserver
	$(MAKE) -C sharedserver

server : $(SERVER_CORE_LIB)

allgameserver : $(SERVER_CORE_LIB)
	$(MAKE) -C database
	$(MAKE) -C chinabilling
	$(MAKE) -C gameserver

allloginserver : $(SERVER_CORE_LIB)
	$(MAKE) -C database
	$(MAKE) -C chinabilling
	$(MAKE) -C loginserver

allsharedserver : $(SERVER_CORE_LIB)
	$(MAKE) -C database
	$(MAKE) -C sharedserver

alltheoneserver : $(SERVER_CORE_LIB)
	$(MAKE) -C theoneserver

$(SERVER_CORE_LIB) : $(SERVER_CORE_OBJS)
	ar rc $@ $^

clean :
	$(MAKE) -C database clean
	$(MAKE) -C chinabilling clean
	$(MAKE) -C loginserver clean
	$(MAKE) -C gameserver clean
	$(MAKE) -C updateserver clean
	$(MAKE) -C sharedserver clean
	rm -rf *.o

cleanloginserver :
	$(MAKE) -C database clean
	$(MAKE) -C chinabilling clean
	$(MAKE) -C loginserver clean
	rm -rf *.o

cleangameserver :
	$(MAKE) -C database clean
	$(MAKE) -C chinabilling clean
	$(MAKE) -C gameserver clean
	rm -rf *.o

cleansharedserver :
	$(MAKE) -C database clean
	$(MAKE) -C sharedserver clean
	rm -rf *.o

cleanall :
	$(MAKE) -C database cleanall
	$(MAKE) -C chinabilling cleanall
	$(MAKE) -C loginserver cleanall
	$(MAKE) -C gameserver cleanall
	$(MAKE) -C updateserver cleanall
	$(MAKE) -C sharedserver cleanall
	rm -rf *.o $(SERVER_CORE_LIB)

depall :
	$(MAKE) -C database depall
	$(MAKE) -C chinabilling depall
	$(MAKE) -C loginserver depall
	$(MAKE) -C gameserver depall
	$(MAKE) -C updateserver depall
	$(MAKE) -C sharedserver depall
	gccmakedep $(SERVER_CORE_SRCS) $(INCLUDES)

dep :
	gccmakedep $(SERVER_CORE_SRCS) $(INCLUDES)
# DO NOT DELETE
CondVar.o: CondVar.cpp CondVar.h CondVarAttr.h
  ../Core/Exception.h ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/StringStream.h \
 Mutex.h ../Core/Types.h Thread.h \
  LogClient.h ../Core/StringStream.h
  ../Core/types/SystemTypes.h \
 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Utility.h
  ../Core/types/SystemTypes.h \
 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h LogData.h
Mutex.o: Mutex.cpp Mutex.h
 ../Core/Types.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
  MutexAttr.h pthreadAPI.h Thread.h LogClient.h ../Core/StringStream.h
PlayerManager.o: PlayerManager.cpp PlayerManager.h ../Core/Types.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
  ../Core/SocketImpl.h ../Core/SocketAPI.h ../Core/Player.h \
  gameserver/Creature.h gameserver/Object.h ../Core/Types.h \
  ../Core/Exception.h ../Core/Assert.h gameserver/EffectManager.h \
  gameserver/Effect.h Timeval.h ../Core/EffectInfo.h ../Core/Packet.h \
  ../Core/SocketInputStream.h ../Core/Socket.h \
  ../Core/SocketOutputStream.h algorithm \
 bitset \
  gameserver/Slayer.h gameserver/PlayerCreature.h gameserver/Creature.h \
  gameserver/ObjectRegistry.h Mutex.h gameserver/InventorySlot.h \
  gameserver/Item.h
 gameserver/Garbage.h \
  gameserver/RankBonus.h gameserver/ExpFwd.h \
  ../Core/Gpackets/GCMonsterKillQuestInfo.h ../Core/Packet.h \
  ../Core/PacketFactory.h ../Core/Gpackets/GCSelectQuestID.h \
  gameserver/OptionInfo.h
 ../Core/VSDateTime.h \
  ../Core/GearInfo.h ../Core/GearSlotInfo.h ../Core/PCItemInfo.h \
  ../Core/SubItemInfo.h ../Core/Assert.h
  gameserver/Zone.h gameserver/Tile.h gameserver/Obstacle.h \
  gameserver/Portal.h gameserver/quest/TriggerManager.h ../Core/Types.h \
  ../Core/Exception.h gameserver/quest/Trigger.h \
  gameserver/quest/Condition.h gameserver/quest/PropertyBuffer.h \
  gameserver/Sector.h gameserver/Party.h ../Core/ModifyInfo.h \
  gameserver/PCManager.h gameserver/CreatureManager.h ../Core/Encrypter.h \
  ../Core/EncryptUtility.h queue \
 gameserver/Inventory.h \
  gameserver/VolumeInfo.h ../Core/PCSlayerInfo.h ../Core/PCInfo.h \
  ../Core/PCSlayerInfo2.h ../Core/PCSlayerInfo3.h ../Core/InventoryInfo.h \
  ../Core/InventorySlotInfo.h gameserver/ItemLoaderManager.h \
  gameserver/ItemLoader.h ../Core/ExtraInfo.h ../Core/ExtraSlotInfo.h \
  ../Core/RideMotorcycleInfo.h ../Core/RideMotorcycleSlotInfo.h \
  ../Core/SlayerSkillInfo.h ../Core/PCSkillInfo.h \
  ../Core/SubSlayerSkillInfo.h gameserver/CreatureUtil.h \
  gameserver/SlayerAttrExpTable.h gameserver/SomethingGrowingUp.h \
  database/DB.h database/DatabaseManager.h ../Core/Types.h \
  Mutex.h database/Statement.h database/Result.h \
  gameserver/skill/Skill.h ../Core/Types.h \
  gameserver/skill/SlayerSkillSlot.h Timeval.h gameserver/skill/Skill.h \
  ../Core/Exception.h gameserver/skill/SkillSlot.h \
  ../Core/Gpackets/GCModifyInformation.h ../Core/Types.h \
  ../Core/Exception.h ../Core/ModifyInfo.h
GameWorldInfoManager.o: GameWorldInfoManager.cpp GameWorldInfoManager.h \
  ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
  GameWorldInfo.h ../Core/StringStream.h
 database/DatabaseManager.h \
  ../Core/Types.h ../Core/Exception.h database/Connection.h \
  ../Core/Types.h ../Core/Exception.h database/Connection.h \
  database/Statement.h database/Result.h
SystemAPI.o: SystemAPI.cpp ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  SystemAPI.h ../Core/Exception.h ../Core/StringStream.h
Thread.o: Thread.cpp Thread.h ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h
ThreadAttr.o: ThreadAttr.cpp ThreadAttr.h
 ../Core/Types.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h

pthreadAPI.o: pthreadAPI.cpp pthreadAPI.h
 ../Core/Exception.h \
  ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/StringStream.h
Profile.o: Profile.cpp Profile.h ../Core/Types.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
 ../Core/StringStream.h \
  ../Core/Assert.h ../Core/Exception.h Thread.h pthreadAPI.h \
  ../Core/VSDateTime.h ../Core/Gpackets/GMServerInfo.h \
  ../Core/DatagramPacket.h ../Core/Packet.h ../Core/SocketInputStream.h \
  ../Core/Socket.h ../Core/SocketImpl.h ../Core/SocketAPI.h \
  ../Core/SocketOutputStream.h ../Core/Datagram.h ../Core/PacketFactory.h \
  iostream.h streambuf.h
PacketProfile.o: PacketProfile.cpp PacketProfile.h ../Core/Types.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h Timeval.h \
 ../Core/VSDateTime.h \
  iostream.h streambuf.h
GameServerInfoManager.o: GameServerInfoManager.cpp \
  GameServerInfoManager.h ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
  GameServerInfo.h ../Core/StringStream.h
 database/DB.h \
  database/DatabaseManager.h ../Core/Types.h ../Core/Exception.h \
  database/Statement.h database/Result.h
PaySystem.o: PaySystem.cpp PaySystem.h ../Core/Types.h \
  ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h Timeval.h \
  ../Core/StringStream.h \
  database/DB.h database/DatabaseManager.h ../Core/Types.h \
  ../Core/Exception.h
 database/Connection.h \
  ../Core/Types.h ../Core/Exception.h database/Statement.h \
  database/Result.h Thread.h pthreadAPI.h ../Core/Properties.h \
  ../Core/Exception.h

DBExecuteManager.o: DBExecuteManager.cpp \
 database/DB.h \
  database/DatabaseManager.h ../Core/Types.h ../Core/types/SystemTypes.h

 cfloat \
  ../Core/types/PlayerTypes.h ../Core/types/SystemTypes.h \
  ../Core/types/ObjectTypes.h ../Core/types/CreatureTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/ZoneTypes.h \
  ../Core/types/QuestTypes.h ../Core/types/ShopTypes.h \
  ../Core/types/ItemTypes.h ../Core/types/GuildTypes.h \
  ../Core/types/WarTypes.h ../Core/types/ServerType.h \
  ../Core/types/VersionType.h ../Core/Utility.h ../Core/Types.h \
  ../Core/Exception.h ../Core/StringStream.h \
 database/Connection.h \
  ../Core/Types.h ../Core/Exception.h database/Statement.h \
  database/Result.h ../Core/Properties.h ../Core/Exception.h \
  CondVarAttr.h pthreadAPI.h ../Core/Exception.h Mutex.h \
  DBExecuteManager.h deque \
  Thread.h ../Core/Types.h
