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
VSHOME   = ../../..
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
DEFS     = -D__LINUX__ -D_REENTRANT -D__DEBUG__
INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(LSDIR) -I$(BILLDIR) -I.
INCLUDES_GS =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(BILLDIR) -I.
INCLUDES_LS =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(LSDIR) -I$(BILLDIR) -I.
#CCFLAGS = -Wall -std=c++98 -c -g 
CCFLAGS = -Wall -std=c++98 -c -g
#LIBS     = -L$(LIBDIR) -lGameServerDatabase -lServerCore -lCore
#SYSLIBS  = -L$(MYSQLDIR) -static -lpthread -lnsl -lmysqlclient -lz

# < for Library >
TARGET     = $(LIBDIR)/libCBilling.a
TARGET_GS  = $(LIBDIR)/libGameServerCBilling.a
TARGET_LS  = $(LIBDIR)/libLoginServerCBilling.a

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

# < for Test >
#TARGET = test/billingTest


#	main.o
OBJS = \
	CBillingPacketErrorBody.o \
	CBillingPacketResponseLoginBody.o \
	CBillingPacketHeader.o \
	CBillingPacketResponseLogoutBody.o \
	CBillingPacketRequestIntervalValidationBody.o \
	CBillingPacketResponseMinusMinuteBody.o \
	CBillingPacketRequestLoginBody.o \
	CBillingPacketResponseMinusPointBody.o \
	CBillingPacketRequestLogoutBody.o \
	CBillingPlayer.o \
	CBillingPacketRequestMinusMinuteBody.o \
	CBillingPlayerInfo.o \
	CBillingPacketRequestMinusPointBody.o \
	CBillingPlayerManager.o \
	CBillingPacketResponseIntervalValidationBody.o

GS_OBJS = \
	CBillingPacketErrorBody.gs.o \
	CBillingPacketResponseLoginBody.gs.o \
	CBillingPacketHeader.gs.o \
	CBillingPacketResponseLogoutBody.gs.o \
	CBillingPacketRequestIntervalValidationBody.gs.o \
	CBillingPacketResponseMinusMinuteBody.gs.o \
	CBillingPacketRequestLoginBody.gs.o \
	CBillingPacketResponseMinusPointBody.gs.o \
	CBillingPacketRequestLogoutBody.gs.o \
	CBillingPlayer.gs.o \
	CBillingPacketRequestMinusMinuteBody.gs.o \
	CBillingPlayerInfo.gs.o \
	CBillingPacketRequestMinusPointBody.gs.o \
	CBillingPlayerManager.gs.o \
	CBillingPacketResponseIntervalValidationBody.gs.o

LS_OBJS = \
	CBillingPacketErrorBody.ls.o \
	CBillingPacketResponseLoginBody.ls.o \
	CBillingPacketHeader.ls.o \
	CBillingPacketResponseLogoutBody.ls.o \
	CBillingPacketRequestIntervalValidationBody.ls.o \
	CBillingPacketResponseMinusMinuteBody.ls.o \
	CBillingPacketRequestLoginBody.ls.o \
	CBillingPacketResponseMinusPointBody.ls.o \
	CBillingPacketRequestLogoutBody.ls.o \
	CBillingPlayer.ls.o \
	CBillingPacketRequestMinusMinuteBody.ls.o \
	CBillingPlayerInfo.ls.o \
	CBillingPacketRequestMinusPointBody.ls.o \
	CBillingPlayerManager.ls.o \
	CBillingPacketResponseIntervalValidationBody.ls.o

SRCS = $(GS_OBJS:.gs.o=.cpp)



#.cpp.o :
#	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS)  $(INCLUDES) -o $*.o $<

.cpp.gs.o :
	$(CC) $(CCFLAGS) $(DEFS)  -D__GAME_SERVER__ $(INCLUDES_GS) -o $*.gs.o $<

.cpp.ls.o :
	$(CC) $(CCFLAGS) $(DEFS)  -D__LOGIN_SERVER__ $(INCLUDES_LS) -o $*.ls.o $<

#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
#all : $(TARGET)
all : $(TARGET_GS) $(TARGET_LS) $(TARGET)

allgameserver : $(TARGET_GS)

allloginserver : $(TARGET_LS)

# < for Library >
$(TARGET_GS) : $(GS_OBJS)
	ar r $@ $(GS_OBJS)

$(TARGET_LS) : $(LS_OBJS)
	ar r $@ $(LS_OBJS)

$(TARGET) : $(OBJS)
	ar r $@ $(OBJS)

# < for Test >
#$(TARGET) : $(OBJS) $(LIBDIR)/libGameServerDatabase.a $(LIBDIR)/libServerCore.a $(LIBDIR)/libCore.a 
#	$(CC) -o $@ $(OBJS) $(LIBS) $(SYSLIBS)


clean :
	rm -rf *.o

cleanall :
	rm -rf *.o $(TARGET_GS) $(TARGET_LS) $(TARGET)

cleanloginserver :
	rm -rf *.ls.o

cleangameserver :
	rm -rf *.gs.o

depall :
	gccmakedep $(SRCS) $(INCLUDES)

dep :
	gccmakedep $(SRCS) $(INCLUDES)

# DO NOT DELETE
CBillingPacketErrorBody.o: CBillingPacketErrorBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPacketResponseLoginBody.o: CBillingPacketResponseLoginBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPacketHeader.o: CBillingPacketHeader.cpp CBillingPacketHeader.h \
 cfloat \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/types/SystemTypes.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/Core/Properties.h

CBillingPacketResponseLogoutBody.o: CBillingPacketResponseLogoutBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPacketRequestIntervalValidationBody.o:  \
 CBillingPacketRequestIntervalValidationBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/server/Thread.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/pthreadAPI.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/server/Mutex.h
CBillingPacketResponseMinusMinuteBody.o:  \
 CBillingPacketResponseMinusMinuteBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPacketRequestLoginBody.o: CBillingPacketRequestLoginBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPacketResponseMinusPointBody.o:  \
 CBillingPacketResponseMinusPointBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPacketRequestLogoutBody.o: CBillingPacketRequestLogoutBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPlayer.o: CBillingPlayer.cpp CBillingPlayer.h \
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
  $(SRCDIR)/server/Thread.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/pthreadAPI.h \
  $(SRCDIR)/server/Mutex.h \
  CBillingInfo.h CBillingPacketHeader.h CBillingPacketErrorBody.h
CBillingPacketRequestMinusMinuteBody.o:  \
 CBillingPacketRequestMinusMinuteBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPlayerInfo.o: CBillingPlayerInfo.cpp CBillingPlayerInfo.h \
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
  $(SRCDIR)/server/Timeval.h \
  $(SRCDIR)/Core/VSDateTime.h \
  $(SRCDIR)/Core/StringStream.h
CBillingPacketRequestMinusPointBody.o:  \
 CBillingPacketRequestMinusPointBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
CBillingPlayerManager.o: CBillingPlayerManager.cpp \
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
  $(SRCDIR)/server/Mutex.h \
  CBillingInfo.h CBillingPlayer.h \
  $(SRCDIR)/Core/Player.h \
  $(SRCDIR)/Core/Assert.h \
  $(SRCDIR)/Core/Properties.h \
  $(SRCDIR)/server/database/DB.h \
  $(SRCDIR)/server/database/DatabaseManager.h \
  $(SRCDIR)/Core/Types.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/server/database/Connection.h \
  $(SRCDIR)/server/Mutex.h \
  $(SRCDIR)/server/database/Statement.h \
  $(SRCDIR)/server/database/Result.h \
  $(SRCDIR)/server/Timeval.h
CBillingPacketResponseIntervalValidationBody.o:  \
 CBillingPacketResponseIntervalValidationBody.cpp \
  $(SRCDIR)/Core/Exception.h \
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
  $(SRCDIR)/Core/StringStream.h \
  $(SRCDIR)/Core/SocketInputStream.h \
  $(SRCDIR)/Core/Exception.h \
  $(SRCDIR)/Core/Socket.h \
  $(SRCDIR)/Core/SocketImpl.h \
  $(SRCDIR)/Core/SocketAPI.h \
  $(SRCDIR)/Core/SocketOutputStream.h
