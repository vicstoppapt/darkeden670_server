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
#VSHOME   = ../../../..
# STLDIR removed - using standard C++ headers
BINDIR   = $(VSHOME)/bin
LIBDIR   = $(VSHOME)/lib
LOGDIR   = $(VSHOME)/log
SRCDIR   = $(VSHOME)/src
COREDIR  = $(SRCDIR)/Core
SERVDIR  = $(SRCDIR)/server
DBDIR    = $(SERVDIR)/database
GSDIR    = $(SERVDIR)/gameserver
LSDIR    = $(SERVDIR)/loginserver
BILLDIR  = $(GSDIR)/billing


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o .gs.o .ls.o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__GAME_SERVER
INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I.
#CCFLAGS = -Wall -std=c++98 -c -g 
CCFLAGS = -Wall -std=c++98 -c -g
#LIBS     = -L$(LIBDIR) -lServerCore -lCore
#SYSLIBS  = -static -lpthread -ldl -lnsl -lz

# < for Library >
TARGET     = $(LIBDIR)/libMofus.a

#BINTARGET	= $(BINDIR)/mofus

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

#	main.o
OBJS = \
	Mofus.o \
	MPacketManager.o \
	MPlayer.o \
	MPlayerManager.o \
	PKTConnectAccept.o \
	PKTConnectAcceptHandler.o \
	PKTConnectAsk.o \
	PKTError.o \
	PKTErrorHandler.o \
	PKTLogout.o \
	PKTPowerPoint.o \
	PKTPowerPointHandler.o \
	PKTReceiveOK.o \
	PKTResult.o \
	PKTUserInfo.o \
	PKTSError.o

#BINOBJS = main.o StringParser.o

SRCS = $(OBJS:.o=.cpp)



.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

#.cpp.o :
#	$(CC) $(CCFLAGS) $(DEFS)  $(INCLUDES) -o $*.o $<

#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
all : $(TARGET)

#bin : $(BINTARGET)

# < for Library >
$(TARGET) : $(OBJS)
	ar r $@ $(OBJS)

#$(BINTARGET) : $(BINOBJS) $(OBJS) $(LIBDIR)/libServerCore.a $(LIBDIR)/libCore.a
#	$(CC) -o $@ $(BINOBJS) $(OBJS) $(LIBS) $(SYSLIBS) -rdynamic

# < for Test >
#$(TARGET) : $(OBJS) $(LIBDIR)/libGameServerDatabase.a $(LIBDIR)/libServerCore.a $(LIBDIR)/libCore.a 
#	$(CC) -o $@ $(OBJS) $(LIBS) $(SYSLIBS)


clean :
	rm -rf *.o

cleanall :
	rm -rf *.o $(TARGET)

depall :
	gccmakedep $(SRCS) $(INCLUDES)

dep :
	gccmakedep $(SRCS) $(INCLUDES)

# DO NOT DELETE
Mofus.o: Mofus.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/DB.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/DatabaseManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/Connection.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Mutex.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/Statement.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/Result.h
MPacketManager.o: MPacketManager.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h MPacketManager.h \
  MPacket.h /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  MPacketID.h MPacketHandler.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h PKTConnectAsk.h \
  PKTLogout.h PKTUserInfo.h PKTReceiveOK.h PKTResult.h PKTSError.h \
  PKTConnectAccept.h PKTConnectAcceptHandler.h PKTPowerPoint.h \
  PKTPowerPointHandler.h PKTError.h PKTErrorHandler.h
MPlayer.o: MPlayer.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h MPlayer.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Player.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h MPacketManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MJob.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Properties.h \
  PKTConnectAsk.h PKTLogout.h PKTUserInfo.h PKTReceiveOK.h PKTResult.h
MPlayerManager.o: MPlayerManager.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h MPlayerManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Thread.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/pthreadAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Mutex.h MJob.h \
  deque \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Player.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Properties.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/PlayerCreature.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Creature.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Object.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/EffectManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Effect.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Timeval.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/EffectInfo.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Packet.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
 bitset \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/ObjectRegistry.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Mutex.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/InventorySlot.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Item.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Garbage.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/RankBonus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/ExpFwd.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Gpackets/GCMonsterKillQuestInfo.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Packet.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/PacketFactory.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Gpackets/GCSelectQuestID.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/OptionInfo.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/PCFinder.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/NPC.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Zone.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Tile.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Obstacle.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Portal.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/quest/TriggerManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/quest/Trigger.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/quest/Condition.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/quest/PropertyBuffer.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Sector.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Party.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/ModifyInfo.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/PCManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/CreatureManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Encrypter.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/EncryptUtility.h \
  queue \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/Inventory.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/VolumeInfo.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/couple/PartnerWaitingManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Timeval.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/gameserver/PlayerCreature.h \
  PKTError.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Gpackets/GCRequestPowerPointResult.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/DB.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/DatabaseManager.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/Connection.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/Mutex.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/Statement.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/server/database/Result.h
PKTConnectAccept.o: PKTConnectAccept.cpp PKTConnectAccept.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h
PKTConnectAcceptHandler.o: PKTConnectAcceptHandler.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  PKTConnectAcceptHandler.h MPacketHandler.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  MPlayer.h /home/rappi76/Works/DarkEden_PCRoom//src/Core/Player.h MJob.h
PKTConnectAsk.o: PKTConnectAsk.cpp PKTConnectAsk.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h
PKTError.o: PKTError.cpp PKTError.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
PKTErrorHandler.o: PKTErrorHandler.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h PKTErrorHandler.h \
  MPacketHandler.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  PKTError.h /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h \
  MPlayer.h /home/rappi76/Works/DarkEden_PCRoom//src/Core/Player.h MJob.h
PKTLogout.o: PKTLogout.cpp PKTLogout.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
PKTPowerPoint.o: PKTPowerPoint.cpp PKTPowerPoint.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
PKTPowerPointHandler.o: PKTPowerPointHandler.cpp Mofus.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  PKTPowerPointHandler.h MPacketHandler.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  PKTPowerPoint.h /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h \
  PKTError.h PKTSError.h MPlayer.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Player.h MJob.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Properties.h

PKTReceiveOK.o: PKTReceiveOK.cpp PKTReceiveOK.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
PKTResult.o: PKTResult.cpp PKTResult.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
PKTUserInfo.o: PKTUserInfo.cpp PKTUserInfo.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
PKTSError.o: PKTSError.cpp PKTSError.h MPacket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/PlayerTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/SystemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ObjectTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/CreatureTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ZoneTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/QuestTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ShopTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ItemTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/GuildTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/WarTypes.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/ServerType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/types/VersionType.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Utility.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Types.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/StringStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketInputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Exception.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Socket.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketImpl.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketAPI.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/SocketOutputStream.h \
  /home/rappi76/Works/DarkEden_PCRoom//src/Core/Assert.h MPacketID.h
