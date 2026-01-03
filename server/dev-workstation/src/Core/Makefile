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
VSHOME = ../..
# STLDIR removed - using standard C++ headers
BINDIR = $(VSHOME)/bin
LIBDIR = $(VSHOME)/lib
LOGDIR = $(VSHOME)/log
#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o .gs.o .ls.o .us.o .ss.o
CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__DEBUG__
INCLUDES =  -I$(XERCESINCDIR) -I./loki -I.
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c
.cpp.o : 
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<
# Special rule for SXml.cpp (needs C++11 for xerces-c 3.2)
SXml.o: SXml.cpp
	$(CC) $(CCFLAGS) -std=c++11 $(DEFS) $(INCLUDES) -c SXml.cpp -o SXml.o
.cpp.gs.o :
	$(CC) $(CCFLAGS) $(DEFS) -D__GAME_SERVER__ $(INCLUDES) -o $*.gs.o $<
.cpp.ls.o :
	$(CC) $(CCFLAGS) $(DEFS) -D__LOGIN_SERVER__ $(INCLUDES) -o $*.ls.o $<
.cpp.us.o :
	$(CC) $(CCFLAGS) $(DEFS) -D__UPDATE_SERVER__ $(INCLUDES) -o $*.us.o $<
.cpp.ss.o :
	$(CC) $(CCFLAGS) $(DEFS) -D__SHARED_SERVER__ $(INCLUDES) -o $*.ss.o $<
#----------------------------------------------------------------------
# Core Library
#----------------------------------------------------------------------
CORE_OBJS = WarInfo.o RaceWarInfo.o GuildWarInfo.o LevelWarInfo.o BloodBibleBonusInfo.o \
			Assert.o Datagram.o SerialDatagram.o DatagramSocket.o FileAPI.o GameTime.o \
			ScriptParameter.o \
			Player.o PCSlayerInfo.o PCVampireInfo.o PCSlayerInfo2.o \
			PCVampireInfo2.o PCSlayerInfo3.o PCVampireInfo3.o \
			Properties.o Resource.o ResourceManager.o \
			ServerSocket.o Socket.o SocketAPI.o SocketImpl.o \
			SocketInputStream.o SocketOutputStream.o StringStream.o \
			Update.o UpdateManager.o InventoryInfo.o InventorySlotInfo.o \
			RideMotorcycleInfo.o RideMotorcycleSlotInfo.o \
			GearSlotInfo.o GearInfo.o ExtraInfo.o \
			ExtraSlotInfo.o PCItemInfo.o SubItemInfo.o \
			ModifyInfo.o ModifyItemInfo.o \
			EffectInfo.o SlayerSkillInfo.o VampireSkillInfo.o \
			SubSlayerSkillInfo.o SubVampireSkillInfo.o Utility.o VSDateTime.o ServerGroupInfo.o TimeChecker.o\
			NPCInfo.o Shape.o Geometry.o WorldInfo.o GuildInfo.o GuildMemberInfo.o \
			GuildInfo2.o GuildMemberInfo2.o \
			Encrypter.o	SocketEncryptInputStream.o SocketEncryptOutputStream.o \
			OustersSkillInfo.o PCOustersInfo.o PCOustersInfo2.o PCOustersInfo3.o SubOustersSkillInfo.o \
			ItemNameInfo.o SweeperBonusInfo.o PetInfo.o SXml.o NicknameInfo.o QuestStatusInfo.o \
			BloodBibleSignInfo.o StoreInfo.o \
			InstanceDoungeonInfo.o \
			Alignment.o StringInfo.o \
			FriendSimpleInfo.o FriendDetailInfo.o FriendWaitInfo.o \
			FriendGlobalOptionInfo.o FriendIndividualOptionInfo.o
CORE_SRCS = $(CORE_OBJS:.o=.cpp)
CORE_LIB = $(LIBDIR)/libCore.a
#----------------------------------------------------------------------
# Packet Library for GameServer
#----------------------------------------------------------------------
GS_PACKET_OBJS = PacketFactoryManager.gs.o PacketIDSet.gs.o PacketValidator.gs.o
GS_PACKET_SRCS = $(GS_PACKET_OBJS:.gs.o=.cpp)
GS_PACKET_LIB  = $(LIBDIR)/libGameServerPackets.a
#----------------------------------------------------------------------
# Packet Library for LoginServer
#----------------------------------------------------------------------
LS_PACKET_OBJS = PacketFactoryManager.ls.o PacketIDSet.ls.o PacketValidator.ls.o
LS_PACKET_SRCS = $(LS_PACKET_OBJS:.ls.o=.cpp)
LS_PACKET_LIB  = $(LIBDIR)/libLoginServerPackets.a
#----------------------------------------------------------------------
# Packet Library for Updateserver 
#----------------------------------------------------------------------
US_PACKET_OBJS = PacketFactoryManager.us.o PacketIDSet.us.o PacketValidator.us.o
US_PACKET_SRCS = $(US_PACKET_OBJS:.us.o=.cpp)
US_PACKET_LIB  = $(LIBDIR)/libUpdateServerPackets.a
#----------------------------------------------------------------------
# Packet Library for SharedServer
#----------------------------------------------------------------------
SS_PACKET_OBJS = PacketFactoryManager.ss.o PacketIDSet.ss.o PacketValidator.ss.o
SS_PACKET_SRCS = $(SS_PACKET_OBJS:.ss.o=.cpp)
SS_PACKET_LIB  = $(LIBDIR)/libSharedServerPackets.a
#----------------------------------------------------------------------
# All Targets
#----------------------------------------------------------------------
#TARGETS = $(CORE_LIB) $(LS_PACKET_LIB) $(GS_PACKET_LIB) $(LCC_PACKET_LIB) 
SRCS = $(CORE_SRCS) $(LS_PACKET_SRCS) $(GS_PACKET_SRCS) $(LCC_PACKET_SRCS) $(US_PACKET_SRCS) $(SS_PACKET_SRCS)
TARGETS = $(CORE_LIB) $(GS_PACKET_LIB) $(LS_PACKET_LIB) $(US_PACKET_LIB) $(SS_PACKET_LIB)
#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
all : $(TARGETS)
	$(MAKE) -C Lpackets
	$(MAKE) -C Gpackets
	$(MAKE) -C Cpackets
	$(MAKE) -C Upackets
	$(MAKE) -C Spackets
core : $(CORE_LIB)
allloginserver : $(TARGETS)
	$(MAKE) -C Lpackets allloginserver
	$(MAKE) -C Gpackets allloginserver
	$(MAKE) -C Cpackets allloginserver
	$(MAKE) -C Upackets allloginserver
	$(MAKE) -C Spackets allloginserver
allgameserver : $(TARGETS)
	$(MAKE) -C Lpackets allgameserver
	$(MAKE) -C Gpackets allgameserver
	$(MAKE) -C Cpackets allgameserver
	$(MAKE) -C Upackets allgameserver
	$(MAKE) -C Spackets allgameserver
	$(MAKE) -C TOpackets allgameserver
allsharedserver : $(TARGETS)
	$(MAKE) -C Lpackets allsharedserver
	$(MAKE) -C Gpackets allsharedserver
	$(MAKE) -C Cpackets allsharedserver
	$(MAKE) -C Spackets allsharedserver
#	$(MAKE) -C Upackets allsharedserver
alltheoneserver : $(CORE_LIB)
	$(MAKE) -C TOpackets alltheoneserver
$(CORE_LIB) : $(CORE_OBJS)
	ar rc $@ $^
$(LS_PACKET_LIB) : $(LS_PACKET_OBJS)
	ar rc $@ $^
$(GS_PACKET_LIB) : $(GS_PACKET_OBJS)
	ar rc $@ $^
$(LCC_PACKET_LIB) : $(LCC_PACKET_OBJS)
	ar rc $@ $^
$(US_PACKET_LIB) : $(US_PACKET_OBJS)
	ar rc $@ $^
$(SS_PACKET_LIB) : $(SS_PACKET_OBJS)
	ar rc $@ $^
clean :
	$(MAKE) -C Lpackets clean
	$(MAKE) -C Gpackets clean
	$(MAKE) -C Cpackets clean
	$(MAKE) -C Upackets clean
	$(MAKE) -C Spackets clean
	$(MAKE) -C TOpackets clean
	rm -rf *.o
cleanall :
	$(MAKE) -C Lpackets cleanall
	$(MAKE) -C Gpackets cleanall
	$(MAKE) -C Cpackets cleanall
	$(MAKE) -C Upackets cleanall
	$(MAKE) -C Spackets cleanall
	$(MAKE) -C TOpackets cleanall
	rm -rf *.o $(TARGETS)
cleangameserver :
	$(MAKE) -C Lpackets cleangameserver
	$(MAKE) -C Gpackets cleangameserver
	$(MAKE) -C Cpackets cleangameserver
	$(MAKE) -C Upackets cleangameserver
	$(MAKE) -C Spackets cleangameserver
	$(MAKE) -C TOpackets cleangameserver
	rm -rf *.o $(TARGETS)
cleanloginserver :
	$(MAKE) -C Lpackets cleanloginserver
	$(MAKE) -C Gpackets cleanloginserver
	$(MAKE) -C Cpackets cleanloginserver
	$(MAKE) -C Upackets cleanloginserver
	$(MAKE) -C Spackets cleanloginserver
	rm -rf *.o $(TARGETS)
cleansharedserver :
	$(MAKE) -C Lpackets cleansharedserver
	$(MAKE) -C Gpackets cleansharedserver
	$(MAKE) -C Cpackets cleansharedserver
	$(MAKE) -C Upackets cleansharedserver
	$(MAKE) -C Spackets cleansharedserver
	rm -rf *.o $(TARGETS)
depall :
	$(MAKE) -C Lpackets depall
	$(MAKE) -C Gpackets depall
	$(MAKE) -C Cpackets depall
	$(MAKE) -C Upackets depall
	$(MAKE) -C Spackets depall
	$(MAKE) -C TOpackets depall
	gccmakedep $(SRCS) $(INCLUDES)
dep :
	gccmakedep $(SRCS) $(INCLUDES)
# DO NOT DELETE
WarInfo.o: WarInfo.cpp WarInfo.h Packet.h Types.h types/SystemTypes.h
RaceWarInfo.o: RaceWarInfo.cpp RaceWarInfo.h Packet.h Types.h
GuildWarInfo.o: GuildWarInfo.cpp GuildWarInfo.h Packet.h Types.h
LevelWarInfo.o: LevelWarInfo.cpp LevelWarInfo.h Packet.h Types.h
BloodBibleBonusInfo.o: BloodBibleBonusInfo.cpp BloodBibleBonusInfo.h
Assert.o: Assert.cpp Types.h types/SystemTypes.h
Datagram.o: Datagram.cpp Datagram.h Types.h types/SystemTypes.h
SerialDatagram.o: SerialDatagram.cpp SerialDatagram.h Types.h
DatagramSocket.o: DatagramSocket.cpp DatagramSocket.h Types.h
FileAPI.o: FileAPI.cpp FileAPI.h Types.h types/SystemTypes.h
GameTime.o: GameTime.cpp GameTime.h Types.h types/SystemTypes.h
ScriptParameter.o: ScriptParameter.cpp ScriptParameter.h Types.h
Player.o: Player.cpp
PCSlayerInfo.o: PCSlayerInfo.cpp PCSlayerInfo.h PCInfo.h Types.h
PCVampireInfo.o: PCVampireInfo.cpp PCVampireInfo.h PCInfo.h Types.h
PCSlayerInfo2.o: PCSlayerInfo2.cpp PCSlayerInfo2.h PCInfo.h Types.h
PCVampireInfo2.o: PCVampireInfo2.cpp PCVampireInfo2.h PCInfo.h Types.h
PCSlayerInfo3.o: PCSlayerInfo3.cpp PCSlayerInfo3.h PCInfo.h Types.h
PCVampireInfo3.o: PCVampireInfo3.cpp PCVampireInfo3.h PCInfo.h Types.h
Properties.o: Properties.cpp Properties.h Types.h types/SystemTypes.h
Resource.o: Resource.cpp Resource.h Types.h types/SystemTypes.h
ResourceManager.o: ResourceManager.cpp ResourceManager.h Resource.h
ServerSocket.o: ServerSocket.cpp ServerSocket.h Types.h
Socket.o: Socket.cpp Socket.h Types.h types/SystemTypes.h
SocketAPI.o: SocketAPI.cpp SocketAPI.h Types.h types/SystemTypes.h
SocketImpl.o: SocketImpl.cpp SocketImpl.h Types.h types/SystemTypes.h
SocketInputStream.o: SocketInputStream.cpp SocketInputStream.h Types.h
SocketOutputStream.o: SocketOutputStream.cpp SocketOutputStream.h Types.h
StringStream.o: StringStream.cpp StringStream.h Types.h
Update.o: Update.cpp Update.h Types.h types/SystemTypes.h
UpdateManager.o: UpdateManager.cpp UpdateManager.h Update.h Types.h
InventoryInfo.o: InventoryInfo.cpp InventoryInfo.h Types.h
InventorySlotInfo.o: InventorySlotInfo.cpp InventorySlotInfo.h Types.h
RideMotorcycleInfo.o: RideMotorcycleInfo.cpp RideMotorcycleInfo.h Types.h
RideMotorcycleSlotInfo.o: RideMotorcycleSlotInfo.cpp
GearSlotInfo.o: GearSlotInfo.cpp GearSlotInfo.h Types.h
GearInfo.o: GearInfo.cpp GearInfo.h Types.h types/SystemTypes.h
ExtraInfo.o: ExtraInfo.cpp ExtraInfo.h Types.h types/SystemTypes.h
ExtraSlotInfo.o: ExtraSlotInfo.cpp ExtraSlotInfo.h Types.h
PCItemInfo.o: PCItemInfo.cpp PCItemInfo.h Types.h types/SystemTypes.h
SubItemInfo.o: SubItemInfo.cpp SubItemInfo.h Types.h types/SystemTypes.h
ModifyInfo.o: ModifyInfo.cpp ModifyInfo.h Types.h types/SystemTypes.h
ModifyItemInfo.o: ModifyItemInfo.cpp ModifyItemInfo.h Types.h
EffectInfo.o: EffectInfo.cpp EffectInfo.h Types.h types/SystemTypes.h
SlayerSkillInfo.o: SlayerSkillInfo.cpp SlayerSkillInfo.h Types.h
VampireSkillInfo.o: VampireSkillInfo.cpp VampireSkillInfo.h Types.h
SubSlayerSkillInfo.o: SubSlayerSkillInfo.cpp SubSlayerSkillInfo.h Types.h
SubVampireSkillInfo.o: SubVampireSkillInfo.cpp SubVampireSkillInfo.h
Utility.o: Utility.cpp Utility.h Types.h types/SystemTypes.h
ServerGroupInfo.o: ServerGroupInfo.cpp ServerGroupInfo.h Types.h
TimeChecker.o: TimeChecker.cpp TimeChecker.h VSDateTime.h
NPCInfo.o: NPCInfo.cpp NPCInfo.h Types.h types/SystemTypes.h
Shape.o: Shape.cpp Shape.h Types.h types/SystemTypes.h
Geometry.o: Geometry.cpp Geometry.h Types.h types/SystemTypes.h
WorldInfo.o: WorldInfo.cpp WorldInfo.h Types.h types/SystemTypes.h
GuildInfo.o: GuildInfo.cpp GuildInfo.h Types.h types/SystemTypes.h
GuildMemberInfo.o: GuildMemberInfo.cpp GuildMemberInfo.h Types.h
GuildInfo2.o: GuildInfo2.cpp GuildInfo2.h Types.h types/SystemTypes.h
GuildMemberInfo2.o: GuildMemberInfo2.cpp GuildMemberInfo2.h Types.h
Encrypter.o: Encrypter.cpp Encrypter.h Types.h types/SystemTypes.h
SocketEncryptInputStream.o: SocketEncryptInputStream.cpp
SocketEncryptOutputStream.o: SocketEncryptOutputStream.cpp
OustersSkillInfo.o: OustersSkillInfo.cpp OustersSkillInfo.h Types.h
PCOustersInfo.o: PCOustersInfo.cpp PCOustersInfo.h PCInfo.h Types.h
PCOustersInfo2.o: PCOustersInfo2.cpp PCOustersInfo2.h PCInfo.h Types.h
PCOustersInfo3.o: PCOustersInfo3.cpp PCOustersInfo3.h PCInfo.h Types.h
SubOustersSkillInfo.o: SubOustersSkillInfo.cpp SubOustersSkillInfo.h
ItemNameInfo.o: ItemNameInfo.cpp ItemNameInfo.h Types.h
SweeperBonusInfo.o: SweeperBonusInfo.cpp SweeperBonusInfo.h Types.h
PetInfo.o: PetInfo.cpp PetInfo.h Types.h types/SystemTypes.h
SXml.o: SXml.cpp SXml.h Types.h types/SystemTypes.h
NicknameInfo.o: NicknameInfo.cpp NicknameInfo.h Types.h
QuestStatusInfo.o: QuestStatusInfo.cpp QuestStatusInfo.h Types.h
BloodBibleSignInfo.o: BloodBibleSignInfo.cpp BloodBibleSignInfo.h Types.h
StoreInfo.o: StoreInfo.cpp StoreInfo.h Types.h types/SystemTypes.h
InstanceDoungeonInfo.o: InstanceDoungeonInfo.cpp InstanceDoungeonInfo.h
Alignment.o: Alignment.cpp Alignment.h Types.h types/SystemTypes.h
StringInfo.o: StringInfo.cpp StringInfo.h Types.h types/SystemTypes.h
FriendSimpleInfo.o: FriendSimpleInfo.cpp FriendSimpleInfo.h Types.h
FriendDetailInfo.o: FriendDetailInfo.cpp FriendDetailInfo.h Types.h
FriendWaitInfo.o: FriendWaitInfo.cpp FriendWaitInfo.h Types.h
FriendGlobalOptionInfo.o: FriendGlobalOptionInfo.cpp
FriendIndividualOptionInfo.o: FriendIndividualOptionInfo.cpp
PacketFactoryManager.o: PacketFactoryManager.cpp Assert.h Types.h \
  Packet.h PacketFactory.h Cpackets/CGAddGearToMouse.h \
  Cpackets/CGAddInventoryToMouse.h Cpackets/CGAddMouseToGear.h \
  Cpackets/CGAddMouseToInventory.h Cpackets/CGAddMouseToQuickSlot.h \
  Cpackets/CGAddMouseToZone.h Cpackets/CGAddQuickSlotToMouse.h \
  Cpackets/CGAddZoneToMouse.h Cpackets/CGAddZoneToInventory.h \
  Cpackets/CGBloodDrain.h Cpackets/CGUnburrow.h Cpackets/CGUntransform.h \
  Cpackets/CGCastingSkill.h Cpackets/CGConnect.h \
  Cpackets/CGDissectionCorpse.h Cpackets/CGDropMoney.h \
  Cpackets/CGGetOffMotorCycle.h Cpackets/CGGlobalChat.h \
  Cpackets/CGLearnSkill.h Cpackets/CGLogout.h Cpackets/CGMakeItem.h \
  Cpackets/CGMove.h Cpackets/CGNPCAskAnswer.h Cpackets/CGNPCTalk.h \
  Cpackets/CGPickupMoney.h Cpackets/CGReady.h \
  Cpackets/CGReloadFromInventory.h Cpackets/CGReloadFromQuickSlot.h \
  Cpackets/CGRideMotorCycle.h Cpackets/CGSay.h \
  Cpackets/CGShopRequestBuy.h Cpackets/CGShopRequestList.h \
  Cpackets/CGShopRequestSell.h Cpackets/CGSkillToInventory.h \
  Cpackets/CGThrowBomb.h Gpackets/GCThrowBombOK1.h Types.h Exception.h \
  ModifyInfo.h Types.h Exception.h Packet.h PacketFactory.h \
  Gpackets/GCThrowBombOK2.h Gpackets/GCThrowBombOK3.h Packet.h \
  Cpackets/CGThrowItem.h Cpackets/CGUseBonusPoint.h \
  Cpackets/CGUsePotionFromInventory.h Cpackets/CGUsePotionFromQuickSlot.h \
  Cpackets/CGRequestRepair.h Cpackets/CGVisible.h Cpackets/CGVerifyTime.h \
  Cpackets/CGRequestNewbieItem.h Cpackets/CGWithdrawTax.h \
  Cpackets/CGTypeStringList.h Cpackets/CGUseItemFromGear.h \
  Cpackets/CLCreatePC.h bitset \
  Cpackets/CLDeletePC.h Cpackets/CLGetPCList.h Cpackets/CLLogin.h \
  Cpackets/CLLogout.h Cpackets/CLQueryPlayerID.h \
  Cpackets/CLQueryCharacterName.h Cpackets/CLRegisterPlayer.h \
  Cpackets/CLSelectPC.h Player.h Cpackets/CLVersionCheck.h \
  Cpackets/CLGetServerList.h Cpackets/CLChangeServer.h \
  Cpackets/CLReconnectLogin.h Cpackets/CLGetWorldList.h \
  Cpackets/CLSelectWorld.h Cpackets/CLSelectServer.h Gpackets/GCAddBat.h \
  Gpackets/GCAddBurrowingCreature.h Gpackets/GCAddEffect.h \
  Gpackets/GCAddEffectToTile.h Gpackets/GCAddGearToInventory.h \
  Gpackets/GCAddGearToZone.h Gpackets/GCAddInstalledMineToZone.h \
  SubItemInfo.h SocketInputStream.h SocketOutputStream.h \
  Gpackets/GCAddItemToZone.h PCItemInfo.h SubItemInfo.h Assert.h \
  Gpackets/GCAddMonster.h EffectInfo.h Gpackets/GCAddMonsterCorpse.h \
  Gpackets/GCAddMonsterFromBurrowing.h \
  Gpackets/GCAddMonsterFromTransformation.h Gpackets/GCAddNewItemToZone.h \
  Gpackets/GCAddNPC.h Gpackets/GCAddSlayer.h PCSlayerInfo3.h PCInfo.h \
  PetInfo.h types/PetTypes.h types/SystemTypes.h VSDateTime.h \
  NicknameInfo.h StoreInfo.h PCItemInfo.h
PacketIDSet.o: PacketIDSet.cpp PacketIDSet.h Packet.h Types.h
PacketValidator.o: PacketValidator.cpp PacketValidator.h PacketIDSet.h
PacketFactoryManager.o: PacketFactoryManager.cpp Assert.h Types.h \
  Packet.h PacketFactory.h Cpackets/CGAddGearToMouse.h \
  Cpackets/CGAddInventoryToMouse.h Cpackets/CGAddMouseToGear.h \
  Cpackets/CGAddMouseToInventory.h Cpackets/CGAddMouseToQuickSlot.h \
  Cpackets/CGAddMouseToZone.h Cpackets/CGAddQuickSlotToMouse.h \
  Cpackets/CGAddZoneToMouse.h Cpackets/CGAddZoneToInventory.h \
  Cpackets/CGBloodDrain.h Cpackets/CGUnburrow.h Cpackets/CGUntransform.h \
  Cpackets/CGCastingSkill.h Cpackets/CGConnect.h \
  Cpackets/CGDissectionCorpse.h Cpackets/CGDropMoney.h \
  Cpackets/CGGetOffMotorCycle.h Cpackets/CGGlobalChat.h \
  Cpackets/CGLearnSkill.h Cpackets/CGLogout.h Cpackets/CGMakeItem.h \
  Cpackets/CGMove.h Cpackets/CGNPCAskAnswer.h Cpackets/CGNPCTalk.h \
  Cpackets/CGPickupMoney.h Cpackets/CGReady.h \
  Cpackets/CGReloadFromInventory.h Cpackets/CGReloadFromQuickSlot.h \
  Cpackets/CGRideMotorCycle.h Cpackets/CGSay.h \
  Cpackets/CGShopRequestBuy.h Cpackets/CGShopRequestList.h \
  Cpackets/CGShopRequestSell.h Cpackets/CGSkillToInventory.h \
  Cpackets/CGThrowBomb.h Gpackets/GCThrowBombOK1.h Types.h Exception.h \
  ModifyInfo.h Types.h Exception.h Packet.h PacketFactory.h \
  Gpackets/GCThrowBombOK2.h Gpackets/GCThrowBombOK3.h Packet.h \
  Cpackets/CGThrowItem.h Cpackets/CGUseBonusPoint.h \
  Cpackets/CGUsePotionFromInventory.h Cpackets/CGUsePotionFromQuickSlot.h \
  Cpackets/CGRequestRepair.h Cpackets/CGVisible.h Cpackets/CGVerifyTime.h \
  Cpackets/CGRequestNewbieItem.h Cpackets/CGWithdrawTax.h \
  Cpackets/CGTypeStringList.h Cpackets/CGUseItemFromGear.h \
  Cpackets/CLCreatePC.h bitset \
  Cpackets/CLDeletePC.h Cpackets/CLGetPCList.h Cpackets/CLLogin.h \
  Cpackets/CLLogout.h Cpackets/CLQueryPlayerID.h \
  Cpackets/CLQueryCharacterName.h Cpackets/CLRegisterPlayer.h \
  Cpackets/CLSelectPC.h Player.h Cpackets/CLVersionCheck.h \
  Cpackets/CLGetServerList.h Cpackets/CLChangeServer.h \
  Cpackets/CLReconnectLogin.h Cpackets/CLGetWorldList.h \
  Cpackets/CLSelectWorld.h Cpackets/CLSelectServer.h Gpackets/GCAddBat.h \
  Gpackets/GCAddBurrowingCreature.h Gpackets/GCAddEffect.h \
  Gpackets/GCAddEffectToTile.h Gpackets/GCAddGearToInventory.h \
  Gpackets/GCAddGearToZone.h Gpackets/GCAddInstalledMineToZone.h \
  SubItemInfo.h SocketInputStream.h SocketOutputStream.h \
  Gpackets/GCAddItemToZone.h PCItemInfo.h SubItemInfo.h Assert.h \
  Gpackets/GCAddMonster.h EffectInfo.h Gpackets/GCAddMonsterCorpse.h \
  Gpackets/GCAddMonsterFromBurrowing.h \
  Gpackets/GCAddMonsterFromTransformation.h Gpackets/GCAddNewItemToZone.h \
  Gpackets/GCAddNPC.h Gpackets/GCAddSlayer.h PCSlayerInfo3.h PCInfo.h \
  PetInfo.h types/PetTypes.h types/SystemTypes.h VSDateTime.h \
  NicknameInfo.h StoreInfo.h PCItemInfo.h
PacketIDSet.o: PacketIDSet.cpp PacketIDSet.h Packet.h Types.h
PacketValidator.o: PacketValidator.cpp PacketValidator.h PacketIDSet.h
PacketFactoryManager.o: PacketFactoryManager.cpp Assert.h Types.h \
  Packet.h PacketFactory.h Cpackets/CGAddGearToMouse.h \
  Cpackets/CGAddInventoryToMouse.h Cpackets/CGAddMouseToGear.h \
  Cpackets/CGAddMouseToInventory.h Cpackets/CGAddMouseToQuickSlot.h \
  Cpackets/CGAddMouseToZone.h Cpackets/CGAddQuickSlotToMouse.h \
  Cpackets/CGAddZoneToMouse.h Cpackets/CGAddZoneToInventory.h \
  Cpackets/CGBloodDrain.h Cpackets/CGUnburrow.h Cpackets/CGUntransform.h \
  Cpackets/CGCastingSkill.h Cpackets/CGConnect.h \
  Cpackets/CGDissectionCorpse.h Cpackets/CGDropMoney.h \
  Cpackets/CGGetOffMotorCycle.h Cpackets/CGGlobalChat.h \
  Cpackets/CGLearnSkill.h Cpackets/CGLogout.h Cpackets/CGMakeItem.h \
  Cpackets/CGMove.h Cpackets/CGNPCAskAnswer.h Cpackets/CGNPCTalk.h \
  Cpackets/CGPickupMoney.h Cpackets/CGReady.h \
  Cpackets/CGReloadFromInventory.h Cpackets/CGReloadFromQuickSlot.h \
  Cpackets/CGRideMotorCycle.h Cpackets/CGSay.h \
  Cpackets/CGShopRequestBuy.h Cpackets/CGShopRequestList.h \
  Cpackets/CGShopRequestSell.h Cpackets/CGSkillToInventory.h \
  Cpackets/CGThrowBomb.h Gpackets/GCThrowBombOK1.h Types.h Exception.h \
  ModifyInfo.h Types.h Exception.h Packet.h PacketFactory.h \
  Gpackets/GCThrowBombOK2.h Gpackets/GCThrowBombOK3.h Packet.h \
  Cpackets/CGThrowItem.h Cpackets/CGUseBonusPoint.h \
  Cpackets/CGUsePotionFromInventory.h Cpackets/CGUsePotionFromQuickSlot.h \
  Cpackets/CGRequestRepair.h Cpackets/CGVisible.h Cpackets/CGVerifyTime.h \
  Cpackets/CGRequestNewbieItem.h Cpackets/CGWithdrawTax.h \
  Cpackets/CGTypeStringList.h Cpackets/CGUseItemFromGear.h \
  Cpackets/CLCreatePC.h bitset \
  Cpackets/CLDeletePC.h Cpackets/CLGetPCList.h Cpackets/CLLogin.h \
  Cpackets/CLLogout.h Cpackets/CLQueryPlayerID.h \
  Cpackets/CLQueryCharacterName.h Cpackets/CLRegisterPlayer.h \
  Cpackets/CLSelectPC.h Player.h Cpackets/CLVersionCheck.h \
  Cpackets/CLGetServerList.h Cpackets/CLChangeServer.h \
  Cpackets/CLReconnectLogin.h Cpackets/CLGetWorldList.h \
  Cpackets/CLSelectWorld.h Cpackets/CLSelectServer.h Gpackets/GCAddBat.h \
  Gpackets/GCAddBurrowingCreature.h Gpackets/GCAddEffect.h \
  Gpackets/GCAddEffectToTile.h Gpackets/GCAddGearToInventory.h \
  Gpackets/GCAddGearToZone.h Gpackets/GCAddInstalledMineToZone.h \
  SubItemInfo.h SocketInputStream.h SocketOutputStream.h \
  Gpackets/GCAddItemToZone.h PCItemInfo.h SubItemInfo.h Assert.h \
  Gpackets/GCAddMonster.h EffectInfo.h Gpackets/GCAddMonsterCorpse.h \
  Gpackets/GCAddMonsterFromBurrowing.h \
  Gpackets/GCAddMonsterFromTransformation.h Gpackets/GCAddNewItemToZone.h \
  Gpackets/GCAddNPC.h Gpackets/GCAddSlayer.h PCSlayerInfo3.h PCInfo.h \
  PetInfo.h types/PetTypes.h types/SystemTypes.h VSDateTime.h \
  NicknameInfo.h StoreInfo.h PCItemInfo.h
PacketIDSet.o: PacketIDSet.cpp PacketIDSet.h Packet.h Types.h
PacketValidator.o: PacketValidator.cpp PacketValidator.h PacketIDSet.h
PacketFactoryManager.o: PacketFactoryManager.cpp Assert.h Types.h \
  Packet.h PacketFactory.h Cpackets/CGAddGearToMouse.h \
  Cpackets/CGAddInventoryToMouse.h Cpackets/CGAddMouseToGear.h \
  Cpackets/CGAddMouseToInventory.h Cpackets/CGAddMouseToQuickSlot.h \
  Cpackets/CGAddMouseToZone.h Cpackets/CGAddQuickSlotToMouse.h \
  Cpackets/CGAddZoneToMouse.h Cpackets/CGAddZoneToInventory.h \
  Cpackets/CGBloodDrain.h Cpackets/CGUnburrow.h Cpackets/CGUntransform.h \
  Cpackets/CGCastingSkill.h Cpackets/CGConnect.h \
  Cpackets/CGDissectionCorpse.h Cpackets/CGDropMoney.h \
  Cpackets/CGGetOffMotorCycle.h Cpackets/CGGlobalChat.h \
  Cpackets/CGLearnSkill.h Cpackets/CGLogout.h Cpackets/CGMakeItem.h \
  Cpackets/CGMove.h Cpackets/CGNPCAskAnswer.h Cpackets/CGNPCTalk.h \
  Cpackets/CGPickupMoney.h Cpackets/CGReady.h \
  Cpackets/CGReloadFromInventory.h Cpackets/CGReloadFromQuickSlot.h \
  Cpackets/CGRideMotorCycle.h Cpackets/CGSay.h \
  Cpackets/CGShopRequestBuy.h Cpackets/CGShopRequestList.h \
  Cpackets/CGShopRequestSell.h Cpackets/CGSkillToInventory.h \
  Cpackets/CGThrowBomb.h Gpackets/GCThrowBombOK1.h Types.h Exception.h \
  ModifyInfo.h Types.h Exception.h Packet.h PacketFactory.h \
  Gpackets/GCThrowBombOK2.h Gpackets/GCThrowBombOK3.h Packet.h \
  Cpackets/CGThrowItem.h Cpackets/CGUseBonusPoint.h \
  Cpackets/CGUsePotionFromInventory.h Cpackets/CGUsePotionFromQuickSlot.h \
  Cpackets/CGRequestRepair.h Cpackets/CGVisible.h Cpackets/CGVerifyTime.h \
  Cpackets/CGRequestNewbieItem.h Cpackets/CGWithdrawTax.h \
  Cpackets/CGTypeStringList.h Cpackets/CGUseItemFromGear.h \
  Cpackets/CLCreatePC.h bitset \
  Cpackets/CLDeletePC.h Cpackets/CLGetPCList.h Cpackets/CLLogin.h \
  Cpackets/CLLogout.h Cpackets/CLQueryPlayerID.h \
  Cpackets/CLQueryCharacterName.h Cpackets/CLRegisterPlayer.h \
  Cpackets/CLSelectPC.h Player.h Cpackets/CLVersionCheck.h \
  Cpackets/CLGetServerList.h Cpackets/CLChangeServer.h \
  Cpackets/CLReconnectLogin.h Cpackets/CLGetWorldList.h \
  Cpackets/CLSelectWorld.h Cpackets/CLSelectServer.h Gpackets/GCAddBat.h \
  Gpackets/GCAddBurrowingCreature.h Gpackets/GCAddEffect.h \
  Gpackets/GCAddEffectToTile.h Gpackets/GCAddGearToInventory.h \
  Gpackets/GCAddGearToZone.h Gpackets/GCAddInstalledMineToZone.h \
  SubItemInfo.h SocketInputStream.h SocketOutputStream.h \
  Gpackets/GCAddItemToZone.h PCItemInfo.h SubItemInfo.h Assert.h \
  Gpackets/GCAddMonster.h EffectInfo.h Gpackets/GCAddMonsterCorpse.h \
  Gpackets/GCAddMonsterFromBurrowing.h \
  Gpackets/GCAddMonsterFromTransformation.h Gpackets/GCAddNewItemToZone.h \
  Gpackets/GCAddNPC.h Gpackets/GCAddSlayer.h PCSlayerInfo3.h PCInfo.h \
  PetInfo.h types/PetTypes.h types/SystemTypes.h VSDateTime.h \
  NicknameInfo.h StoreInfo.h PCItemInfo.h
PacketIDSet.o: PacketIDSet.cpp PacketIDSet.h Packet.h Types.h
PacketValidator.o: PacketValidator.cpp PacketValidator.h PacketIDSet.h
