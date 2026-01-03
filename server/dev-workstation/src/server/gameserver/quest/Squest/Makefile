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
#VSHOME   = ../../../../..
# STLDIR removed - using standard C++ headers
BINDIR   = $(VSHOME)/bin
LIBDIR   = $(VSHOME)/lib
LOGDIR   = $(VSHOME)/log
SRCDIR   = ../../../..
COREDIR  = ../../../../Core
SERVDIR  = ../../..
DBDIR    = ../../../database
GSDIR    = ../..
SKILLDIR = ../../skill
ITEMDIR  = ../../item
QUESTDIR  = ..


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__GAME_SERVER__ 
#-D__QUEST_TEST__
INCLUDES =  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(SKILLDIR) -I$(ITEMDIR) -I$(QUESTDIR) -I.
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c

#LIBS     = -L$(LIBDIR) -lGameServerDatabase -lServerCore -lGameServerPackets -lCore
#SYSLIBS  = -L$(MYSQLDIR) -static -lpthread -lnsl -lmysqlclient -lz


.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

SIMPLE_QUEST_OBJS = MonsterKillQuest.o  \
					QuestFactoryManager.o \
					Quest.o \
					QuestManager.o \
					QuestBoard.o  \
					QuestPrice.o \
					QuestPriceReward.o \
					QuestPricePenalty.o \
					SimpleQuest.o \
					SimpleQuestLoader.o \
					QuestEvent.o \
					MonsterSelector.o

#							\
					main.o \
					FakeMonsterInfo.o
					              
OBJS = $(SIMPLE_QUEST_OBJS)


SRCS = $(OBJS:.o=.cpp)

TARGET   = $(LIBDIR)/libSimpleQuest.a
#TARGET = qt


#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
all : $(TARGET)

$(TARGET) : $(OBJS)
	ar rc $@ $^

#$(TARGET) : $(OBJS) $(LIBDIR)/libGameServerDatabase.a $(LIBDIR)/libCore.a $(LIBDIR)/libServerCore.a $(LIBDIR)/libGameServerPackets.a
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
MonsterKillQuest.o: MonsterKillQuest.cpp ../../MonsterInfo.h \
 ../../../../Core/Types.h ../../../../Core/types/SystemTypes.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h ../../../../Core/Assert.h \
 ../../Creature.h ../../Object.h ../../EffectManager.h ../../Effect.h \
 ../../../../Core/Packet.h ../../../../Core/SocketInputStream.h \
 ../../../../Core/Socket.h ../../../../Core/SocketImpl.h \
 ../../../../Core/SocketAPI.h ../../../../Core/SocketOutputStream.h \
 ../../VisionInfo.h bitset ../../MonsterSummonInfo.h \
 ../../MonsterInfoTypes.h
 stl_bvector.h ../../Treasure.h ../../Item.h \
 stl_hash_map.h MonsterKillQuest.h SimpleQuest.h \
 Quest.h QuestPrice.h QuestFactoryManager.h QuestUtil.h \
 MonsterSelector.h QuestPriceReward.h QuestPricePenalty.h \
 QuestEventMonsterKill.h QuestEvent.h ../../../database/DB.h \
 ../../../database/DatabaseManager.h ../../../database/Connection.h \
 /usr/local/include/mysql/mysql.h /usr/local/include/mysql/mysql_com.h \
 /usr/local/include/mysql/mysql_version.h ../../../Mutex.h \
 ../../../database/Statement.h ../../../database/Result.h
QuestFactoryManager.o: QuestFactoryManager.cpp QuestFactoryManager.h \
 ../../../../Core/Types.h ../../../../Core/types/SystemTypes.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h Quest.h MonsterKillQuest.h SimpleQuest.h \
 ../../../../Core/Assert.h ../../EffectManager.h ../../Effect.h \
 ../../../../Core/EffectInfo.h ../../../../Core/Packet.h \
 ../../../../Core/SocketInputStream.h ../../../../Core/Socket.h \
 ../../../../Core/SocketImpl.h ../../../../Core/SocketAPI.h \
 ../../../../Core/SocketOutputStream.h ../../VisionInfo.h \
 bitset QuestPrice.h QuestUtil.h MonsterSelector.h
Quest.o: Quest.cpp Quest.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h
QuestManager.o: QuestManager.cpp Quest.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h QuestManager.h
QuestBoard.o: QuestBoard.cpp Quest.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h QuestUtil.h QuestBoard.h \
 QuestFactoryManager.h ../../../../Core/Gpackets/GCNPCAskDynamic.h \
 ../../../../Core/Packet.h ../../../../Core/SocketInputStream.h \
 ../../../../Core/Socket.h ../../../../Core/SocketImpl.h \
 ../../../../Core/SocketAPI.h ../../../../Core/SocketOutputStream.h \
 ../../../../Core/PacketFactory.h ../../Script.h \
 ../../../../Core/Assert.h
QuestPrice.o: QuestPrice.cpp QuestPrice.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h
QuestPriceReward.o: QuestPriceReward.cpp QuestPriceReward.h \
 QuestPrice.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h ../../Creature.h ../../Object.h \
 ../../../../Core/Assert.h ../../EffectManager.h ../../Effect.h \
 ../../../../Core/Packet.h ../../../../Core/SocketInputStream.h \
 ../../../../Core/Socket.h ../../../../Core/SocketImpl.h \
 ../../../../Core/SocketAPI.h ../../../../Core/SocketOutputStream.h \
 ../../VisionInfo.h bitset
QuestPricePenalty.o: QuestPricePenalty.cpp QuestPricePenalty.h \
 QuestPrice.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h ../../Creature.h ../../Object.h \
 ../../../../Core/Assert.h ../../EffectManager.h ../../Effect.h \
 ../../../../Core/Packet.h ../../../../Core/SocketInputStream.h \
 ../../../../Core/Socket.h ../../../../Core/SocketImpl.h \
 ../../../../Core/SocketAPI.h ../../../../Core/SocketOutputStream.h \
 ../../VisionInfo.h bitset
SimpleQuest.o: SimpleQuest.cpp SimpleQuest.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h Quest.h ../../../Timeval.h \
 ../../../../Core/Assert.h ../../EffectManager.h ../../Effect.h \
 ../../../../Core/EffectInfo.h ../../../../Core/Packet.h \
 ../../../../Core/SocketInputStream.h ../../../../Core/Socket.h \
 ../../../../Core/SocketImpl.h ../../../../Core/SocketAPI.h \
 ../../../../Core/SocketOutputStream.h ../../VisionInfo.h \
 bitset QuestPrice.h QuestPriceReward.h \
 QuestPricePenalty.h ../../../database/DB.h \
 ../../../database/DatabaseManager.h
 stl_hash_map.h ../../../database/Connection.h \
 /usr/local/include/mysql/mysql.h /usr/local/include/mysql/mysql_com.h \
 /usr/local/include/mysql/mysql_version.h ../../../Mutex.h \
 ../../../database/Statement.h ../../../database/Result.h
SimpleQuestLoader.o: SimpleQuestLoader.cpp SimpleQuestLoader.h \
 ../../../../Core/Types.h ../../../../Core/types/SystemTypes.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h Quest.h ../../../../Core/Assert.h \
 ../../../database/DB.h ../../../database/DatabaseManager.h \
 ../../../database/Connection.h /usr/local/include/mysql/mysql.h \
 /usr/local/include/mysql/mysql_com.h \
 /usr/local/include/mysql/mysql_version.h ../../../Mutex.h \
 ../../../database/Statement.h ../../../database/Result.h \
 ../../EffectManager.h ../../Effect.h ../../../Timeval.h \
 ../../../../Core/EffectInfo.h ../../../../Core/Packet.h \
 ../../../../Core/SocketInputStream.h ../../../../Core/Socket.h \
 ../../../../Core/SocketImpl.h ../../../../Core/SocketAPI.h \
 ../../../../Core/SocketOutputStream.h ../../VisionInfo.h \
 bitset ../../PlayerCreature.h ../../ObjectRegistry.h \
 ../../InventorySlot.h ../../Item.h
 ../../Garbage.h ../../RankBonus.h ../../TimeLimitItemManager.h \
 ../../../../Core/VSDateTime.h SimpleQuest.h QuestPrice.h
QuestEvent.o: QuestEvent.cpp QuestEvent.h ../../../../Core/Types.h \
 ../../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h Quest.h
MonsterSelector.o: MonsterSelector.cpp MonsterSelector.h \
 ../../../../Core/Types.h ../../../../Core/types/SystemTypes.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../../Core/types/PlayerTypes.h \
 ../../../../Core/types/ObjectTypes.h \
 ../../../../Core/types/CreatureTypes.h \
 ../../../../Core/types/ItemTypes.h ../../../../Core/types/ZoneTypes.h \
 ../../../../Core/types/QuestTypes.h \
 ../../../../Core/types/ShopTypes.h \
 ../../../../Core/types/GuildTypes.h ../../../../Core/types/WarTypes.h \
 ../../../../Core/Utility.h ../../../../Core/Exception.h \
 ../../../../Core/StringStream.h \
 stl_list.h ../../../../Core/Assert.h
