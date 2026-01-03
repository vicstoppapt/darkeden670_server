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
DEFS     = -D__LINUX__ -D_REENTRANT
INCLUDES = -I/usr/local/lua-5.1.3/include  -I$(COREDIR) -I$(SERVDIR) -I$(GSDIR) -I$(DBDIR)
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c
#LIBS     = -L$(LIBDIR) -lItems -lQuest -lGameServerDatabase -lServerCore -lGameServerPackets -lSkill -lCore -lGameServerBilling -lSimpleQuest
#SYSLIBS  = -llua -llualib

.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

#main.o 
OBJS = lua_tinker.o \
		DEScript.o \
		DEScriptZone.o \
		DEScriptEffect.o \
		DEScriptSkill.o

SRCS = $(OBJS:.o=.cpp)

#TARGET = lt
TARGET = $(LIBDIR)/libDEScript.a

all : $(TARGET)
	$(MAKE)	$(TARGET)

$(TARGET) : $(OBJS)
#	$(CC) -o $@ $(OBJS) $(SYSLIBS)
	ar r $@ $(OBJS)

clean :
	rm -f *.o

cleanall :
	rm -f *.o $(TARGET)

depall :
	gccmakedep $(SRCS) $(INCLUDES)

dep :
	gccmakedep $(SRCS) $(INCLUDES)


# DO NOT DELETE
lua_tinker.o: lua_tinker.cpp

 cfloat \
  /usr/local/lua-5.1.3/include/lua.h \
  /usr/local/lua-5.1.3/include/luaconf.h \
  /usr/local/lua-5.1.3/include/lualib.h \
  /usr/local/lua-5.1.3/include/lua.h \
  ../../../Core/Exception.h ../../../Core/Types.h \
  ../../../Core/types/SystemTypes.h
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/StringStream.h

DEScript.o: DEScript.cpp DEScript.h /usr/local/lua-5.1.3/include/lua.hpp \
  /usr/local/lua-5.1.3/include/lua.h stdarg.h \
  /usr/local/lua-5.1.3/include/luaconf.h limits.h \
  /usr/local/lua-5.1.3/include/lauxlib.h

  ../../../Core/types/SystemTypes.h \
 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/StringStream.h \
 ../Creature.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../EffectManager.h ../Effect.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
  bitset \
 ../Monster.h ../Creature.h \
  ../MonsterInfo.h ../MonsterSummonInfo.h ../MonsterInfoTypes.h \
  ../Treasure.h ../Item.h
 ../PrecedenceTable.h ../Zone.h \
  ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../../Mutex.h \
  ../../../Core/Exception.h ../Party.h ../../../Core/ModifyInfo.h \
  ../PCManager.h ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h queue \
 ../Effect.h \
  ../../../Core/Player.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h \
  ../../../Core/Gpackets/GCStatusCurrentHP.h ../../../Core/EffectInfo.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h
DEScriptZone.o: DEScriptZone.cpp ../Zone.h ../../../Core/Types.h \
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
  ../Tile.h
 ../Object.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../Creature.h ../EffectManager.h ../Effect.h \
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
 ../ZoneUtil.h \
  ../../../Core/VSDateTime.h ../ZoneInfoManager.h ../Zone.h ../ZoneInfo.h \
  ../ZoneGroupManager.h
  ../ZoneGroup.h ../../../Core/GameTime.h \
  ../../../Core/Gpackets/GMServerInfo.h ../../../Core/DatagramPacket.h \
  ../../../Core/Datagram.h ../../../Core/PacketFactory.h ../Monster.h \
  ../MonsterInfo.h ../MonsterSummonInfo.h ../MonsterInfoTypes.h \
  ../Treasure.h ../PrecedenceTable.h ../MonsterManager.h \
  ../MonsterCounter.h ../GamePlayer.h ../../../Core/Player.h \
  ../../../Core/SocketEncryptOutputStream.h ../../../Core/Encrypter.h \
  ../../../Core/SocketEncryptInputStream.h deque \
  ../../../Core/Packet.h ../../../Core/PlayerStatus.h ../EventManager.h \
  ../Event.h ../skill/Skill.h ../../../Core/Types.h ../../PaySystem.h \
  ../../Timeval.h ../../../Core/VSDateTime.h \
  ../billing/BillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingInfo.h ../../../Core/VSDateTime.h \
  ../../../Core/Gpackets/GCReconnectLogin.h ../../../Core/Packet.h \
  ../gameguard/CSAuth.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/GearInfo.h ../../../Core/GearSlotInfo.h \
  ../../../Core/PCItemInfo.h ../../../Core/SubItemInfo.h \
  ../../../Core/Assert.h ../Inventory.h ../VolumeInfo.h ../ItemUtil.h \
  ../Directive.h ../MonsterAI.h ../Directive.h DEScriptZone.h DEScript.h \
  /usr/local/lua-5.1.3/include/lua.hpp /usr/local/lua-5.1.3/include/lua.h \
  /usr/local/lua-5.1.3/include/luaconf.h \
  /usr/local/lua-5.1.3/include/lualib.h \
  /usr/local/lua-5.1.3/include/lauxlib.h lua_tinker.h \
  ../../../Core/Exception.h
  ../Creature.h ../Effect.h ../../../Core/Gpackets/GCSystemMessage.h \
  ../EffectScript.h ../script/DEScriptEffect.h ../script/DEScript.h \
  ../PlayerCreature.h ../EffectScript.h ../Zone.h ../EventTransport.h \
  ../InstanceDoungeonManager.h ../DynamicZoneManager.h \
  ../DynamicZoneInfo.h ../DynamicZoneScriptGroup.h ../DynamicZoneGroup.h \
  ../DynamicZoneScript.h ../DynamicZone.h ../Monster.h \
  ../../../Core/Gpackets/GCAddEffect.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/Gpackets/GCAddEffectToScreen.h \
  ../../../Core/Gpackets/GCSay.h ../../../Core/Gpackets/GCGlobalChat.h
DEScriptEffect.o: DEScriptEffect.cpp DEScriptEffect.h DEScript.h \
  /usr/local/lua-5.1.3/include/lua.hpp /usr/local/lua-5.1.3/include/lua.h \
  /usr/local/lua-5.1.3/include/luaconf.h limits.h \
  /usr/local/lua-5.1.3/include/lauxlib.h

  ../../../Core/types/SystemTypes.h \
 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/StringStream.h \
 ../Creature.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../EffectManager.h ../Effect.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
  bitset \
 ../Monster.h ../Creature.h \
  ../MonsterInfo.h ../MonsterSummonInfo.h ../MonsterInfoTypes.h \
  ../Treasure.h ../Item.h
 ../PrecedenceTable.h ../Zone.h \
  ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../../Mutex.h \
  ../../../Core/Exception.h ../Party.h ../../../Core/ModifyInfo.h \
  ../PCManager.h ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h queue \
 ../Effect.h \
  ../PlayerCreature.h ../InventorySlot.h ../Garbage.h ../RankBonus.h \
  ../ExpFwd.h ../../../Core/Gpackets/GCMonsterKillQuestInfo.h \
  ../../../Core/Packet.h ../../../Core/PacketFactory.h \
  ../../../Core/Gpackets/GCSelectQuestID.h ../OptionInfo.h \
  ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h ../EffectScript.h \
  ../script/DEScriptEffect.h ../Zone.h ../../../Core/Player.h \
  ../PacketUtil.h
DEScriptSkill.o: DEScriptSkill.cpp DEScriptSkill.h DEScript.h \
  /usr/local/lua-5.1.3/include/lua.hpp /usr/local/lua-5.1.3/include/lua.h \
  /usr/local/lua-5.1.3/include/luaconf.h limits.h \
  /usr/local/lua-5.1.3/include/lauxlib.h

  ../../../Core/types/SystemTypes.h \
 cfloat \
  ../../../Core/types/PlayerTypes.h ../../../Core/types/SystemTypes.h \
  ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
  ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
  ../../../Core/types/ItemTypes.h ../../../Core/types/GuildTypes.h \
  ../../../Core/types/WarTypes.h ../../../Core/types/ServerType.h \
  ../../../Core/types/VersionType.h ../../../Core/Utility.h \
  ../../../Core/StringStream.h \
 ../Creature.h ../Object.h \
  ../../../Core/Types.h ../../../Core/Exception.h ../../../Core/Assert.h \
  ../../../Core/Exception.h ../EffectManager.h ../Effect.h \
  ../../../Core/SocketInputStream.h ../../../Core/Socket.h \
  ../../../Core/SocketImpl.h ../../../Core/SocketAPI.h \
  ../../../Core/SocketOutputStream.h algorithm \
  bitset \
 ../Monster.h ../Creature.h \
  ../MonsterInfo.h ../MonsterSummonInfo.h ../MonsterInfoTypes.h \
  ../Treasure.h ../Item.h
 ../PrecedenceTable.h ../Zone.h \
  ../Tile.h ../Obstacle.h ../Portal.h \
  ../quest/TriggerManager.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../quest/Trigger.h ../quest/Condition.h \
  ../quest/PropertyBuffer.h ../Sector.h ../ObjectRegistry.h ../../Mutex.h \
  ../../../Core/Exception.h ../Party.h ../../../Core/ModifyInfo.h \
  ../PCManager.h ../CreatureManager.h ../../../Core/Encrypter.h \
  ../../../Core/EncryptUtility.h queue \
 ../Effect.h \
  ../skill/SkillHandler.h ../skill/Skill.h ../../../Core/Types.h \
  ../SkillInfo.h ../Slayer.h ../PlayerCreature.h ../InventorySlot.h \
  ../Garbage.h ../RankBonus.h ../ExpFwd.h \
  ../../../Core/Gpackets/GCMonsterKillQuestInfo.h ../../../Core/Packet.h \
  ../../../Core/PacketFactory.h ../../../Core/Gpackets/GCSelectQuestID.h \
  ../OptionInfo.h ../../../Core/VSDateTime.h ../../../Core/GearInfo.h \
  ../../../Core/GearSlotInfo.h ../../../Core/PCItemInfo.h \
  ../../../Core/SubItemInfo.h ../../../Core/Assert.h ../Zone.h \
  ../Inventory.h ../VolumeInfo.h ../../../Core/PCSlayerInfo.h \
  ../../../Core/PCInfo.h ../../../Core/PCSlayerInfo2.h \
  ../../../Core/PCSlayerInfo3.h ../../../Core/InventoryInfo.h \
  ../../../Core/InventorySlotInfo.h ../ItemLoaderManager.h \
  ../ItemLoader.h ../../../Core/ExtraInfo.h ../../../Core/ExtraSlotInfo.h \
  ../../../Core/RideMotorcycleInfo.h \
  ../../../Core/RideMotorcycleSlotInfo.h ../../../Core/SlayerSkillInfo.h \
  ../../../Core/PCSkillInfo.h ../../../Core/SubSlayerSkillInfo.h \
  ../CreatureUtil.h ../SlayerAttrExpTable.h ../SomethingGrowingUp.h \
  ../../database/DB.h ../../database/DatabaseManager.h \
  ../../../Core/Types.h ../../../Core/Exception.h \
  ../../Mutex.h ../../database/Statement.h ../../database/Result.h \
  ../skill/Skill.h ../skill/SlayerSkillSlot.h \
  ../../Timeval.h ../../../Core/Exception.h ../skill/SkillSlot.h \
  ../../../Core/Gpackets/GCModifyInformation.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../../Core/ModifyInfo.h ../Slayer.h \
  ../Vampire.h ../../../Core/PCVampireInfo.h \
  ../../../Core/PCVampireInfo2.h ../../../Core/PCVampireInfo3.h \
  ../../../Core/VampireSkillInfo.h ../../../Core/SubVampireSkillInfo.h \
  ../skill/VampireSkillSlot.h ../Ousters.h ../../../Core/PCOustersInfo.h \
  ../../../Core/PCOustersInfo2.h ../../../Core/PCOustersInfo3.h \
  ../../../Core/OustersSkillInfo.h ../../../Core/SubOustersSkillInfo.h \
  ../skill/OustersSkillSlot.h ../Monster.h ../Item.h \
  ../../../Core/ModifyInfo.h ../skill/HitRoll.h ../skill/SkillUtil.h \
  ../ZoneUtil.h ../GamePlayer.h ../../../Core/Player.h \
  ../../../Core/SocketEncryptOutputStream.h ../../../Core/Encrypter.h \
  ../../../Core/SocketEncryptInputStream.h deque \
  ../../../Core/Packet.h ../../../Core/PlayerStatus.h ../EventManager.h \
  ../Event.h ../../PaySystem.h ../../Timeval.h ../../../Core/VSDateTime.h \
  ../billing/BillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingPlayerInfo.h ../../../Core/Types.h \
  ../../../Core/Exception.h ../../Timeval.h \
  ../../chinabilling/CBillingInfo.h ../../../Core/VSDateTime.h \
  ../../../Core/Gpackets/GCReconnectLogin.h ../gameguard/CSAuth.h \
  ../../Thread.h ../../pthreadAPI.h ../Creature.h ../skill/SimpleSkill.h \
  ../skill/SkillHandler.h
