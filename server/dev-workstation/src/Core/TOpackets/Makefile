#--------------------------------------------------------------------------------
#
# Filename    : Makefile
# Written By  : Reiot
#
#--------------------------------------------------------------------------------

#--------------------------------------------------------------------------------
# Directories
#--------------------------------------------------------------------------------
#VSHOME  = ../../..
# STLDIR removed - using standard C++ headers
BINDIR  = $(VSHOME)/bin
LIBDIR  = $(VSHOME)/lib
SRCDIR  = $(VSHOME)/src
COREDIR = $(SRCDIR)/Core
SERVDIR = $(SRCDIR)/server
TOSDIR  = $(SERVDIR)/theoneserver
GSDIR   = $(SERVDIR)/gameserver
DBDIR	= $(SERVDIR)/database
LSDIR   = $(SERVDIR)/loginserver


#--------------------------------------------------------------------------------
# General Rules
#--------------------------------------------------------------------------------
.SUFFIXES : .cpp .tos.o .gs.o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__DEBUG__
INCLUDES =  -I$(COREDIR) -I$(GSDIR) -I$(TOSDIR) -I$(DBDIR) -I$(LSDIR) -I$(SERVDIR)
#INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(TOSDIR)
CCFLAGS = -Wall -std=c++98 -c -g
#CCFLAGS = -Wall -std=c++98 -c

TARGET1 = $(LIBDIR)/libTheOneServerPackets.a
TARGET2 = $(LIBDIR)/libGameServerPackets.a

OBJS1	= \
		GTOAcknowledgement.tos.o GTOAcknowledgementHandler.tos.o

OBJS2	= \
		GTOAcknowledgement.gs.o GTOAcknowledgementHandler.gs.o

SRCS	= $(OBJS1:.tos.o=.cpp)

.cpp.tos.o : 
	$(CC) $(CCFLAGS) $(DEFS) -D__THE_ONE_SERVER__ $(INCLUDES) -I$(TOSDIR) -I$(SERVDIR) -I$(DBDIR) -o $*.tos.o $<

.cpp.gs.o : 
	$(CC) $(CCFLAGS) $(DEFS) -D__GAME_SERVER__ $(INCLUDES) -I$(GSDIR) -I$(SERVDIR) -I$(DBDIR) -o $*.gs.o $<



#--------------------------------------------------------------------------------
# Actions
#--------------------------------------------------------------------------------

all : $(TARGET1) $(TARGET2)
#all : $(TARGET1)

alltheoneserver : $(TARGET1)

allgameserver : $(TARGET2)

$(TARGET1) : $(OBJS1)
	ar rc $@ $(OBJS1)

$(TARGET2) : $(OBJS2)
	ar r $@ $(OBJS2)

clean :
	rm -rf *.o

cleantheoneserver :
	rm -rf *.tos.o

cleangameserver :
	rm -rf *.gs.o

cleanall :
	rm -rf *.o $(TARGET1) $(TARGET2)

depall :
	gccmakedep  $(SRCS) $(INCLUDES) $(DEFS)

dep :
	gccmakedep  $(SRCS) $(INCLUDES) $(DEFS)

# DO NOT DELETE
GTOAcknowledgement.o: GTOAcknowledgement.cpp GTOAcknowledgement.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/DatagramPacket.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Packet.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Types.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/PlayerTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/SystemTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ObjectTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/CreatureTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ItemTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ZoneTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/QuestTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ShopTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ItemTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/GuildTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/WarTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ServerType.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/VersionType.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Utility.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Exception.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/StringStream.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketInputStream.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Socket.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketImpl.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketAPI.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketOutputStream.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Datagram.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/PacketFactory.h
GTOAcknowledgementHandler.o: GTOAcknowledgementHandler.cpp \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/DatagramPacket.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Packet.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Types.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/SystemTypes.h

 cfloat \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/PlayerTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/SystemTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ObjectTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/CreatureTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ItemTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ZoneTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/QuestTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ShopTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ItemTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/GuildTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/WarTypes.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/ServerType.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/types/VersionType.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Utility.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Exception.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/StringStream.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketInputStream.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Socket.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketImpl.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketAPI.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/SocketOutputStream.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Datagram.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/PacketFactory.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Properties.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/theoneserver/DB.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/theoneserver/DatabaseManager.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Types.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Exception.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/theoneserver/Connection.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/Mutex.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Types.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Exception.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/theoneserver/Statement.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/theoneserver/Result.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/Gpackets/GGCommand.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/DatagramPacket.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/PacketFactory.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/theoneserver/GameServerManager.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/Thread.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/pthreadAPI.h \
  /home/rappi76/works/darkeden_softon_server_build//src/Core/DatagramSocket.h \
  /home/rappi76/works/darkeden_softon_server_build//src/server/Timeval.h
