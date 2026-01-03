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
SRCDIR   = $(VSHOME)/src
COREDIR  = $(SRCDIR)/Core
SERVDIR  = $(SRCDIR)/server
DBDIR    = $(SERVDIR)/database
GSDIR    = ..
LSDIR    = ../../loginserver
BILLDIR  = $(GSDIR)/billing
FREETDSINC = /usr/local/freetds/include


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o .gs.o .ls.o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__DEBUG__
INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(LSDIR) -I$(BILLDIR) -I$(FREETDSINC) -I.
INCLUDES_GS =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(BILLDIR) -I$(FREETDSINC) -I.
INCLUDES_LS =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(LSDIR) -I$(BILLDIR) -I$(FREETDSINC) -I.
#CCFLAGS = -Wall -std=c++98 -c -g 
CCFLAGS = -Wall -std=c++98 -c -g
#LIBS     = -L$(LIBDIR) -lGameServerDatabase -lServerCore -lCore
#SYSLIBS  = -L$(MYSQLDIR) -static -lpthread -lnsl -lmysqlclient -lz

# < for Library >
TARGET_GS  = $(LIBDIR)/libGameServerBilling.a
TARGET_LS  = $(LIBDIR)/libLoginServerBilling.a

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

# < for Test >
#TARGET = test/billingTest


#	main.o
GS_OBJS = \
	CommonBillingPacket.gs.o \
	CommonBillingPacketHandler.gs.o \
	BillingPlayer.gs.o	\
	BillingPlayerManager.gs.o \
	BillingPlayerInfo.gs.o \
#	MSSQLEngine.gs.o \
#	common.gs.o

LS_OBJS = \
	CommonBillingPacket.ls.o \
	CommonBillingPacketHandler.ls.o \
	BillingPlayer.ls.o	\
	BillingPlayerManager.ls.o \
	BillingPlayerInfo.ls.o \
#	MSSQLEngine.ls.o \
#	common.ls.o

SRCS = $(GS_OBJS:.gs.o=.cpp)



#.cpp.o :
#	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

.cpp.gs.o :
	$(CC) $(CCFLAGS) $(DEFS)  -D__GAME_SERVER__ $(INCLUDES_GS) -o $*.gs.o $<

.cpp.ls.o :
	$(CC) $(CCFLAGS) $(DEFS)  -D__LOGIN_SERVER__ $(INCLUDES_LS) -o $*.ls.o $<

#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
#all : $(TARGET)
all : $(TARGET_GS) $(TARGET_LS)

allgameserver : $(TARGET_GS)

allloginserver : $(TARGET_LS)

# < for Library >
$(TARGET_GS) : $(GS_OBJS)
	ar r $@ $(GS_OBJS)

$(TARGET_LS) : $(LS_OBJS)
	ar r $@ $(LS_OBJS)

# < for Test >
#$(TARGET) : $(OBJS) $(LIBDIR)/libGameServerDatabase.a $(LIBDIR)/libServerCore.a $(LIBDIR)/libCore.a 
#	$(CC) -o $@ $(OBJS) $(LIBS) $(SYSLIBS)


clean :
	rm -rf *.o

cleanall :
	rm -rf *.o $(TARGET_GS) $(TARGET_LS)

cleanloginserver :
	rm -rf *.ls.o

cleangameserver :
	rm -rf *.gs.o

depall :
	gccmakedep $(SRCS) $(INCLUDES)

dep :
	gccmakedep $(SRCS) $(INCLUDES)

# DO NOT DELETE
CommonBillingPacket.o: CommonBillingPacket.cpp CommonBillingPacket.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h

 cfloat \
  $(SRCDIR)/Core/types/PlayerTypes.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
  $(SRCDIR)/Core/types/ObjectTypes.h \
  $(SRCDIR)/Core/types/CreatureTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/ZoneTypes.h \
  $(SRCDIR)/Core/types/QuestTypes.h \
  $(SRCDIR)/Core/types/ShopTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/GuildTypes.h \
  $(SRCDIR)/Core/types/WarTypes.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/types/VersionType.h \
  $(SRCDIR)/Core/Utility.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/Core/PacketFactory.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/Assert.h \
  $(SRCDIR)/Core/Properties.h \
  $(SRCDIR)/server/database/DB.h \
  $(SRCDIR)/server/database/DatabaseManager.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/database/Connection.h \
  $(SRCDIR)/server/Mutex.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/database/Statement.h \
  $(SRCDIR)/server/database/Result.h \
  $(SRCDIR)/Core/VSDateTime.h
CommonBillingPacketHandler.o: CommonBillingPacketHandler.cpp \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h

 cfloat \
  $(SRCDIR)/Core/types/PlayerTypes.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
  $(SRCDIR)/Core/types/ObjectTypes.h \
  $(SRCDIR)/Core/types/CreatureTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/ZoneTypes.h \
  $(SRCDIR)/Core/types/QuestTypes.h \
  $(SRCDIR)/Core/types/ShopTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/GuildTypes.h \
  $(SRCDIR)/Core/types/WarTypes.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/types/VersionType.h \
  $(SRCDIR)/Core/Utility.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/Core/PacketFactory.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Player.h \
  $(SRCDIR)/Core/Gpackets/GCSystemMessage.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/PacketFactory.h
BillingPlayer.o: BillingPlayer.cpp BillingPlayer.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h

 cfloat \
  $(SRCDIR)/Core/types/PlayerTypes.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
  $(SRCDIR)/Core/types/ObjectTypes.h \
  $(SRCDIR)/Core/types/CreatureTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/ZoneTypes.h \
  $(SRCDIR)/Core/types/QuestTypes.h \
  $(SRCDIR)/Core/types/ShopTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/GuildTypes.h \
  $(SRCDIR)/Core/types/WarTypes.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/types/VersionType.h \
  $(SRCDIR)/Core/Utility.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/Player.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/Core/Assert.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/Core/Properties.h \
  $(SRCDIR)/Core/PacketFactoryManager.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/PacketFactory.h \
  $(SRCDIR)/Core/PacketFactory.h
BillingPlayerManager.o: BillingPlayerManager.cpp BillingPlayerManager.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h

 cfloat \
  $(SRCDIR)/Core/types/PlayerTypes.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
  $(SRCDIR)/Core/types/ObjectTypes.h \
  $(SRCDIR)/Core/types/CreatureTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/ZoneTypes.h \
  $(SRCDIR)/Core/types/QuestTypes.h \
  $(SRCDIR)/Core/types/ShopTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/GuildTypes.h \
  $(SRCDIR)/Core/types/WarTypes.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/types/VersionType.h \
  $(SRCDIR)/Core/Utility.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/server/Thread.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/pthreadAPI.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/server/Mutex.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/Player.h \
  $(SRCDIR)/Core/PacketFactory.h \
  $(SRCDIR)/Core/Packet.h \
  $(SRCDIR)/Core/Properties.h \
  $(SRCDIR)/server/LogClient.h \
  $(SRCDIR)/Core/Assert.h \
  $(SRCDIR)/server/database/DB.h \
  $(SRCDIR)/server/database/DatabaseManager.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/database/Connection.h \
  $(SRCDIR)/server/Mutex.h \
  $(SRCDIR)/server/database/Statement.h \
  $(SRCDIR)/server/database/Result.h \
  $(SRCDIR)/server/Timeval.h
BillingPlayerInfo.o: BillingPlayerInfo.cpp \
  $(SRCDIR)/Core/Assert.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h

 cfloat \
  $(SRCDIR)/Core/types/PlayerTypes.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
  $(SRCDIR)/Core/types/ObjectTypes.h \
  $(SRCDIR)/Core/types/CreatureTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/ZoneTypes.h \
  $(SRCDIR)/Core/types/QuestTypes.h \
  $(SRCDIR)/Core/types/ShopTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/GuildTypes.h \
  $(SRCDIR)/Core/types/WarTypes.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/types/VersionType.h \
  $(SRCDIR)/Core/Utility.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/Player.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/Timeval.h
MSSQLEngine.o: MSSQLEngine.cpp MSSQLEngine.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h

 cfloat \
  $(SRCDIR)/Core/types/PlayerTypes.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
  $(SRCDIR)/Core/types/ObjectTypes.h \
  $(SRCDIR)/Core/types/CreatureTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/ZoneTypes.h \
  $(SRCDIR)/Core/types/QuestTypes.h \
  $(SRCDIR)/Core/types/ShopTypes.h \
  $(SRCDIR)/Core/types/ItemTypes.h \
  $(SRCDIR)/Core/types/GuildTypes.h \
  $(SRCDIR)/Core/types/WarTypes.h \
  $(SRCDIR)/Core/types/ServerType.h \
  $(SRCDIR)/Core/types/VersionType.h \
  $(SRCDIR)/Core/Utility.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/StringStream.h \
 /usr/local/include/sybdb.h \
  /usr/local/include/sybdb.h common.h
common.o: common.cpp \
  /usr/local/include/sqlfront.h /usr/local/include/sybfront.h \
  /usr/local/include/sybdb.h /usr/local/include/tds_sysdep_public.h \
  /usr/local/include/sqldb.h /usr/local/include/sybdb.h common.h
