//////////////////////////////////////////////////////////////////////////////
// FileName 	: Zone.cpp
// WrittenBy	:
// Description	:
//////////////////////////////////////////////////////////////////////////////

#include "Zone.h"

#include <stdio.h>
#include <string.h>
#include "Assert.h"
#include "LogClient.h"

#include "ZoneGroup.h"
#include "ZoneInfo.h"
#include "ZoneInfoManager.h"
#include "ZonePlayerManager.h"
#include "PCManager.h"
#include "NPCManager.h"
#include "MonsterManager.h"
#include "MasterLairInfoManager.h"
#include "MasterLairManager.h"
#include "MikllizzLairManager.h"
#include "EventSurvivalZoneManager.h"
#include "WarScheduler.h"
#include "WarSystem.h"
#include "War.h"
#include "QuestManager.h"
#include "VisionInfo.h"

//#include "EventMonsterManager.h"

#include "EffectManager.h"
#include "EffectSchedule.h"
#include "NPCInfo.h"
#include "WeatherManager.h"
#include "Creature.h"
#include "Item.h"
#include "ItemInfo.h"
#include "DarkLightInfo.h"
#include "DB.h"
#include "Slayer.h"
#include "Vampire.h"
#include "Ousters.h"
#include "Monster.h"
#include "NPC.h"
#include "Player.h"
#include "Properties.h"
#include "ZoneUtil.h"
#include "PacketUtil.h"
#include "Party.h"
#include "TradeManager.h"
#include "ParkingCenter.h"
#include "Relic.h"
#include "ItemFactoryManager.h"
#include "CombatInfoManager.h"
#include "PaySystem.h"
#include "GamePlayer.h"
#include "VariableManager.h"
#include "CastleInfoManager.h"
#include "RelicUtil.h"
#include "HolyLandManager.h"
#include "BloodBibleBonusManager.h"
#include "ShrineInfoManager.h"
#include "TimeManager.h"
#include "PKZoneInfoManager.h"
#include "StringPool.h"
#include "FlagSet.h"
#include "PCFinder.h"
#include "DefaultOptionSetInfo.h"
#include "LevelWarZoneInfoManager.h"
#include "SweeperBonusManager.h"
#include "BroadcastFilter.h"

#include "ctf/FlagManager.h"
#include "RegenZoneManager.h"

#include <fstream>
#include <math.h>

#include "EffectDarkness.h"
#include "EffectVampirePortal.h"
#include "SlayerCorpse.h"
#include "VampireCorpse.h"
#include "OustersCorpse.h"
#include "MonsterCorpse.h"
#include "EffectLoaderManager.h"
#include "EffectDecayCorpse.h"
#include "EffectDecayItem.h"
//#include "EffectRevealer.h"
#include "EffectObservingEye.h"
#include "EffectGnomesWhisper.h"
#include "EffectDecayMotorcycle.h"
#include "EffectCallMotorcycle.h"
#include "EffectAddItem.h"
#include "EffectDeleteItem.h"
#include "EffectTransportItem.h"
#include "EffectSanctuary.h"
#include "EffectRelicTable.h"
#include "EffectHasSlayerRelic.h"
#include "EffectHasVampireRelic.h"
#include "EffectVampireRelic.h"
#include "EffectSlayerRelic.h"
#include "EffectHasBloodBible.h"
#include "EffectShrineGuard.h"
#include "EffectShrineHoly.h"
#include "EffectShrineShield.h"
#include "EffectAddItemToCorpse.h"
#include "EffectTransportItemToCorpse.h"
//#include "EffectDropBloodBible.h"
#include "EffectHasCastleSymbol.h"
#include "EffectPKZoneRegen.h"
#include "EffectContinualGroundAttack.h"

#include "EventTransport.h"

#include "Gpackets/GCAddBurrowingCreature.h"
#include "Gpackets/GCAddVampireFromTransformation.h"
#include "Gpackets/GCAddMonsterFromTransformation.h"
#include "Gpackets/GCUntransformOK.h"
#include "Gpackets/GCUntransformFail.h"
#include "Gpackets/GCAddVampireFromBurrowing.h"
#include "Gpackets/GCAddMonsterFromBurrowing.h"
#include "Gpackets/GCAddWolf.h"
#include "Gpackets/GCAddBat.h"
#include "Gpackets/GCAddSlayerCorpse.h"
#include "Gpackets/GCAddVampireCorpse.h"
#include "Gpackets/GCAddOustersCorpse.h"
#include "Gpackets/GCAddMonsterCorpse.h"
#include "Gpackets/GCAddEffectToTile.h"
#include "Gpackets/GCAddVampirePortal.h"
#include "Gpackets/GCDeleteEffectFromTile.h"
#include "Gpackets/GCMineExplosionOK1.h"
#include "Gpackets/GCMineExplosionOK2.h"
#include "Gpackets/GCAddInstalledMineToZone.h"
#include "Gpackets/GCModifyInformation.h"
#include "Gpackets/GCSystemMessage.h"

#include "Gpackets/GCFastMove.h"
#include "Gpackets/GCMove.h"
#include "Gpackets/GCMoveOK.h"
#include "Gpackets/GCMoveError.h"
#include "Gpackets/GCAddMonster.h"
#include "Gpackets/GCAddNewItemToZone.h"
#include "Gpackets/GCDropItemToZone.h"
#include "Gpackets/GCAddNPC.h"
#include "Gpackets/GCAddSlayer.h"
#include "Gpackets/GCAddVampire.h"
#include "Gpackets/GCAddOusters.h"
#include "Gpackets/GCDeleteObject.h"
#include "Gpackets/GCSetPosition.h"
#include "Gpackets/GCUnburrowOK.h"
#include "Gpackets/GCUnburrowFail.h"
#include "Gpackets/GCRemoveEffect.h"
#include "Gpackets/GCAddEffect.h"
#include "Gpackets/GCKnockBack.h"
#include "Gpackets/GCNoticeEvent.h"
#include "Gpackets/GCNPCInfo.h"
#include "Gpackets/GCHolyLandBonusInfo.h"
#include "Gpackets/GCSweeperBonusInfo.h"
#include "Gpackets/GCRegenZoneStatus.h"
#include "Gpackets/GCUnionOfferList.h"
#include "Gpackets/GCMyStoreInfo.h"
//#include "Gpackets/CGItemNameInfoList.h"
#include "Gpackets/GCGetOffMotorCycle.h"

#include "item/VampirePortalItem.h"
#include "item/Motorcycle.h"
#include "Profile.h"
#include "ResurrectLocationManager.h"
#include "LevelWarManager.h"
#include "NicknameBook.h"
#include "GQuestManager.h"

#include "EffectCastingTrap.h"

#include "Gpackets/GGCommand.h"
#include "GameServerInfoManager.h"
#include "LoginServerManager.h"
#include "SiegeManager.h"
#include "SkillUtil.h"
#include "GDRLairManager.h"
#include "Store.h"
// 2007 06 24
#include "HellGardenTowerManager.h"

#ifdef __MENEGROTH_DOUNGEON_SYSTEM__
	#include "MenegrothDoungeonZoneManager.h"
#endif

#include "GuildUnion.h"
#include "GuildManager.h"
#include "DynamicZone.h"
#include "DynamicZoneManager.h"

#include "ViewAbility.h"
#include "Viewable.h"
#ifdef __CONTRIBUTION_SYSTEM__
#include "LevelWarManager.h"
#include "ItemInfoManager.h"
#include "Gpackets/GCCreateItem.h"
#endif

#include "SkillHandlerManager.h"
#include "Gpackets/GCSendNewWarInfo.h"

#if defined(__THAILAND_SERVER__) || defined(__CHINA_SERVER__)
// Server CrashEgg Pattern values
// add by inthesky 2004 07 26
const int MAX_EGGSTEP = 7;      // ÂïŸîŸßÇÒ Æ÷ÁöŒÇ Œö
const int EGG_ZONE = 1311;      // ŸÆ¿ìœºÅÍÁî ž¶À»

int g_EggTableComplete = 0;     // œºÅÜŽÜ°è

int g_EggTable[MAX_EGGSTEP][3] = {

    { 115,  68, 0 },
    { 112,  72, 0 },
    { 110,  78, 0 },
    { 110,  85, 0 },
    { 115,  97, 0 },
    { 120,  72, 0 },
    { 114,  83, 0 }
};
#endif


// by sigi.  2002.12.30
//#define __PROFILE_BROADCAST__

#ifdef __PROFILE_BROADCAST__
	#define __BEGIN_PROFILE_ZONE(name)	beginProfileEx(name);
	#define __END_PROFILE_ZONE(name)	endProfileEx(name);
#else
	#define __BEGIN_PROFILE_ZONE(name)	((void)0);
	#define __END_PROFILE_ZONE(name)	((void)0);
#endif

//#define __FULL_PROFILE__

#ifndef __FULL_PROFILE__
#undef beginProfileEx
#define beginProfileEx(name) ((void)0)
#undef endProfileEx
#define endProfileEx(name) ((void)0)
#endif

// ž¶œºÅÍ ·¹Ÿî¿¡Œ­ œÃÃŒ/ŸÆÀÌÅÛÀÌ ¹ÙŽÚ¿¡Œ­ »ç¶óÁöŽÂ œÃ°£
const Turn_t DELAY_MASTER_LAIR_DECAY_CORPSE 		= 200;	// 20ÃÊ
const Turn_t DELAY_MASTER_LAIR_DECAY_ITEM   		= 400;	// 40ÃÊ
const Turn_t DELAY_MASTER_LAIR_DECAY_MASTER_CORPSE 	= 50;	// 5ÃÊ


int g_FastMoveSearchX[8][4] =
{
	{ 0, 1, 1, 1 },     // LEFT
	{ 0, 1, 0, 1 },   // LEFTDOWN
	{ 0, 0, -1, 1 },    // DOWN
	{ 0, -1, 0, -1 },   // RIGHTDOWN
	{ 0, -1, -1, -1 },  // RIGHT
	{ 0, -1, 0, -1 },   // RIGHTUP
	{ 0, 0, -1, 1 },    // UP
	{ 0, 1, 0, 1 },     // LEFTUP
};

int g_FastMoveSearchY[8][4] =
{
	{ 0, 0, -1, 1 },    // LEFT
	{ 0, -1, -1, 0 },   // LEFTDOWN
	{ 0, -1, -1, -1 },  // DOWN
	{ 0, -1, -1, 0 },   // RIGHTDOWN
	{ 0, 0, -1, 1 },    // RIGHT
	{ 0, 1, 1, 0 },     // RIGHTUP
	{ 0, 1, 1, 1 },     // UP
	{ 0, 1, 1, 0 },     // LEFTUP
};

void
strlwr(char* str)
{
	while (*str!='\0')
	{
		*str = tolower( *str );

		str ++;
	}
}

//////////////////////////////////////////////////////////////////////////////
// ÀÏ¹ÝÀûÀÎ žóœºÅÍµéÀÌ ÀûÀž·Î ÀÎœÄÇÏŽÀ³Ä ž¶ŽÀ³Ä ÇÏŽÂ ÇÔŒö
//////////////////////////////////////////////////////////////////////////////
bool isPotentialEnemy(Monster* pMonster, Creature* pCreature)
{
	Assert(pCreature != NULL);

	if ( pMonster->getOwnerObjectID() == pCreature->getObjectID() ) return false;

	if ( pMonster->getOwnerObjectID() != 0 )
	{
		Creature* pOwner = pMonster->getZone()->getCreature( pMonster->getOwnerObjectID() );
		if ( pOwner != NULL && pOwner->getCreatureClass() == pCreature->getCreatureClass() && canAttack( pOwner, pCreature ) )
		{
//			cout << __PRETTY_FUNCTION__ << pCreature->getName() << "is same race as owner" << pOwner->getName() << endl;
			return false;
		}

		if ( GDRLairManager::Instance().isGDRLairZone(pMonster->getZoneID()) && pCreature->isPC() ) return false;
	}

	if ( SiegeManager::Instance().isSiegeZone(pMonster->getZoneID()) )
	{
/*		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_ATTACKER_5 ) ) return true;
		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_ATTACKER_4 ) ) return true;
		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_ATTACKER_3 ) ) return true;
		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_ATTACKER_2 ) ) return true;
		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_ATTACKER_1 ) ) return true;

		return false;*/

		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_DEFENDER ) || pCreature->isFlag( Effect::EFFECT_CLASS_SIEGE_REINFORCE ) )
			return false;
	}

	// ÇöÀç·ÎŒ­ŽÂ œœ·¹ÀÌŸî³ª ŸÆ¿ìœºÅÍœºŽÂ ¹«Á¶°Ç ÀûÀÌŽÙ. 
	if (pCreature->isSlayer()) return true;

	if (pCreature->isOusters())
	{
		Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);

		if ( (pOusters->getLevel() + 10) <= pMonster->getLevel() ) return true;
		if ( pOusters->getLevel() > 10 ) return true;
	}
	else if (pCreature->isVampire())
	{
		Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);

		// žóœºÅÍÀÇ ·¹º§ÀÌ ¹ìÆÄÀÌŸîÀÇ ·¹º§ºžŽÙ 10·¹º§ ÀÌ»ó ³ôÀ» °æ¿ì,
		// ÀûÀž·Î ÀÎœÄÇÑŽÙ.
		if ((pVampire->getLevel() + 10) <= pMonster->getLevel())
		{
			return true;
		}

		// 10·¹º§ ÀÌ»óÀÎ ¹ìÆÄÀÌŸîŽÂ ÀûÀÌŽÙ.
		if (pVampire->getLevel() > 10)
		{
			return true;
		}
	}
	else if (pCreature->isMonster())
	{
		Monster* pOtherMonster = dynamic_cast<Monster*>(pCreature);

		return pMonster->isFlag(Effect::EFFECT_CLASS_HALLUCINATION) || pMonster->getClanType()!=pOtherMonster->getClanType();
	}

	return false;
}

//////////////////////////////////////////////////////////////////////////////
// STL find_if ŸË°íž®ÁòÀ» ÀÌ¿ëÇÏ±â À§ÇÑ ºñ±³ Å¬·¡œº
//////////////////////////////////////////////////////////////////////////////
class isSameCreature 
{
public:
	isSameCreature(Creature* pCreature) : m_Creature(pCreature) {}

	bool operator () (Creature* pCreature) throw ()
	{
		return pCreature->getName() == m_Creature->getName();
	}
	
private :
	Creature* m_Creature;
};

list<Packet*> * getRelicEffectPacket( MonsterCorpse* pMonsterCorpse, Effect::EffectClass EClass, list<Packet*> * pPackets )
{
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );

		if ( pEffect == NULL ) cout << (int)EClass << endl;

		Assert(pEffect!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID( pEffect->getSendEffectClass() );
		pPacket->setDuration( pEffect->getRemainDuration() );

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	return pPackets;
}


//////////////////////////////////////////////////////////////////////////////
// sendRelicEffect( MonsterCorpse* )
//////////////////////////////////////////////////////////////////////////////
// pMonsterCorpse¿¡ ºÙÀº EffectžŠ pPlayer¿¡°Ô ºž³œŽÙ.
//////////////////////////////////////////////////////////////////////////////
list<Packet*> *
createRelicEffect( MonsterCorpse* pMonsterCorpse )
{
	list<Packet*>* pPackets = NULL;

	if (pMonsterCorpse->isFlag(Effect::EFFECT_CLASS_SLAYER_RELIC))
	{
		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID(Effect::EFFECT_CLASS_SLAYER_RELIC);
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	if (pMonsterCorpse->isFlag(Effect::EFFECT_CLASS_VAMPIRE_RELIC))
	{
		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID(Effect::EFFECT_CLASS_VAMPIRE_RELIC);
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	Effect::EffectClass EClass = Effect::EFFECT_CLASS_SHRINE_GUARD;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		EffectShrineGuard* pEffectShrineGuard = dynamic_cast<EffectShrineGuard*>(pEffect);
		Assert(pEffectShrineGuard!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID(EClass + pEffectShrineGuard->getShrineID());
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	EClass = Effect::EFFECT_CLASS_SHRINE_HOLY;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		EffectShrineHoly* pEffectShrineHoly = dynamic_cast<EffectShrineHoly*>(pEffect);
		Assert(pEffectShrineHoly!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID(EClass + pEffectShrineHoly->getShrineID());
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	EClass = Effect::EFFECT_CLASS_SHRINE_SHIELD;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		EffectShrineShield* pEffectShrineShield = dynamic_cast<EffectShrineShield*>(pEffect);
		Assert(pEffectShrineShield!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID(EClass);
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	EClass = Effect::EFFECT_CLASS_HAS_BLOOD_BIBLE;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		EffectHasBloodBible* pEffectHasBloodBible = dynamic_cast<EffectHasBloodBible*>(pEffect);
		Assert(pEffectHasBloodBible!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID( pEffectHasBloodBible->getSendEffectClass() );
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	EClass = Effect::EFFECT_CLASS_HAS_CASTLE_SYMBOL;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		EffectHasCastleSymbol* pEffectHasCastleSymbol = dynamic_cast<EffectHasCastleSymbol*>(pEffect);
		Assert(pEffectHasCastleSymbol!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID( pEffectHasCastleSymbol->getSendEffectClass() );
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	EClass = Effect::EFFECT_CLASS_FLAG_INSERT;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID( pEffect->getSendEffectClass() );
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	EClass = Effect::EFFECT_CLASS_KEEP_SWEEPER;
	if (pMonsterCorpse->isFlag(EClass))
	{
		Effect* pEffect = pMonsterCorpse->getEffectManager().findEffect( EClass );
		Assert(pEffect!=NULL);

		GCAddEffect* pPacket = new GCAddEffect;
		pPacket->setObjectID( pMonsterCorpse->getObjectID() );
		pPacket->setEffectID( pEffect->getSendEffectClass() );
		pPacket->setDuration(65000);

		if (pPackets==NULL) pPackets = new list<Packet*>;
		pPackets->push_back( pPacket );
	}

	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_SLAYER_REGEN_ZONE, pPackets );
//	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_VAMPIRE_REGEN_ZONE, pPackets );
//	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_OUSTERS_REGEN_ZONE, pPackets );
//	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_DEFAULT_REGEN_ZONE, pPackets );
	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_SLAYER_TRYING_1, pPackets );
	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_VAMPIRE_TRYING_1, pPackets );
	pPackets = getRelicEffectPacket( pMonsterCorpse, Effect::EFFECT_CLASS_OUSTERS_TRYING_1, pPackets );

	return pPackets;
}

//////////////////////////////////////////////////////////////////////////////
// sendRelicEffect( MonsterCorpse* )
//////////////////////////////////////////////////////////////////////////////
// pMonsterCorpse¿¡ ºÙÀº EffectžŠ pPlayer¿¡°Ô ºž³œŽÙ.
//////////////////////////////////////////////////////////////////////////////
void
sendRelicEffect( MonsterCorpse* pMonsterCorpse, Player* pPlayer )
{
	list<Packet*>* pPackets = createRelicEffect( pMonsterCorpse );

	if (pPackets!=NULL)
	{
		list<Packet*>::iterator itr = pPackets->begin();
		for (; itr!=pPackets->end(); itr++)
		{
			Packet* pPacket = *itr;
			pPlayer->sendPacket( pPacket );

			SAFE_DELETE(pPacket);
		}
		SAFE_DELETE(pPackets);
	}
}

//////////////////////////////////////////////////////////////////////////////
// sendRelicEffect( MonsterCorpse* )
//////////////////////////////////////////////////////////////////////////////
// pMonsterCorpse¿¡ ºÙÀº EffectžŠ (x,y)¿¡ »Ñž°ŽÙ.
//////////////////////////////////////////////////////////////////////////////
void
sendRelicEffect( MonsterCorpse* pMonsterCorpse, Zone* pZone, ZoneCoord_t x, ZoneCoord_t y)
{
	list<Packet*>* pPackets = createRelicEffect( pMonsterCorpse );

	if (pPackets!=NULL)
	{
		list<Packet*>::iterator itr = pPackets->begin();
		for (; itr!=pPackets->end(); itr++)
		{
			Packet* pPacket = *itr;
			pZone->broadcastPacket(x, y, pPacket);

			SAFE_DELETE(pPacket);
		}
		SAFE_DELETE(pPackets);
	}
}

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
Zone::Zone(ZoneID_t zoneID)
	throw ()
{
	m_Mutex.setName("Zone");
	m_MutexEffect.setName("ZoneEffect");
	m_MutexBroadcast.setName("ZoneBroadcast");

	m_BroadcaseQueue.clear();

	m_ZoneID                   = zoneID;
	m_pZoneGroup               = NULL;
	m_Width                    = 0;
	m_Height                   = 0;
	m_pTiles                   = NULL;
	m_NPCCount                 = 0;
	m_MonsterCount             = 0;
	m_pPCManager           	   = new PCManager();
	m_pNPCManager          	   = new NPCManager();
	m_pMonsterManager      	   = new MonsterManager(this);
	m_pMasterLairManager   	   = NULL;
	m_pMikllizzLairManager    	= NULL;
	// 2007 06 23
	m_pHellGardenTowerManager	= NULL;
#ifdef __MENEGROTH_DOUNGEON_SYSTEM__
	m_pMenegrothDoungeonZoneManager = NULL;
#endif
	m_pEventSurvivalZoneManager	= NULL;
	m_pWarScheduler    		    = NULL;
	m_pLevelWarManager		    = NULL;

//	m_pEventMonsterManager    = new EventMonsterManager(this);

	m_pWeatherManager         = new WeatherManager(this);
	m_pEffectManager          = new EffectManager();
	m_pLockedEffectManager    = new EffectManager();
	m_pVampirePortalManager   = new EffectManager();
	m_pEffectScheduleManager  = new EffectScheduleManager();
	m_pLocalPartyManager      = new LocalPartyManager();
	m_pPartyInviteInfoManager = new PartyInviteInfoManager();
	m_pTradeManager           = new TradeManager;

	m_bPayPlay = false;
//	m_bPremiumZone = false;
	m_PremiumZoneType = 0;		//1223 wlzzi - ÇÁž®¹ÌŸö Áž ÇýÅÃ º¹±ž.
	m_bPKZone = false;
	m_bNoPortalZone = false;
	m_bMasterLair = false;
	m_bMikllizzLair = false;
	// 2007 06 23
	m_bHellGardenTower = false;
	m_bSurvivalZone = false;
	m_bCastle = false;
	m_bHolyLand = false;
	m_bHasRelicTable	= false;

	getCurrentTime( m_LoadValueStartTime );

	m_LoadValue = 0;

	m_bTimeStop = false;

	getCurrentTime( m_UpdateTimebandTime );

	m_pDynamicZone = NULL;
	m_iEntranceCount = 0;

}

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
Zone::Zone(ZoneID_t zoneID, ZoneCoord_t width, ZoneCoord_t height)
	throw ()
{
	__BEGIN_TRY

	Assert(false);
	/*
	m_Mutex.setName("Zone");
	m_MutexEffect.setName("ZoneEffect");

	m_ZoneID     = zoneID;
	m_pZoneGroup = NULL;
	m_Width      = width;
	m_Height     = height;

	getCurrentTime( m_LoadValueStartTime );

	m_pTiles     = NULL;

	Assert(m_ZoneID > 0);

	m_pTiles = new Tile* [ m_Width ];
	for (uint i = 0 ; i < m_Width ; i++) m_pTiles[i] = new Tile [m_Height];

	m_ppLevel = new (ZoneLevel_t*)[ m_Width ];
	for (uint i = 0; i < m_Width ; i++) m_ppLevel[i] = new ZoneLevel_t[m_Height];

	m_pPCManager              = new PCManager();
	m_pNPCManager             = new NPCManager();
	m_pMonsterManager         = new MonsterManager(this);
	m_pMasterLairManager         = NULL;
	m_pWarScheduler         = NULL;

	m_pEventMonsterManager    = new EventMonsterManager(this);

	m_pWeatherManager         = new WeatherManager(this);
	m_pEffectManager          = new EffectManager();
	m_pLockedEffectManager    = new EffectManager();
	m_pVampirePortalManager   = new EffectManager();
	m_pEffectScheduleManager  = new EffectScheduleManager();
	m_pLocalPartyManager      = new LocalPartyManager();
	m_pPartyInviteInfoManager = new PartyInviteInfoManager();
	m_pTradeManager           = new TradeManager;
	m_pDynamicZone = NULL;
	*/

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
Zone::~Zone ()
	throw ()
{
	__BEGIN_TRY

//	SAFE_DELETE(m_pEventMonsterManager);

	SAFE_DELETE(m_pWeatherManager);
	SAFE_DELETE(m_pEffectManager);
	SAFE_DELETE(m_pLockedEffectManager);
	SAFE_DELETE(m_pVampirePortalManager);
	SAFE_DELETE(m_pEffectScheduleManager);
	SAFE_DELETE(m_pLocalPartyManager);
	SAFE_DELETE(m_pPartyInviteInfoManager);

	SAFE_DELETE(m_pMasterLairManager);
	SAFE_DELETE(m_pMikllizzLairManager);
	// 2007 06 23
	SAFE_DELETE(m_pHellGardenTowerManager);
#ifdef __MENEGROTH_DOUNGEON_SYSTEM__
	SAFE_DELETE(m_pMenegrothDoungeonZoneManager);
#endif

	SAFE_DELETE(m_pEventSurvivalZoneManager);
	SAFE_DELETE(m_pWarScheduler);

	SAFE_DELETE(m_pPCManager);
	SAFE_DELETE(m_pNPCManager);
	SAFE_DELETE(m_pMonsterManager);
	
	if (m_pTiles != NULL) 
	{
		for (uint i=0 ; i<m_Width; i++) SAFE_DELETE_ARRAY(m_pTiles[i]);
		SAFE_DELETE_ARRAY(m_pTiles);
	}	

	if (m_ppLevel != NULL) 
	{
		for (uint i=0; i<m_Width; i++) SAFE_DELETE_ARRAY(m_ppLevel[i]);
		SAFE_DELETE_ARRAY(m_ppLevel);
	}	

	if (m_pSectors != NULL) 
	{
		for (int i=0; i<m_SectorWidth; i++) SAFE_DELETE_ARRAY(m_pSectors[i]);
		SAFE_DELETE_ARRAY(m_pSectors);
	}	

	g_pZoneInfoManager->deleteZoneInfo(getZoneID());

	if ( isDynamicZone() )
	{
		DynamicZoneGroup *pDynamicZoneGroup = NULL;

		pDynamicZoneGroup = getDynamicZone()->getDynamicZoneGroup();
		if ( pDynamicZoneGroup != NULL )
		{
			pDynamicZoneGroup->deleteDynamicZone(getZoneID());
		}
	}

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// initialize zone
//////////////////////////////////////////////////////////////////////////////
void Zone::init ()
	throw(Error)
{
	__BEGIN_TRY

#ifdef __USE_ENCRYPTER__
	int serverID = g_pConfig->getPropertyInt( "ServerID" );

	//m_EncryptCode = (uchar)( ( ( m_ZoneID >> 8 ) ^ m_ZoneID ) ^ ( ( serverID + 1 ) << 4 ) );
	if ( !isDynamicZone() ) 
	{
		m_EncryptCode = EncryptCode( m_ZoneID, serverID );
	}
	else
	{
		m_EncryptCode = EncryptCode( m_pDynamicZone->getTemplateZoneID(), serverID );
	}
#endif

	load();

	m_pWeatherManager->init();

	DarkLightInfo* pDIInfo = NULL;

	switch (m_ZoneType)
	{
		case ZONE_NORMAL_FIELD:
			pDIInfo = g_pDarkLightInfoManager->getCurrentDarkLightInfo( this );
			m_DarkLevel  = pDIInfo->getDarkLevel();
			m_LightLevel = pDIInfo->getLightLevel();
			break;
		case ZONE_NORMAL_DUNGEON:
		case ZONE_PC_VAMPIRE_LAIR:
		case ZONE_NPC_VAMPIRE_LAIR:
			m_DarkLevel = 15;
			m_LightLevel = 6;
			break;
		case ZONE_SLAYER_GUILD:
		case ZONE_RESERVED_SLAYER_GUILD:
		case ZONE_NPC_HOME:
		case ZONE_NPC_SHOP:
		case ZONE_CASTLE:
		case ZONE_RANDOM_MAP:
			m_DarkLevel  = 0;
			m_LightLevel = 14;
			break;
		default:
			pDIInfo = g_pDarkLightInfoManager->getCurrentDarkLightInfo( this );
			m_DarkLevel  = pDIInfo->getDarkLevel();
			m_LightLevel = pDIInfo->getLightLevel();
			break;
	}

	switch ( m_ZoneID )
	{
		case 1131:
		case 1132:
		case 1133:
		case 1134:
			{
				m_pLevelWarManager = new LevelWarManager( m_ZoneID-1130, this );
				m_pLevelWarManager->init();
				break;
			}

		case 1500:
			{
			}
			break;
		default:
			break;
	}

	m_bCastleZone = g_pCastleInfoManager->isCastleZone(m_ZoneID);
	
	if ( m_pDynamicZone != NULL )
	{
		m_pDynamicZone->init();
	}
	
	m_pMonsterManager->ArrangeMonsterList();
	m_pMonsterManager->ArrangeEventMonsterList();

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// Áž ÆÄÀÏ¿¡Œ­ Áž Á€ºžžŠ ÀÐŸîŒ­ ·ÎµùÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::load(bool bOutput)
	throw(Error)
{
	__BEGIN_TRY
	__BEGIN_DEBUG
try {

	DWORD  versionLen;
	WORD   zoneID;
	WORD   zoneGroupID;
	DWORD  zonenameLen;
	BYTE   zoneType;
	BYTE   zoneLevel;
	DWORD  descLen;
	char*  pDesc = NULL;
	char*   version = new char [128];
	char*   zonename = new char [128];
	char* 	lwrFilename = new char[256];

	ZoneInfo* pZoneInfo = g_pZoneInfoManager->getZoneInfo(m_ZoneID);

	Assert(pZoneInfo!=NULL);

	setPayPlay( pZoneInfo->isPayPlay() );
//1222 - wlzzi ÇÁž®¹ÌŸö Áž ÇýÅÃ // º¯ŒöÅžÀÔ ŒöÁ€
//	setPremiumZone( pZoneInfo->isPremiumZone() );
	setPremiumZoneType( pZoneInfo->getPremiumZoneType() );
	
	setPKZone( pZoneInfo->isPKZone() );
	setNoPortalZone( pZoneInfo->isNoPortalZone() );
	setMasterLair( pZoneInfo->isMasterLair() );
	setMikllizzLair( pZoneInfo->isMikllizzLair() );
	setSurvivalZone( pZoneInfo->isSurvivalZone() );
	setHolyLand( pZoneInfo->isHolyLand() );
	// 2007 06 23
	setHellGardenTower( pZoneInfo->isHellGardenTower() );

	// Holy Land ÀÏ °æ¿ì HolyLandManager ¿¡ Ãß°¡
	if ( isHolyLand() )
	{
		g_pHolyLandManager->addHolyLand( this );
	}

	if (g_pCastleInfoManager->getCastleInfo(m_ZoneID)!=NULL)
	{
		setCastle( true );
	}
	else
	{
		setCastle( false );
	}

	//filelog("zoneInfo.txt", "[%d] %d %d", (int)m_ZoneID, (int)isPayPlay(), (int)isPremiumZone());

	// SMP Á€ºž ÆÄÀÏÀ» ¿¬ŽÙ.
	string SMPFilename = g_pConfig->getProperty("HomePath") + "/data/" + pZoneInfo->getSMPFilename();
	strcpy(lwrFilename, SMPFilename.c_str());
	strlwr( lwrFilename );
		
	if(access(lwrFilename, F_OK))
	{
	    StringStream msg;
	    msg << "file does not exist : " << lwrFilename; 
		throw Error(msg.toString());
	}

	ifstream SMP(lwrFilename, ios::in | ios::binary);
	if (!SMP)
	{
		StringStream msg;
		msg << lwrFilename << " not exist or cannot open it";
		cerr << msg.toString() << endl;
		throw FileNotExistException(msg.toString());
	}

    // read zone version
	SMP.read((char*)&versionLen,szDWORD);
	SMP.read(version,versionLen);
	version[versionLen] = 0;
	
	// read zone id
	SMP.read((char*)&zoneID,szWORD);
	
	// read zone group id (no use)
	SMP.read((char*)&zoneGroupID,szWORD);
	
	// read zone name
	SMP.read((char*)&zonenameLen,szDWORD);
	if (zonenameLen > 0)
	{
		SMP.read(zonename,zonenameLen);
		zonename[zonenameLen] = 0;
	}

    // read zone type & level 
	SMP.read((char*)&zoneType,szBYTE);
	SMP.read((char*)&zoneLevel,szBYTE);

	// read zone description
	SMP.read((char*)&descLen,szDWORD);
	if (descLen > 0)
	{
		pDesc = new char[descLen+1];
		SMP.read(pDesc,descLen);
		pDesc[descLen] = 0;
	
		SAFE_DELETE_ARRAY(pDesc);	// add '_ARRAY' moved to here.. by sigi 2002.5.2
	}

	// read zone width & height
	SMP.read((char*)&m_Width, szWORD);
	SMP.read((char*)&m_Height ,szWORD);

	Assert(m_Width <= maxZoneWidth);
	Assert(m_Height <= maxZoneHeight);

	// ÅžÀÏÀ» 2Â÷¿ø¹è¿­·Î žžµéŸî žÞžðž®žŠ ÇÒŽçÇÑŽÙ.
	m_pTiles = new Tile* [ m_Width ];
	for (uint i = 0 ; i < m_Width ; i++) 
	{
		m_pTiles[i] = new Tile [m_Height];
	}

	// ŒœÅÍžŠ 2Â÷¿ø ¹è¿­·Î žžµéŸî žÞžðž®žŠ ÇÒŽçÇÑŽÙ.
	m_SectorWidth = (int)ceil((float)m_Width/(float)SECTOR_SIZE);
	m_SectorHeight = (int)ceil((float)m_Height/(float)SECTOR_SIZE);
	m_pSectors = new Sector*[m_SectorWidth];
	for (int x=0; x<m_SectorWidth; x++)
	{
		m_pSectors[x] = new Sector[m_SectorHeight];
	}

	// °¢°¢ÀÇ ÅžÀÏ¿¡ŽÙ°¡ ŒœÅÍ Æ÷ÀÎÅÍžŠ ŒŒÆÃÇÑŽÙ.
	for (int x=0; x<m_Width; x++)
	{
		for (int y=0; y<m_Height; y++)
		{
			int sx = x/SECTOR_SIZE;
			int sy = y/SECTOR_SIZE;

			Assert(sx < m_SectorWidth && sy < m_SectorHeight);

			m_pTiles[x][y].setSector(&m_pSectors[sx][sy]);
		}
	}

	// ŒœÅÍ³¢ž® ¿¬°áÀ» ÇÑŽÙ.
	VSRect srect(0, 0, m_SectorWidth-1, m_SectorHeight-1);
	for (int x=0; x<m_SectorWidth; x++)
	{
		for (int y=0; y<m_SectorHeight; y++)
		{
			for (uint d=0; d<9; d++)
			{
				int sectorx = x + dirMoveMask[d].x;
				int sectory = y + dirMoveMask[d].y;

				if (srect.ptInRect(sectorx, sectory))
				{
					m_pSectors[x][y].setNearbySector(d, &m_pSectors[sectorx][sectory]);
				}
			}
		}
	}

	// MonsterAIžŠ À§ÇØ ÁžÀÇ ¿µ¿ªÀ» ±žºÐÁöŸî³õÀº »ç°¢ÇüÀ» »ýŒºÇÑŽÙ.
	m_OuterRect.set(0, 0, m_Width-1, m_Height-1);
	if (m_Width > 64 && m_Height > 64)
	{
		m_InnerRect.set(15, 15, m_Width-15, m_Height-15);
		m_CoreRect.set(25, 25, m_Width-25, m_Height-25);
	}
	else
	{
		m_InnerRect = m_CoreRect = m_OuterRect;
	}

	char str[80];
	char str2[80];

	for (ZoneCoord_t y=0; y<m_Height; y++)
	{
		for (ZoneCoord_t x=0; x<m_Width; x++)
		{
			BYTE flag = 0;
			SMP.read((char*)&flag, szBYTE);

			// ŒøŒ­Žë·Î ÁöÇÏ, Áö»ó, °øÁß ºí·Ï
			if (flag & 0x01) m_pTiles[x][y].setBlocked(Creature::MOVE_MODE_BURROWING);
			if (flag & 0x02) m_pTiles[x][y].setBlocked(Creature::MOVE_MODE_WALKING);
			if (flag & 0x04) m_pTiles[x][y].setBlocked(Creature::MOVE_MODE_FLYING);

			// ŸÆ¹«°Íµµ ŸøŽÂ °æ¿ì..
			// ž÷ »ýŒºÀ» À§ÇÑ ÁÂÇ¥Á€ºžžŠ žžµéŸîµÐŽÙ.
			if (flag==0 && m_InnerRect.ptInRect( x, y ))
			{
				m_MonsterRegenPositions.push_back( BPOINT( (BYTE)x, (BYTE)y ) );
			}

			// ž¶œºÅÍ ·¹ŸîÀÎ °æ¿ì: blockÀÌ ÇÏ³ª¶óµµ ŸÈ µÈ °÷À» Ã£ŽÂŽÙ.
			if ((flag & 0x07)!=0x07 && (isMasterLair() || m_ZoneID == 3002))
			{
				m_EmptyTilePositions.push_back( BPOINT( (BYTE)x, (BYTE)y ) );
			}

			if ( m_ZoneID == 1127 && 
				(
					( x == 31 && y == 81 ) ||
					( x == 31 && y == 82 ) ||
					( x == 32 && y == 80 ) ||
					( x == 32 && y == 81 ) ||
					( x == 33 && y == 80 )
				))
			{
				// ŸÆÀÌŒŸ4F ÀÌµ¿À» À§ÇÑ Æ÷Å» Œ³Á€
				ScriptPortal* pScriptPortal;

				string strDungeonID = "IcenDungeon";
				
				pScriptPortal = new ScriptPortal();
				pScriptPortal->setDungeonID(strDungeonID);
				pScriptPortal->setDungeonIndex(0);
				
				getObjectRegistry().registerObject(pScriptPortal);
				m_pTiles[x][y].addPortal(pScriptPortal);
			}
			
			if ( m_ZoneID == 41 && 
				(
					( x == 150 && y == 121 ) ||
					( x == 149 && y == 121 )
				))
			{
				// ŸÆÀÌŒŸ4F ÀÌµ¿À» À§ÇÑ Æ÷Å» Œ³Á€
				ScriptPortal* pScriptPortal;

				string strDungeonID = "ruper";
				
				pScriptPortal = new ScriptPortal();
				pScriptPortal->setDungeonID(strDungeonID);
				pScriptPortal->setDungeonIndex(0);
				
				getObjectRegistry().registerObject(pScriptPortal);
				m_pTiles[x][y].addPortal(pScriptPortal);
			}
			if ( m_ZoneID == 6051 && 
				(
					( x == 151 && y == 124 ) ||
					( x == 152 && y == 125 )||
					( x == 153 && y == 126 )||
					( x == 153 && y == 127 )
				))
			{
				// ŸÆÀÌŒŸ4F ÀÌµ¿À» À§ÇÑ Æ÷Å» Œ³Á€
				ScriptPortal* pScriptPortal;

				string strDungeonID = "degula";
				
				pScriptPortal = new ScriptPortal();
				pScriptPortal->setDungeonID(strDungeonID);
				pScriptPortal->setDungeonIndex(0);
				
				getObjectRegistry().registerObject(pScriptPortal);
				m_pTiles[x][y].addPortal(pScriptPortal);
			}
				
			// Æ÷Å» Á€ºž
			if (flag & 0x80)
			{
				BYTE	type;
				ZoneID_t targetZoneID;
				BYTE     targetX, targetY;
				SMP.read((char*)&type, szBYTE);

				PortalType_t portalType = PORTAL_NORMAL;

				bool bAddPortal = true;

				if (type == PORTAL_NORMAL)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_NORMAL);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					if (bOutput)
					{
						cout << "Normal(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_SLAYER)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_SLAYER);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					portalType = PORTAL_SLAYER;

					if (bOutput)
					{
						cout << "Slayer(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_VAMPIRE)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_VAMPIRE);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					portalType = PORTAL_VAMPIRE;

					if (bOutput)
					{
						cout << "Vampire(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_MULTI_TARGET)
				{
					BYTE size;
					SMP.read((char*)&size, szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					MultiPortal* pMultiPortal = new MultiPortal();

					for(int i = 0; i < size; i++) 
					{
						SMP.read((char*)&targetZoneID, szZoneID);
						SMP.read((char*)&targetX,      szBYTE);
						SMP.read((char*)&targetY,      szBYTE);

						pMultiPortal->setObjectType(PORTAL_SLAYER);

						// Åž°Ù ÀÎÆ÷žŠ ±žŒºÇÑŽÙ.
						PortalTargetInfo* pPortalTargetInfo = new PortalTargetInfo();
						pPortalTargetInfo->setZoneID(targetZoneID);
						pPortalTargetInfo->setX(targetX);
						pPortalTargetInfo->setY(targetY);
						pMultiPortal->setPortalTargetInfo(pPortalTargetInfo);
					}

					getObjectRegistry().registerObject(pMultiPortal);
					m_pTiles[x][y].addPortal(pMultiPortal);

					portalType = PORTAL_SLAYER;

					if (bOutput)
					{
						cout << "Multi(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if ( type == PORTAL_GUILD )
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					GuildPortal* pGuildPortal = new GuildPortal();
					pGuildPortal->setObjectType( PORTAL_GUILD );
					pGuildPortal->setZoneID( targetZoneID );
					pGuildPortal->setX( targetX );
					pGuildPortal->setY( targetY );

					getObjectRegistry().registerObject(pGuildPortal);
					m_pTiles[x][y].addPortal(pGuildPortal);

					if (bOutput)
					{
						cout << "Guild(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}

				}
				else if ( type == PORTAL_BATTLE )
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_NORMAL);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					if (bOutput)
					{
						cout << "Battle(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_OUSTERS)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_OUSTERS);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					portalType = PORTAL_OUSTERS;

					if (bOutput)
					{
						cout << "Ousters(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else
				{
					bAddPortal = false;
				}
					
				// Æ÷Å»ÀÌ Ãß°¡µÈ °æ¿ì¿¡
				// žñÀûÁö ÁžÀÌ À¯·áÁžÀÌ¶óžé 
				// TriggeredPortalÀ» Œ³Á€ÇØŸß ÇÑŽÙ.
				if (bAddPortal)
				{
					ZoneInfo* pTargetZoneInfo = NULL;
					try {
						pTargetZoneInfo = g_pZoneInfoManager->getZoneInfo(targetZoneID);
					} catch (NoSuchElementException& t) {
						throw Error("±×·± ÁžÀÌ ŸøŽÙ³×");
					}

					Assert(pTargetZoneInfo!=NULL);

					// ±âÁžÀÇ PortalÀ» Áö¿ï±î?
					bool bDeleteOldPortal = false;

					if ( ( pTargetZoneInfo->isPayPlay() && !pZoneInfo->isPayPlay() || !g_pVariableManager->getVariable(OPEN_PAYZONE) )
						|| pTargetZoneInfo->isMasterLair()
						|| pTargetZoneInfo->isMikllizzLair()
						|| ( pTargetZoneInfo->isCastle() && !g_pCastleInfoManager->isCastleZone(targetZoneID, m_ZoneID))
						|| ( pTargetZoneInfo->isHolyLand() && !pZoneInfo->isHolyLand() )
						|| (isCastle() && g_pCastleInfoManager->isCastleZone( m_ZoneID, pTargetZoneInfo->getZoneID() ) )
						// 2007 06 23
						|| pTargetZoneInfo->isHellGardenTower()
						)
					{
						bDeleteOldPortal = true;
					}

					Tile& rTile = m_pTiles[x][y];
					
					// ±âÁžÀÇ PortalÀ» Áö¿ìŽÂ °æ¿ì
					if (bDeleteOldPortal)
					{
						// ±âÁž¿¡ ÀÖŽø portalÀ» ÁŠ°ÅÇÑŽÙ.
						if (rTile.hasPortal())
						{
							Portal* pOldPortal = rTile.getPortal();
							rTile.deletePortal();

							delete pOldPortal;
						}
					}

					// Æ÷Å»À» »ýŒºÇÏ°í, µî·ÏÇÑŽÙ.

					//----------------------------------------
					// ž¶œºÅÍ ·¹ŸîÀÎ °æ¿ì
					// by sigi. 2002.9.2
					//----------------------------------------
					if (pTargetZoneInfo->isMasterLair())
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterMasterLair\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                        g_pStringPool->c_str( STRID_CANNOT_ENTER ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );

                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : Áö±ÝÀº µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);

						//cout << "[" << (int)pTargetZoneInfo->getZoneID() << "] is MasterLair"
						//	 << endl;
					}
					else if ( pTargetZoneInfo->isMikllizzLair() )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterMikllizzLair\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                        g_pStringPool->c_str( STRID_CANNOT_ENTER ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );

                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : Áö±ÝÀº µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);
					}
					// 2007 06 23
					else if ( pTargetZoneInfo->isHellGardenTower() )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						pPortal->setObjectType(portalType);

						TriggerManager& tm  = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterHellGardenTower\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );

                        pTrigger->setCounterActions( str2 );

						tm.addTrigger(pTrigger);
						
						rTile.addPortal(pPortal);
					}
					//----------------------------------------
					// ŸÆŽãÀÇ ŒºÁö·Î µéŸî°¥·Á°í ÇÒ ¶§
					//----------------------------------------
					else if ( pTargetZoneInfo->isHolyLand() 
								&& !pZoneInfo->isHolyLand() )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterHolyLand\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                        g_pStringPool->c_str( STRID_CANNOT_ENTER_DURING_RACE_WAR ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER_DURING_RACE_WAR );


                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : ÁŸÁ·ÀüÀï Áß¿¡ŽÂ œÅÃ»À» ÇÏÁö ŸÊŸÒÀžžé µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);

						//cout << "[" << (int)pTargetZoneInfo->getZoneID() << "] is MasterLair"
						//	 << endl;
					}
					//----------------------------------------
					// Œº ¹Û¿¡Œ­ Œº ŸÈÀž·Î µéŸî°¡ŽÂ °æ¿ì
					// isCastleZone Àº Œº ŸÈ¿¡ Æ÷ÇÔµÇŽÂ ÁžµéÀÎÁö ÃŒÅ©ÇÑŽÙ.
					// (Œº ŽøÀüµµ Œº ŸÈÀÌŽÙ)
					// by bezz, Sequoia 2003. 1.20.
					//----------------------------------------
					else if (pTargetZoneInfo->isCastle() 
								&& !g_pCastleInfoManager->isCastleZone(targetZoneID, m_ZoneID))
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterCastle\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                        g_pStringPool->c_str( STRID_CANNOT_ENTER ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );

                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : µéŸî°¡œÇ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);

						//cout << "[" << (int)pTargetZoneInfo->getZoneID() << "] is MasterLair"
						//	 << endl;
					}
					//----------------------------------------
					// Œº ÁöÇÏ ŽøÁ¯Àž·Î µéŸî°¡ŽÂ ÀÔ±ž
					// by Sequoia
					//----------------------------------------
					else if (isCastle()
							&& g_pCastleInfoManager->isCastleZone( m_ZoneID, pTargetZoneInfo->getZoneID() ) )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.
						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterCastleDungeon\n\t CastleZoneID : %d\n\t", m_ZoneID);
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                        g_pStringPool->c_str( STRID_CANNOT_ENTER_NOT_OWNER_GUILD ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER_NOT_OWNER_GUILD );

                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : Œº ÁÖÀÎÀÎ ±æµå¿øÀÌ ŸÆŽÏžé µéŸî°¡œÇ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						rTile.addPortal(pPortal);
					}
					//----------------------------------------
					// À¯·á ÁžÀÎ °æ¿ì
					//----------------------------------------
					else if (pTargetZoneInfo->isPayPlay() && !pZoneInfo->isPayPlay() || !g_pVariableManager->getVariable(OPEN_PAYZONE) )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");
						pTrigger->setConditions("ConditionType : CanEnterPayZone\n\t");
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

						// by sigi. 2002.10.30
						if (g_pConfig->getPropertyInt("IsNetMarble")==0)
						{
//                            sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                            g_pStringPool->c_str( STRID_CANNOT_ENTER_PAY_ZONE ) );
                            sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER_PAY_ZONE );

                            pTrigger->setCounterActions( str2 );

//							pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : À¯·áÁžÀÌ¶óŒ­ µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");
						}
						else
						{
//                            sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
 //                                           g_pStringPool->c_str( STRID_CANNOT_ENTER ) );
                            sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );

                            pTrigger->setCounterActions( str2 );

//							pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : Áö±ÝÀº °¥ Œö ŸøœÀŽÏŽÙ.");
						}

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);
					}
				}
			} //if (flag & 0x80)
		} // for 
	} // for

	SMP.close();

	///*
	if (m_MonsterRegenPositions.size()==0)
	{
		printf("MonsterRegenPosition not exist: Width = %d, Height = %d\n", (int)m_Width, (int)m_Height);

		//Assert(m_MonsterRegenPositions.size()!=0);

		ZoneCoord_t outerMinX = m_Width/7;
		ZoneCoord_t outerMinY = m_Height/7;
		ZoneCoord_t outerMaxX = m_Width-outerMinX;
		ZoneCoord_t outerMaxY = m_Width-outerMinY;

		for (ZoneCoord_t y=outerMinY; y<outerMaxY; y++)
		{
			for (ZoneCoord_t x=outerMinX; x<outerMaxX; x++)
			{
				Tile& rTile = m_pTiles[x][y];

				if (!rTile.hasPortal() 
					&& !rTile.isGroundBlocked()
					&& !rTile.isAirBlocked()
					&& !rTile.isUndergroundBlocked())
				{
					m_MonsterRegenPositions.push_back( BPOINT( (BYTE)x, (BYTE)y ) );
				}
			}
		}

		Assert(m_MonsterRegenPositions.size()!=0);
	}

	if ( isDynamicZone() )
	{
		cout << "MonsterRegenPositions(" << m_ZoneID << "," << m_MonsterRegenPositions.size() << ")" << endl;
	}

	if ((isMasterLair() || m_ZoneID == 3002) && m_EmptyTilePositions.size()==0)
	{
		printf("MasterLair has No EmptyTilePosition\n");
		Assert(m_EmptyTilePositions.size()!=0);
	}
	//*/

	// Zone Á€ºžžŠ ŒŒÆÃÇÑŽÙ.
	m_ZoneType  = pZoneInfo->getZoneType();
	m_ZoneLevel = pZoneInfo->getZoneLevel();

	// žÞžðž® ÇÒŽçÇØÁÖ°í...
	m_ppLevel = new ZoneLevel_t* [ m_Width ];
	for (uint i = 0; i < m_Width; i++)
		m_ppLevel[i] = new ZoneLevel_t[m_Height];

	// Áž ·¹º§À» µðÆúÆ® °ªÀž·Î ÃÊ±âÈ­œÃÅ²ŽÙ.
	for (ZoneCoord_t x = 0; x < m_Width; x++)
		for (ZoneCoord_t y = 0; y < m_Height; y++)
			m_ppLevel[x][y] = m_ZoneLevel;

	// SSI Á€ºž ÆÄÀÏÀ» ¿¬ŽÙ.
	string SSIFilename = g_pConfig->getProperty("HomePath") + "/data/" + pZoneInfo->getSSIFilename();
	strcpy(lwrFilename, SSIFilename.c_str());
	strlwr( lwrFilename );

	if(access(lwrFilename, F_OK))
	{
		StringStream msg;
		msg << "file does not exist : " <<  lwrFilename; 
		throw Error(msg.toString());
	}

	ifstream SSI(lwrFilename, ios::in | ios::binary );
	if (!SSI)
	{
		StringStream msg;
		msg <<  lwrFilename << " not exist or cannot open it";
		throw FileNotExistException(msg.toString());
	}

	int size = 0;
	SSI.read((char*)&size, szint);

	BYTE left, top, right, bottom, level;
	for (int i=0; i<size; i++)
	{
		SSI.read((char*)&level, szBYTE);
		SSI.read((char*)&left, szBYTE);
		SSI.read((char*)&top, szBYTE);
		SSI.read((char*)&right, szBYTE);
		SSI.read((char*)&bottom, szBYTE);

		if (bOutput)
		{
			cout << "LEVEL:" << (int)level << ",(" << (int)left << "," << (int)top << "," << (int)right << "," << (int)bottom << ")" << endl;
		}

		Assert(left <= right);
		Assert(top  <= bottom);

		for (int bx=left; bx<=right; bx++)
			for (int by=top; by<=bottom; by++)
				m_ppLevel[bx][by] = level;
	}

	SSI.close();

	// Æ®ž®°Åµå Æ÷Å»À» ·ÎµåÇÑŽÙ.
	loadTriggeredPortal();

	// žóœºÅÍ ·ÎµåÇÏ°í....
	m_pMonsterManager->load();


//#ifdef __XMAS_EVENT_CODE__
//	printf("Begin Event Monster Loading\n");
//	m_pEventMonsterManager->load();
//	printf("Event Monster Loading Completed\n");
//#endif

	// ž¶œºÅÍ ·¹ŸîÀÎ °æ¿ì
	// by sigi. 2002.9.2
	if (pZoneInfo->isMasterLair())
	{
		SAFE_DELETE(m_pMasterLairManager);
		m_pMasterLairManager = new MasterLairManager(this);
	}

	// ¹ÌÅ¬ž®Áî ·¹ŸîÀÎ °æ¿ì
	if ( pZoneInfo->isMikllizzLair() )
	{
		SAFE_DELETE(m_pMikllizzLairManager);
		m_pMikllizzLairManager = new MikllizzLairManager(this);
	}

	// Çï°¡µç Åž¿öÀÎ °æ¿ì 2007 06 23
	if ( pZoneInfo->isHellGardenTower() )
	{
		SAFE_DELETE(m_pHellGardenTowerManager);
		m_pHellGardenTowerManager = new HellGardenTowerManager(this);
		// Çï°¡µç Åž¿öÀÌžé HellGardenTowerMonsterList Å×ÀÌºí¿¡Œ­ °¡Á®¿ÂŽÙ.
//		m_pHellGardenTowerManager->MonsterListLoad();

	}

#ifdef __MENEGROTH_DOUNGEON_SYSTEM__
	if ( pZoneInfo->isMenegrothDoungeonZone() )
	{
		SAFE_DELETE(m_pMenegrothDoungeonZoneManager);
		m_pMenegrothDoungeonZoneManager = new MenegrothDoungeonZoneManager(this);
	}
#endif

	if ( pZoneInfo->isSurvivalZone() )
	{
		SAFE_DELETE(m_pEventSurvivalZoneManager);
		m_pEventSurvivalZoneManager = new EventSurvivalZoneManager(this);
	}

	// ŒºÀÎ °æ¿ì
	// by sigi. 2003.1.24
	if (isCastle())
	{
		SAFE_DELETE(m_pWarScheduler);
		m_pWarScheduler = new WarScheduler(this);
		m_pWarScheduler->load();

		printf("[%d] Castle : WarScheduler->load\n", (int)getZoneID());
	}

	// ŸÆÀÌÅÛ ·ÎµåÇÑŽÙ.
	loadItem();

//	if (isCastle())
//	{
//		CastleInfo* pCastleInfo = g_pCastleInfoManager->getCastleInfo( m_ZoneID );
//		m_pNPCManager->load( m_ZoneID, pCastleInfo->getRace() );
//	}
//	else
//	{
	// NPC žŠ ·ÎµùÇÑŽÙ.
	m_pNPCManager->load( m_ZoneID );
//	}

	loadEffect();

	// °ÔœÃÆÇÀ» ·ÎµåÇÑŽÙ.
	loadBulletinBoard( this );

	// œºÇÁ¶óÀÌÆ® °¹ŒöžŠ ÃÊ±âÈ­ÇÑŽÙ.
	initSpriteCount();

	SAFE_DELETE(version);
	SAFE_DELETE(zonename);
	SAFE_DELETE(lwrFilename);

/*	if ( m_ZoneID == 1410 )
	{
		EffectCastingIcicleTrap* pEffect = new EffectCastingIcicleTrap( Effect::EFFECT_CLASS_ICICLE_DROP, this );
		registerObject( pEffect );
		
		pEffect->setStartXY( 116, 66 );
		pEffect->setLength( 48 );
		pEffect->setTick( 5 );
		pEffect->setUnit( 5 );
		pEffect->setDir( 7 );

		pEffect->setNextTime(0);
		pEffect->setDeadline(600);
		addEffect( pEffect );
	}*/

} catch ( Throwable& t )
{ cout << t.toString() << endl; Assert(false);}


	__END_DEBUG
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// Áž ÆÄÀÏ¿¡Œ­ Áž Á€ºžžŠ ÀÐŸîŒ­ ·ÎµùÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::reload(bool bOutput)
	throw(Error)
{
	__BEGIN_TRY
	__BEGIN_DEBUG
try {

	DWORD  versionLen;
	char   version[128];
	WORD   zoneID;
	WORD   zoneGroupID;
	DWORD  zonenameLen;
	char   zonename[128];
	BYTE   zoneType;
	BYTE   zoneLevel;
	DWORD  descLen;
	char*  pDesc = NULL;
	char   lwrFilename[256];

	ZoneInfo* pZoneInfo = g_pZoneInfoManager->getZoneInfo(m_ZoneID);

	Assert(pZoneInfo!=NULL);

	setPayPlay( pZoneInfo->isPayPlay() );
	setPremiumZoneType( pZoneInfo->isPremiumZone() );	//1223 wlzzi ÇÁž®¹ÌŸö Áž ÇýÅÃ.. (ÇÔŒöžé º¯°æ)
	setPKZone( pZoneInfo->isPKZone() );
	setNoPortalZone( pZoneInfo->isNoPortalZone() );
	setMasterLair( pZoneInfo->isMasterLair() );
	setMikllizzLair( pZoneInfo->isMikllizzLair() );
	setSurvivalZone( pZoneInfo->isSurvivalZone() );
	// 2007 06 23
	setHellGardenTower( pZoneInfo->isHellGardenTower() );

	//filelog("zoneInfo.txt", "[%d] %d %d", (int)m_ZoneID, (int)isPayPlay(), (int)isPremiumZone());

	// SMP Á€ºž ÆÄÀÏÀ» ¿¬ŽÙ.
	string SMPFilename = g_pConfig->getProperty("HomePath") + "/data/" + pZoneInfo->getSMPFilename();

	strcpy(lwrFilename, SMPFilename.c_str());
	strlwr( lwrFilename );

	if(access(lwrFilename, F_OK))
	{
		StringStream msg;
		msg << "file does not exist : " << lwrFilename; 
		throw Error(msg.toString());
	}

	ifstream SMP(lwrFilename, ios::in | ios::binary );
	if (!SMP)
	{
		StringStream msg;
		msg << lwrFilename << " not exist or cannot open it";
		cerr << msg.toString() << endl;
		throw FileNotExistException(msg.toString());
	}

    // read zone version
	SMP.read((char*)&versionLen,szDWORD);
	SMP.read(version,versionLen);
	version[versionLen] = 0;
	
	// read zone id
	SMP.read((char*)&zoneID,szWORD);
	
	// read zone group id (no use)
	SMP.read((char*)&zoneGroupID,szWORD);
	
	// read zone name
	SMP.read((char*)&zonenameLen,szDWORD);
	if (zonenameLen > 0)
	{
		SMP.read(zonename,zonenameLen);
		zonename[zonenameLen] = 0;
	}

    // read zone type & level 
	SMP.read((char*)&zoneType,szBYTE);
	SMP.read((char*)&zoneLevel,szBYTE);

	// read zone description
	SMP.read((char*)&descLen,szDWORD);
	if (descLen > 0)
	{
		pDesc = new char[descLen+1];
		SMP.read(pDesc,descLen);
		pDesc[descLen] = 0;
	
		SAFE_DELETE_ARRAY(pDesc);	// add '_ARRAY' moved to here.. by sigi 2002.5.2
	}

	// read zone width & height
	SMP.read((char*)&m_Width, szWORD);
	SMP.read((char*)&m_Height ,szWORD);

	Assert(m_Width <= maxZoneWidth);
	Assert(m_Height <= maxZoneHeight);

	uint i, x;


	if (m_pSectors==NULL)
	{
		// ŒœÅÍžŠ 2Â÷¿ø ¹è¿­·Î žžµéŸî žÞžðž®žŠ ÇÒŽçÇÑŽÙ.
		m_SectorWidth = (int)ceil((float)m_Width/(float)SECTOR_SIZE);
		m_SectorHeight = (int)ceil((float)m_Height/(float)SECTOR_SIZE);
		m_pSectors = new Sector*[m_SectorWidth];
		for (x=0; (int)x<m_SectorWidth; x++)
		{
			m_pSectors[x] = new Sector[m_SectorHeight];
		}

		// ŒœÅÍ³¢ž® ¿¬°áÀ» ÇÑŽÙ.
		VSRect srect(0, 0, m_SectorWidth-1, m_SectorHeight-1);
		for (int x=0; x<m_SectorWidth; x++)
		{
			for (int y=0; y<m_SectorHeight; y++)
			{
				for (uint d=0; d<9; d++)
				{
					int sectorx = x + dirMoveMask[d].x;
					int sectory = y + dirMoveMask[d].y;

					if (srect.ptInRect(sectorx, sectory))
					{
						m_pSectors[x][y].setNearbySector(d, &m_pSectors[sectorx][sectory]);
					}
				}
			}
		}

	}

	// m_pTiles °¡ ÀÌ¹Ì ŸøŽÙžé...
	if (m_pTiles==NULL)
	{
		// ÅžÀÏÀ» 2Â÷¿ø¹è¿­·Î žžµéŸî žÞžðž®žŠ ÇÒŽçÇÑŽÙ.
		m_pTiles = new Tile* [ m_Width ];
		for (i = 0 ; i < m_Width ; i++) 
		{
			m_pTiles[i] = new Tile [m_Height];
		}

		// °¢°¢ÀÇ ÅžÀÏ¿¡ŽÙ°¡ ŒœÅÍ Æ÷ÀÎÅÍžŠ ŒŒÆÃÇÑŽÙ.
		for (int x=0; x<m_Width; x++)
		{
			for (int y=0; y<m_Height; y++)
			{
				int sx = x/SECTOR_SIZE;
				int sy = y/SECTOR_SIZE;

				Assert(sx < m_SectorWidth && sy < m_SectorHeight);

				m_pTiles[x][y].setSector(&m_pSectors[sx][sy]);
			}
		}

	}

	// MonsterAIžŠ À§ÇØ ÁžÀÇ ¿µ¿ªÀ» ±žºÐÁöŸî³õÀº »ç°¢ÇüÀ» »ýŒºÇÑŽÙ.
	m_OuterRect.set(0, 0, m_Width-1, m_Height-1);
	if (m_Width > 64 && m_Height > 64)
	{
		m_InnerRect.set(15, 15, m_Width-15, m_Height-15);
		m_CoreRect.set(25, 25, m_Width-25, m_Height-25);
	}
	else
	{
		m_InnerRect = m_CoreRect = m_OuterRect;
	}


	char str[80];
	char str2[80];

	// ŽÙœÃ~
	m_MonsterRegenPositions.clear();
	m_EmptyTilePositions.clear();

	for (ZoneCoord_t y=0; y<m_Height; y++)
	{
		for (ZoneCoord_t x=0; x<m_Width; x++)
		{
			BYTE flag = 0;
			SMP.read((char*)&flag, szBYTE);

			// ŒøŒ­Žë·Î ÁöÇÏ, Áö»ó, °øÁß ºí·Ï
			if (flag & 0x01) m_pTiles[x][y].setBlocked(Creature::MOVE_MODE_BURROWING);
			if (flag & 0x02) m_pTiles[x][y].setBlocked(Creature::MOVE_MODE_WALKING);
			if (flag & 0x04) m_pTiles[x][y].setBlocked(Creature::MOVE_MODE_FLYING);

			// ŸÆ¹«°Íµµ ŸøŽÂ °æ¿ì..
			// ž÷ »ýŒºÀ» À§ÇÑ ÁÂÇ¥Á€ºžžŠ žžµéŸîµÐŽÙ.
			if (flag==0 && m_InnerRect.ptInRect( x, y ))
			{
				m_MonsterRegenPositions.push_back( BPOINT( (BYTE)x, (BYTE)y ) );
			}

			// ž¶œºÅÍ ·¹ŸîÀÎ °æ¿ì: blockÀÌ ÇÏ³ª¶óµµ ŸÈ µÈ °÷À» Ã£ŽÂŽÙ.
			if ((flag & 0x07)!=0x07 && (isMasterLair() || m_ZoneID == 3002) )
			{
				m_EmptyTilePositions.push_back( BPOINT( (BYTE)x, (BYTE)y ) );
			}

			// Æ÷Å» Á€ºž
			if (flag & 0x80)
			{
				BYTE	type;
				ZoneID_t targetZoneID;
				BYTE     targetX, targetY;
				SMP.read((char*)&type, szBYTE);

				PortalType_t portalType = PORTAL_NORMAL;

				bool bAddPortal = true;

				// ÀÌ¹Ì Æ÷Å»ÀÌ ÀÖŽÙžé ±âÁžÀÇ Æ÷Å»À» Áö¿öÁØŽÙ.
				if (m_pTiles[x][y].hasPortal())
				{
					Portal* pPortal = m_pTiles[x][y].getPortal();
					SAFE_DELETE(pPortal);
					m_pTiles[x][y].deletePortal();
				}

				if (type == PORTAL_NORMAL)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_NORMAL);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					if (bOutput)
					{
						cout << "Normal(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_SLAYER)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_SLAYER);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					portalType = PORTAL_SLAYER;

					if (bOutput)
					{
						cout << "Slayer(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_VAMPIRE)
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_VAMPIRE);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					portalType = PORTAL_VAMPIRE;

					if (bOutput)
					{
						cout << "Vampire(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if (type == PORTAL_MULTI_TARGET)
				{
					BYTE size;
					SMP.read((char*)&size, szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					MultiPortal* pMultiPortal = new MultiPortal();

					for(int i = 0; i < size; i++) 
					{
						SMP.read((char*)&targetZoneID, szZoneID);
						SMP.read((char*)&targetX,      szBYTE);
						SMP.read((char*)&targetY,      szBYTE);

						pMultiPortal->setObjectType(PORTAL_SLAYER);

						// Åž°Ù ÀÎÆ÷žŠ ±žŒºÇÑŽÙ.
						PortalTargetInfo* pPortalTargetInfo = new PortalTargetInfo();
						pPortalTargetInfo->setZoneID(targetZoneID);
						pPortalTargetInfo->setX(targetX);
						pPortalTargetInfo->setY(targetY);
						pMultiPortal->setPortalTargetInfo(pPortalTargetInfo);
					}

					getObjectRegistry().registerObject(pMultiPortal);
					m_pTiles[x][y].addPortal(pMultiPortal);

					portalType = PORTAL_SLAYER;

					if (bOutput)
					{
						cout << "Multi(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else if ( type == PORTAL_GUILD )
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					GuildPortal* pGuildPortal = new GuildPortal();
					pGuildPortal->setObjectType( PORTAL_GUILD );
					pGuildPortal->setZoneID( targetZoneID );
					pGuildPortal->setX( targetX );
					pGuildPortal->setY( targetY );

					getObjectRegistry().registerObject(pGuildPortal);
					m_pTiles[x][y].addPortal(pGuildPortal);

					if (bOutput)
					{
						cout << "Guild(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}

				}
				else if ( type == PORTAL_BATTLE )
				{
					SMP.read((char*)&targetZoneID, szZoneID);
					SMP.read((char*)&targetX,      szBYTE);
					SMP.read((char*)&targetY,      szBYTE);

					// Æ÷Å»À» »ýŒºÇØ ÁØŽÙ.
					NormalPortal* pNormalPortal = new NormalPortal();
					pNormalPortal->setObjectType(PORTAL_NORMAL);
					pNormalPortal->setZoneID(targetZoneID);
					pNormalPortal->setX(targetX);
					pNormalPortal->setY(targetY);

					getObjectRegistry().registerObject(pNormalPortal);
					m_pTiles[x][y].addPortal(pNormalPortal);

					if (bOutput)
					{
						cout << "Slayer(" << (int)x << "," << (int)y << "," << (int)targetZoneID << "," << (int)targetX << "," << (int)targetY << ")" << endl;
					}
				}
				else
				{
					bAddPortal = false;
				}

				// Æ÷Å»ÀÌ Ãß°¡µÈ °æ¿ì¿¡
				// žñÀûÁö ÁžÀÌ À¯·áÁžÀÌ¶óžé 
				// TriggeredPortalÀ» Œ³Á€ÇØŸß ÇÑŽÙ.
				if (bAddPortal)
				{
					ZoneInfo* pTargetZoneInfo = NULL;
					try {
						pTargetZoneInfo = g_pZoneInfoManager->getZoneInfo(targetZoneID);
					} catch (NoSuchElementException& t) {
						throw Error("±×·± ÁžÀÌ ŸøŽÙ³×");
					}

					Assert(pTargetZoneInfo!=NULL);

					// ±âÁžÀÇ PortalÀ» Áö¿ï±î?
					bool bDeleteOldPortal = false;

					if ( ( pTargetZoneInfo->isPayPlay() && !pZoneInfo->isPayPlay() )
						|| pTargetZoneInfo->isMasterLair()
						|| pTargetZoneInfo->isMikllizzLair()
						|| ( pTargetZoneInfo->isCastle() && !g_pCastleInfoManager->isCastleZone(targetZoneID, m_ZoneID))
						|| ( pTargetZoneInfo->isHolyLand() && !pZoneInfo->isHolyLand() )
						|| (isCastle() && g_pCastleInfoManager->isCastleZone( m_ZoneID, pTargetZoneInfo->getZoneID() ) )
					   )
					{
						bDeleteOldPortal = true;
					}

/*					if (( pTargetZoneInfo->isPayPlay() && !pZoneInfo->isPayPlay() )
						|| pTargetZoneInfo->isMasterLair())
					{
						bDeleteOldPortal = true;
					}*/

					Tile& rTile = m_pTiles[x][y];
					
					// ±âÁžÀÇ PortalÀ» Áö¿ìŽÂ °æ¿ì
					if (bDeleteOldPortal)
					{
						// ±âÁž¿¡ ÀÖŽø portalÀ» ÁŠ°ÅÇÑŽÙ.
						if (rTile.hasPortal())
						{
							Portal* pOldPortal = rTile.getPortal();
							rTile.deletePortal();

							delete pOldPortal;
						}
					}

					// Æ÷Å»À» »ýŒºÇÏ°í, µî·ÏÇÑŽÙ.

					//----------------------------------------
					// ž¶œºÅÍ ·¹ŸîÀÎ °æ¿ì
					// by sigi. 2002.9.2
					//----------------------------------------
					if (pTargetZoneInfo->isMasterLair())
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterMasterLair\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
 //                                       g_pStringPool->c_str( STRID_CANNOT_ENTER ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );
                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : Áö±ÝÀº µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);

						//cout << "[" << (int)pTargetZoneInfo->getZoneID() << "] is MasterLair"
						//	 << endl;
					}
					else if ( pTargetZoneInfo->isMikllizzLair() )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");

						sprintf(str, "ConditionType : EnterMikllizzLair\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
 //                                       g_pStringPool->c_str( STRID_CANNOT_ENTER ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );
                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : Áö±ÝÀº µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);

						//cout << "[" << (int)pTargetZoneInfo->getZoneID() << "] is MasterLair"
						//	 << endl;
					}
					// 2007 06 23
					else if ( pTargetZoneInfo->isHellGardenTower() )
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						pPortal->setObjectType(portalType);

						TriggerManager& tm  = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );

						pTrigger->setTriggerType("QUEST");

						/*
						sprintf(str, "ConditionType : EnterHellGardenTower\n\t TargetZoneID : %d\n\t", (int)pTargetZoneInfo->getZoneID());
						pTrigger->setConditions( str );
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);
						*/

						sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER );

						pTrigger->setCounterActions( str2 );

						tm.addTrigger(pTrigger);

						rTile.addPortal(pPortal);
					}

					//----------------------------------------
					// À¯·áÁžÀž·Î µéŸî°¡ŽÂ °æ¿ì
					//----------------------------------------
					else if (pTargetZoneInfo->isPayPlay() && !pZoneInfo->isPayPlay())
					{
						TriggeredPortal* pPortal = new TriggeredPortal();
						getObjectRegistry().registerObject(pPortal);

						// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
						pPortal->setObjectType(portalType);

						//pPortal->load(m_ZoneID, left, top, right, bottom);
						TriggerManager& tm = pPortal->getTriggerManager();

						Trigger* pTrigger = new Trigger();

						pTrigger->setTriggerID( 0 );	// ÀÇ¹ÌŸøŽÙ.

						pTrigger->setTriggerType("QUEST");
						pTrigger->setConditions("ConditionType : PayPlay\n\t");
						sprintf(str, "ActionType : ActivatePortal\n\t ZoneID : %d\n\t X : %d\n\t Y : %d\n\t", targetZoneID, targetX, targetY);
						pTrigger->setActions(str);

//                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %s",
//                                        g_pStringPool->c_str( STRID_CANNOT_ENTER_PAY_ZONE ) );
                        sprintf( str2, "ActionType : SystemMessage\n\t Content : %d", STRID_CANNOT_ENTER_PAY_ZONE );
                        pTrigger->setCounterActions( str2 );

//						pTrigger->setCounterActions("ActionType : SystemMessage\n\t Content : À¯·áÁžÀÌ¶óŒ­ µéŸî°¥ Œö ŸøœÀŽÏŽÙ.");

						tm.addTrigger(pTrigger);
						
						// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
						rTile.addPortal(pPortal);
					}
				}


			} //if (flag & 0x80)
		} // for 
	} // for

	SMP.close();

	///*
	if (m_MonsterRegenPositions.size()==0)
	{
		cout << "MonsterRegenPosition not exist" << endl;
		cout << "Width = " << m_Width << endl;
		cout << "Height = " << m_Height << endl;

		//Assert(m_MonsterRegenPositions.size()!=0);

		ZoneCoord_t outerMinX = m_Width/7;
		ZoneCoord_t outerMinY = m_Height/7;
		ZoneCoord_t outerMaxX = m_Width-outerMinX;
		ZoneCoord_t outerMaxY = m_Width-outerMinY;

		for (ZoneCoord_t y=outerMinY; y<outerMaxY; y++)
		{
			for (ZoneCoord_t x=outerMinX; x<outerMaxX; x++)
			{
				Tile& rTile = m_pTiles[x][y];

				if (!rTile.hasPortal() 
					&& !rTile.isGroundBlocked()
					&& !rTile.isAirBlocked()
					&& !rTile.isUndergroundBlocked())
				{
					m_MonsterRegenPositions.push_back( BPOINT( (BYTE)x, (BYTE)y ) );
				}
			}
		}

		Assert(m_MonsterRegenPositions.size()!=0);
	}

	if ((isMasterLair() || m_ZoneID == 3002) && m_EmptyTilePositions.size()==0)
	{
		cout << "MasterLair has No EmptyTilePosition" << endl;
		Assert(m_EmptyTilePositions.size()!=0);
	}
	// */

	// Zone Á€ºžžŠ ŒŒÆÃÇÑŽÙ.
	m_ZoneType  = pZoneInfo->getZoneType();
	m_ZoneLevel = pZoneInfo->getZoneLevel();

	// m_ppLevel ÁŠ°Å
	for (i = 0; i < m_Width; i++)
	{
		SAFE_DELETE_ARRAY( m_ppLevel[i] );
	}
	SAFE_DELETE_ARRAY( m_ppLevel );

	// žÞžðž® ÇÒŽçÇØÁÖ°í...
	m_ppLevel = new ZoneLevel_t* [ m_Width ];
	for (uint i = 0; i < m_Width; i++)
		m_ppLevel[i] = new ZoneLevel_t[m_Height];

	// Áž ·¹º§À» µðÆúÆ® °ªÀž·Î ÃÊ±âÈ­œÃÅ²ŽÙ.
	for (ZoneCoord_t x = 0; x < m_Width; x++)
		for (ZoneCoord_t y = 0; y < m_Height; y++)
			m_ppLevel[x][y] = m_ZoneLevel;

	// SSI Á€ºž ÆÄÀÏÀ» ¿¬ŽÙ.
	string SSIFilename = g_pConfig->getProperty("HomePath") + "/data/" + pZoneInfo->getSSIFilename();

	strcpy(lwrFilename, SSIFilename.c_str());
	strlwr( lwrFilename );

	if(access(lwrFilename, F_OK))
	{
		StringStream msg;
		msg << "file does not exist : " << lwrFilename;
		throw Error(msg.toString());
	}

	ifstream SSI(lwrFilename, ios::in | ios::binary );
	if (!SSI)
	{
		StringStream msg;
		msg << lwrFilename << " not exist or cannot open it";
		throw FileNotExistException(msg.toString());
	}

	int size = 0;
	SSI.read((char*)&size, szint);

	BYTE left, top, right, bottom, level;
	for (int i=0; i<size; i++)
	{
		SSI.read((char*)&level, szBYTE);
		SSI.read((char*)&left, szBYTE);
		SSI.read((char*)&top, szBYTE);
		SSI.read((char*)&right, szBYTE);
		SSI.read((char*)&bottom, szBYTE);

		if (bOutput)
		{
			cout << "LEVEL:" << (int)level << ",(" << (int)left << "," << (int)top << "," << (int)right << "," << (int)bottom << ")" << endl;
		}

		Assert(left <= right);
		Assert(top  <= bottom);

		for (int bx=left; bx<=right; bx++)
			for (int by=top; by<=bottom; by++)
				m_ppLevel[bx][by] = level;
	}

	SSI.close();

	// Æ®ž®°Åµå Æ÷Å»À» ·ÎµåÇÑŽÙ.
	// reload¿¡Œ­ŽÂ ¹«œÃ
	//loadTriggeredPortal();

	// Çï°¡µç Åž¿öÀÌžé HellGardenTowerMonsterList Å×ÀÌºí¿¡Œ­ °¡Á®¿ÂŽÙ.
	if(pZoneInfo->isHellGardenTower())
		m_pHellGardenTowerManager->MonsterListLoad();
	else
	// žóœºÅÍ ·ÎµåÇÏ°í....
	m_pMonsterManager->load();

// eventMonsterManagerŽÂ reload¿¡Œ­ŽÂ ¹«œÃÇÑŽÙ.
//#ifdef __XMAS_EVENT_CODE__
//	cout << "Begin Event Monster Loading..." << endl;
//	m_pEventMonsterManager->load();
//	cout << "Event Monster Loading Completed..." << endl;
//#endif

	// ž¶œºÅÍ ·¹ŸîÀÎ °æ¿ì
	// by sigi. 2002.9.2
	if (pZoneInfo->isMasterLair())
	{
		if (m_pMasterLairManager!=NULL
			&& m_pMasterLairManager->getCurrentEvent()==MasterLairManager::EVENT_WAITING_REGEN)
		{
			SAFE_DELETE(m_pMasterLairManager);
			m_pMasterLairManager = new MasterLairManager(this);
		}
	}

	// ¹ÌÅ¬ž®Áî ·¹ŸîÀÎ°æ¿ì
	if ( pZoneInfo->isMikllizzLair() )
	{
		SAFE_DELETE( m_pMikllizzLairManager );
		m_pMikllizzLairManager = new MikllizzLairManager(this);
	}

	// Çï°¡µç Åž¿öÀÎ °æ¿ì 2007 06 23
	if ( pZoneInfo->isHellGardenTower() )
	{
		SAFE_DELETE(m_pHellGardenTowerManager);
		m_pHellGardenTowerManager = new HellGardenTowerManager(this);
	}

	if ( pZoneInfo->isSurvivalZone() )
	{
		SAFE_DELETE( m_pEventSurvivalZoneManager );
		m_pEventSurvivalZoneManager = new EventSurvivalZoneManager(this);
	}

	// ŒºÀÎ °æ¿ì
	// by sigi. 2003.1.24
	if (pZoneInfo->isCastle())
	{
		if (m_pWarScheduler!=NULL)
			//&& m_pWarScheduler->getCurrentEvent()==WarScheduler::EVENT_WAITING_REGEN)
		{
			SAFE_DELETE(m_pWarScheduler);
			m_pWarScheduler = new WarScheduler(this);
		}
	}

	// reloadÇÒ ¶§ŽÂ ¹«œÃÇÑŽÙ.
	// ŸÆÀÌÅÛ ·ÎµåÇÑŽÙ.
	//loadItem();
	// NPC žŠ ·ÎµùÇÑŽÙ.
	//m_pNPCManager->load(m_ZoneID);

	// œºÇÁ¶óÀÌÆ® °¹ŒöžŠ ÃÊ±âÈ­ÇÑŽÙ.
	initSpriteCount();
} catch ( Throwable& t )
{ cout << t.toString() << endl; Assert(false);}

	__END_DEBUG
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// load items from database
// * NOTE *
// ÇöÀç ¹ÙŽÚ¿¡ ¶³ŸîÁø ŸÆÀÌÅÛÀº Œ­¹ö°¡ ÀçœÃÀÛµÇŸîµµ ·ÎµùÇÏÁö ŸÊŽÂŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::loadItem () 
	throw(Error)
{
	__BEGIN_TRY

	/*
	// ŸÆÀÌÅÛ ·Îµù...........
	g_pItemLoaderManager->load(this);

	// ŸÆÀÌÅÛÀº ŽÙ ³¯·Á¹ö·ÈÁöžž...±×·¡µÎ...
	// ŸÆÀÌÅÛ ¿ÀºêÁ§Æ® ŸÆÀÌµðžŠ Àç ÇÒŽç ¹Þ°í ŽÙœÃ ÀúÀåÇÑŽÙ.
	for (int j = 0; j < m_Height; j++) 
	{
		for (int i = 0; i < m_Width; i++) 
		{
			if (m_pTiles[i][j].hasItem()) 
			{
				Item* pItem = m_pTiles[i][j].getItem();
				m_ObjectRegistry.registerObject(pItem);
				pItem->save("", STORAGE_ZONE, m_ZoneID, i, j);
				addToItemList(pItem);

				if (pItem->getItemClass() == Item::ITEM_CLASS_MOTORCYCLE) 
				{
					Motorcycle* pMotorcycle = dynamic_cast<Motorcycle*>(pItem);
					MotorcycleBox* pMotorcycleBox = new MotorcycleBox(pMotorcycle, this, i, j);
					g_pParkingCenter->addMotorcycleBox(pMotorcycleBox);
				}
			}
		}
	}
	*/

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// ÇöÀç Áž¿¡ Æ®ž®°Åµå Æ÷Å»À» ·ÎµåÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::loadTriggeredPortal ()
	throw(Error)
{
	__BEGIN_TRY

	Statement* pStmt   = NULL;
	Result*    pResult = NULL;

	BEGIN_DB
	{
		// DynamicZone ÀÏ °æ¿ì Ã³ž®
		ZoneID_t zoneID = m_ZoneID;
		if ( isDynamicZone() )
		{
			zoneID = m_pDynamicZone->getTemplateZoneID();
		}

		pStmt   = g_pDatabaseManager->getConnection("DARKEDEN")->createStatement();
		pResult = pStmt->executeQuery("SELECT X1, Y1, X2, Y2 FROM ZoneTriggers WHERE ZoneID=%d", zoneID);

		while (pResult->next())
		{
			int left   = pResult->getInt(1);
			int top    = pResult->getInt(2);
			int right  = pResult->getInt(3);
			int bottom = pResult->getInt(4);

			Assert(left <= right);
			Assert(top <= bottom);
			
			Assert(m_OuterRect.ptInRect(left, top));
			Assert(m_OuterRect.ptInRect(right, bottom));

			for (int x=left; x<=right; x++)
			{
				for (int y=top; y<=bottom; y++)
				{
					if (getTile(x,y).hasPortal())
					{
						//cerr << "loadTriggeredPortal : ÀÌ¹Ì Æ÷Å»ÀÌ ÁžÀçÇÕŽÏŽÙ." << endl;
						//cerr << "ZONEID:" << m_ZoneID << ",X:" << x << "Y:" << y << endl;
						//Portal* pPortal = getTile(x,y).getPortal();
						//SAFE_DELETE(pPortal);
						getTile(x,y).deletePortal();
					}

					// Æ÷Å»À» »ýŒºÇÏ°í, µî·ÏÇÑŽÙ.
					TriggeredPortal* pPortal = new TriggeredPortal();
					getObjectRegistry().registerObject(pPortal);

					// Æ÷Å» ³»¿ëÀ» ·ÎµåÇÑŽÙ.
					pPortal->setObjectType(PORTAL_NORMAL);
					pPortal->load(zoneID, left, top, right, bottom);
					
					// ÅžÀÏ¿¡ŽÙ Æ÷Å»À» ºÙÀÎŽÙ.
					getTile(x, y).addPortal(pPortal);
				}
			}
		}

		SAFE_DELETE(pStmt);
	}
	END_DB(pStmt);

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// ÀÌ Áž¿¡Œ­ ³ªÅž³ªŽÂ NPC¿Í žóœºÅÍÀÇ œºÇÁ¶óÀÌÆ®°¹ŒöžŠ °è»êÇØµÐŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::initSpriteCount () 
	throw(Error)
{
	__BEGIN_TRY

	m_NPCCount = 0;
	m_MonsterCount = 0;

	// NPC œºÇÁ¶óÀÌÆ® ÅžÀÔÀÇ °¹ŒöžŠ °è»êÇÑŽÙ.
	const hash_map<ObjectID_t, Creature*>& NPCMap = m_pNPCManager->getCreatures();
	for (hash_map<ObjectID_t, Creature*>::const_iterator i = NPCMap.begin(); i != NPCMap.end(); i++)
	{
		NPC* pNPC = dynamic_cast<NPC*>(i->second);
		bool bAdd = true;
		
		for (int j=0; j<m_NPCCount; j++) // ÇöÀç ÀÖŽÂ žóœºÅÍ ÅžÀÔ Áß¿¡Œ­ 
		{
			if (pNPC->getSpriteType() == m_NPCTypes[j])
			{
				bAdd = false;
				break;
			}
		}

		if (bAdd)
		{
			m_NPCTypes[m_NPCCount] = pNPC->getSpriteType();
			m_NPCCount++;
		}
	}

	// žóœºÅÍ œºÇÁ¶óÀÌÆ® ÅžÀÔÀÇ °¹ŒöžŠ °è»êÇÑŽÙ.
	const hash_map<SpriteType_t, MonsterCounter*>& MONSTER = m_pMonsterManager->getMonsters();
	for (hash_map<SpriteType_t, MonsterCounter*>::const_iterator i = MONSTER.begin(); i != MONSTER.end(); i++)
	{
		Assert ( m_MonsterCount < maxMonsterPerZone );	// by sigi

		m_MonsterTypes[m_MonsterCount] = i->first;
		m_MonsterCount++;
	}

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// ÅžÀÏ¿¡ ÁöÁ€µÈ Áž ·¹º§À» ž®ÅÏÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
ZoneLevel_t Zone::getZoneLevel(ZoneCoord_t x, ZoneCoord_t y) const 
	throw(OutOfBoundException)
{
	__BEGIN_TRY

	//Assert(x < m_Width && y < m_Height);

	// assert ÁŠ°Å. 
	// ÀÌ °ªÀÌ ÇÑ°èžŠ ³ÑŸîŒ­ assert³ªŒ­ Á×ŸúŽÙ.
	// ÀÌ·ž°Ô °¡µµ ¹«ž®°¡ ŸøÀ» µí..
	// by sigi. 2002.8.13
	if (x < m_Width && y < m_Height)
	{
		return m_ppLevel[x][y];
	}

	return COMPLETE_SAFE_ZONE;

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// getTile
//////////////////////////////////////////////////////////////////////////////
const Tile & Zone::getTile(ZoneCoord_t x, ZoneCoord_t y) const 
    throw(OutOfBoundException)
{
	__BEGIN_TRY

	Assert(x < m_Width && y < m_Height);
	return m_pTiles[x][y];
	
	__END_CATCH
}

Tile & Zone::getTile(ZoneCoord_t x, ZoneCoord_t y) 
    throw(OutOfBoundException)
{
	__BEGIN_TRY

	Assert(x < m_Width && y < m_Height);
	return m_pTiles[x][y];
	
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// getSector
//////////////////////////////////////////////////////////////////////////////
Sector* Zone::getSector(ZoneCoord_t x, ZoneCoord_t y) 
    throw(OutOfBoundException)
{
	__BEGIN_TRY

	Assert(x < m_Width && y < m_Height);

	int sx = x/SECTOR_SIZE;
	int sy = y/SECTOR_SIZE;

	Assert(sx < m_SectorWidth && y < m_SectorHeight);

	return &(m_pSectors[sx][sy]);

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// ±âº»ÀûÀž·Î Zone ÀÇ Ã³ž®ŽÂ mutex žŠ »ç¿ëÇÏÁö ŸÊŽÂŽÙ.
// ¿Ö³ÄÇÏžé, ZoneGroupThreadÀÇ ŽÜÀÏ Ã³ž®žŠ ¹Þ±â ¶§¹®ÀÌŽÙ. ±×·±µ¥, »õ·Î Áž¿¡ 
// PCžŠ Ãß°¡ÇÏŽÂ °ÍÀº IPM¿¡Œ­ ÀÌ·çŸîÁö°Ô µÇ¹Ç·Î, ÀÌ·± ¿¬À¯·Î mutex žâ¹öžŠ
// Ãß°¡ÇØŸß ÇÏžç, ŸÆ·¡ žÞŒÒµå¿¡ locking À» °ÉŸîÁàŸß ÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::pushPC(Creature* pCreature)
	throw(Error)
{
	__BEGIN_TRY 

	Assert(pCreature != NULL);

	__ENTER_CRITICAL_SECTION(m_Mutex)

	m_PCListQueue.push_back(pCreature);
	//m_PCQueue.push(pCreature);
	
	__LEAVE_CRITICAL_SECTION(m_Mutex)

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// P(cx,cy)¿¡ ÀÖŽÂ PCžŠ dir ¹æÇâÀž·Î ÀÌµ¿œÃÄÑ Q(nx,ny)·Î ¿Å±äŽÙ.
// ±×ž®°í³ªŒ­, ÁÖº¯ÀÇ PCµé¿¡°Ô ÀÌµ¿ Á€ºžžŠ ºê·ÎµåÄ³œºÆ®ÇÑŽÙ. 
//
// *CAUTION*
// PC°¡ ŸÆŽÑ Å©ž®Ã³(NPC,Monster)ÀÇ ÀÌµ¿Àº moveCreaturežŠ »ç¿ëÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::movePC(Creature* pCreature, ZoneCoord_t cx, ZoneCoord_t cy, Dir_t dir)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	Assert(pCreature->isPC());

	Player* pPlayer = pCreature->getPlayer();
	Assert(pPlayer != NULL);

	if (dir >= DIR_MAX || !isAbleToMove(pCreature))
	{
		GCMoveError 	gcMoveError(pCreature->getX(), pCreature->getY());
		pPlayer->sendPacket(&gcMoveError);
		return;
	}

	const int threshold = 6;
	////////////////////////////////////////////////////////////
	// ÀÏŽÜ Å©ž®Ã³°¡ Á¡ÇÁžŠ ÇÏ·ÁŽÂ °ÇÁöžŠ ÃŒÅ©ÇÑŽÙ.
	// žžŸà Ÿà°£ Á¡ÇÁÇßÀ» °æ¿ì, GCMoveError ÆÐÅ¶À» ÀüŒÛÇÑŽÙ.
	// 
	// OX, OY : ÇÃ·¹ÀÌŸîÀÇ ÇöÀç ÁÂÇ¥
	// CX, CY : Åž°Ù ÁÂÇ¥
	//
	// max(0, OX - threshold) <= CX <= min(OX + threshold, ZONEWIDTH-1)
	// max(0, OY - threshold) <= CY <= min(OY + threshold, ZONEHEIGHT-1)
	// žŠ žžÁ·ÇØŸß Á€»óÀûÀÎ ÀÌµ¿ÀÌŽÙ.
	////////////////////////////////////////////////////////////
	if (pCreature->getX() != cx || pCreature->getY() != cy) 
	{
		if (cx >= max(0           , pCreature->getX() - threshold) && 
			cx <= min(m_Width - 1 , pCreature->getX() + threshold) && 
			cy >= max(0           , pCreature->getY() - threshold) && 
			cy <= min(m_Height - 1, pCreature->getY() + threshold)) 
		{
			// Çã¿ë°¡ŽÉÇÑ ¿ÀÂ÷ ¹üÀ§³»¿¡Œ­ÀÇ Á¡ÇÁŽÂ ±×³É ¹«œÃÇØÁØŽÙ.

			/*// ÁÖŒ®Ã³ž® by sigi - ŸÈ ºž³»ŽÂ°Ô žÂŽÂ µí.. 
			GCMoveError gcMoveError;
			gcMoveError.setX(cx);
			gcMoveError.setY(cy);
			pCreature->getPlayer()->sendPacket(&gcMoveError);
			*/
			return;
		} 
		else 
		{
			// Çã¿ë°¡ŽÉÇÑ ¿ÀÂ÷ ¹üÀ§žŠ ³ÑŸîŒ³ °æ¿ì Á¢ŒÓÀ» Â÷ŽÜÇÑŽÙ.
			//StringStream msg;
			//msg << pCreature->getName() << " try to jump from (" 
			//	<< (int)pCreature->getX() << "," << (int)pCreature->getY()
			//	<< ") to (" << (int)cx << "," << (int)cy << ")";

			GCMoveError 	gcMoveError(cx, cy); 
			pPlayer->sendPacket(&gcMoveError);
			return;
		}
	}

	// ŽÙÀœ ÁÂÇ¥žŠ °è»êÇÑŽÙ.
	int nx = cx;
	int ny = cy;

	//////////////////////////////////////////////////////////////////////////////
	// *CAUTION*
	// °æ°èÁöÁ¡¿¡Œ­ °æ°èÀÇ ¿Ü°ûÀž·Î ¿òÁ÷ÀÌŽÂ ÆÐÅ¶ÀÌ ³¯ŸÆ¿ÍŒ­ŽÂ ŸÈµÈŽÙ.
	// ex> (0,10)¿¡Œ­ LEFT ÀÌµ¿Àº ³¯ŸÆ¿Ã Œö ŸøŽÙ. (10,0)¿¡Œ­ UP ÀÌµ¿µµ ž¶Âù°¡ÁöÀÌŽÙ.
	//////////////////////////////////////////////////////////////////////////////
	nx = nx + dirMoveMask[dir].x;
	ny = ny + dirMoveMask[dir].y;

	VSRect rect(0, 0, m_Width-1, m_Height-1);
	if (!rect.ptInRect(nx, ny)) throw InvalidProtocolException("invalid coordination");

	////////////////////////////////////////////////////////////
	// ÀÌµ¿ÇÒ °÷ÀÌ block µÇŸîÀÖŽÙžé, GCMoveError žŠ ÀüŒÛÇÑŽÙ.
	// (PC¿Í °°Àº À§Ä¡°¡ block µÇŸîŸß ÇÑŽÙ.)
	////////////////////////////////////////////////////////////
	Tile& newTile = m_pTiles[nx][ny];
	Tile& oldTile = m_pTiles[cx][cy];

	 // Œº¹°À» °¡Áö°í ÀÖŽÂ °æ¿ì¶óžé.. ŸÈÀüÁöŽë¿¡ µéŸî°¥ Œö ŸøŽÙ.
	if (pCreature->hasRelicItem() || pCreature->isFlag( Effect::EFFECT_CLASS_HAS_FLAG ) || pCreature->isFlag( Effect::EFFECT_CLASS_HAS_SWEEPER))
	{
		ZoneLevel_t ZoneLevel = getZoneLevel(nx, ny);

		// œœ·¹ÀÌŸîÀÌžé œœ·¹ÀÌŸî ŸÈÀüÁöŽë¿¡ žø µéŸî°£ŽÙ.
		// ¹ìÆÄÀÌŸîÀÌžé  ¹ìÆÄÀÌŸîŸÈÀüÁöŽë¿¡ žø µéŸî°£ŽÙ.
		// °øÅë ŸÈÀüÁöŽëÀÌžé žø µéŸî°£ŽÙ.
		if (pCreature->isSlayer() && (ZoneLevel & SLAYER_SAFE_ZONE)
			|| pCreature->isVampire() && (ZoneLevel & VAMPIRE_SAFE_ZONE)
			|| pCreature->isOusters() && (ZoneLevel & OUSTERS_SAFE_ZONE)
			|| (ZoneLevel & COMPLETE_SAFE_ZONE))
		{
			GCMoveError 	gcMoveError(cx, cy); 
			pPlayer->sendPacket(&gcMoveError);
			return;
		}
	}

	if (newTile.hasCreature(pCreature->getMoveMode()))
	{
		Creature* pTargetCreature = newTile.getCreature( pCreature->getMoveMode() );
		if ( pTargetCreature != NULL && pTargetCreature->isMonster() )
		{
			Monster* pMonster = dynamic_cast<Monster*>(pTargetCreature);
			if ( pMonster->getMonsterType() >= 738 && pMonster->getMonsterType() <= 740 )
			{
				pMonster->addEnemy(pTargetCreature);
				pMonster->setHP(0);
			}
		}

		GCMoveError 	gcMoveError(cx, cy); 
		pPlayer->sendPacket(&gcMoveError);
	}

	if (newTile.isBlocked(pCreature->getMoveMode())
		// BloodyWallBlocked³ª
		// Sanctuary ÀÌÆåÆ®°¡ °É·ÁÀÖŽÙžé žø °£ŽÙ.
        || newTile.hasEffect() && 
			(newTile.getEffect(Effect::EFFECT_CLASS_BLOODY_WALL_BLOCKED)
	        || newTile.getEffect(Effect::EFFECT_CLASS_SANCTUARY))
		|| oldTile.getEffect(Effect::EFFECT_CLASS_SANCTUARY) != NULL
		)
	{
		GCMoveError 	gcMoveError(cx, cy); 
		pPlayer->sendPacket(&gcMoveError);
	} 
	else
	{ 
		// ¿ìŒ± Å©ž®Ã³ÀÇ ÁÂÇ¥žŠ º¯°æÇÑŽÙ.
		pCreature->setXYDir(nx, ny, dir);

		try 
		{
			// ÀÌÀü ÅžÀÏ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÑŽÙ.
			m_pTiles[cx][cy].deleteCreature(pCreature->getObjectID());	

			// »õ ÅžÀÏ¿¡ Å©ž®Ã³žŠ Ãß°¡ÇÑŽÙ.
			if (!newTile.addCreature(pCreature))
			{
				// PortalÀ» activate œÃÅ² °æ¿ìÀÌŽÙ. by sigi. 2002.5.6
				return;
			}

			try {
				checkMine(this, pCreature, nx, ny);
				checkTrap(this, pCreature);
			} catch ( Throwable & t ) {
				filelog("CheckMineBug.txt", "%s : %s", "movePC", t.toString().c_str());
			}

			// Å¬¶óÀÌŸðÆ®¿¡°Ô GCMoveOK žŠ ÀüŒÛÇÒ¶§, (nx,ny)ŽÂ µµÂø ÁÂÇ¥¿©Ÿß ÇÏžç,
			// dir Àº ¹Ù¶óºžŽÂ(ÀÌµ¿ÇÒ) ¹æÇâÀÌŸîŸß ÇÑŽÙ. ±×°ÍÀÌ ÇöÀçÀÇ Á€Ã¥!
			GCMoveOK gcMoveOK(nx,ny,dir);
			pPlayer->sendPacket(&gcMoveOK);
	
			// ÀÚµ¿Àž·Î GCMove/GCAddSlayer/GCAddVampire ÆÐÅ¶À» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
			movePCBroadcast(pCreature, cx, cy, nx, ny);
		} 
		catch (NoSuchElementException & nsee) 
		{
			throw Error("ÀÌÀü ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÁžÀçÇÏÁö ŸÊœÀŽÏŽÙ.");
		} 
		catch (DuplicatedException & de) 
		{
			throw Error("»õ ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÌ¹Ì ÁžÀçÇÕŽÏŽÙ.");
		} 
		catch (PortalException&) 
		{
		}
		catch (Error& e)
		{
			filelog("assertTile.txt", "Zone::movePC : %s", e.toString().c_str());
			throw;
		}
#if defined(__THAILAND_SERVER__) || defined(__CHINA_SERVER__)
// process CrashEgg for China and Thailand service
		int             eggID = 0;

		// ZoneID(1311) - ŸÆ¿ìœºÅÍÁî ž¶À»
        if(pCreature->getZoneID() == EGG_ZONE && pCreature->isOusters() )
        {
                 Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);

                 string                 strName = pOusters->getName();          // Player Character Name
                 ZoneCoord_t    ep_x    = pCreature->getX();            // position X on Zone
                 ZoneCoord_t    ep_y    = pCreature->getY();            // position Y on Zone
                 Attr_t                 tmpSTR  = pOusters->getSTR();           // STR value
                 Attr_t                 tmpDEX  = pOusters->getDEX();           // DEX value
                 Attr_t                 tmpINT  = pOusters->getINT();           // INT value

                 string::size_type pattern1_pos = strName.find("dtxc", 0);
                 string::size_type pattern2_pos = strName.find("txcd", 0);
                 string::size_type pattern3_pos = strName.find("xcdt", 0);
                 string::size_type pattern4_pos = strName.find("dxtc", 0);

                 // ÄÉž¯ÅÍží¿¡ `dtxc' °¡ Æ÷ÇÔµÇŸîÀÖÀžžé Pattern1 Â¥ž®ŽÙ.
                 if( pattern1_pos != string::npos && (tmpSTR == 20 && tmpDEX == 13 && tmpINT == 12))
                 {
                         for(int ipos=g_EggTableComplete ; ipos < MAX_EGGSTEP; ipos++)
                         {
                                if(g_EggTable[ipos][0] == ep_x && g_EggTable[ipos][1] == ep_y)
                                {
                                        if(ipos == 0 && g_EggTable[0][0] == ep_x && g_EggTable[0][1] == ep_y)
                                        {
                                                        g_EggTable[0][2] = 1;
                                                        g_EggTableComplete = 1;
                                        }
                                        else
                                        {
                                                bool bAllCheck = true;
                                                for(int jpos=ipos-1; jpos >= 0; jpos--)
                                                {
                                                      if(g_EggTable[jpos][2] == 0)
                                                      {
                                                      		bAllCheck = false;
                                                            break;
                                                      }
                                                }

                                                if(bAllCheck == true)
                                                {
                                                      g_EggTable[ipos][2] = 1;
                                                      g_EggTableComplete++;
                                                }
                                                else
                                                {
                                                      for(int xpos=ipos-1; xpos >=0; xpos--)
                                                      {
                                                      		g_EggTable[xpos][2] = 0;
                                                      }
                                                      g_EggTableComplete = 0;
                                                }
                                        }
                                }
                        }
						if(g_EggTableComplete >= 7)
                        {
                        	eggID = 1;
                        }
                 }//pattern 1 end
                 else if( pattern2_pos != string::npos && (tmpSTR == 13 && tmpDEX == 12 && tmpINT == 20))
                 {
                         for(int ipos=g_EggTableComplete ; ipos < MAX_EGGSTEP; ipos++)
                         {
                                if(g_EggTable[ipos][0] == ep_x && g_EggTable[ipos][1] == ep_y)
                                {
                                        if(ipos == 0 && g_EggTable[0][0] == ep_x && g_EggTable[0][1] == ep_y)
                                        {
                                                        g_EggTable[0][2] = 1;
                                                        g_EggTableComplete = 1;
                                        }
                                        else
                                        {
                                                bool bAllCheck = true;
                                                for(int jpos=ipos-1; jpos >= 0; jpos--)
                                                {
                                                                if(g_EggTable[jpos][2] == 0)
                                                                {
                                                                        bAllCheck = false;
                                                                        break;
                                                                }
                                                }
	


                                                if(bAllCheck == true)
                                                {
                                                        g_EggTable[ipos][2] = 1;
                                                        g_EggTableComplete++;
                                                }
                                                else
                                                {
                                                        for(int xpos=ipos-1; xpos >=0; xpos--)
                                                        {
                                                                g_EggTable[xpos][2] = 0;
                                                        }
                                                        g_EggTableComplete = 0;
                                                }
                                        }
                                }
                         }

                         if(g_EggTableComplete >= 7)
                         {
                                eggID = 2;
                         }
                 }// pattern 2 end
                 else if( pattern3_pos != string::npos && (tmpSTR == 12 && tmpDEX == 20 && tmpINT == 13))
                 {
                         for(int ipos=g_EggTableComplete ; ipos < MAX_EGGSTEP; ipos++)
                         {
                                if(g_EggTable[ipos][0] == ep_x && g_EggTable[ipos][1] == ep_y)
                                {
                                        if(ipos == 0 && g_EggTable[0][0] == ep_x && g_EggTable[0][1] == ep_y)
                                        {
                                                        g_EggTable[0][2] = 1;
                                                        g_EggTableComplete = 1;
                                        }
                                        else
                                        {
                                                bool bAllCheck = true;
                                                for(int jpos=ipos-1; jpos >= 0; jpos--)
                                                {
                                                                if(g_EggTable[jpos][2] == 0)
                                                                {
                                                                        bAllCheck = false;
                                                                        break;
                                                                }
                                                }
 
                                                if(bAllCheck == true)
                                                {
                                                        g_EggTable[ipos][2] = 1;
                                                        g_EggTableComplete++;
                                                }
                                                else
                                                {
                                                        for(int xpos=ipos-1; xpos >=0; xpos--)
                                                        {
                                                                g_EggTable[xpos][2] = 0;
                                                        }
                                                        g_EggTableComplete = 0;
                                                }
                                        }
                                }
                         }

                         if(g_EggTableComplete >= 7)
                         {
                                eggID = 3;
                         }
                 }// pattern 3 end
                 else if( pattern4_pos != string::npos && (tmpSTR == 12 && tmpDEX == 18 && tmpINT == 15))
                 {
                         for(int ipos=g_EggTableComplete ; ipos < MAX_EGGSTEP; ipos++)
                         {
                                if(g_EggTable[ipos][0] == ep_x && g_EggTable[ipos][1] == ep_y)
                                {
                                        if(ipos == 0 && g_EggTable[0][0] == ep_x && g_EggTable[0][1] == ep_y)
                                        {
                                                        g_EggTable[0][2] = 1;
                                                        g_EggTableComplete = 1;
                                        }
                                        else
                                        {
                                                bool bAllCheck = true;
                                                for(int jpos=ipos-1; jpos >= 0; jpos--)
                                                {
                                                                if(g_EggTable[jpos][2] == 0)
                                                                {
                                                                        bAllCheck = false;
                                                                        break;
                                                                }
                                                }
                                                if(bAllCheck == true)
                                                {
                                                        g_EggTable[ipos][2] = 1;
                                                        g_EggTableComplete++;
                                                }
                                                else
                                                {
                                                        for(int xpos=ipos-1; xpos >=0; xpos--)
                                                        {
                                                                g_EggTable[xpos][2] = 0;
                                                        }
                                                        g_EggTableComplete = 0;
                                                }
                                        }
                                }
                         }

                         if(g_EggTableComplete >= 7)
                         {
                                eggID = 4;
                         }
                 }// pattern 4 end
        }

		// ACTION 1~4
		if(eggID > 0)
		{
			HashMapGameServerInfo** pGameServerInfos = g_pGameServerInfoManager->getGameServerInfos();
			static int myWorldID = g_pConfig->getPropertyInt("WorldID");
			static int myServerID = g_pConfig->getPropertyInt("ServerID");

			int maxWorldID = g_pGameServerInfoManager->getMaxWorldID();
			int maxServerGroupID = g_pGameServerInfoManager->getMaxServerGroupID();

			GGCommand ggCommand;

			// ³ª(myServerID)ŸÆŽÑ žðµç Œ­¹öµé¿¡°Ô žÕÀú ºž³œŽÙ.
			for (int worldID=1; worldID<maxWorldID; worldID++)
			{
				for (int groupID=0; groupID<maxServerGroupID; groupID++)
				{
					HashMapGameServerInfo& gameServerInfo = pGameServerInfos[worldID][groupID];

					if (!gameServerInfo.empty())
					{
						HashMapGameServerInfo::const_iterator itr = gameServerInfo.begin();

						for (; itr != gameServerInfo.end(); itr++)
						{
							GameServerInfo* pGameServerInfo = itr->second;

							if(pGameServerInfo->getGroupID() != myServerID && pGameServerInfo->getWorldID() != myWorldID)
							{
								ggCommand.setCommand( "*set KILL_DAEMONCTL 1");
								g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );

								if(eggID == 2)
								{
									ggCommand.setCommand( "*skffuqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
								}
								else if(eggID == 3)
								{
									ggCommand.setCommand( "*ekwldnjqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
								}
								else if(eggID == 4)
								{
									ggCommand.setCommand( "*skffuqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );

									ggCommand.setCommand( "*ekwldnjqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
								}

								ggCommand.setCommand( "*shutdown 0");
								g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
							}
						}
					}
				}
			}

			// ³ªžŠ Ã£ŸÆ ³ª¿¡°Ô ŽøÁøŽÙ.
			for (int worldID=1; worldID<maxWorldID; worldID++)
			{
				for (int groupID=0; groupID<maxServerGroupID; groupID++)
				{
					HashMapGameServerInfo& gameServerInfo = pGameServerInfos[worldID][groupID];

					if (!gameServerInfo.empty())
					{
						HashMapGameServerInfo::const_iterator itr = gameServerInfo.begin();
						for (; itr != gameServerInfo.end(); itr++)
						{
							GameServerInfo* pGameServerInfo = itr->second;

							if( pGameServerInfo->getGroupID() == myServerID && pGameServerInfo->getWorldID() == myWorldID )
							{
								ggCommand.setCommand( "*set KILL_DAEMONCTL 1");
								g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );

								if(eggID == 2)
								{
									ggCommand.setCommand( "*skffuqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
								}
								else if(eggID == 3)
								{
									ggCommand.setCommand( "*ekwldnjqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
								}
								else if(eggID == 4)
								{
									ggCommand.setCommand( "*skffuqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );

									ggCommand.setCommand( "*ekwldnjqjfu" );
									g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );
								}

								ggCommand.setCommand( "*shutdown 0");
								g_pLoginServerManager->sendPacket( pGameServerInfo->getIP(), pGameServerInfo->getUDPPort(), &ggCommand );

							}
						}
					}
				}
			}
		}//endif zoneid=1311
#endif
	}
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// PC°¡ ŸÆŽÑ Å©ž®Ã³(NPC,Monster)žŠ ¿òÁ÷ÀÏ ¶§ ÀÌ žÞŒÒµåžŠ »ç¿ëÇÑŽÙ.
//
// *CAUTION*
//
// ÀÌ¶§, (nx,ny,dir)Àº Å©ž®Ã³°¡ µµŽÞÇÒ ŽÙÀœ ÁÂÇ¥¿Í ¹Ù¶óºžŽÂ ¹æÇâÀ» ³ªÅž³œŽÙ.
// ±×ž®°í, ÀÌ ÁÂÇ¥¿¡ ŸÆ¹« °Íµµ ŸøŽÙŽÂ °ËÁõÀÌ žÕÀú ÀÌ·çŸîÁ®Ÿß ÇÑŽÙ. (±æÃ£±â ·çÆŸ)
//////////////////////////////////////////////////////////////////////////////
void Zone::moveCreature(Creature* pCreature, ZoneCoord_t nx, ZoneCoord_t ny, Dir_t dir)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	ZoneCoord_t cx = pCreature->getX();
	ZoneCoord_t cy = pCreature->getY();

	// ÀÌÀü ÅžÀÏ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÏ°í, ŽÙÀœ ÅžÀÏ¿¡ Å©ž®Ã³žŠ Ãß°¡ÇÑŽÙ. 
	try 
	{
		// ÀÌÀü ÅžÀÏ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÑŽÙ.
		m_pTiles[cx][cy].deleteCreature(pCreature->getObjectID());

		// µµÂø ÅžÀÏ¿¡ Å©ž®Ã³žŠ Ãß°¡ÇÑŽÙ.
		m_pTiles[nx][ny].addCreature(pCreature);

		// Å©ž®Ã³ÀÇ ÁÂÇ¥¿Í ¹æÇâÀ» Œ³Á€ÇÑŽÙ.
		pCreature->setXYDir(nx, ny, dir);

		try {
			checkMine(this, pCreature, nx, ny);
			checkTrap(this, pCreature);
		} catch ( Throwable & t ) {
			filelog("CheckMineBug.txt", "%s : %s", "moveCreature", t.toString().c_str());
		}

	} 
	catch (NoSuchElementException & nsee) 
	{
		throw Error("ÀÌÀü ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÁžÀçÇÏÁö ŸÊœÀŽÏŽÙ.");
	}
	catch (DuplicatedException & de) 
	{
		throw Error("»õ ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÌ¹Ì ÁžÀçÇÕŽÏŽÙ.");
	}
	catch (Error& e)
	{
		filelog("assertTile.txt", "Zone::moveCreature : %s", e.toString().c_str());
		throw;
	}

	// ŸËŸÆŒ­ GCMove ¶û GCAddMonster/GCAddNPC žŠ ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
	moveCreatureBroadcast(pCreature, cx, cy, nx, ny);

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// add PC
//
// PC žŠ Áž¿¡ ÃÖÃÊ·Î Ãß°¡ÇÑŽÙ. PC ÁÖº¯ÀÇ ŽÙž¥ PCµé¿¡°Ô »õ Å©ž®Ã³ÀÇ ÃâÇöÀ» ŸË·ÁÁÖ°í,
// ÁÖº¯À» œºÄµÇØŒ­ °ŽÃŒµéÀÇ Á€ºžžŠ ¹ÞŸÆ¿ÂŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::addPC(Creature* pCreature, ZoneCoord_t cx, ZoneCoord_t cy, Dir_t dir)
	throw(EmptyTileNotExistException, Error)
{
	__BEGIN_TRY
	__BEGIN_DEBUG

	__BEGIN_PROFILE_ZONE("Z_ADD_PC")

	Assert(pCreature != NULL);
	Assert(pCreature->isPC());

	TPOINT pt = findSuitablePosition(this, cx, cy, pCreature->getMoveMode());

	if (pt.x != -1) 
	{ 
		pCreature->setLastTarget(0);

		// ÁöÁ€µÈ ÁÂÇ¥žŠ Å¬¶óÀÌŸðÆ®·Î ÀüŒÛÇÑŽÙ.
		GCSetPosition gcSetPosition;
		gcSetPosition.setX(pt.x);
		gcSetPosition.setY(pt.y);
		gcSetPosition.setDir(dir);
	
		pCreature->getPlayer()->sendPacket(&gcSetPosition);

		// Å©ž®Ã³ÀÇ ÁÂÇ¥¿Í ¹æÇâÀ» ÁöÁ€ÇÑŽÙ.
		pCreature->setXYDir(pt.x, pt.y, dir);

		// ÀûÀýÇÑ ÅoÀÏÀ» Ã£ŸÒÀžžé, Å©ž®Ã³žŠ œÇÁŠ·Î 
		// PCžÅŽÏÀú¿Í ÅžÀÏ¿¡ °¢°¢ ÁýŸî³ÖŽÂŽÙ.
		m_pTiles[pt.x][pt.y].addCreature(pCreature);

		//checkMine(this, pCreature, pt.x, pt.y);	// ¿©±âŒ­µµ mineÀ» Æø¹ßœÃÄÑŸß ÇÏ³ª..?
	
		m_pPCManager->addCreature(pCreature);

		// Sanctuary ÇÃ·¡±×°¡ ÄÑÁ®ÀÖÀžžé ²šÁØŽÙ.
/*		if ( pCreature->isFlag( Effect::EFFECT_CLASS_SANCTUARY ) && m_pTiles[pt.x][pt.y].getEffect( Effect::EFFECT_CLASS_SANCTUARY ) == NULL )
		{
			pCreature->removeFlag( Effect::EFFECT_CLASS_SANCTUARY );
		}*/

		// ÆÐ¹Ðž® ¿ä±ÝÁŠÀÏ°æ¿ì Default Option ºž³ÊœºžŠ ÁØŽÙ.
		GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pCreature->getPlayer());
		if ( pGamePlayer->isFamilyPayAvailable() && !pCreature->isFlag( Effect::EFFECT_CLASS_FAMILY_BONUS ) )
		{
			PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
			Assert( pPC != NULL );

			pPC->addDefaultOptionSet( DEFAULT_OPTION_SET_FAMILY_PAY );
			addSimpleCreatureEffect( pPC, Effect::EFFECT_CLASS_FAMILY_BONUS );
			pPC->setFlag( Effect::EFFECT_CLASS_INIT_ALL_STAT );
		}

		// EFFECT_CLASS_INIT_ALL_STAT ÀÌ ÄÑÁ® ÀÖÀžžé initAllStatÀ» ºÎž£·Î Flag À» ²öŽÙ.
		if ( pCreature->isFlag( Effect::EFFECT_CLASS_INIT_ALL_STAT ) )
		{
			if ( pCreature->isSlayer() )
			{
				Slayer* pInitSlayer = dynamic_cast<Slayer*>(pCreature);
				Assert( pInitSlayer != NULL );

				SLAYER_RECORD prev;
				pInitSlayer->getSlayerRecord( prev );
				pInitSlayer->initAllStat();
				pInitSlayer->sendModifyInfo( prev );
			}
			else if ( pCreature->isVampire() )
			{
				Vampire* pInitVampire = dynamic_cast<Vampire*>(pCreature);
				Assert( pInitVampire != NULL );

				VAMPIRE_RECORD prev;
				pInitVampire->getVampireRecord( prev );
				pInitVampire->initAllStat();
				pInitVampire->sendModifyInfo( prev );
			}
			else if ( pCreature->isOusters() )
			{
				Ousters* pInitOusters = dynamic_cast<Ousters*>(pCreature);
				Assert( pInitOusters != NULL);

				OUSTERS_RECORD prev;
				pInitOusters->getOustersRecord( prev );
				pInitOusters->initAllStat();
				pInitOusters->sendModifyInfo( prev );
			}

			pCreature->removeFlag( Effect::EFFECT_CLASS_INIT_ALL_STAT );
		}
		
		PlayerCreature *pPC = dynamic_cast<PlayerCreature *>(pCreature);
	
		pPC->sendRealWearingInfo();
		pPC->sendSkillInfo();
		pPC->sendTimeLimitItemInfo();
		pPC->sendRankBonusInfo();
		pPC->sendCurrentQuestInfo();
		pPC->getQuestManager()->adjustQuestStatus();

		GCModifyInformation gcModifyInformation;

		gcModifyInformation.addShortData(MODIFY_DEFENSE,    pPC->getDefense());
		gcModifyInformation.addShortData(MODIFY_PROTECTION, pPC->getProtection());
		gcModifyInformation.addShortData(MODIFY_TOHIT,      pPC->getToHit());
		gcModifyInformation.addShortData(MODIFY_MIN_DAMAGE, pPC->getDamage(ATTR_CURRENT));
		gcModifyInformation.addShortData(MODIFY_MAX_DAMAGE, pPC->getDamage(ATTR_MAX));

		Player* pPlayer = pPC->getPlayer();
		
		if ( pPlayer != NULL )
		{
			pPlayer->sendPacket(&gcModifyInformation);
		}
				pPC->hasTaoZhuang();
		//////////////////////////////////////////////////////////////////////////////
		// ºž³»ŸßÇÒ žÞœÃÁö°¡ ÀÖŽÙžé ºž³œŽÙ.
		// ÀÏŽÜ ž·ŸÆµÐŽÙ. - bezz 2002. 07. 13
		//////////////////////////////////////////////////////////////////////////////
		if ( !pCreature->isFlag( Effect::EFFECT_CLASS_LOGIN_GUILD_MESSAGE ) )
		{
			Statement* pStmt = NULL;
			Result* pResult = NULL;

			BEGIN_DB
			{
				pStmt = g_pDatabaseManager->getConnection( "DARKEDEN" )->createStatement();
				pResult = pStmt->executeQuery( "SELECT Message FROM Messages WHERE Receiver = '%s'", pCreature->getName().c_str() );

				while ( pResult->next() )
				{
					GCSystemMessage message;
					message.setMessage( pResult->getString(1) );
					pCreature->getPlayer()->sendPacket( &message );
				}

				pStmt->executeQuery( "DELETE FROM Messages WHERE Receiver = '%s'", pCreature->getName().c_str() );

				SAFE_DELETE( pStmt );
			}
			END_DB(pStmt)

			pCreature->setFlag( Effect::EFFECT_CLASS_LOGIN_GUILD_MESSAGE );
		}

		//////////////////////////////////////////////////////////////////////////////
		// PREMIUM_HALF_EVENT °¡ on µÇŸî ÀÖ°í À¯·áÁžÀÌžé Å¬¶óÀÌŸðÆ®¿¡ ŸËž°ŽÙ.
		//////////////////////////////////////////////////////////////////////////////
		if ( g_pVariableManager->getVariable( PREMIUM_HALF_EVENT )
			&& ( m_ZoneID == 61 || m_ZoneID == 64 || m_ZoneID == 1007 )
			)
		{
			GCNoticeEvent gcNoticeEvent;
			gcNoticeEvent.setCode( NOTICE_EVENT_PREMIUM_HALF_START );

			pCreature->getPlayer()->sendPacket( &gcNoticeEvent );
		}

		// ÁÖº¯ÀÇ PCµé¿¡°Ô ŸËž± GCAddSlayer or GCAddVampire ÆÐÅ¶À» »ýŒºÇÑŽÙ.
		Creature::CreatureClass CClass = pCreature->getCreatureClass();
		if (CClass == Creature::CREATURE_CLASS_SLAYER)
		{
			Slayer* pSlayer = dynamic_cast<Slayer*>(pCreature);
			GCAddSlayer gcAddSlayer;
			makeGCAddSlayer(&gcAddSlayer, pSlayer);

			scan(pCreature, pt.x, pt.y, &gcAddSlayer);

			// ŽÉ·ÂÄ¡ 40 ÀÌ»óÀÎ °æ¿ì ŸßÀü»ç·ÉºÎ¿¡Œ­ ÂÑ°Ü³­ŽÙ. by sigi. 2002.11.7
			checkNewbieTransportToGuild(pSlayer);
		}
		else if (CClass == Creature::CREATURE_CLASS_VAMPIRE)
		{
			Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
			GCAddVampire gcAddVampire;
			makeGCAddVampire(&gcAddVampire, pVampire);

			scan(pCreature, pt.x, pt.y, &gcAddVampire);

			// ¹ìÆÄÀÌŸî¶óžé Æ÷Å»À» ÀÌ¿ëÇØ ¿ÔÀ» °¡ŽÉŒºÀÌ ÀÖÀž¹Ç·Î,
			// ÇÃ·¡±×žŠ ²šÁØŽÙ.
			if (pVampire->isFlag(Effect::EFFECT_CLASS_VAMPIRE_PORTAL))
			{
				pVampire->removeFlag(Effect::EFFECT_CLASS_VAMPIRE_PORTAL);
			}
		}
		else if (CClass == Creature::CREATURE_CLASS_OUSTERS)
		{
			Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);
			GCAddOusters gcAddOusters;
			makeGCAddOusters(&gcAddOusters, pOusters);

			scan(pCreature, pt.x, pt.y, &gcAddOusters);
		}
		else
		{
			throw Error("invalid creature class. must be slayer or vampire...");
		}

		// ÆÄÆŒ¿¡ °¡ÀÔµÇŸî ÀÖŽÙžé ·ÎÄÃ ÆÄÆŒ¿¡ °¡ÀÔœÃÅ²ŽÙ.
		uint PartyID = pCreature->getPartyID();
		if (PartyID != 0)
		{
			// ÆÄÆŒ°¡ ÀÖŽÙžé °Á ŽõÇÑŽÙ.
			m_pLocalPartyManager->addPartyMember(PartyID, pCreature);
		}

		// ¿ä±Ý Á€ºžžŠ ºž¿©ÁØŽÙ.
		#if !defined(__CONNECT_BILLING_SYSTEM__) && ( defined(__PAY_SYSTEM_ZONE__) || defined(__PAY_SYSTEM_FREE_LIMIT__) )
			if (pCreature->isPC())
			{
				GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pCreature->getPlayer());

				// °ÔÀÓ¹æÀÎ °æ¿ì¿¡
				// À¯·á »ç¿ëÁßÀÌžé
				// œÃ°£ÀÌ Ÿóž¶ ³²Áö ŸÊŸÒÀ» °æ¿ì¿¡ ¿ä±Ý Á€ºžžŠ Ç¥œÃÇØÁØŽÙ.
				if ((pGamePlayer->isPayPlaying() || pGamePlayer->isPremiumPlay())
					&& pGamePlayer->getPayType()==PAY_TYPE_TIME)
				{
					Timeval currentTime;
					getCurrentTime(currentTime);
					Timeval payTime = pGamePlayer->getPayPlayTime(currentTime);

					int usedMin = payTime.tv_sec/60;
					int remainMin = pGamePlayer->getPayPlayAvailableHours()-usedMin;

					// PC¹æÀº ³²Àº œÃ°£ÀÌ 5œÃ°£(300ºÐ) ÀÌÇÏÀÏ ¶§ Ãâ·Â
					if (pGamePlayer->getPayPlayType()==PAY_PLAY_TYPE_PCROOM)
					{
						//cout << "PC¹æ »ç¿ëœÃ°£ : " << usedMin << "/" << pGamePlayer->getPayPlayAvailableHours() << endl;

						if (remainMin <= 300)
						{
							char str[80];
                            sprintf(str, g_pStringPool->c_str( STRID_PCROOM_REMAIN_PLAY_TIME ),
                                            remainMin );
							//sprintf(str, "[PC¹æ] »ç¿ëœÃ°£ÀÌ %dºÐ ³²ŸÒœÀŽÏŽÙ.", remainMin);
							GCSystemMessage gcSystemMessage;
							gcSystemMessage.setMessage(str);
							pGamePlayer->sendPacket (&gcSystemMessage);
						}
					}
					// °³ÀÎÀº ³²Àº œÃ°£ÀÌ 1œÃ°£(60ºÐ) ÀÌÇÏÀÏ ¶§ Ãâ·Â
					else if (pGamePlayer->getPayPlayType()==PAY_PLAY_TYPE_PERSON)
					{
						if (remainMin <= 60)
						{
							char str[80];
                            sprintf( str, g_pStringPool->c_str( STRID_PERSONAL_REMAIN_PLAY_TIME ),
                                            remainMin );
							//sprintf(str, "[°³ÀÎ] »ç¿ëœÃ°£ÀÌ %dºÐ ³²ŸÒœÀŽÏŽÙ.", remainMin);
							GCSystemMessage gcSystemMessage;
							gcSystemMessage.setMessage(str);
							pGamePlayer->sendPacket (&gcSystemMessage);
						}
					}
				}
			}
		#endif	

		// ºÒ±âµÕ
		if (isMasterLair() && m_pMasterLairManager!=NULL)
		{
			MasterLairInfo* pInfo = g_pMasterLairInfoManager->getMasterLairInfo( getZoneID() );
		    Assert(pInfo!=NULL);

			if (m_pMasterLairManager->getCurrentEvent()==MasterLairManager::EVENT_WAITING_PLAYER)
			{
				// ¿¬ŒÓÀûÀÎ ºÒ±âµÕ ÀÌÆåÆ®°¡ ÀÖŽÂ °æ¿ì¿¡ ŸË·ÁÁØŽÙ.
				if (m_pEffectManager->findEffect( Effect::EFFECT_CLASS_CONTINUAL_GROUND_ATTACK )!=NULL)
				{
					GCNoticeEvent gcNoticeEvent;
					gcNoticeEvent.setCode( NOTICE_EVENT_CONTINUAL_GROUND_ATTACK );
					gcNoticeEvent.setParameter( pInfo->getStartDelay() );   // ÃÊ

					broadcastPacket( &gcNoticeEvent );
				}
			}
		}

		//-----------------------------------------------------------------
		// ŒŒ±Ý Àû¿ëµÇŽÂ °æ¿ì
		//-----------------------------------------------------------------
/*		if (isCastle())
		{
			PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);	

			int itemTaxRatio = g_pCastleInfoManager->getItemTaxRatio( pPC );

			if (itemTaxRatio > 100)
			{
				GCNoticeEvent gcNoticeEvent;
				gcNoticeEvent.setCode( NOTICE_EVENT_SHOP_TAX_CHANGE );
				gcNoticeEvent.setParameter( (uint)itemTaxRatio );

				pPC->getPlayer()->sendPacket( &gcNoticeEvent );
			}
		}*/

		//-----------------------------------------------------------------
		// ÀüÀï ÁßÀÎ °æ¿ìŽÂ ÀüÀïÁ€ºžžŠ ºž³»ÁØŽÙ.
		//-----------------------------------------------------------------
		if (g_pWarSystem->isWarActive())
		{
			PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);	
			g_pWarSystem->sendGCWarList( pPC->getPlayer() );
		}

		if ( g_pFlagManager->hasFlagWar() && g_pFlagManager->isFlagAllowedZone( getZoneID() ) )
		{
			Player* pPlayer = pCreature->getPlayer();
			if ( pPlayer != NULL ) pPlayer->sendPacket( g_pFlagManager->getStatusPacket() );
		}

		if ( m_pLevelWarManager != NULL && m_pLevelWarManager->hasWar() )
		{
			// ·¹º§º° ÀüÀï ÁßÀÌžé žÕ°¡ ºž³»ÁàŸß µÉ µí
			PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
			m_pLevelWarManager->sendGCWarList( pPC->getPlayer() );
#ifdef __CONTRIBUTION_SYSTEM__
			// HolyLandManager ¿¡ À¯Àú PC Á€ºžžŠ Ãß°¡ÇÑŽÙ.
			pPC->addLevelWarCheckPoint(); // ŒºŒ­Àü ÃâÃœ

#endif
		}

		//-----------------------------------------------------------------
		// ŸÆŽãÀÇ ŒºÁö¿¡ µéŸî¿Â °æ¿ìŽÂ ÀÌÆåÆ®žŠ »Ñ·ÁÁØŽÙ.
		//-----------------------------------------------------------------
		// ÀÌÀü¿¡ ÀÖŽø ÁžÀ» ÃŒÅ©ÇØŸß µÉ°Å °°Àºµ¥? -_-;
		//-----------------------------------------------------------------
		//if (isHolyLand())
		//{
		sendHolyLandWarpEffect( pCreature );
		//}

		if (isHolyLand())
		{
			if ( g_pWarSystem->hasActiveRaceWar() )
			{
				PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);	
				g_pShrineInfoManager->sendBloodBibleStatus( pPC );

				pPC->getPlayer()->sendPacket( RegenZoneManager::getInstance()->getStatusPacket() );
#ifdef __CONTRIBUTION_SYSTEM__
				// HolyLandManager ¿¡ À¯Àú PC Á€ºžžŠ Ãß°¡ÇÑŽÙ.
				pPC->addHolyWarCheckPoint(); // ŒºŒ­Àü ÃâÃœ

#endif
			}
			else
			{
				GCHolyLandBonusInfo gcHolyLandBonusInfo;
				g_pBloodBibleBonusManager->makeHolyLandBonusInfo( gcHolyLandBonusInfo );
				pCreature->getPlayer()->sendPacket( &gcHolyLandBonusInfo );
			}
		}

		if ( g_pSweeperBonusManager->isAble( getZoneID() ) && g_pLevelWarZoneInfoManager->isCreatureBonusZone( pCreature, getZoneID() ) )
		{
			GCSweeperBonusInfo gcSweeperBonusInfo;
			g_pSweeperBonusManager->makeSweeperBonusInfo( gcSweeperBonusInfo );
			pCreature->getPlayer()->sendPacket( &gcSweeperBonusInfo );
//			pCreature->setFlag( Effect::EFFECT_CLASS_INIT_ALL_STAT );
		}
/*
		// 2007 01 03 œºÀ§ÆÛ ºž³Êœº Á€ºžžŠ ŽÙ ºž³»ÁØŽÙ
		GCSweeperBonusInfo gcSweeperBonusInfo;
		g_pSweeperBonusManager->makeSweeperBonusInfo( gcSweeperBonusInfo );
		pCreature->getPlayer()->sendPacket( &gcSweeperBonusInfo );
*/
		// Player ¿¡°Ô GCItemNameInfoList ÆÐÅ¶À» ºž³»ÁØŽÙ
/*		PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);	
		if ( !pPC->isEmptyItemNameInfoList() )
		{
			GCItemNameInfoList	gcItemNamInfoList;
			makeGCItemNameInfoList( &gcItemNamInfoList, pPC );

			pPC->getPlayer()->sendPacket( &gcItemNamInfoList );
		}*/

		// PKÁž¿¡Œ­ Á×ŸîŒ­ µÇ»ìŸÆ³ªŽÂ °æ¿ì ºÎÈ° ÀÌÆåÆ®°¡ ºÙŽÂŽÙ.
		if ( pCreature->isFlag( Effect::EFFECT_CLASS_PK_ZONE_RESURRECTION ) )
		{
			Effect* pEffect = pCreature->findEffect( Effect::EFFECT_CLASS_PK_ZONE_RESURRECTION );
			if ( pEffect != NULL )
			{
				// Effect°¡ ³¡³ªŒ­ »ç¶óÁú ¶§ ºÎÈ° ÀÌÆåÆ® ºÙ¿©ÁÖ¶óŽÂ ÆÐÅ¶ÀÌ ³¯¶ó°£ŽÙ.
				pEffect->setDeadline(0);
			}
			else
			{
				pCreature->removeFlag( Effect::EFFECT_CLASS_PK_ZONE_RESURRECTION );
			}
		}

		// ž· »ýŒºµÈ ³ÑÀÌ¶óžé žÕ°¡žŠ ºž³»ÁØŽÙ.
		if ( pPC->getFlagSet()->isOn(FLAGSET_NOT_JUST_CREATED) )
		{
			GCNoticeEvent gcNoticeEvent;
			gcNoticeEvent.setCode( NOTICE_EVENT_WELCOME_MESSAGE );
			pPC->getPlayer()->sendPacket( &gcNoticeEvent );

			pPC->getFlagSet()->turnOff(FLAGSET_NOT_JUST_CREATED);
			pPC->getFlagSet()->save(pPC->getName());

			GCNoticeEvent gcNoticeEvent2;
			gcNoticeEvent2.setCode( NOTICE_EVENT_LOGIN_JUST_NOW );
			gcNoticeEvent2.setParameter( g_pVariableManager->getHeadPriceBonus() );

			pPC->getPlayer()->sendPacket( &gcNoticeEvent2 );

			pPC->setFlag( Effect::EFFECT_CLASS_JUST_LOGIN );

			if ( g_pVariableManager->getVariable(CHOBO_EVENT) )
			{
				pPC->getGQuestManager()->getGQuestInventory().saveOne(pPC->getName(),13);
				pPC->getPlayer()->sendPacket( pPC->getGQuestManager()->getGQuestInventory().getInventoryPacket() );
				gcNoticeEvent.setCode( NOTICE_EVENT_GIVE_PRESENT_1 );
				pPC->getPlayer()->sendPacket( &gcNoticeEvent );
			}

#ifdef __METRO_SERVER__
			if ( g_pVariableManager->getVariable(EVENT_LEVELUP_200604) != 0 )
			{
				// ·¹º§Ÿ÷ ÀÌº¥Æ®¿ë Á€ºž »ýŒº
				Statement* pStmt = NULL;
				BEGIN_DB
				{
					pStmt = g_pDatabaseManager->getConnection("DARKEDEN")->createStatement();
					pStmt->executeQuery( "REPLACE INTO EventLevelUp VALUES ( '%s', '%s', %d, 0, 0, 0 )", pPC->getPlayer()->getID().c_str(), pPC->getName().c_str(), (int)pPC->getRace()+1 );

					SAFE_DELETE( pStmt );
				}
				END_DB( pStmt )
			}

			{
				Statement* pStmt = NULL;
				BEGIN_DB
				{
					pStmt = g_pDatabaseManager->getConnection("DARKEDEN")->createStatement();
					pStmt->executeQuery( "REPLACE INTO RedistributeAttr50Count VALUES ( '%s', '%s', %d, 50 )", pPC->getPlayer()->getID().c_str(), pPC->getName().c_str(), (int)pPC->getRace()+1 );

					SAFE_DELETE( pStmt );
				}
				END_DB( pStmt )
			}
#endif
		}
		else if ( !pPC->isFlag( Effect::EFFECT_CLASS_JUST_LOGIN ) )
		{
#ifdef __METRO_SERVER__
			// ÄÄ¹é ÀÌº¥Æ® ±€°í
			Statement* pStmt = NULL;
			Result* pResult = NULL;
			BEGIN_DB
			{
				if ( g_pVariableManager->getVariable(EVENT_COMEBACK_200604) != 0 )
				{
					pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();
					pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200604 WHERE PlayerID = '%s' AND RecvItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

					if ( pResult->next() )
					{
						GCNPCResponse response;
						response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
						response.setParameter( YOU_CAN_GET_EVENT_COMEBACK_200604_ITEM );
						pPC->getPlayer()->sendPacket( &response );
					}

					pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200604 WHERE PlayerID = '%s' AND PayPremiumDate <> '0000-00-00' AND RecvPremiumItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

					if ( pResult->next() )
					{
						GCNPCResponse response;
						response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
						response.setParameter( YOU_CAN_GET_EVENT_COMEBACK_200604_PREMIUM_ITEM );
						pPC->getPlayer()->sendPacket( &response );
					}

					SAFE_DELETE( pStmt );
				}

				/*
				pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();
				pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200501Main WHERE PlayerID = '%s' AND RecvItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

				if ( pResult->next() )
				{
					GCNPCResponse response;
					response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
					response.setParameter( YOU_CAN_GET_EVENT_200501_COMBACK_ITEM );
					pPC->getPlayer()->sendPacket( &response );
				}

				pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200501Main WHERE PlayerID = '%s' AND PayPremiumDate <> '0000-00-00' AND RecvPremiumItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

				if ( pResult->next() )
				{
					GCNPCResponse response;
					response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
					response.setParameter( YOU_CAN_GET_EVENT_200501_COMBACK_PREMIUM_ITEM );
					pPC->getPlayer()->sendPacket( &response );
				}

				pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200501Recommend WHERE PlayerID = '%s' AND RecvItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

				if ( pResult->next() )
				{
					GCNPCResponse response;
					response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
					response.setParameter( YOU_CAN_GET_EVENT_200501_COMBACK_RECOMMEND_ITEM );
					pPC->getPlayer()->sendPacket( &response );
				}

				pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200507Main WHERE PlayerID = '%s' AND RecvItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

				if ( pResult->next() )
				{
					GCNPCResponse response;
					response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
					response.setParameter( YOU_CAN_GET_EVENT_200507_COMEBACK_ITEM );
					pPC->getPlayer()->sendPacket( &response );
				}

				pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200507Main WHERE PlayerID = '%s' AND PayPremiumDate <> '0000-00-00' AND RecvPremiumItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

				if ( pResult->next() )
				{
					GCNPCResponse response;
					response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
					response.setParameter( YOU_CAN_GET_EVENT_200507_COMEBACK_PREMIUM_ITEM );
					pPC->getPlayer()->sendPacket( &response );
				}

				pResult = pStmt->executeQuery( "SELECT PlayerID FROM Event200507Recommend WHERE PlayerID = '%s' AND RecvItemDate = '0000-00-00'", pPC->getPlayer()->getID().c_str() );

				if ( pResult->next() )
				{
					GCNPCResponse response;
					response.setCode( NPC_RESPONSE_SHOW_COMMON_MESSAGE_DIALOG );
					response.setParameter( YOU_CAN_GET_EVENT_200507_COMEBACK_RECOMMEND_ITEM );
					pPC->getPlayer()->sendPacket( &response );
				}
				*/
			}
			END_DB(pStmt);
#endif

			if ( g_pVariableManager->getVariable( TODAY_IS_HOLYDAY ) )
			{
				GCNoticeEvent gcNoticeEvent;
				gcNoticeEvent.setCode( NOTICE_EVENT_HOLYDAY );
				gcNoticeEvent.setParameter( g_pVariableManager->getVariable( TODAY_IS_HOLYDAY ) );

				pPC->getPlayer()->sendPacket( &gcNoticeEvent );
			}

//			if ( canEnterBeginnerZone( pPC ) && getZoneID() != 1122 )
			if ( canEnterBeginnerZone( pPC ) )
			{
				int year = VSDate::currentDate().year() - 2000;
				int month = VSDate::currentDate().month();
				int day = VSDate::currentDate().day();
				int hour = VSTime::currentTime().hour();
				GCNoticeEvent gcNoticeEvent;
				gcNoticeEvent.setCode( NOTICE_EVENT_ENTER_BEGINNER_ZONE );
				gcNoticeEvent.setParameter( (year * 1000000) + (month * 10000) + (day * 100) + hour );
				pPC->getPlayer()->sendPacket( &gcNoticeEvent );
			}

			if ( g_pVariableManager->isWarActive() && g_pVariableManager->isAutoStartRaceWar() && g_pWarSystem->isRaceWarToday() )
			{
				GCNoticeEvent gcNoticeEvent;
				gcNoticeEvent.setCode( NOTICE_EVENT_RACE_WAR_SOON );
				gcNoticeEvent.setParameter( g_pWarSystem->getRaceWarTimeParam() );
				pPC->getPlayer()->sendPacket( &gcNoticeEvent );
			}

			if ( g_pVariableManager->isActiveLevelWar() )
			{
				ZoneID_t levelWarZoneId = g_pLevelWarZoneInfoManager->getCreatureZoneID( pCreature );

//				cout << "ZoneID : " << levelWarZoneId << endl;
				if ( levelWarZoneId != 1 )
				{
					Zone* pLevelZone = getZoneByZoneID(levelWarZoneId);
					Assert( pLevelZone != NULL );

					LevelWarManager* pLevelWarManager = pLevelZone->getLevelWarManager();
					Assert( pLevelWarManager != NULL );
					
					if ( pLevelWarManager->hasToDayWar() )
					{
						int year = VSDate::currentDate().year() - 2000;
						int month = VSDate::currentDate().month();
						int day = VSDate::currentDate().day();
						int hour = VSTime::currentTime().hour();
						int level = 0;
						if (levelWarZoneId == 1131)
						level = 1;
						else if (levelWarZoneId == 1132)
						level = 2;
						else if (levelWarZoneId == 1133)
						level = 3;
						else if (levelWarZoneId == 1134)
						level = 4;

						GCNoticeEvent gcNoticeEvent;
						gcNoticeEvent.setCode( NOTICE_EVENT_LEVEL_WAR_ARRANGED );
//						gcNoticeEvent.setParameter( ((DWORD)((DWORD)month << 24)) | ((DWORD)((DWORD)day << 16)) | ((DWORD)((DWORD)hour << 8)) | ((DWORD)((DWORD)level)) );
						gcNoticeEvent.setParameter( (level * 100000000) + (year * 1000000) + (month * 10000) + (day * 100) + hour );
						pPC->getPlayer()->sendPacket( &gcNoticeEvent );
					}

				}
			}

			GCNoticeEvent gcNoticeEvent;
			gcNoticeEvent.setCode( NOTICE_EVENT_LOGIN_JUST_NOW );
			gcNoticeEvent.setParameter( g_pVariableManager->getHeadPriceBonus() );

			pPC->getPlayer()->sendPacket( &gcNoticeEvent );

			pPC->setFlag( Effect::EFFECT_CLASS_JUST_LOGIN );
		}
//1217 wlzzi - ŒÒÈ¯µÈ ÆêÀÌ ÀÖÀ» ¶§ÀÇ Æê Á€ºž : SummonÁ€ºžžŠ 1·Î ºž³»µµ·Ï..
//		if ( pPC->getPetInfo() != NULL ) sendPetInfo( pGamePlayer );
		if ( pPC->getPetInfo() != NULL ) sendPetInfo( pGamePlayer, false, 2 );
		
		// Áž ÀÌµ¿ÇÒ¶§  ³ÖŸîÁÖŽÂ ÆÐÅ¶
		Packet* pNicknamePacket = pPC->getNicknameBook()->getNicknameBookListPacket();
		pPC->getPlayer()->sendPacket( pNicknamePacket );
		SAFE_DELETE( pNicknamePacket );

		pPC->getGQuestManager()->refreshQuest(false);

		Packet* pGQuestPacket = pPC->getGQuestManager()->getStatusInfoPacket();
		pPC->getPlayer()->sendPacket( pGQuestPacket );
		SAFE_DELETE( pGQuestPacket );

		pGQuestPacket = pPC->getGQuestManager()->getGQuestInventory().getInventoryPacket();
		pPC->getPlayer()->sendPacket( pGQuestPacket );

		// GCUnionOfferList
		//

		GCUnionOfferList	gcUnionOfferList;
		
		{
			GuildUnion *pUnion = GuildUnionManager::Instance().getGuildUnion( pPC->getGuildID() );
			if(pUnion != NULL)
			{
			//	cout << "GuildUNION : UnionÀÌ ÀÖŽÂ PlayerCreature" << endl;

				if( g_pGuildManager->isGuildMaster ( pPC->getGuildID(), pPC ) )
			//		cout << "GuildUNION : PC°¡ GuildMasterŽÙ" << endl;
			
				if( pUnion->getMasterGuildID() == pPC->getGuildID() )
			//		cout << "GuildUNION : ¿¬ÇÕÀÇ ž¶œºÅÍ ±æµå°¡ ³» ±æµåŽÙ" << endl;
				
				// ¿äÃ»ÇÑ³ðÀÌ Áö°¡ ŒÓÇÑ ±æµåÀÇ ž¶œºÅÍÀÎ°¡? || ¿¬ÇÕÀÇ ž¶œºÅÍ±æµå°¡ ³» ±æµå°¡ žÂ³ª?
				if( g_pGuildManager->isGuildMaster ( pPC->getGuildID(), pPC )
					&& pUnion->getMasterGuildID() == pPC->getGuildID() )
				{
			//		cout << "±×·¯žé..OfferListžŠ žžµéŸîŒ­ ºž³»ÁÖÀÚ.." << endl;

					if(GuildUnionOfferManager::Instance().makeOfferList(pUnion->getUnionID(), gcUnionOfferList ))
					{
						pPC->getPlayer()->sendPacket( &gcUnionOfferList );
					}
					
				}
			}
		}
		
		if ( g_pWarSystem->isSkyBlack() )
		{
			GCNoticeEvent gcNE;
			gcNE.setCode(NOTICE_EVENT_RACE_WAR_IN_5);
			pPC->getPlayer()->sendPacket( &gcNE );
		}

		GCMyStoreInfo myStoreInfo;
		myStoreInfo.setStoreInfo( &(pPC->getStore()->getStoreInfo()) );
		myStoreInfo.setOpenUI(0);
		pPC->getPlayer()->sendPacket( &myStoreInfo );
	
		//pPC->getPlayer()->sendPacket( &gcUnionOfferList );
		
/*		GCNoticeEvent gcNoticeEvent;
		gcNoticeEvent.setCode( NOTICE_EVENT_CROWN_PRICE );
		gcNoticeEvent.setParameter( g_pVariableManager->getVariable(CROWN_PRICE) );
		pPC->getPlayer()->sendPacket( &gcNoticeEvent );*/
		
		this->NotifyAfterEnterZone(pCreature);
	} 
	else 
	{
		ZoneCoord_t tempX = Random(20, m_Width);
		ZoneCoord_t tempY = Random(20, m_Height);
		addPC(pCreature, tempX, tempY, 0);

		// žÆœºÄ«¿îÆ® Áö³ªµµ žø Ã£Àº °æ¿ì Assert
		//throw EmptyTileNotExistException("too many pc in this zone.. or too unlucky");
	}
	
	{
		PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
		pPC->NotifyZoneToMove();
	}


	__END_PROFILE_ZONE("Z_ADD_PC")

	__END_DEBUG
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// detect invisibilityµîÀÇ È¿°ú°¡ »ç¶óÁø °æ¿ì..ºžÀÌŽÂ ³ðÀÌ ŸÈºžÀÌ°Ô µÉ °æ¿ì
// pCreature¿¡°Ô GCDeleteObjectžŠ ºž³»ÁØŽÙ. ºž°í ÀÖŽø invisible creaturežŠ
// deleteÇÑŽÙ. ¶ÇŽÂ ŸÈºžÀÎŽÂ ³ÑÀÌ ºžÀÌ°Ô µÉ °æ¿ìµî..
//////////////////////////////////////////////////////////////////////////////
/*void Zone::updateInvisibleScan(Creature* pCreature)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY

	Assert(pCreature != NULL && pCreature->isPC());

	Coord_t cx = pCreature->getX();
	Coord_t cy = pCreature->getY();
	Player* pPlayer = pCreature->getPlayer();

	// Revealer ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//	EffectRevealer* pEffectRevealer = NULL;
//	if ( pCreature->isFlag(Effect::EFFECT_CLASS_REVEALER) )
//	{
//		pEffectRevealer = dynamic_cast<EffectRevealer*>(pCreature->findEffect(Effect::EFFECT_CLASS_REVEALER));
//		Assert( pEffectRevealer != NULL );
//	}

	// ObservingEey ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
	EffectObservingEye* pEffectObservingEye = NULL;
	if ( pCreature->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
	{
		pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pCreature->findEffect(Effect::EFFECT_CLASS_OBSERVING_EYE));
		//Assert( pEffectObservingEye != NULL );
	}

	EffectGnomesWhisper* pEffectGnomesWhisper = NULL;
	// GnomesWhisper ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
	if ( pCreature->isFlag(Effect::EFFECT_CLASS_GNOMES_WHISPER) )
	{
		pEffectGnomesWhisper = dynamic_cast<EffectGnomesWhisper*>(pCreature->findEffect(Effect::EFFECT_CLASS_GNOMES_WHISPER));
	}

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			// darkness¿µ¿ª Á¶»ç.
			// »çœÇ pCreatureŽÂ Žç¿¬È÷ slayerŽÙ.(updateInvisibleScanÀÌ¹Ç·Î..)
			if (pCreature->isSlayer() || pCreature->isOusters())
			{
				const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
				slist<Object*>::const_iterator itr = objectList.begin();

				for (; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE ; itr++) 
				{
					if ((*itr)->getObjectClass() == Object::OBJECT_CLASS_CREATURE)
					{
						Creature* pPC = dynamic_cast<Creature*>(*itr);
						Assert(pPC != NULL);

						// ÀÚ±â ÀÚœÅÀÏ °æ¿ì Åë°ú
						if ( pCreature == pPC 
							|| pPC->isFlag(Effect::EFFECT_CLASS_GHOST)) continue;

						// ŒûŸîÀÖŽÂ Žë»ó¿¡ ŽëÇØŒ­..
						// SNIPINGÀÌ³ª INVISIBILITY»óÅÂÀÏ °æ¿ì.
						if (pPC->isFlag(Effect::EFFECT_CLASS_INVISIBILITY) && pCreature->getVisionState(ix,iy) >= IN_SIGHT)
						{
							// Detect Invisibility ÀÌÆåÆ®°¡ ÀÖ°Å³ª ¹ìÆÄÀÌŸîžé ºŒ Œö ÀÖŽÙ
							// ObservingEye ÀÌÆåÆ®°¡ ÀÖÀ» °æ¿ì »óŽë¹æÀ» ºŒ Œö ÀÖŽÂ ·¹º§ÀÌ¶óžé
							if ( pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) || pCreature->isVampire() 
								|| ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pPC ) ) 
								|| ( pEffectGnomesWhisper != NULL && pEffectGnomesWhisper->canSeeInvisibility() ) 
							)
							{
								if (pPC->isVampire())
								{
									Vampire* pVampire = dynamic_cast<Vampire*>(pPC);
									GCAddVampire gcAddVampire;

									makeGCAddVampire(&gcAddVampire, pVampire);
									pPlayer->sendPacket(&gcAddVampire);
								}
								else if (pPC->isMonster())
								{
									Monster* pMonster= dynamic_cast<Monster*>(pPC);
									//GCAddMonster gcAddMonster;
									//makeGCAddMonster(&gcAddMonster, pMonster);
									//pPlayer->sendPacket(&gcAddMonster);

									// by sigi
									Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, pCreature );

									if (pAddMonsterPacket!=NULL)
									{
										pPlayer->sendPacket(pAddMonsterPacket);

										delete pAddMonsterPacket;
									}
								}
							}
							else
							{
								GCDeleteObject gcDO;
								gcDO.setObjectID(pPC->getObjectID());
								pPlayer->sendPacket(&gcDO);
							}
						} 
						else if (pPC->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE)) 
						{
							if ( (!pCreature->isVampire() && pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) ) )
//								|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeSniping( pPC ) ) )
							{
								if (pPC->isSlayer())
								{
									Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);
									
									GCAddSlayer gcAddSlayer;
									makeGCAddSlayer(&gcAddSlayer, pSlayer);
									pPlayer->sendPacket(&gcAddSlayer);
								}
								else 
								{
									throw Error("¹ìÆÄÀÌŸî°¡ œº³ªÀÌÇÎ žðµå¿¡ ÀÖŽÙ. ¹ÌÃÄœá~");
								}
							}
							else
							{
								GCDeleteObject gcDO;
								gcDO.setObjectID(pPC->getObjectID());
								pPlayer->sendPacket(&gcDO);
							}
						}
					}
				}
			}// darkness
		}
	}

	__END_CATCH
}*/

//--------------------------------------------------------------------------------
// update hidden scan
// detect hiddenµîÀÇ È¿°ú°¡ »ç¶óÁø °æ¿ì..ºžÀÌŽÂ ³ðÀÌ ŸÈºžÀÌ°Ô µÉ °æ¿ì
// pCreature¿¡°Ô GCDeleteObjectžŠ ºž³»ÁØŽÙ.
// ºž°í ÀÖŽø burrow creaturežŠ deleteÇÑŽÙ. ¶ÇŽÂ ŸÈºžÀÎŽÂ ³ÑÀÌ ºžÀÌ°Ô µÉ °æ¿ìµî..
// ABCD
//--------------------------------------------------------------------------------
/*void Zone::updateHiddenScan(Creature* pCreature)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	Assert(pCreature != NULL && pCreature->isPC());

	Coord_t cx = pCreature->getX();
	Coord_t cy = pCreature->getY();
	Player* pPlayer = pCreature->getPlayer();

	// Revealer ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//	EffectRevealer* pEffectRevealer = NULL;
//	if ( pCreature->isFlag(Effect::EFFECT_CLASS_REVEALER) )
//	{
//		pEffectRevealer = dynamic_cast<EffectRevealer*>(pCreature->findEffect(Effect::EFFECT_CLASS_REVEALER));
//		Assert( pEffectRevealer != NULL );
//	}

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			// darkness¿µ¿ª Á¶»ç.
			// »çœÇ pCreatureŽÂ Žç¿¬È÷ slayerŽÙ.(updateHiddenScanÀÌ¹Ç·Î..)
			if (pCreature->isSlayer())
			{
				const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

				for (slist<Object*>::const_iterator itr = objectList.begin() ; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE ; itr++) 
				{

					if ((*itr)->getObjectClass() == Object::OBJECT_CLASS_CREATURE)
					{
						Creature* pPC = dynamic_cast<Creature*>(*itr);
						Assert(pPC != NULL);
						
						// ÀÚ±â ÀÚœÅÀÏ °æ¿ì Åë°ú
						if ( pCreature == pPC ) continue;

						// ŒûŸîÀÖŽÂ Žë»ó¿¡ ŽëÇØŒ­..
						if (pPC->isFlag(Effect::EFFECT_CLASS_HIDE) && 
								pCreature->getVisionState(ix,iy) >= IN_SIGHT)
						{
							if ( pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) || pCreature->isVampire()  )
//								|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide( pPC ) ) )
							{
								GCAddBurrowingCreature gcABC;
								gcABC.setObjectID(pPC->getObjectID());
								gcABC.setName(pPC->getName());
								gcABC.setX(ix);
								gcABC.setY(iy);
								pPlayer->sendPacket(&gcABC);
							}
							else
							{
								GCDeleteObject gcDO;
								gcDO.setObjectID(pPC->getObjectID());
								pPlayer->sendPacket(&gcDO);
							}
						}
					}
				}
			}// darkness
		}
	}

	__END_CATCH
}*/


//////////////////////////////////////////////////////////////////////////////
// Detect ±âŽÉÀÌ »ý±â°Å³ª ŸøŸîÁú °æ¿ì.
// ºžŽÂ Creature ÀÇ Creature Ãß°¡ »èÁŠ Ã³ž®
// ŸÆ¿ìœºÅÍœº ¿ë
//////////////////////////////////////////////////////////////////////////////
/*void Zone::updateDetectScan(Creature* pCreature)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY

	Assert(pCreature != NULL && pCreature->isPC());

	Coord_t cx = pCreature->getX();
	Coord_t cy = pCreature->getY();
	Player* pPlayer = pCreature->getPlayer();

	EffectGnomesWhisper* pEffectGnomesWhisper = NULL;
	if ( pCreature->isFlag( Effect::EFFECT_CLASS_GNOMES_WHISPER ) )
	{
		pEffectGnomesWhisper = dynamic_cast<EffectGnomesWhisper*>(pCreature->findEffect(Effect::EFFECT_CLASS_GNOMES_WHISPER));
	}

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			if ( pCreature->getVisionState(ix,iy) == OUT_OF_SIGHT ) continue;

			if (pCreature->isOusters())
			{
				const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
				slist<Object*>::const_iterator itr = objectList.begin();

				for (; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE ; itr++) 
				{
					if ((*itr)->getObjectClass() == Object::OBJECT_CLASS_CREATURE)
					{
						Creature* pPC = dynamic_cast<Creature*>(*itr);
						Assert(pPC != NULL);

						// ÀÚ±â ÀÚœÅÀÏ °æ¿ì Åë°ú
						if ( pCreature == pPC 
							|| pPC->isFlag(Effect::EFFECT_CLASS_GHOST)) continue;

						if ( pPC->isSlayer() )
						{
							if ( pPC->isFlag( Effect::EFFECT_CLASS_SNIPING_MODE ) )
							{
								if ( canSee( pCreature, pPC, NULL, pEffectGnomesWhisper ) )
								{
									Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);
									
									GCAddSlayer gcAddSlayer;
									makeGCAddSlayer(&gcAddSlayer, pSlayer);
									pPlayer->sendPacket(&gcAddSlayer);
								}
								else
								{
									GCDeleteObject gcDO;
									gcDO.setObjectID(pPC->getObjectID());
									pPlayer->sendPacket(&gcDO);
								}
							}
						}
						else if ( pPC->isVampire() )
						{
							if ( pPC->isFlag( Effect::EFFECT_CLASS_INVISIBILITY ) )
							{
								if ( canSee( pCreature, pPC, NULL, pEffectGnomesWhisper ) )
								{
									Vampire* pVampire = dynamic_cast<Vampire*>(pPC);
									GCAddVampire gcAddVampire;

									makeGCAddVampire(&gcAddVampire, pVampire);
									pPlayer->sendPacket(&gcAddVampire);
								}
								else
								{
									GCDeleteObject gcDO;
									gcDO.setObjectID(pPC->getObjectID());
									pPlayer->sendPacket(&gcDO);
								}
							}

							if ( pPC->isFlag( Effect::EFFECT_CLASS_HIDE ) )
							{
								if ( canSee( pCreature, pPC, NULL, pEffectGnomesWhisper ) )
								{
									GCAddBurrowingCreature gcABC;
									gcABC.setObjectID(pPC->getObjectID());
									gcABC.setName(pPC->getName());
									gcABC.setX(ix);
									gcABC.setY(iy);
									pPlayer->sendPacket(&gcABC);
								}
								else
								{
									GCDeleteObject gcDO;
									gcDO.setObjectID(pPC->getObjectID());
									pPlayer->sendPacket(&gcDO);
								}
							}
						}
						else if ( pPC->isMonster() )
						{
							if ( pPC->isFlag( Effect::EFFECT_CLASS_INVISIBILITY ) || pPC->isFlag( Effect::EFFECT_CLASS_HIDE ) )
							{
								if ( canSee( pCreature, pPC, NULL, pEffectGnomesWhisper ) )
								{
									Monster* pMonster= dynamic_cast<Monster*>(pPC);

									Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, pCreature );

									if (pAddMonsterPacket!=NULL)
									{
										pPlayer->sendPacket(pAddMonsterPacket);

										delete pAddMonsterPacket;
									}
								}
								else
								{
									GCDeleteObject gcDO;
									gcDO.setObjectID(pPC->getObjectID());
									pPlayer->sendPacket(&gcDO);
								}
							}
						}
					}
				}
			}
		}
	}

	__END_CATCH
}*/

//--------------------------------------------------------------------------------
// update mine scan
// detect mineµîÀÇ È¿°ú°¡ »ç¶óÁø °æ¿ì..ºžÀÌŽÂ mineÀÌ ŸÈºžÀÌ°Ô µÉ °æ¿ì
// pCreature¿¡°Ô GCDeleteObjectžŠ ºž³»ÁØŽÙ.
//--------------------------------------------------------------------------------
void Zone::updateMineScan(Creature* pCreature)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	Assert(pCreature != NULL && pCreature->isPC());

	Coord_t cx = pCreature->getX();
	Coord_t cy = pCreature->getY();
	Player* pPlayer = pCreature->getPlayer();

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			if ( pCreature->getVisionState(ix,iy) == OUT_OF_SIGHT ) continue;

			// »çœÇ pCreatureŽÂ Žç¿¬È÷ slayerŽÙ.(updateMineScanÀÌ¹Ç·Î..)
			if (pCreature->isSlayer())
			{
				Item* pItem = m_pTiles[ix][iy].getItem();
				if (pItem)
				{
					if (pItem->getItemClass() == Item::ITEM_CLASS_MINE && pItem->isFlag(Effect::EFFECT_CLASS_INSTALL))
					{
						if (pCreature->isFlag(Effect::EFFECT_CLASS_REVEALER) )
						{
							
							GCAddInstalledMineToZone gcAddMine;
							
							makeGCAddInstalledMineToZone(&gcAddMine, pItem, ix, iy);

							pPlayer->sendPacket(&gcAddMine);
						} else {
							GCDeleteObject gcDO;
							gcDO.setObjectID(pItem->getObjectID());
							pPlayer->sendPacket(&gcDO);
						}
					}
				}
			}// darkness
		}
	}

	__END_CATCH
}


void Zone::updateViewAbility(Creature* pCreature, const ViewAbility& prevView)
{
	__BEGIN_TRY

	Assert(pCreature != NULL && pCreature->isPC());

	Coord_t cx = pCreature->getX();
	Coord_t cy = pCreature->getY();
	Player* pPlayer = pCreature->getPlayer();

	ViewAbility* pCurView = pCreature->getViewAbility();

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			if ( pCreature->getVisionState(ix,iy) == OUT_OF_SIGHT ) continue;

			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

			for (slist<Object*>::const_iterator itr = objectList.begin() ; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE ; itr++) 
			{
				if ((*itr)->getObjectClass() == Object::OBJECT_CLASS_CREATURE)
				{
					Creature* pTarget = dynamic_cast<Creature*>(*itr);
					Assert(pTarget != NULL);
					
					// ÀÚ±â ÀÚœÅÀÏ °æ¿ì Åë°ú
					if ( pCreature == pTarget ) continue;

					bool prevCanSee = prevView.canSee(pTarget);
					bool curCanSee = pCurView->canSee(pTarget);

					// ºŒ Œö Ÿø°Ô µÈ °æ¿ì
					if ( prevCanSee && !curCanSee )
					{
						GCDeleteObject gcDO;
						gcDO.setObjectID( pTarget->getObjectID() );
						pPlayer->sendPacket(&gcDO);
					}
					// ºŒ Œö ÀÖ°Ô µÈ °æ¿ì
					else if ( curCanSee && !prevCanSee )
					{
						Packet* pAddPacket = pTarget->getAddPacket();
						pPlayer->sendPacket(pAddPacket);
					}
				}
			}
		}
	}

	__END_CATCH
}

void Zone::updateViewable(Creature* pCreature, const Viewable& prevViewable)
{
	__BEGIN_TRY

	Assert(pCreature != NULL);

	Coord_t cx = pCreature->getX();
	Coord_t cy = pCreature->getY();

	Viewable* pCurViewable = pCreature->getViewable();

	GCDeleteObject gcDO;
	gcDO.setObjectID( pCreature->getObjectID() );

	Packet* pAddPacket = pCreature->getAddPacket();
	Assert( pAddPacket != NULL );

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

			for (slist<Object*>::const_iterator itr = objectList.begin() ; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE ; itr++) 
			{
				if ((*itr)->getObjectClass() == Object::OBJECT_CLASS_CREATURE)
				{
					Creature* pViewer = dynamic_cast<Creature*>(*itr);
					Assert(pViewer != NULL);

					if ( pViewer->getVisionState(cx,cy) == OUT_OF_SIGHT ) continue;

					// ÀÚ±â ÀÚœÅÀÏ °æ¿ì Åë°ú
					if ( pCreature == pViewer ) continue;

					if ( pViewer->isPC() )
					{
						Player* pPlayer = pViewer->getPlayer();

						if ( pPlayer == NULL ) continue;

						bool prevCanSee = pViewer->getViewAbility()->canSee( &prevViewable );
						bool curCanSee = pViewer->getViewAbility()->canSee( pCurViewable );

						// ºŒ Œö Ÿø°Ô µÈ °æ¿ì
						if ( prevCanSee && !curCanSee )
						{
							pPlayer->sendPacket( &gcDO );
						}
						// ºŒ Œö ÀÖ°Ô µÈ °æ¿ì
						else if ( curCanSee && !prevCanSee )
						{
							pPlayer->sendPacket( pAddPacket );
						}
					}
				}
			}
		}
	}

	__END_CATCH
}

//--------------------------------------------------------------------------------
// add Creature
// Å©ž®Ã³°¡ Áž¿¡ ÃÖÃÊ·Î µéŸî°¥ ¶§, Å©ž®Ã³ ÁÖº¯ÀÇ PCµé¿¡°Ô »õ Å©ž®Ã³ÀÇ ÃâÇöÀ» ŸË·ÁÁØŽÙ.
//--------------------------------------------------------------------------------
void Zone::addCreature(Creature* pCreature, ZoneCoord_t cx, ZoneCoord_t cy, Dir_t dir)
	throw(EmptyTileNotExistException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_ADD_CREATURE")

	TPOINT pt = findSuitablePosition(this, cx, cy, pCreature->getMoveMode());

	// Ã£Àº °æ¿ì ÃŒÅ©
	if (pt.x != -1) 
	{
		//--------------------------------------------------------------------------------
		// OID žŠ ÇÒŽç¹ÞŽÂŽÙ.
		//--------------------------------------------------------------------------------
		m_ObjectRegistry.registerObject(pCreature);

		//--------------------------------------------------------------------------------
		// ÀûÀýÇÑ ÅžÀÏÀ» Ã£ŸÒÀžžé, Å©ž®Ã³žŠ Å©ž®Ã³žÅŽÏÀú¿Í ÅžÀÏ¿¡ °¢°¢ ÁýŸî³ÖŽÂŽÙ.
		// Monster ÀÏ °æ¿ì, MonsterManager¿¡ Ãß°¡ÇÏžç, NPC ÀÏ °æ¿ì, NPCManager ¿¡ Ãß°¡ÇÑŽÙ.
		//--------------------------------------------------------------------------------
		if (pCreature->isMonster())
		{

//#ifdef __XMAS_EVENT_CODE__
			Monster* pMonster = dynamic_cast<Monster*>(pCreature);

			if ( isDynamicZone() )
			{
				pMonster->setScanEnemy(true);
			}

			m_pMonsterManager->addCreature(pCreature);
/*			if ( pCreature->getClanType() != CLAN_VAMPIRE_MONSTER )
				cout << pCreature->toString() << " regens at " << pt.x << " , " << pt.y << endl;*/

			switch ( pMonster->getMonsterType() )
			{
				case 717:
				case 721:
				case 723:
				case 724:
				case 725:
				case 808:
					{
						hash_map<ObjectID_t, Creature*>::iterator itr = m_pPCManager->getCreatures().begin();
						hash_map<ObjectID_t, Creature*>::iterator endItr = m_pPCManager->getCreatures().end();

						for ( ; itr != endItr ; ++itr )
						{
							pMonster->addPotentialEnemy( itr->second );
						}
						break;
					}
				default:
					break;
			}

			/*
			switch (pMonster->getMonsterType())
			{
				case 358:
				case 359:
				case 360:
				case 361:
					m_pEventMonsterManager->addCreature(pCreature);
					break;

				default:
					m_pMonsterManager->addCreature(pCreature);
					break;
			}
			*/
//#else
//			m_pMonsterManager->addCreature(pCreature);
/*
#endif
*/
		}
		else if (pCreature->isNPC())
		{
			m_pNPCManager->addCreature(pCreature);
		}

		//cout << "ÅžÀÏ¿¡ žóœºÅÍ Ãß°¡ÇÏ±â" << endl;
	   	m_pTiles[pt.x][pt.y].addCreature(pCreature, false);
	
		//--------------------------------------------------------------------------------
		// Å©ž®Ã³ÀÇ ÁÂÇ¥žŠ ÁöÁ€ÇÑŽÙ.
		//--------------------------------------------------------------------------------
		pCreature->setXYDir(pt.x, pt.y, dir);
		pCreature->setZone(this);
		
		//scanPC(pCreature);

		//--------------------------------------------------------------------------------
		// ÁÖº¯ÀÇ PCµé¿¡°Ô ŸËž± GCAddNPC or GCAddMonster ÆÐÅ¶À» »ýŒºÇÑŽÙ.
		//--------------------------------------------------------------------------------
		//cout << "ÁÖº¯ÀÇ PCµé¿¡°Ô ŸËž± ÆÐÅ¶ žžµé±â" << endl;
		Creature::CreatureClass CClass = pCreature->getCreatureClass();

		if (CClass == Creature::CREATURE_CLASS_NPC)
		{
			NPC* pNPC = dynamic_cast<NPC*>(pCreature);
			GCAddNPC gcAddNPC;
			makeGCAddNPC(&gcAddNPC, pNPC);
			broadcastPacket(pt.x, pt.y, &gcAddNPC);
		}
		else if (CClass == Creature::CREATURE_CLASS_MONSTER)
		{
			//cout << "žóœºÅÍ¿ë ÆÐÅ¶ žžµé±â" << endl;
			Monster* pMonster = dynamic_cast<Monster*>(pCreature);

			// zone¿¡ Ã³Àœ µéŸî°¥¶§µµ ¿©·¯°¡Áö »óÅÂ°¡ ÀÖŽÙ.. by sigi
			Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, NULL );

			if (pAddMonsterPacket!=NULL)
			{
				broadcastPacket( cx, cy, pAddMonsterPacket, pMonster );
/*				ZoneCoord_t ix = 0;
				ZoneCoord_t iy = 0;
				ZoneCoord_t endx = 0;
				ZoneCoord_t endy = 0;


				//////////////////////////////////////////////////////////////////////////////
				// ·çÇÁ º¯Œö ÃÊ±âÈ­..
				//////////////////////////////////////////////////////////////////////////////
				int Range = 0;
				endx = min(m_Width - 1, cx + maxViewportWidth + 1 + Range);
				endy = min(m_Height - 1, cy + maxViewportLowerHeight  + 1 + Range);

				for (ix =  max(0, cx - maxViewportWidth - 1 - Range); ix <= endx ; ix++) 
				{
					for (iy = max(0, cy - maxViewportUpperHeight - 1 -  Range); iy <= endy ; iy++) 
					{
						// ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÖŽÂ °æ¿ì¿¡žž
						if (m_pTiles[ix][iy].hasCreature()) 
						{
							const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
							slist<Object*>::const_iterator itr = objectList.begin();

							for (; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE; itr++) 
							{
								Creature* pOtherCreature = dynamic_cast<Creature*>(*itr);
								Assert(pOtherCreature != NULL);

								if (pOtherCreature->isPC()) 
								{
									if ( canSee( pOtherCreature, pMonster ) )
									{
										pOtherCreature->getPlayer()->sendPacket(pAddMonsterPacket);
									}
								} // if

							} // for
						}//if
					}//for
				}//for
*/
				delete pAddMonsterPacket;
			}
			
			NotifyAddMonster(pMonster);

			// by sigi. 2002.9.6
			// Æ÷Å»À» ÅëÇØŒ­ ³ªÅž³ªŽÂ žðœÀÀ» ºž¿©ÁØŽÙ.
			// ÇÃ·¡±×žŠ ²šÁØŽÙ.
			if (pMonster->isFlag(Effect::EFFECT_CLASS_VAMPIRE_PORTAL))
			{
				pMonster->removeFlag(Effect::EFFECT_CLASS_VAMPIRE_PORTAL);
			}
		}
		else
		{
			throw Error("invalid creature type");
		}
	} 
	else 
	{
		throw EmptyTileNotExistException("too many creature in this zone.. or too unlucky");
	}

	__END_PROFILE_ZONE("Z_ADD_CREATURE")

	__END_CATCH
}


//--------------------------------------------------------------------------------
// Æ¯Á€ À§Ä¡¿¡ ŸÆÀÌÅÛÀ» ¶³Ÿî¶ßž°ŽÙ.
// Zone ::addItem()
// 7x7 ¿µ¿ªÀ» °Ë»çÇØŒ­ ºóÄ­ÀÌ ÁžÀçÇÏžé ¶³Ÿî¶ßž°ŽÙ. ¹®ÁŠŽÂ ÀçŒöŸøŽÂ °æ¿ì ºóÄ­ÀÌ 
// ÁžÀçÇÏÁö ŸÊÀ» °æ¿ìÀÎµ¥.. ÀÌ¶§ ¿¹¿ÜžŠ ŽøÁüÀž·Îœá ±× Ã³ž®žŠ »óÀ§¿¡°Ô žÃ±âžé
// µÉ µí...
//--------------------------------------------------------------------------------
TPOINT Zone::addItem(Item* pItem, ZoneCoord_t cx, ZoneCoord_t cy, bool bAllowCreature, Turn_t decayTurn, ObjectID_t DropPetOID)
	throw(EmptyTileNotExistException, Error)
{
	__BEGIN_TRY

	__BEGIN_DEBUG

	TPOINT          pt;

	__BEGIN_PROFILE_ZONE("Z_ADD_ITEM")

	Item::ItemClass IClass = pItem->getItemClass();

	bool bAllowSafeZone = true;

	if ( isRelicItem( IClass ) || pItem->isFlagItem() )
		bAllowSafeZone = false;

	bool bDropForce = false;
	if ( pItem->isFlag( Effect::EFFECT_CLASS_DROP_FORCE ) )
	{
		pItem->removeFlag( Effect::EFFECT_CLASS_DROP_FORCE );
		bDropForce = true;
	}
	pt     = findSuitablePositionForItem(this, cx, cy, bAllowCreature, bAllowSafeZone, bDropForce);
	
	// ³õÀ» À§Ä¡žŠ Ã£ŸÆ³œ °æ¿ì
	if (pt.x != -1) 
	{ 
		m_pTiles[pt.x][pt.y].addItem(pItem);
		addToItemList(pItem);
			   	
		if (IClass == Item::ITEM_CLASS_CORPSE) 
		{
			ItemType_t itemType = pItem->getItemType();

			Turn_t DelayTime = 0;

			bool isShrine = false;
			bool isFlag = false;

			if (itemType == SLAYER_CORPSE)
			{
				SlayerCorpse* pSlayerCorpse = dynamic_cast<SlayerCorpse*>(pItem);
				pSlayerCorpse->setXY(pt.x, pt.y);

				GCAddSlayerCorpse gcAddSlayerCorpse;
				makeGCAddSlayerCorpse(&gcAddSlayerCorpse, pSlayerCorpse);
				broadcastPacket(pt.x, pt.y, &gcAddSlayerCorpse);

				// ž¶œºÅÍ ·¹Ÿî¿¡Œ­ŽÂ œÃÃŒ°¡ »¡ž® »ç¶óÁøŽÙ.
				if (isMasterLair() || isMikllizzLair()) DelayTime = DELAY_MASTER_LAIR_DECAY_CORPSE;
				 				else DelayTime = 6000;
			}
			else if (itemType == VAMPIRE_CORPSE)
			{
				VampireCorpse* pVampireCorpse = dynamic_cast<VampireCorpse*>(pItem);
				pVampireCorpse->setXY(pt.x, pt.y);

				GCAddVampireCorpse gcAddVampireCorpse;
				makeGCAddVampireCorpse(&gcAddVampireCorpse, pVampireCorpse);
				broadcastPacket(pt.x, pt.y, &gcAddVampireCorpse);

				// ž¶œºÅÍ ·¹Ÿî¿¡Œ­ŽÂ œÃÃŒ°¡ »¡ž® »ç¶óÁøŽÙ.
				if (isMasterLair() || isMikllizzLair()) DelayTime = DELAY_MASTER_LAIR_DECAY_CORPSE;
				 				else DelayTime = 6000;
			}
			else if (itemType == OUSTERS_CORPSE)
			{
				OustersCorpse* pOustersCorpse = dynamic_cast<OustersCorpse*>(pItem);
				pOustersCorpse->setXY(pt.x, pt.y);

				GCAddOustersCorpse gcAddOustersCorpse;
				makeGCAddOustersCorpse(&gcAddOustersCorpse, pOustersCorpse);
				broadcastPacket(pt.x, pt.y, &gcAddOustersCorpse);

				// ž¶œºÅÍ ·¹Ÿî¿¡Œ­ŽÂ œÃÃŒ°¡ »¡ž® »ç¶óÁøŽÙ.
				if (isMasterLair() || isMikllizzLair()) DelayTime = DELAY_MASTER_LAIR_DECAY_CORPSE;
				 				else DelayTime = 6000;
			}
			else if (itemType == NPC_CORPSE)
			{
				Assert(false);
			}
			else if (itemType == MONSTER_CORPSE)
			{
				MonsterCorpse* pMonsterCorpse = dynamic_cast<MonsterCorpse*>(pItem);
				GCAddMonsterCorpse gcAddMonsterCorpse;
				makeGCAddMonsterCorpse(&gcAddMonsterCorpse, pMonsterCorpse, pt.x, pt.y);
				broadcastPacket(pt.x, pt.y, &gcAddMonsterCorpse);

				isFlag = g_pFlagManager->isFlagPole( pMonsterCorpse );

				// ž¶œºÅÍ ·¹Ÿî¿¡Œ­ŽÂ œÃÃŒ°¡ »¡ž® »ç¶óÁøŽÙ.
				if (isMasterLair() || isMikllizzLair()) 
				{
					MonsterType_t mt = pMonsterCorpse->getMonsterType();
					const MonsterInfo* pMonsterInfo = g_pMonsterInfoManager->getMonsterInfo( mt );
					Assert(pMonsterInfo!=NULL);

					// ž¶œºÅÍ œÃÃŒÀÎ °æ¿ìŽÂ Žõ »¡ž® »ç¶óÁøŽÙ.
					if (pMonsterInfo->isMaster())
					{
						// ŸÆÀÌÅÛÀÌ ŸøŸîŒ­ Žõ »¡ž® »ç¶óÁö±â ¶§¹®ÀÌŽÙ. * 10
						DelayTime = DELAY_MASTER_LAIR_DECAY_MASTER_CORPSE * 10;
					}
					else
					{
						DelayTime = DELAY_MASTER_LAIR_DECAY_CORPSE;
					}
				}
				else DelayTime = 600;

				sendRelicEffect( pMonsterCorpse, this, pt.x, pt.y );

				// ÀÌ°Ç ÀÓœÃŽÙ. -_-;
				// ¿ø·¡ item¿¡ŽÂ zoneÁÂÇ¥°¡ µéŸî°¡Áö ŸÊŽÂµ¥
				// Æ¯º°È÷ Œº¹°ºž°üŽë¿¡ŽÂ ÇÊ¿äÇÏ±â ¶§¹®¿¡..
				pMonsterCorpse->setX( pt.x );
				pMonsterCorpse->setY( pt.y );
				pMonsterCorpse->setZone( this );

				isShrine = pMonsterCorpse->isShrine() && !g_pFlagManager->isFlagPole( pMonsterCorpse );
				
				// ShrineÀÎ °æ¿ì ¹ÌŽÏžÊ¿¡ ºž¿©ÁØŽÙ.
				if (isShrine)
				{
					NPCInfo* pNPCInfo = new NPCInfo();
					pNPCInfo->setName( pMonsterCorpse->getName() );
					pNPCInfo->setNPCID( pMonsterCorpse->getMonsterType() );
					pNPCInfo->setX( pt.x );
					pNPCInfo->setY( pt.y );

					addNPCInfo( pNPCInfo );
				}
			}
			else
			{
				Assert(false);
			}

			// ŸÆÀÌÅÛÀÌ µéŸî°¡ÀÖÁö ŸÊÀº œÃÃŒ¶óžé µô·¹ÀÌ œÃ°£À» ÁÙÀÎŽÙ.
			Corpse* pCorpse = dynamic_cast<Corpse*>(pItem);
			if (pCorpse->getTreasureCount() == 0)
			{
				DelayTime = DelayTime/10;
			}
			// RelicÀÎ °æ¿ì¿¡ŽÂ œÃ°£ÀÇ Áö¿¬¿¡ µû¶ó ŸÆÀÌÅÛÀÌ »ç¶óÁöÁö ŸÊŽÂŽÙ.
			if (!isShrine && !isFlag
				&& !pCorpse->isFlag(Effect::EFFECT_CLASS_SLAYER_RELIC_TABLE)
			    && !pCorpse->isFlag(Effect::EFFECT_CLASS_VAMPIRE_RELIC_TABLE)
			    && !pCorpse->isFlag(Effect::EFFECT_CLASS_SHRINE_GUARD)
			    && !pCorpse->isFlag(Effect::EFFECT_CLASS_SHRINE_HOLY) 
				&& pCorpse->getTreasureCount() < 200 )
			{
				// °­ÁŠ·Î ÁöÁ€ÇÑ delay
				if (decayTurn!=0) DelayTime = decayTurn;

				// ¹ÙŽÚ¿¡ ¶³ŸîÁöŽÂ ŸÆÀÌÅÛÀº ÀÏÁ€ œÃ°£ÀÌ Áö³ªžé »ç¶óÁö°Ô µÈŽÙ.
				EffectDecayCorpse* pEffectDecayCorpse = new EffectDecayCorpse(this, pt.x, pt.y, (Corpse*)pItem, DelayTime);
//				pEffectDecayCorpse->setNextTime(999999);
				m_ObjectRegistry.registerObject(pEffectDecayCorpse);
				addEffect(pEffectDecayCorpse);
			}
			else
			{
				// ±êŽëÀÎ °æ¿ì¿£ blockµÇžé ŸÈµÈŽÙ.
				if ( !isFlag )
				{
					// Œº¹° ºž°üŽëŽÂ ŸÆÀÌÅÛ(œÃÃŒ)ÀÌÁöžž
					// BlockÀÌ µÇŸîŸß ÇÑŽÙ.
					Tile& rTile = getTile(pt.x, pt.y);
					
					rTile.setBlocked( Creature::MOVE_MODE_WALKING );
					rTile.setBlocked( Creature::MOVE_MODE_BURROWING );

					// Œº¹° ºž°üŽëÀÇ Á€ºžžŠ ÀúÀåÇÑŽÙ.
					m_RelicTableOID = pCorpse->getObjectID();
					m_RelicTableX = pt.x;
					m_RelicTableY = pt.y;
					
					//cout << "RelicÀÎ °æ¿ì¿¡ŽÂ œÃÃŒ°¡ »ç¶óÁöÁö ŸÊœÀŽÏŽÙ" << endl;
				}
			}
		} 
		else
		{
			GCDropItemToZone gcDropItemToZone;
			makeGCDropItemToZone(&gcDropItemToZone, pItem, pt.x, pt.y);
			gcDropItemToZone.setDropPetOID( DropPetOID );

			broadcastPacket(pt.x, pt.y, &gcDropItemToZone);

			// žðÅÍ»çÀÌÅ¬Àº œÃ°£ÀÌ Áö³ªµµ »ç¶óÁöÁö ŸÊŽÂŽÙ.
			if (IClass == Item::ITEM_CLASS_MOTORCYCLE)
			{
				// transportÀÎ °æ¿ìžŠ ŽëºñÇØŒ­ ÃŒÅ©ÇØÁŠÇØŸßÇÑŽÙ.
				MotorcycleBox* pMotorcycleBox = g_pParkingCenter->getMotorcycleBox( pItem->getItemID() );

				if (pMotorcycleBox!=NULL)
				{
					Motorcycle* pMotorcycle = pMotorcycleBox->getMotorcycle();
					Assert(pMotorcycle!=NULL);

					// ŸÆÀÌÅÛ ÀúÀå ÃÖÀûÈ­. by sigi. 2002.5.15
					char pField[80];
					sprintf(pField, "OwnerID='', Storage=%d, StorageID=%u, X=%d, Y=%d",
									STORAGE_ZONE, getZoneID(), (int)pt.x, (int)pt.y);

					pMotorcycle->tinysave( pField );

					pMotorcycleBox->setZone( this );
					pMotorcycleBox->setX( pt.x );
					pMotorcycleBox->setY( pt.y );

					pMotorcycleBox->setTransport( false );
				}
			}
			else if (isRelicItem( IClass ))
			{
				// relicÀº »ç¶óÁöÁö ŸÊŽÂŽÙ.
				addEffectRelicPosition( pItem, getZoneID(), pt );
				char pField[80];
				sprintf(pField, "OwnerID='', Storage=%d, StorageID=%u, X=%d, Y=%d", STORAGE_ZONE, getZoneID(), pt.x, pt.y);
				pItem->tinysave(pField);
			}
			else
			{
				// 2002.10.30 ÀåÈ«Ã¢
				// ŸÆÀÌÅÛ »èÁŠ œÃ°£À» ÇöÇà 10ºÐ¿¡Œ­ 3ºÐÀž·Î ÁÙÀÎŽÙ.
				// Turn_t DelayTime = 6000;
				Turn_t DelayTime = 1800;

				// ž¶œºÅÍ ·¹Ÿî¿¡Œ­ŽÂ ŸÆÀÌÅÛÀÌ »¡ž® »ç¶óÁøŽÙ.
				if (isMasterLair() || isMikllizzLair())
				{
					DelayTime = DELAY_MASTER_LAIR_DECAY_ITEM;
				}

				if ( !pItem->isFlagItem() && IClass != Item::ITEM_CLASS_SWEEPER )
				{
					// °­ÁŠ·Î ÁöÁ€ÇÑ delay
					if (decayTurn!=0) DelayTime = decayTurn;

					// ¹ÙŽÚ¿¡ ¶³ŸîÁöŽÂ ŸÆÀÌÅÛÀº ÀÏÁ€ œÃ°£ÀÌ Áö³ªžé »ç¶óÁö°Ô µÈŽÙ.
					EffectDecayItem* pEffectDecayItem = new EffectDecayItem(this, pt.x, pt.y, (Item*)pItem, DelayTime);
					pEffectDecayItem->setNextTime(999999);
					m_ObjectRegistry.registerObject(pEffectDecayItem);
					addEffect(pEffectDecayItem);
				}
				else
				{
					char pField[80];
					sprintf(pField, "OwnerID='', Storage=%d, StorageID=%u, X=%d, Y=%d", STORAGE_ZONE, getZoneID(), pt.x, pt.y);
					pItem->tinysave(pField);
				}
			}
		}

		return pt;
	} 
	else 
	{
		TPOINT pt_error;
		pt_error.x = -1;
		pt_error.y = -1;

		return pt_error;
	}

	__END_PROFILE_ZONE("Z_ADD_ITEM")
	return pt;

	__END_DEBUG
	__END_CATCH
}


//--------------------------------------------------------------------------------
// get Item
//--------------------------------------------------------------------------------
Item*
Zone::getItem(ObjectID_t id) const
	throw (Error)
{
    hash_map<ObjectID_t, Item*>::const_iterator iItem = m_Items.find(id);

	if (iItem != m_Items.end())
	{
		return iItem->second;
	}

	return NULL;
}


//--------------------------------------------------------------------------------
//--------------------------------------------------------------------------------
void Zone::addEffect(Effect* pEffect)
	throw(Error)
{
	__BEGIN_TRY

	Assert(pEffect != NULL);

	m_pEffectManager->addEffect(pEffect);

	__END_CATCH
}

void Zone::deleteEffect(ObjectID_t id) 
	throw(Error)
{
	__BEGIN_TRY

	m_pEffectManager->deleteEffect(id);

	__END_CATCH
}

Effect* Zone::findEffect(Effect::EffectClass eid) 
	throw(Error)
{
	__BEGIN_TRY

	return m_pEffectManager->findEffect(eid);

	__END_CATCH
}

//--------------------------------------------------------------------------------
//--------------------------------------------------------------------------------
void Zone::addEffect_LOCKING(Effect* pEffect)
	throw(Error)
{
	__BEGIN_TRY

	Assert(pEffect != NULL);

	__ENTER_CRITICAL_SECTION(m_MutexEffect)

	m_pLockedEffectManager->addEffect(pEffect);

	__LEAVE_CRITICAL_SECTION(m_MutexEffect)

	__END_CATCH
}

void Zone::deleteEffect_LOCKING(ObjectID_t id) 
	throw(Error)
{
	__BEGIN_TRY

	__ENTER_CRITICAL_SECTION(m_MutexEffect)

	m_pLockedEffectManager->deleteEffect(id);

	__LEAVE_CRITICAL_SECTION(m_MutexEffect)

	__END_CATCH
}




//--------------------------------------------------------------------------------
// Delete PC from PC Manager (only do this)
//--------------------------------------------------------------------------------
void Zone::deletePC(Creature* pCreature) 
	throw()//NoSuchElementException, Error)
{
	__BEGIN_TRY

	Assert(pCreature != NULL);
	m_pPCManager->deleteCreature(pCreature->getObjectID());


	__END_CATCH
}

//--------------------------------------------------------------------------------
// Delete Queue PC
//--------------------------------------------------------------------------------
void Zone::deleteQueuePC(Creature* pCreature) 
	throw(NoSuchElementException, Error)
{
	__BEGIN_TRY

	__ENTER_CRITICAL_SECTION(m_Mutex)

	Assert(pCreature != NULL);

	list<Creature*>::iterator itr = find_if (m_PCListQueue.begin(), m_PCListQueue.end(), isSameCreature(pCreature));

	if (itr != m_PCListQueue.end()) 
	{

		m_PCListQueue.erase(itr);

	}

	__LEAVE_CRITICAL_SECTION(m_Mutex)

	__END_CATCH
}

//--------------------------------------------------------------------------------
// Add PC to PC Manager (only do this)
//--------------------------------------------------------------------------------
void Zone::addPC(Creature* pCreature) 
	throw(Error)
{
	__BEGIN_TRY

	Assert(pCreature != NULL);
	m_pPCManager->addCreature(pCreature);

	__END_CATCH
}


//--------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------
void Zone::deleteCreature(Creature* pCreature, ZoneCoord_t x, ZoneCoord_t y)
	throw(NoSuchElementException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_DELETE_CREATURE")

	try 
	{
		Assert(pCreature->getX() == x && pCreature->getY() == y);

		// ÇØŽçµÇŽÂ CreatureManager ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÑŽÙ.
		if (pCreature->isPC())
		{
			m_pPCManager->deleteCreature(pCreature->getObjectID());

	
			// ÆÄÆŒ ÃÊŽëÁßÀÌ¶óžé PartyInviteInfožŠ »èÁŠÇØÁØŽÙ.
			m_pPartyInviteInfoManager->cancelInvite(pCreature);

			// ÆÄÆŒ¿¡ °¡ÀÔµÇŸî ÀÖŸúŽÙžé ·ÎÄÃ ÆÄÆŒ¿¡Œ­ »èÁŠÇØ ÁØŽÙ.
			uint PartyID = pCreature->getPartyID();
			if (PartyID != 0)
			{
				m_pLocalPartyManager->deletePartyMember(PartyID, pCreature);
			}

			// Æ®·¹ÀÌµå ÁßÀÌŸúŽÙžé Æ®·¹ÀÌµå °ü·Ã Á€ºžžŠ »èÁŠÇØÁØŽÙ.
			TradeInfo* pInfo = m_pTradeManager->getTradeInfo(pCreature->getName());
			if (pInfo != NULL)
			{
				m_pTradeManager->cancelTrade(pCreature);
			}
		}
		else if (pCreature->isMonster())
		{

//#ifdef __XMAS_EVENT_CODE__
//			Monster* pMonster = dynamic_cast<Monster*>(pCreature);
			m_pMonsterManager->deleteCreature(pCreature->getObjectID());
/*			switch (pMonster->getMonsterType())
			{
				case 358:
				case 359:
				case 360:
				case 361:
					m_pEventMonsterManager->deleteCreature(pCreature->getObjectID());
					break;

				default:
					m_pMonsterManager->deleteCreature(pCreature->getObjectID());
					break;
			}*/
//#else
//			m_pMonsterManager->deleteCreature(pCreature->getObjectID());
/*
#endif
*/
		}
		else if (pCreature->isNPC())
		{
			m_pNPCManager->deleteCreature(pCreature->getObjectID());
		}

		// ÅžÀÏ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÑŽÙ.
		try {
			getTile(x, y).deleteCreature(pCreature->getObjectID());
		} catch (NoSuchElementException& nsee) {
			// by sigi. 2002.12.10
			// PlayerÄ³ž¯ÅÍ°¡ Á×À»¶§..
			// [1] PCManager::killCreature()¿¡Œ­ tile¿¡Œ­ŽÂ Áö¿ì°í žñÇ¥Áž Œ³Á€ÇÏ°í
			// [2] EventResurrect¿¡Œ­ IncomingPlayer·Î ºž³»žé.. °Å±âŒ­ ÀûÀýÇÑ Zone¿¡ µéŸî°¡ŽÂµ¥..
			// ÀÌ µÎ °úÁ€.. »çÀÌ¿¡Œ­ ŸÆÁ÷ ZonePlayerManager¿¡ ÀÖŽÂ µ¿ŸÈ PayÁ€ºž°°Àº°É·Î ÀÎÇØŒ­
			// transportµÇžé.. tile¿¡Œ­ Áö¿ì·Á°í ÇÒ¶§ ¹®ÁŠ°¡ »ý±äŽÙ..°í ºž¿©ÁøŽÙ.
			// ÀÏŽÜ, ±× ºÎºÐ(ZPM::payÃŒÅ©)¿¡Œ­ŽÂ GPS_NORMALÀÎ °æ¿ìžž ÇÏµµ·Ï ÇÏ°ÚÁöžž.
			// ÀÌ°Íµµ ¹«œÃÇÒžžÇÏŽÙ°í ºž¿©Áö¹Ç·Î.. ÀÏŽÜ ·Î±×žž ³²±âÀÚ.
			filelog("zoneDeleteCreatureError.log", "%s", nsee.toString().c_str());
		}

		// ÁÖº¯ÀÇ PCµé¿¡°Ô Å©ž®Ã³°¡ »ç¶óÁ³ŽÙŽÂ »çœÇÀ» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
		GCDeleteObject gcDeleteObject(pCreature->getObjectID());
		broadcastPacket(x, y, &gcDeleteObject, pCreature);
	} 
	catch (Throwable & t) 
	{
		cerr << t.toString() << endl;
		filelog("zoneDeleteCreatureError.log", "Zone::deleteCreature() : %s", t.toString().c_str());
	}

	__END_PROFILE_ZONE("Z_DELETE_CREATURE")

	__END_CATCH
}


//--------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------
void Zone::deleteObject(Object* pObject, ZoneCoord_t x, ZoneCoord_t y)
	throw(NoSuchElementException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_DELETE_OBJECT")

	//--------------------------------------------------
	// Áž¿¡Œ­ °ŽÃŒžŠ »èÁŠÇÑŽÙ.
	//--------------------------------------------------
	getTile(x, y).deleteObject(pObject->getObjectID());

	//--------------------------------------------------
	// ÁÖº¯ÀÇ PCµé¿¡°Ô °ŽÃŒ°¡ »ç¶óÁ³ŽÙŽÂ »çœÇÀ» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
	//--------------------------------------------------
	GCDeleteObject gcDeleteObject(pObject->getObjectID());

	broadcastPacket(x, y, &gcDeleteObject);

	__END_PROFILE_ZONE("Z_DELETE_OBJECT")

	__END_CATCH
}

//--------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------
void Zone::deleteItem(Object* pObject, ZoneCoord_t x, ZoneCoord_t y)
	throw(NoSuchElementException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_DELETE_ITEM")

	deleteFromItemList(pObject->getObjectID());

	//--------------------------------------------------
	// Áž¿¡Œ­ °ŽÃŒžŠ »èÁŠÇÑŽÙ.
	//--------------------------------------------------
	getTile(x, y).deleteItem();

	
	if ( pObject->getObjectClass() == Object::OBJECT_CLASS_ITEM )
	{
		// Œº¹° ºž°üÇÔÀÏ °æ¿ì Block À» ÇØÁŠÇØŸß ÇÑŽÙ.
		Item* pItem = dynamic_cast<Item*>(pObject);
		Assert( pItem != NULL );
		if ( pItem->getItemClass() == Item::ITEM_CLASS_CORPSE 
			&& pItem->getItemType() == MONSTER_CORPSE )
		{
			MonsterCorpse* pCorpse = dynamic_cast<MonsterCorpse*>(pItem);
			Assert( pCorpse != NULL );

			if ( pCorpse->isFlag(Effect::EFFECT_CLASS_SLAYER_RELIC_TABLE)
			  || pCorpse->isFlag(Effect::EFFECT_CLASS_VAMPIRE_RELIC_TABLE) 
			  || pCorpse->isFlag(Effect::EFFECT_CLASS_SHRINE_GUARD) 
			  || pCorpse->isFlag(Effect::EFFECT_CLASS_SHRINE_HOLY)) 
			{
				Tile& rTile = getTile( x, y );

				// ºí·Ï ³¯ž®±â
				rTile.clearBlocked( Creature::MOVE_MODE_WALKING );
				rTile.clearBlocked( Creature::MOVE_MODE_BURROWING );
			}
		}

		if ( isRelicItem( pItem ) )
		{
			deleteEffectRelicPosition( pItem );
		}
	}
		
	//--------------------------------------------------
	// ÁÖº¯ÀÇ PCµé¿¡°Ô °ŽÃŒ°¡ »ç¶óÁ³ŽÙŽÂ »çœÇÀ» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
	//--------------------------------------------------
//	GCDeleteObject gcDeleteObject(pObject->getObjectID());

//	broadcastPacket(x, y, &gcDeleteObject);

	__END_PROFILE_ZONE("Z_DELETE_ITEM")

	__END_CATCH
}


//--------------------------------------------------------------------------------
//
// broadcast packet
//
// Æ¯Á€ Áž¿¡ ÁžÀçÇÏŽÂ, owneržŠ ÁŠ¿ÜÇÑ žðµç PC ¿¡°Ô ÁöÁ€µÈ ÆÐÅ¶À» ÀüŒÛÇÑŽÙ.
//
//--------------------------------------------------------------------------------
void Zone::broadcastPacket(Packet* pPacket, Creature* owner)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_PCMANAGER")
	m_pPCManager->broadcastPacket(pPacket, owner);
	__END_PROFILE_ZONE("Z_BC_PCMANAGER")

	__END_CATCH
}

void Zone::broadcastDarkLightPacket(Packet* pPacket1, Packet* pPacket2, Creature* owner)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_DARKLIGHT")
	m_pPCManager->broadcastDarkLightPacket(pPacket1,  pPacket2, owner);
	__END_PROFILE_ZONE("Z_BC_DARKLIGHT")

	__END_CATCH
}

//--------------------------------------------------------------------
//
// Ã€ÆÃÀ» ºê·ÎµåÄ³œºÆÃ ÇÏŽÂ ÇÔŒöÀÌŽÙ. Œ­·ÎŽÙž¥ ÁŸÁ·°£¿¡ŽÂ ºŒ Œö ŸøŽÙ.-
// ¹ìÆÄÀÌŸî°¡ ºž³»ŽÂ ÆÐÅ¶Àº isVampire°¡ True·Î ³¯ŸÆ¿ÂŽÙ.
//
//--------------------------------------------------------------------
void Zone::broadcastSayPacket(ZoneCoord_t cx, ZoneCoord_t cy, Packet* pPacket, Creature* owner, bool isVampire)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_SAY")

	ZoneCoord_t ix = 0;
	ZoneCoord_t iy = 0;
	ZoneCoord_t endx = 0;
	ZoneCoord_t endy = 0;

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
#endif
	pPacket->writeHeaderNBody( outputStream );

	//-------------------------------------------------------------------
	// ·çÇÁ º¯Œö ÃÊ±âÈ­..
	//
	// Plus º¯Œö°¡ ÂüÀÏ °æ¿ì Range žžÅ­ Žõ ºž³» ÁØŽÙ..
	// ±€¿ª ž¶¹ýÀÇ °á°úžŠ È¿°úÀûÀž·Î ºž¿©ÁÖ±â À§ÇÔÀÌŽÙ.
	//
	// *NOTE
	// - ÃÖÀûÈ­žŠ ÇÑŽÙžé VisionInfo¿¡ PLUS_SIGHT¶óŽÂ º¯ŒöžŠ Ãß°¡ÇÏ¿© ¿¬»ê
	//-------------------------------------------------------------------
	endx = min(m_Width - 1, cx + maxViewportWidth + 1);
	endy = min(m_Height - 1, cy + maxViewportLowerHeight  + 1);

	for (ix =  max(0, cx - maxViewportWidth - 1); ix <= endx ; ix++) 
	{
		for (iy = max(0, cy - maxViewportUpperHeight - 1); iy <= endy ; iy++) 
		{
			Tile& rTile = m_pTiles[ix][iy];	// by sigi. 2002.5.8

			// ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÖŽÂ °æ¿ì¿¡žž
			if (rTile.hasCreature()) 
			{
				const slist<Object*> & objectList = rTile.getObjectList();

				for (slist<Object*>::const_iterator itr = objectList.begin() ; 
					itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE; 
					itr++) 
				{
					Creature* pCreature = dynamic_cast<Creature*>(*itr);		
					Assert(pCreature != NULL);

					// PCÀÌžéŒ­, owner°¡ ŸÆŽÏžéŒ­, (x,y)žŠ ºŒ Œö ÀÖŽÂ °æ¿ì
					if ((pCreature->isPC() && pCreature != owner && pCreature->getVisionState(cx,cy) >= IN_SIGHT) || (pCreature->isPC() && pCreature != owner))
					{
						// ŒûŸî ÀÖŽÂ ³ÑÀÌ ¹º ÁþÀ» ÇÏžé ŸÈºž¿© ÁÖŽÂµ¥.. µýÁþ ÇÏžé Unborrowing œÃÄÑŸß µÇŽÂµð.
						// ¹ìÆÄÀÌŸî°¡ ºž³»ŽÂ ÆÐÅ¶Àº isVampire°¡ True·Î ³¯ŸÆ¿ÂŽÙ.
						if (owner != NULL) 
						{

							// Creature ¿¡Œ­ ObservingEye ÀÌÆåÆ®°¡ ÀÖÀžžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
							EffectObservingEye* pEffectObservingEye = NULL;
							if ( pCreature->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
							{
								pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pCreature->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
								//Assert( pEffectObservingEye != NULL );
							}

							if (!owner->isFlag(Effect::EFFECT_CLASS_GHOST)
								&& (!owner->isFlag(Effect::EFFECT_CLASS_HIDE) || pCreature->isVampire() || pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) )// || ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide(owner) ) )
								&& (!owner->isFlag(Effect::EFFECT_CLASS_INVISIBILITY) || pCreature->isVampire() || pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) || ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility(owner) ) )
								&& (!owner->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE) && !owner->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE_2) || pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) ) // || ( pEffectRevealer != NULL && pEffectRevealer->canSeeSniping(owner) ) )
								&& ((isVampire && pCreature->isVampire()) || (!isVampire && pCreature->isSlayer()) || pCreature->isOusters())
								)
							{
								//pCreature->getPlayer()->sendPacket(pPacket);
								pCreature->getPlayer()->sendStream( &outputStream );
							}
						} 
						else 
						{
							//pCreature->getPlayer()->sendPacket(pPacket);
							pCreature->getPlayer()->sendStream( &outputStream );
						}
					}
				}
			}
		}
	}

	__END_PROFILE_ZONE("Z_BC_SAY")

	__END_CATCH
}

//--------------------------------------------------------------------------------
//
// broadcast packet
//
// (x,y) ÀÇ »ç°ÇÀ» ºŒ Œö ÀÖŽÂ, owneržŠ ÁŠ¿ÜÇÑ žðµç PC µé¿¡°Ô ÆÐÅ¶À» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
//
// *CAUTION*
//
// unsigned char žŠ ZoneCoord_t ·Î »ç¿ëÇÒ ¶§, overflow ¹× underflow žŠ ÁÖÀÇÇÒ °Í
//
//--------------------------------------------------------------------------------
void Zone::broadcastPacket(ZoneCoord_t cx, ZoneCoord_t cy, Packet* pPacket, Creature* owner, bool Plus, Range_t Range)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_NORMAL")

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
#endif
	pPacket->writeHeaderNBody( outputStream );

	ZoneCoord_t ix = 0;
	ZoneCoord_t iy = 0;
	ZoneCoord_t endx = 0;
	ZoneCoord_t endy = 0;

	//-------------------------------------------------------------------
	// ·çÇÁ º¯Œö ÃÊ±âÈ­..
	//
	// Plus º¯Œö°¡ ÂüÀÏ °æ¿ì Range žžÅ­ Žõ ºž³» ÁØŽÙ..
	// ±€¿ª ž¶¹ýÀÇ °á°úžŠ È¿°úÀûÀž·Î ºž¿©ÁÖ±â À§ÇÔÀÌŽÙ.
	//
	// *NOTE
	// - ÃÖÀûÈ­žŠ ÇÑŽÙžé VisionInfo¿¡ PLUS_SIGHT¶óŽÂ º¯ŒöžŠ Ãß°¡ÇÏ¿© ¿¬»ê
	//-------------------------------------------------------------------
	endx = min(m_Width - 1, cx + maxViewportWidth + 1 + Range);
	endy = min(m_Height - 1, cy + maxViewportLowerHeight  + 1 + Range);

	for (ix =  max(0, cx - maxViewportWidth - 1 - Range); ix <= endx ; ix++) 
	{
		for (iy = max(0, cy - maxViewportUpperHeight - 1 -  Range); iy <= endy ; iy++) 
		{
			// (ix,iy)¿¡Œ­ (cx,cy)žŠ žø ºŒ °æ¿ì
			if ( VisionInfoManager::getVisionState( ix, iy, cx, cy ) == OUT_OF_SIGHT && !Plus ) continue;
			Tile& rTile = m_pTiles[ix][iy];	// by sigi.2002.5.8

			// ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÖŽÂ °æ¿ì¿¡žž
			if (rTile.hasCreature()) 
			{
				const slist<Object*> & objectList = rTile.getObjectList();

				Creature* pCreature = NULL;
				
				slist<Object*>::const_iterator itr = objectList.begin();
				for ( ; itr != objectList.end(); ++itr) 
				{
					if ( (*itr) == NULL )
					{
						continue;
					}
					
					pCreature = dynamic_cast<Creature*>(*itr);		
					
					if ( pCreature == NULL )
					{
						continue;
					}
					
					if ( pCreature->getObjectPriority() > OBJECT_PRIORITY_BURROWING_CREATURE )
					{
						break;
					}

					// by sigi. 2002.5.14
					if (pCreature->isPC() && pCreature != owner )
						// À§¿¡Œ­ ÃŒÅ©ÇßŽÙ. by Sequoia
//						&& (pCreature->getVisionState(cx,cy) >= IN_SIGHT || Plus))
					{
						// ŒûŸî ÀÖŽÂ ³ÑÀÌ ¹º ÁþÀ» ÇÏžé ŸÈºž¿© ÁÖŽÂµ¥.. µýÁþ ÇÏžé Unborrowing œÃÄÑŸß µÇŽÂµð.
						if (owner != NULL) 
						{
							// canSee ÇÔŒö·Î ŽëÃŒ. by bezz 2003.05.29
							if ( canSee( pCreature, owner ) )
							{
								//pCreature->getPlayer()->sendPacket(pPacket);
								pCreature->getPlayer()->sendStream( &outputStream );
							}
						} 
						else 
						{
							//pCreature->getPlayer()->sendPacket(pPacket);
							pCreature->getPlayer()->sendStream( &outputStream );
						}
					}
				}
			}
		}
	}

	__END_PROFILE_ZONE("Z_BC_NORMAL")

	__END_CATCH
}

void Zone::broadcastLevelWarBonusPacket(Packet* pPacket, Creature* owner)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_PCMANAGER")
	m_pPCManager->broadcastLevelWarBonusPacket(pPacket, owner);
	__END_PROFILE_ZONE("Z_BC_PCMANAGER")

	__END_CATCH
}

//--------------------------------------------------------------------------------
//
// update scan
//
// ÁŠÀÚž®¿¡Œ­ sight°¡ º¯ÇßÀ» °æ¿ì. Add&Delete packetÀ» ºž³œŽÙ.
//
//--------------------------------------------------------------------------------
void Zone::updateScan (Creature* pPC, Sight_t oldSight, Sight_t newSight)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY

	if (pPC == NULL || pPC->isPC() == false) return;
	//Assert(pPC != NULL);
	//Assert(pPC->isPC());

	__BEGIN_PROFILE_ZONE("Z_UPDATESCAN")

	// ÀÌÁŠ sight º¯ÇÏŽÂ °Å œÅ°æ ŸÈ ŸŽŽÙ.
/*	Coord_t cx = pPC->getX(), cy = pPC->getY();
	
	Player* pPlayer = pPC->getPlayer();
	Assert(pPlayer);

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			VisionState oldVS = pPC->getVisionState(ix, iy, oldSight); 
			VisionState newVS = pPC->getVisionState(ix, iy, newSight);

			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

			for (slist<Object*>::const_iterator itr = objectList.begin() ; itr != objectList.end() ; itr++) 
			{

				Assert(*itr != NULL);

				// ŸÈºž¿ŽŽÙ°¡ ºžÀÌŽÂ °æ¿ì..
				// ADD~~
				if (oldVS == OUT_OF_SIGHT && newVS != OUT_OF_SIGHT)
				{
					//--------------------------------------------------------------------------------
					// °¢ °ŽÃŒÀÇ OBJECT CLASS¿¡ µû¶óŒ­ ÀûÇÕÇÑ GCAddXXX ÆÐÅ¶À» žžµéŸîŒ­
					// owner ¿¡°Ô ÀüŒÛÇÑŽÙ. 
					// *NOTES*
					// °¡Àå ÃâÇö È®·üÀÌ ³ôÀº °ŽÃŒ CLASS °¡ case ŸÕºÎºÐ¿¡ ³ª¿ÍŸß ÇÑŽÙ.
					//--------------------------------------------------------------------------------
					switch ((*itr)->getObjectClass()) 
					{
						////////////////////////////////////////////////////////////
						////////////////////////////////////////////////////////////
						case Object::OBJECT_CLASS_CREATURE:
							{
								//--------------------------------------------------------------------------------
								// PCÀÇ °æ¿ì pPacketÀ» ÀüŒÛÇØŸß ÇÏžç, !PCÀÎ °æ¿ì¿¡ŽÂ ÀüŒÛÇÒ ÇÊ¿ä°¡ ŸøŽÙ.
								// ¶ÇÇÑ žðµç Å©ž®Ã³ÀÇ Á€ºžžŠ owner¿¡°Ô ÀüŒÛÇØŸß ÇÑŽÙ.
								//--------------------------------------------------------------------------------
								Creature* pCreature = dynamic_cast<Creature*>(*itr);
								Assert(pCreature != NULL);

								// ÀÚ±â ÀÚœÅÀÇ Á€ºžŽÂ ¹ÞÀ» ÇÊ¿ä°¡ ŸøŽÙ.
								if (pCreature == pPC) continue;

								switch (pCreature->getCreatureClass()) 
								{
									case Creature::CREATURE_CLASS_MONSTER :
										{
											Monster* pMonster = dynamic_cast<Monster*>(pCreature);

											// by sigi
											Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, pPC );

											if (pAddMonsterPacket!=NULL)
											{
												pPlayer->sendPacket( pAddMonsterPacket );

												delete pAddMonsterPacket;
											}
										}
										break;
			

									case Creature::CREATURE_CLASS_SLAYER:
										{
											// PC °¡ Revealer ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//											EffectRevealer* pEffectRevealer = NULL;
//											if ( pPC->isFlag( Effect::EFFECT_CLASS_REVEALER ) )
//											{
//												pEffectRevealer = dynamic_cast<EffectRevealer*>(pPC->findEffect( Effect::EFFECT_CLASS_REVEALER ) );
//												Assert( pEffectRevealer );
//											}

											if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST)
												&& (!pCreature->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE)
													|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) ))
//												|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeSniping(pCreature) ) )
											{
												Slayer* pSlayer = dynamic_cast<Slayer*>(pCreature);
												GCAddSlayer gcAddSlayer;
												makeGCAddSlayer(&gcAddSlayer, pSlayer);
												pPlayer->sendPacket(&gcAddSlayer);
											}
										}
										break;
			
									case Creature::CREATURE_CLASS_VAMPIRE :
										{
											// PC °¡ Revealer ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//											EffectRevealer* pEffectRevealer = NULL;
//											if ( pPC->isFlag( Effect::EFFECT_CLASS_REVEALER ) )
//											{
//												pEffectRevealer = dynamic_cast<EffectRevealer*>(pPC->findEffect( Effect::EFFECT_CLASS_REVEALER ) );
//												Assert( pEffectRevealer );
//											}

											// PC °¡ ObservingEye ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
											EffectObservingEye* pEffectObservingEye = NULL;
											if ( pPC->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
											{
												pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pPC->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
												//Assert( pEffectObservingEye != NULL );
											}

											//
											// hide¿Í invisibilityŽÂ µ¿œÃ¿¡ »ç¿ëµÉ Œö ŸøŽÂŽÙŽÂ °¡Á€ÇÏ¿¡..
											// 
											if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST))
											{
												if (pCreature->isFlag(Effect::EFFECT_CLASS_HIDE)) 
												{
													if (pPC->isVampire() || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) )
	//													|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide( pCreature ) ) ) 
													{
														GCAddBurrowingCreature gcABC;
														gcABC.setObjectID(pCreature->getObjectID());
														gcABC.setName(pCreature->getName());
														gcABC.setX(ix);
														gcABC.setY(iy);

														pPlayer->sendPacket(&gcABC);
													}
												} 
												else 
												{
													if (!pCreature->isFlag(Effect::EFFECT_CLASS_INVISIBILITY))
													{
														Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
														GCAddVampire gcAddVampire;
														makeGCAddVampire(&gcAddVampire, pVampire);
														pPlayer->sendPacket(&gcAddVampire);
													}
													// pCreatureŽÂ invisibility»óÅÂ..
													else if (pPC->isVampire() || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) 
															|| ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pCreature ) ) )
													{
														// FIXME
														// Œ³Á€¿¡µû¶óŒ­ Ÿî¶»°Ô ºžÀÏÁö °áÁ€µÈ ÈÄ..
														//
														Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
														GCAddVampire gcAddVampire;
														makeGCAddVampire(&gcAddVampire, pVampire);
														pPlayer->sendPacket(&gcAddVampire);
													}
												}
											}	
										}
										break;
			
									case Creature::CREATURE_CLASS_OUSTERS:
										{
											if ( !pCreature->isFlag(Effect::EFFECT_CLASS_GHOST) )
											{
												Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);
												GCAddOusters gcAddOusters;
												makeGCAddOusters(&gcAddOusters, pOusters);
												pPlayer->sendPacket(&gcAddOusters);
											}
										}
										break;
			
									case Creature::CREATURE_CLASS_NPC :
										{
											NPC* pNPC = dynamic_cast<NPC*>(pCreature);
											GCAddNPC gcAddNPC;
											makeGCAddNPC(&gcAddNPC, pNPC);
											pPlayer->sendPacket(&gcAddNPC);
										}
										break;
			
									default :
										throw Error("invalid creature class");
		
								}//switch (pCreature->getCreatureClass())
							}//case Object::OBJECT_CLASS_CREATURE :
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ ŸÆÀÌÅÛÀÌ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_ITEM :
							{
								Item* pItem = dynamic_cast<Item*>(*itr);

								if (pItem->getItemClass() == Item::ITEM_CLASS_CORPSE) {
									switch (pItem->getItemType()) {
										case SLAYER_CORPSE :
											{
												SlayerCorpse* pSlayerCorpse = dynamic_cast<SlayerCorpse*>(pItem);
												GCAddSlayerCorpse gcAddSlayerCorpse;
												makeGCAddSlayerCorpse(&gcAddSlayerCorpse, pSlayerCorpse);
												pPlayer->sendPacket(&gcAddSlayerCorpse);
											}
											break;
										case VAMPIRE_CORPSE :
											{
												VampireCorpse* pVampireCorpse = dynamic_cast<VampireCorpse*>(pItem);
												GCAddVampireCorpse gcAddVampireCorpse;
												makeGCAddVampireCorpse(&gcAddVampireCorpse, pVampireCorpse);
												pPlayer->sendPacket(&gcAddVampireCorpse);
											}
											break;
										case NPC_CORPSE :
											{
												throw UnsupportedError();
											}
											break;
										case MONSTER_CORPSE :
											{
												MonsterCorpse* pMonsterCorpse = dynamic_cast<MonsterCorpse*>(pItem);
												GCAddMonsterCorpse gcAddMonsterCorpse;
												makeGCAddMonsterCorpse(&gcAddMonsterCorpse, pMonsterCorpse, ix, iy);
												pPlayer->sendPacket(&gcAddMonsterCorpse);

												sendRelicEffect( pMonsterCorpse, pPlayer );
											}
											break;
									}//switch
								} 
								// MineÀÌ InstallµÇŸî ÀÖŽÂ °æ¿ì, DetectMineÀÌ ŸøÀžžé GCAddNewItemToZone PacketÀ» ºž³»Áö ŸÊŽÂŽÙ. 
								// Áï ºŒ Œö ŸøŽÙ.
								else if (pItem->getItemClass() == Item::ITEM_CLASS_MINE
									&& pItem->isFlag(Effect::EFFECT_CLASS_INSTALL))
								{
									if (pPC->isFlag(Effect::EFFECT_CLASS_REVEALER) )
									{
										GCAddInstalledMineToZone gcAddMine;
										gcAddMine.setObjectID(pItem->getObjectID());
										gcAddMine.setX(cx);
										gcAddMine.setY(cy);
										gcAddMine.setItemClass(pItem->getItemClass());
										gcAddMine.setItemType(pItem->getItemType());
										gcAddMine.setOptionType(pItem->getOptionTypeList());
										gcAddMine.setDurability(pItem->getDurability());
										pPlayer->sendPacket(&gcAddMine);

									}
								}
								else
								{
									GCAddNewItemToZone gcAddNewItemToZone;
									makeGCAddNewItemToZone(&gcAddNewItemToZone, pItem, ix, iy);
									pPlayer->sendPacket(&gcAddNewItemToZone);
								}
							}
							break;

						////////////////////////////////////////////////////////////
						////////////////////////////////////////////////////////////
						case Object::OBJECT_CLASS_EFFECT :
							{
								Effect* pEffect = dynamic_cast<Effect*>(*itr);
								if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_VAMPIRE_PORTAL)
								{
									EffectVampirePortal* pEffectVampirePortal = dynamic_cast<EffectVampirePortal*>(pEffect);
									ZONE_COORD zonecoord = pEffectVampirePortal->getZoneCoord();

									GCAddVampirePortal gcAddVampirePortal;
									gcAddVampirePortal.setObjectID(pEffect->getObjectID());
									gcAddVampirePortal.setOwnerID(pEffectVampirePortal->getOwnerID());
									gcAddVampirePortal.setX(ix);
									gcAddVampirePortal.setY(iy);
									gcAddVampirePortal.setTargetZoneID(zonecoord.id);
									gcAddVampirePortal.setTargetX(zonecoord.x);
									gcAddVampirePortal.setTargetY(zonecoord.y);
									gcAddVampirePortal.setDuration(pEffectVampirePortal->getRemainDuration());
									gcAddVampirePortal.setCreateFlag(0);

									pPlayer->sendPacket(&gcAddVampirePortal);
								}
								// by sigi. 2002.6.10
								else if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_SANCTUARY)
								{
									EffectSanctuary* pEffectSanctuary = dynamic_cast<EffectSanctuary*>(pEffect);

									ZoneCoord_t centerX = pEffectSanctuary->getCenterX();
									ZoneCoord_t centerY = pEffectSanctuary->getCenterY();
									
									// sanctuaryŽÂ ÁßœÉÁÂÇ¥ÀÎ °æ¿ìžž packetÀ» ºž³œŽÙ.
									if (centerX==ix && centerY==iy)
									{
										GCAddEffectToTile gcAddEffectToTile;

										gcAddEffectToTile.setObjectID(pEffect->getObjectID());
										gcAddEffectToTile.setXY(ix, iy); 
										gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
										gcAddEffectToTile.setDuration(pEffect->getRemainDuration());

										pPlayer->sendPacket(&gcAddEffectToTile);
									}
								}
								// Broadcasting Effect ÀÎÁö ÃŒÅ© Ãß°¡ by Sequoia 2003.3.31
								else if (pEffect->isBroadcastingEffect())
								{
									GCAddEffectToTile gcAddEffectToTile;

									gcAddEffectToTile.setObjectID(pEffect->getObjectID());
									gcAddEffectToTile.setXY(ix, iy); 
									gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
									gcAddEffectToTile.setDuration(pEffect->getRemainDuration());
			
									pPlayer->sendPacket(&gcAddEffectToTile);
								}
							}
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ ÀåŸÖ¹°ÀÌ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_OBSTACLE :
							{
							}
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ Æ÷Å»ÀÌ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_PORTAL :
							{
							}
							break;

						default :
							throw Error("invalid object class");

					}//switch ((*itr)->getObjectClass())
				} // if
				// ºž¿ŽŽÙ°¡ ŸÈºžÀÌŽÂ °æ¿ì.
				else if (oldVS != OUT_OF_SIGHT && newVS == OUT_OF_SIGHT)
				{
					switch((*itr)->getObjectClass())
					{
						case Object::OBJECT_CLASS_CREATURE:
						case Object::OBJECT_CLASS_ITEM:
							{
								GCDeleteObject gcDO;
								gcDO.setObjectID((*itr)->getObjectID());
								pPlayer->sendPacket(&gcDO);
							}
							break;
						case Object::OBJECT_CLASS_EFFECT:
							{
								Effect* pEffect = dynamic_cast<Effect*>(*itr);
								GCDeleteEffectFromTile gcDeleteEffectFromTile;
								gcDeleteEffectFromTile.setObjectID((*itr)->getObjectID());
								gcDeleteEffectFromTile.setEffectID(pEffect->getSendEffectClass());
								gcDeleteEffectFromTile.setXY(ix, iy);
								pPlayer->sendPacket(&gcDeleteEffectFromTile);
							}
							break;
						default:;
							// Do nothing
					}
				}
			}	// for tile 
		}// for y
	}// for x
*/
	__END_PROFILE_ZONE("Z_UPDATESCAN")
	
	__END_CATCH
}



//--------------------------------------------------------------------------------
// broadcast packet
// (x1,y1) (x2,y2) ÀÇ »ç°ÇÀ» ºŒ Œö ÀÖŽÂ,
// owneržŠ ÁŠ¿ÜÇÑ žðµç PC µé¿¡°Ô ÆÐÅ¶À» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
// Tile Àü¿ë œºÅ³ broadcastPacketÀÌŽÙ.
// *CAUTION*
// unsigned char žŠ ZoneCoord_t ·Î »ç¿ëÇÒ ¶§, overflow ¹× underflow žŠ ÁÖÀÇÇÒ °Í
//--------------------------------------------------------------------------------
list<Creature*> Zone::broadcastSkillPacket(ZoneCoord_t x1, ZoneCoord_t y1, ZoneCoord_t x2, ZoneCoord_t y2, 
		Packet* pPacket ,list<Creature*> creatureList, bool bConcernDarkness)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
#endif
	pPacket->writeHeaderNBody( outputStream );

	list<Creature*> cList;

	__BEGIN_PROFILE_ZONE("Z_BC_SKILL")

	ZoneCoord_t ix = 0;
	ZoneCoord_t iy = 0;
	ZoneCoord_t endx = 0;
	ZoneCoord_t endy = 0;

	//-------------------------------------------------------------------
	// ·çÇÁ º¯Œö ÃÊ±âÈ­..
	//
	// Plus º¯Œö°¡ ÂüÀÏ °æ¿ì Range žžÅ­ Žõ ºž³» ÁØŽÙ..
	// ±€¿ª ž¶¹ýÀÇ °á°úžŠ È¿°úÀûÀž·Î ºž¿©ÁÖ±â À§ÇÔÀÌŽÙ.
	//
	// *NOTE
	//
	// - ÃÖÀûÈ­žŠ ÇÑŽÙžé VisionInfo¿¡ PLUS_SIGHT¶óŽÂ º¯ŒöžŠ Ãß°¡ÇÏ¿© ¿¬»ê
	//
	//-------------------------------------------------------------------
	endx = min(m_Width - 1, x1 + maxViewportWidth + 1);
	endy = min(m_Height- 1, y1 + maxViewportLowerHeight + 1);

	for (ix = max(0, x1 - maxViewportWidth - 1); ix <= endx ; ix++) 
	{
		for (iy = max(0, y1 - maxViewportUpperHeight - 1); iy <= endy ; iy++) 
		{
			Tile& rTile = m_pTiles[ix][iy];	// by sigi.2002.5.8

			// ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÖŽÂ °æ¿ì¿¡žž
			if (rTile.hasCreature()) 
			{
				const slist<Object*> & objectList = rTile.getObjectList();

				for (slist<Object*>::const_iterator itr = objectList.begin() ; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE; itr++) 
				{

					Creature* pCreature = dynamic_cast<Creature*>(*itr);		
					Assert(pCreature != NULL);

					// PCÀÌžéŒ­, creature list¿¡ ŒÓÇÏÁö ŸÊÀžžéŒ­ (x,y)žŠ ºŒ Œö ÀÖŽÂ °æ¿ì
					if (pCreature->isPC())
					{
						// ÀÌ ÆÐÅ¶À» ¹ß»ýœÃÅ² ³ðµéÀÎÁöžŠ ÃŒÅ©ÇÑŽÙ.
						bool belong = false;
						for (list<Creature*>::const_iterator itr = creatureList.begin() ; itr != creatureList.end() ; itr++) 
						{
							if (pCreature == *itr) 
							{
								belong = true;
								break;
							}
						}

						if (!belong && pCreature->getVisionState(x1,y1) >= IN_SIGHT && pCreature->getVisionState(x2, y2) >= IN_SIGHT)
						{
							// ŒûŸî ÀÖŽÂ ³ÑÀÌ ŸÈ ºžÀÌžéŒ­ œºÅ³À» Ÿµ ÀÌÀ¯°¡ ŸøŽÙ.. µû¶óŒ­ HIDEÃŒÅ©ŽÂ ÇÏÁö ŸÊŽÂŽÙ.
							Player* pPlayer = pCreature->getPlayer();
							//pPlayer->sendPacket(pPacket);
							pPlayer->sendStream( &outputStream );
							cList.push_back(pCreature);
						}
					}
				}
			}
		}
	}

	// add creature list to cList
	for (list<Creature*>::const_iterator itr = creatureList.begin(); itr != creatureList.end(); itr++)
	{
		cList.push_back(*itr);
	}

	__END_PROFILE_ZONE("Z_BC_SKILL")

	return cList;

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// (x,y) ÀÇ »ç°ÇÀ» ºŒ Œö ÀÖŽÂ, creatureList ¿¡ ŒÒŒÓµÈ Å©ž®Ã³žŠ ÁŠ¿ÜÇÑ žðµç PC µé¿¡°Ô 
// ÆÐÅ¶À» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
//
// *NOTE*
// ÁöŒÓ Tile MagicÀÏ °æ¿ì Plus žŠ True·Î µÎ°Ô µÇžç Plus º¯Œö°¡ TrueÀÏ °æ¿ì..
// Magic ¹üÀ§ÀÇ ¹ÝÁöž§ žžÅ­ Žõ ¹üÀ§žŠ È®ÀåÇÏ¿© ºž³»ÁØŽÙ.. ±€¿ª ž¶¹ýÀÌ Â©ž®Áö ŸÊ°í,
// È¿°úÀûÀž·Î ºž¿©ÁÖ±â À§ÇÔÀÌŽÙ.
//
// *CAUTION*
//
// unsigned char žŠ ZoneCoord_t ·Î »ç¿ëÇÒ ¶§, overflow ¹× underflow žŠ ÁÖÀÇÇÒ °Í
//////////////////////////////////////////////////////////////////////////////
void Zone::broadcastPacket(ZoneCoord_t cx, ZoneCoord_t cy, Packet* pPacket, const list<Creature *> & creatureList, bool Plus, Range_t Range)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_EXCLIST")

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
#endif
	pPacket->writeHeaderNBody( outputStream );
	
	ZoneCoord_t ix = 0;
	ZoneCoord_t iy = 0;
	ZoneCoord_t endx = 0;
	ZoneCoord_t endy = 0;

	//////////////////////////////////////////////////////////////////////////////
	// ·çÇÁ º¯Œö ÃÊ±âÈ­..
	//
	// Plus º¯Œö°¡ ÂüÀÏ °æ¿ì Range žžÅ­ Žõ ºž³» ÁØŽÙ..
	// ±€¿ª ž¶¹ýÀÇ °á°úžŠ È¿°úÀûÀž·Î ºž¿©ÁÖ±â À§ÇÔÀÌŽÙ.
	//
	// *NOTE
	// - ÃÖÀûÈ­žŠ ÇÑŽÙžé VisionInfo¿¡ PLUS_SIGHT¶óŽÂ º¯ŒöžŠ Ãß°¡ÇÏ¿© ¿¬»ê
	//////////////////////////////////////////////////////////////////////////////
	endx = min(m_Width - 1, cx + maxViewportWidth + 1 + Range);
	endy = min(m_Height - 1, cy + maxViewportLowerHeight  + 1 + Range);

	for (ix =  max(0, cx - maxViewportWidth - 1 - Range); ix <= endx ; ix++) 
	{
		for (iy = max(0, cy - maxViewportUpperHeight - 1 -  Range); iy <= endy ; iy++) 
		{
			if ( VisionInfoManager::getVisionState( ix, iy, cx, cy ) == OUT_OF_SIGHT || Plus ) continue;
			Tile& rTile = m_pTiles[ix][iy]; // by sigi. 2002.5.8

			// ÅžÀÏ¿¡ Å©ž®Ã³°¡ ÀÖŽÂ °æ¿ì¿¡žž
			if (rTile.hasCreature()) 
			{
				const slist<Object*> & objectList = rTile.getObjectList();
				slist<Object*>::const_iterator itr = objectList.begin();

                for (; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE; itr++) 
				{
					Creature* pCreature = dynamic_cast<Creature*>(*itr);
					Assert(pCreature != NULL);

					// PCÀÌžéŒ­, creatureList¿¡ ŒÒŒÓµÇÁöµµ ŸÊÀžžéŒ­, (x,y)žŠ ºŒ Œö ÀÖŽÂ °æ¿ì
					if (pCreature->isPC()) 
					{
						bool belong = false;
						for (list<Creature*>::const_iterator itr = creatureList.begin() ; itr != creatureList.end() ; itr++) 
						{
							if (pCreature == *itr) 
							{
								belong = true;
								break;
							}
						} // for

//						if ((!belong && pCreature->getVisionState(cx,cy) >= IN_SIGHT) ||(!belong && Plus)) 
						if ( !belong )
						{
							//pCreature->getPlayer()->sendPacket(pPacket);
							pCreature->getPlayer()->sendStream( &outputStream );
						} // if
					} // if

				} // for
			}//if
		}//for
	}//for

	__END_PROFILE_ZONE("Z_BC_EXCLIST")

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// pushBroadcastPacket
// Áö¿¬ ºê·ÎµåÄ³œºÆ®Å¥¿¡ ºê·ÎµåÄ³œºÆ®ÇÒ ÆÐÅ¶ Ãß°¡
//////////////////////////////////////////////////////////////////////////////
void Zone::pushBroadcastPacket( Packet* pPacket, BroadcastFilter* pFilter )
	throw(Error)
{
	__BEGIN_TRY

	__ENTER_CRITICAL_SECTION( m_MutexBroadcast )

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream* pStream = new SocketEncryptOutputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
	pStream->setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream* pStream = new SocketOutputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
#endif

	pPacket->writeHeaderNBody( *pStream );

	m_BroadcaseQueue.push_back( PairFilterStream( pFilter == NULL ? NULL : pFilter->Clone(), pStream ) );

	__LEAVE_CRITICAL_SECTION( m_MutexBroadcast )

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// flushBroadcastPacket
// Áö¿¬ ºê·ÎµåÄ³œºÆ®Å¥ÀÇ ÆÐÅ¶À» ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::flushBroadcastPacket()
	throw(Error)
{
	__BEGIN_TRY

	__ENTER_CRITICAL_SECTION( m_MutexBroadcast )

	list<PairFilterStream>::iterator itr = m_BroadcaseQueue.begin();
	list<PairFilterStream>::iterator endItr = m_BroadcaseQueue.end();

	for ( ; itr != endItr; ++itr )
	{
		BroadcastFilter* pFilter = itr->first;
#ifdef __USE_ENCRYPTER__
		SocketEncryptOutputStream* pStream = itr->second;
#else
		SocketOutputStream* pStream = itr->second;
#endif

		if ( pStream == NULL )
		{
			filelog("ZoneBug.txt", "Zone::flushBroadcastPacket : SocketOutputStream is NULL" );
			SAFE_DELETE( pFilter );
			SAFE_DELETE( pStream );
			continue;
		}

		hash_map<ObjectID_t, Creature*> PCs = m_pPCManager->getCreatures();
		hash_map<ObjectID_t, Creature*>::iterator pcItr = PCs.begin();
		hash_map<ObjectID_t, Creature*>::iterator pcEndItr = PCs.end();

		for ( ; pcItr != pcEndItr; ++pcItr )
		{
			GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pcItr->second->getPlayer());
			Assert( pGamePlayer != NULL );

			if ( pFilter == NULL || pFilter->isSatisfy(pGamePlayer) )
			{
				pGamePlayer->sendStream( pStream );
			}
		}
		
		SAFE_DELETE( pFilter );
		SAFE_DELETE( pStream );
	}

	m_BroadcaseQueue.clear();

	__LEAVE_CRITICAL_SECTION( m_MutexBroadcast )

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// scan
// (x,y)¿¡Œ­ œÃŸß ¿µ¿ªŸÈ¿¡ ÁžÀçÇÏŽÂ žðµç °ŽÃŒµéÀÇ Á€ºžžŠ ¹ÞŸÆ¿ÂŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::scan (Creature* pPC, ZoneCoord_t cx, ZoneCoord_t cy, Packet* pPacket)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_SCAN")

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + pPacket->getPacketSize() + 2 );
#endif
	pPacket->writeHeaderNBody( outputStream );

	Assert(pPC->isPC());

	Player* pPlayer = pPC->getPlayer();
	Assert(pPlayer);

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
//			bool bCanSeeThere = (pPC->getVisionState(ix, iy) >= IN_SIGHT);	// ŒøŒö œÃŸßžžÀž·Î ºŒ Œö ÀÖ³ª?
			if ( pPC->getVisionState( ix, iy ) == OUT_OF_SIGHT ) continue;
			
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

			for (slist<Object*>::const_iterator itr = objectList.begin() ; itr != objectList.end() ; itr++) 
			{
				Assert(*itr != NULL);

				//--------------------------------------------------------------------------------
				//
				// °¢ °ŽÃŒÀÇ OBJECT CLASS¿¡ µû¶óŒ­ ÀûÇÕÇÑ GCAddXXX ÆÐÅ¶À» žžµéŸîŒ­
				// owner ¿¡°Ô ÀüŒÛÇÑŽÙ. 
				//
				// *NOTES*
				//
				// °¡Àå ÃâÇö È®·üÀÌ ³ôÀº °ŽÃŒ CLASS °¡ case ŸÕºÎºÐ¿¡ ³ª¿ÍŸß ÇÑŽÙ.
				//
				//--------------------------------------------------------------------------------
				switch ((*itr)->getObjectClass()) 
				{
					//--------------------------------------------------------------------------------
					// ÅžÀÏ À§¿¡ Å©ž®Ã³°¡ ÀÖÀ» °æ¿ì
					//--------------------------------------------------------------------------------
					case Object::OBJECT_CLASS_CREATURE :
						{
							//--------------------------------------------------------------------------------
							// PCÀÇ °æ¿ì pPacketÀ» ÀüŒÛÇØŸß ÇÏžç, !PCÀÎ °æ¿ì¿¡ŽÂ ÀüŒÛÇÒ ÇÊ¿ä°¡ ŸøŽÙ.
							// ¶ÇÇÑ žðµç Å©ž®Ã³ÀÇ Á€ºžžŠ owner¿¡°Ô ÀüŒÛÇØŸß ÇÑŽÙ.
							//--------------------------------------------------------------------------------
							Creature* pCreature = dynamic_cast<Creature*>(*itr);
							Assert(pCreature != NULL);

							if (pCreature == pPC)	// ÀÚ±â ÀÚœÅÀÇ Á€ºžŽÂ ¹ÞÀ» ÇÊ¿ä°¡ ŸøŽÙ.
								continue;

							// ŸÈºžÀÌžé œß
//							if ( !canSee( pPC, pCreature ) ) continue;
							bool bCanSee = canSee( pPC, pCreature );

							switch (pCreature->getCreatureClass()) 
							{
								case Creature::CREATURE_CLASS_MONSTER :
									{
										Monster* pMonster = dynamic_cast<Monster*>(pCreature);
										if (bCanSee)
										{
											// by sigi
											Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, pPC );

											if (pAddMonsterPacket!=NULL)
											{
												pPlayer->sendPacket( pAddMonsterPacket );

												delete pAddMonsterPacket;
											}
										}

										//--------------------------------------------------------------------------------
										// žóœºÅÍ°¡ PC žŠ ºŒ Œö ÀÖŽÂ °æ¿ì, PC žŠ žóœºÅÍÀÇ Enemy ·Î ÁöÁ€ÇÑŽÙ.
										//--------------------------------------------------------------------------------
										VisionState vs = pMonster->getVisionState(cx,cy);
	
										// Aggressive žóœºÅÍÀÏ °æ¿ì¿¡žž ÀûÀž·Î µî·ÏÇØÁØŽÙ.
										if (vs >= IN_SIGHT && pMonster->getAlignment() == ALIGNMENT_AGGRESSIVE) 
										{
											if (isPotentialEnemy(pMonster, pPC))
											{
												pMonster->addPotentialEnemy(pPC);
											}
										}
									}
									break;

								case Creature::CREATURE_CLASS_SLAYER :
									{
										// ³»°¡ ±×°÷À» ºŒ Œö ÀÖŽÙžé(darkness¿Í °ü·ÃÇÏ¿©)
										if (bCanSee)
										{	
//											if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST)
//												&& !pCreature->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE) || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) )
//													|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeSniping( pCreature ) ) )
//											{
												Slayer* pSlayer = dynamic_cast<Slayer*>(pCreature);
												GCAddSlayer gcAddSlayer;
												makeGCAddSlayer(&gcAddSlayer, pSlayer);
												pPlayer->sendPacket(&gcAddSlayer);
//											}
										}

										// »óŽë(œœ·¹ÀÌŸî)°¡ ³ªžŠ ºŒ Œö ÀÖŽÙžé	
										if (pPacket && pCreature->getVisionState(cx, cy) >= IN_SIGHT) 
										{
											Assert(pCreature->getPlayer() != NULL);
											// canSee ·Î ŽëÃŒ. 2003.05.29 by bezz
											if ( canSee( pCreature, pPC ) )
											{
												//pCreature->getPlayer()->sendPacket(pPacket);
												pCreature->getPlayer()->sendStream( &outputStream );
											}
										}
									}
									break;
		
								case Creature::CREATURE_CLASS_VAMPIRE :
									{
										if (bCanSee)
										{
											// PC°¡ ObservingEye ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//											EffectObservingEye* pEffectObservingEye = NULL;
//											if ( pPC->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//											{
//												pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pPC->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
//												//Assert( pEffectObservingEye != NULL );
//											}

											if (pCreature->isFlag(Effect::EFFECT_CLASS_HIDE)) 
											{
								//				if (!pPC->isFlag(Effect::EFFECT_CLASS_GHOST)
								//					&& (pPC->isVampire() 
								//						|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN))
								//					)
								//				{
													GCAddBurrowingCreature gcABC;
													gcABC.setObjectID(pCreature->getObjectID());
													gcABC.setName(pCreature->getName());
													gcABC.setX(ix);
													gcABC.setY(iy);

													pPlayer->sendPacket(&gcABC);
								//				}	
											} 
											else 
											{
								//				if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST)
								//					&& (!pCreature->isFlag(Effect::EFFECT_CLASS_INVISIBILITY)
								//						|| pPC->isVampire() 
								//						|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY)
								//						|| ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pCreature ) ) )
								//					)
								//				{
													Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
													GCAddVampire gcAddVampire;
													makeGCAddVampire(&gcAddVampire, pVampire);
													pPlayer->sendPacket(&gcAddVampire);
								//				}
											}
										}
		
										// »óŽë°¡ ³ªžŠ ºŒ Œö ÀÖŽÙžé..
										// »óŽëŽÂ vampireÀÌ¹Ç·Î œÃŸßžž °¡ŽÉÇÏŽÙžé darkness¿ÍŽÂ °ü°è°¡ ŸøŽÙ. 	
										// ¹ìÆÄÀÌŸî°¡ »óŽëÀÏ¶© œº³ªÀÌÇÎ žðµå¶óžé ÀýŽë žø º»ŽÙ...
										//
										// ±Ùµ¥ scan ÇÔŒö Æ¯Œº»ó snipping žðµåžŠ ÇØÁŠ ÇÏÁö ŸÊ°í ³ÑŸî°¥ ŒöŽÂ ŸøŽÙ.
										// canSee·Î ŽëÃŒ
										if (pPacket && pCreature->getVisionState(cx, cy) >= IN_SIGHT && canSee( pCreature, pPC )) 
										{
											Assert(pCreature->getPlayer() != NULL);
											//pCreature->getPlayer()->sendPacket(pPacket);
											pCreature->getPlayer()->sendStream(&outputStream);
										}
									}
									break;

								case Creature::CREATURE_CLASS_OUSTERS :
									{
										if (bCanSee)
										{
											// PC°¡ ObservingEye ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//											EffectObservingEye* pEffectObservingEye = NULL;
//											if ( pPC->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//											{
//												pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pPC->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
//												//Assert( pEffectObservingEye != NULL );
//											}

//											if ( !pCreature->isFlag(Effect::EFFECT_CLASS_GHOST) )
//											{
												Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);
												GCAddOusters gcAddOusters;
												makeGCAddOusters(&gcAddOusters, pOusters);
												pPlayer->sendPacket(&gcAddOusters);
//											}
										}

										if ( pPacket && pCreature->getVisionState(cx, cy) >= IN_SIGHT && canSee( pCreature, pPC ) )
										{
											Assert( pCreature->getPlayer() != NULL );
											//pCreature->getPlayer()->sendPacket(pPacket);
											pCreature->getPlayer()->sendStream(&outputStream);
										}
									}
									break;
		
								case Creature::CREATURE_CLASS_NPC :
									{
										if (bCanSee)
										{
											NPC* pNPC = dynamic_cast<NPC*>(pCreature);
											GCAddNPC gcAddNPC;
											makeGCAddNPC(&gcAddNPC, pNPC);
											pPlayer->sendPacket(&gcAddNPC);
										}
									}
									break;
		
								default :
									throw Error("invalid creature class");
	
							}//switch (pCreature->getCreatureClass())
						}//case Object::OBJECT_CLASS_CREATURE :
	
						break;

					//--------------------------------------------------------------------------------
					// ÅžÀÏ À§¿¡ ŸÆÀÌÅÛÀÌ ÀÖÀ» °æ¿ì
					//--------------------------------------------------------------------------------
					case Object::OBJECT_CLASS_ITEM :
						{
//							if (bCanSeeThere)
//							{
								Item* pItem = dynamic_cast<Item*>(*itr);

								if (pItem->getItemClass() == Item::ITEM_CLASS_CORPSE) 
								{
									switch (pItem->getItemType()) 
									{
										case SLAYER_CORPSE :
											{
												SlayerCorpse* pSlayerCorpse = dynamic_cast<SlayerCorpse*>(pItem);
												GCAddSlayerCorpse gcAddSlayerCorpse;
												makeGCAddSlayerCorpse(&gcAddSlayerCorpse, pSlayerCorpse);
												pPlayer->sendPacket(&gcAddSlayerCorpse);
											}
											break;
										case VAMPIRE_CORPSE :
											{
												VampireCorpse* pVampireCorpse = dynamic_cast<VampireCorpse*>(pItem);
												GCAddVampireCorpse gcAddVampireCorpse;
												makeGCAddVampireCorpse(&gcAddVampireCorpse, pVampireCorpse);
												pPlayer->sendPacket(&gcAddVampireCorpse);
											}
											break;
										case OUSTERS_CORPSE :
											{
												OustersCorpse* pOustersCorpse = dynamic_cast<OustersCorpse*>(pItem);
												GCAddOustersCorpse gcAddOustersCorpse;
												makeGCAddOustersCorpse(&gcAddOustersCorpse, pOustersCorpse);
												pPlayer->sendPacket(&gcAddOustersCorpse);
											}
											break;
										case NPC_CORPSE :
											{
												throw UnsupportedError(__PRETTY_FUNCTION__);
											}
											break;
										case MONSTER_CORPSE :
											{
												MonsterCorpse* pMonsterCorpse = dynamic_cast<MonsterCorpse*>(pItem);
												GCAddMonsterCorpse gcAddMonsterCorpse;
												makeGCAddMonsterCorpse(&gcAddMonsterCorpse, pMonsterCorpse, ix, iy);
												pPlayer->sendPacket(&gcAddMonsterCorpse);

												sendRelicEffect( pMonsterCorpse, pPlayer );
											}
											break;
									}//switch
								}
								else if (pItem->getItemClass() == Item::ITEM_CLASS_MINE && pItem->isFlag(Effect::EFFECT_CLASS_INSTALL))
								{	
									if (pPC->isFlag(Effect::EFFECT_CLASS_REVEALER) )
									{
										GCAddInstalledMineToZone gcAddMine;
										
										makeGCAddInstalledMineToZone(&gcAddMine, pItem, cx, cy);
										
										pPlayer->sendPacket(&gcAddMine);
									}
								}
							   	else 
								{
									GCAddNewItemToZone gcAddNewItemToZone;
									makeGCAddNewItemToZone(&gcAddNewItemToZone, pItem, ix, iy);
									pPlayer->sendPacket(&gcAddNewItemToZone);
								}
//							}
						}
						break;

					//--------------------------------------------------------------------------------
					// ÅžÀÏ À§¿¡ ÀÌÆåÆ®°¡ ÀÖÀ» °æ¿ì
					//--------------------------------------------------------------------------------
					case Object::OBJECT_CLASS_EFFECT :
						{
							Effect* pEffect = dynamic_cast<Effect*>(*itr);
//							if (bCanSeeThere)
//							{
								if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_VAMPIRE_PORTAL)
								{
									EffectVampirePortal* pEffectVampirePortal = dynamic_cast<EffectVampirePortal*>(pEffect);
									ZONE_COORD zonecoord = pEffectVampirePortal->getZoneCoord();

									GCAddVampirePortal gcAddVampirePortal;
									gcAddVampirePortal.setObjectID(pEffect->getObjectID());
									gcAddVampirePortal.setOwnerID(pEffectVampirePortal->getOwnerID());
									gcAddVampirePortal.setX(ix);
									gcAddVampirePortal.setY(iy);
									gcAddVampirePortal.setTargetZoneID(zonecoord.id);
									gcAddVampirePortal.setTargetX(zonecoord.x);
									gcAddVampirePortal.setTargetY(zonecoord.y);
									gcAddVampirePortal.setDuration(pEffectVampirePortal->getRemainDuration());
									gcAddVampirePortal.setCreateFlag(0);

									pPlayer->sendPacket(&gcAddVampirePortal);
								}
								// by sigi. 2002.6.10
								else if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_SANCTUARY)
								{
									EffectSanctuary* pEffectSanctuary = dynamic_cast<EffectSanctuary*>(pEffect);

									ZoneCoord_t centerX = pEffectSanctuary->getCenterX();
									ZoneCoord_t centerY = pEffectSanctuary->getCenterY();
									
									// sanctuaryŽÂ ÁßœÉÁÂÇ¥ÀÎ °æ¿ìžž packetÀ» ºž³œŽÙ.
									if (centerX==ix && centerY==iy)
									{
										GCAddEffectToTile gcAddEffectToTile;

										gcAddEffectToTile.setObjectID(pEffect->getObjectID());
										gcAddEffectToTile.setXY(ix, iy); 
										gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
										gcAddEffectToTile.setDuration(pEffect->getRemainDuration());

										pPlayer->sendPacket(&gcAddEffectToTile);
									}
								}
								// Broadcasting Effect ÀÎÁö ÃŒÅ© Ãß°¡ by Sequoia 2003.3.31
								else if (pEffect->isBroadcastingEffect())
								{
									GCAddEffectToTile gcAddEffectToTile;

									gcAddEffectToTile.setObjectID(pEffect->getObjectID());
									gcAddEffectToTile.setXY(ix, iy); 
									gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
									gcAddEffectToTile.setDuration(pEffect->getRemainDuration());

									pPlayer->sendPacket(&gcAddEffectToTile);
								}
//							}
						}
						break;


					//--------------------------------------------------------------------------------
					// ÅžÀÏ À§¿¡ ÀåŸÖ¹°ÀÌ ÀÖÀ» °æ¿ì
					//--------------------------------------------------------------------------------
					case Object::OBJECT_CLASS_OBSTACLE :
						{
							/*
							*/
						}
						break;

					//--------------------------------------------------------------------------------
					// ÅžÀÏ À§¿¡ Æ÷Å»ÀÌ ÀÖÀ» °æ¿ì
					//--------------------------------------------------------------------------------
					case Object::OBJECT_CLASS_PORTAL :
						{
							/*
							*/
						}
						break;

					default :
						throw Error("invalid object class");

				}//switch ((*itr)->getObjectClass())
			}//for
			
		}//for
	}//for

	__END_PROFILE_ZONE("Z_SCAN")

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// žóœºÅÍ°¡ ÁžÀÇ (x,y)¿¡ »õ·Î ž®ÁšµÇŸúÀ» °æ¿ì, œÃŸß ¿µ¿ªŸÈ¿¡ ÁžÀçÇÏŽÂ žðµç PCµé¿¡°Ô
// GCAddXXX ÆÐÅ¶À» ºž³»žéŒ­, µ¿œÃ¿¡ ±× PC žŠ ÀáÀçÀûÀÎ ÀûÀž·Î °£ÁÖÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::scanPC (Creature* pCreature)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_SCAN_PC")

	Monster* pMonster = NULL;

	Assert(pCreature != NULL);

	ZoneCoord_t cx = pCreature->getX();
	ZoneCoord_t cy = pCreature->getY();

	Packet*                pGCAddXXX = NULL;

	// Å©ž®ÃÄÀÇ ÁŸ·ù¿¡ µû¶ó, ÆÐÅ¶À» žžµéŸîµÐŽÙ.
	Creature::CreatureClass CClass = pCreature->getCreatureClass();

	bool isMonster = pCreature->isMonster();
//	bool isMonsterHide = false;
//	bool isMonsterInvisibility = false;

	if (CClass == Creature::CREATURE_CLASS_MONSTER)
	{
		pMonster = dynamic_cast<Monster*>(pCreature);

		// by sigi
		pGCAddXXX = createMonsterAddPacket( pMonster, NULL );

//		isMonsterHide = pMonster->isFlag(Effect::EFFECT_CLASS_HIDE);
//		isMonsterInvisibility = pMonster->isFlag(Effect::EFFECT_CLASS_INVISIBILITY);

		/*
		if (pCreature->isFlag(Effect::EFFECT_CLASS_HIDE))
		{
			gcABC.setObjectID(pMonster->getObjectID());
			gcABC.setName(pMonster->getName());
			gcABC.setX(cx);
			gcABC.setY(cy);
			pGCAddXXX = &gcABC;
		}
		else
		{
			makeGCAddMonster(&gcAddMonster, pMonster);
			pGCAddXXX = &gcAddMonster;
		}
		*/
	}
	else if (CClass == Creature::CREATURE_CLASS_NPC)
	{
		NPC* pNPC = dynamic_cast<NPC*>(pCreature);

		GCAddNPC* pGCAddNPC = new GCAddNPC;

		makeGCAddNPC(pGCAddNPC, pNPC);

		pGCAddXXX = pGCAddNPC;
	}
	else 
	{
		Assert(false);
	}

	for (ZoneCoord_t ix = max(0, cx - maxViewportWidth - 1), endx = min(m_Width - 1, cx + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, cy - maxViewportUpperHeight - 1), endy = min(m_Height - 1, cy + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
			slist<Object*>::const_iterator itr = objectList.begin();

			for (; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE ; itr++) 
			{
				if ((*itr)->getObjectClass() == Object::OBJECT_CLASS_CREATURE)
				{
					Creature* pPC = dynamic_cast<Creature*>(*itr);
					Assert(pPC != NULL);

					// PC ÀÌžéŒ­, Å©ž®Ã³žŠ ºŒ Œö ÀÖŽÂ °æ¿ì
					if (pPC->isPC() && pPC->getVisionState(cx,cy) >= IN_SIGHT
						&& canSee( pPC, pCreature ))
//						&& !pPC->isFlag(Effect::EFFECT_CLASS_GHOST)
					{
						// Creature °¡ Revealer ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//						EffectRevealer* pEffectRevealer = NULL;
//						if ( pCreature->isFlag( Effect::EFFECT_CLASS_REVEALER ) )
//						{
//							pEffectRevealer = dynamic_cast<EffectRevealer*>(pCreature->findEffect( Effect::EFFECT_CLASS_REVEALER ) );
//							Assert( pEffectRevealer );
//						}
						
						// Creature °¡ ObservingEye ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//						EffectObservingEye* pEffectObservingEye = NULL;
//						if ( pCreature->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//						{
//							pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pCreature->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
//							//Assert( pEffectObservingEye != NULL );
//						}

						// žóœºÅÍ°¡ œº³ªÀÌÇÎÀ» Ÿµž®ŽÂ ŸøŽÙ ±×·¡Œ­ DETECT_HIDDEN°ú INVISIBILITYžž ÃŒÅ© ÇÑŽÙ.
//						if (pPC->isVampire() ||
//							((!isMonsterHide || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN))// || ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide( pMonster ) ) )
//							&& (!isMonsterInvisibility || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) ) || ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pMonster ) )) 
//							)
//						{
							pPC->getPlayer()->sendPacket(pGCAddXXX);
//						}

						if (isMonster )
						{
							// (cx,cy)¿¡ ÀÖŽÂ žóœºÅÍ°¡ (ix,iy)¿¡ ÀÖŽÂ PCžŠ ºŒ Œö ÀÖŽÂ°¡?
							VisionState vs = pMonster->getVisionState(ix,iy);
							if (vs >= IN_SIGHT && pMonster->getAlignment() == ALIGNMENT_AGGRESSIVE && canSee( pCreature, pPC )) 
							{
								if (isPotentialEnemy(pMonster, pPC))
								{
									pMonster->addPotentialEnemy(pPC);
								}
							}
						}
					}

				} // if (creature)

			} // for itr

		} // for y
	} // for x

	if (pGCAddXXX != NULL)
	{
		delete pGCAddXXX;
	}

	__END_PROFILE_ZONE("Z_SCAN_PC")

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// P(x1,y1)¿¡Œ­ Q(x2,y2)·Î ºüž¥ ÀÌµ¿ÇÑ Å©ž®Ã³°¡ ÁÖº¯ ¿µ¿ª¿¡ ÁžÀçÇÏŽÂ PCµé¿¡°Ô 
// ºê·ÎµåÄ³œºÆ®ÇÏŽÂ žÞœîµåÀÌŽÙ.
// for Skill FlashSliding, ShadowWalk
//////////////////////////////////////////////////////////////////////////////
bool Zone::moveFastPC(Creature* pPC, ZoneCoord_t x1, ZoneCoord_t y1, ZoneCoord_t x2, ZoneCoord_t y2, SkillType_t skillType)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY 
	__BEGIN_DEBUG

	// ÀÌ žÞœîµåŽÂ PC žŠ Žë»óÀž·Î ÇÑŽÙ.
	Assert(pPC->isPC());
	
	// isAbleToMove ·Î ¹Ù²ÛŽÙ. by bezz. 2002.12.28
	if ( !isAbleToMove( pPC ) )
		return false;

/*	if ( SiegeManager::Instance().isSiegeZone( m_ZoneID ) )
	{
		if ( !isPassLine( this, pPC->getX(), pPC->getY(), x2, y2, true ) ) return false;
	}*/

	 // Œº¹°À» °¡Áö°í ÀÖŽÂ °æ¿ì¶óžé.. ŸÈÀüÁöŽë¿¡ µéŸî°¥ Œö ŸøŽÙ.
	if (pPC->hasRelicItem())
	{
#ifdef __CONTRIBUTION_SYSTEM__
		if(!(pPC->isFlag(Effect::EFFECT_CLASS_SLAYER_HERO_ITEM) || pPC->isFlag(Effect::EFFECT_CLASS_VAMPIRE_HERO_ITEM) || pPC->isFlag(Effect::EFFECT_CLASS_OUSTERS_HERO_ITEM)
			|| pPC->isFlag(Effect::EFFECT_CLASS_SLAYER_LEVELWAR_HERO_ITEM) || pPC->isFlag(Effect::EFFECT_CLASS_VAMPIRE_LEVELWAR_HERO_ITEM) || pPC->isFlag(Effect::EFFECT_CLASS_OUSTERS_LEVELWAR_HERO_ITEM)))
#endif
			return false;
	}

	if (pPC->isFlag(Effect::EFFECT_CLASS_HAS_FLAG) || pPC->isFlag( Effect::EFFECT_CLASS_HAS_SWEEPER))
		return false;

	if ( m_ZoneID == 1410 || m_ZoneID == 1411 ) return false;

	Tile& rTile = getTile( x1, y1 );

	if ( rTile.getEffect( Effect::EFFECT_CLASS_ON_BRIDGE ) != NULL ) return false;

	// ÀûŽçÇÑ ÁŸÂøÁöÁ¡À» Ã£ŽÂŽÙ.
	// ÀüžéºÎ¿¡Œ­ ÀûŽçÇÑ ÁöÁ¡..4°³ °Ë»ö
	Dir_t dir = calcDirection(x1, y1, x2, y2);

	// g_FastMoveSearchX, Y·Î Ã£Àžžé µÈŽÙ. by sigi. 2002.5.8
	int* searchX = g_FastMoveSearchX[dir];
	int* searchY = g_FastMoveSearchY[dir];

	// ºó ÅžÀÏÀÎÁö È®ÀÎ.
	int i=0;
	for(i = 0; i< 4; i++)
	{
		int targetX = x2 + searchX[i], targetY = y2 + searchY[i];
		if (targetX >= 0 && targetX < m_Width && targetY >= 0 && targetY < m_Height && 
			!m_pTiles[targetX][targetY].isBlocked(pPC->getMoveMode()) && !m_pTiles[targetX][targetY].hasPortal() &&
			// Sanctuary °¡ °É·ÁÀÖÁö ŸÊŸÆŸß ÇÑŽÙ. by Sequoia 2003.3.25
			m_pTiles[targetX][targetY].getEffect(Effect::EFFECT_CLASS_SANCTUARY) == NULL &&
			m_pTiles[x1][y1].getEffect(Effect::EFFECT_CLASS_SANCTUARY) == NULL
		)
		{
			x2 = targetX;
			y2 = targetY;
			break;
		}
	}
	if (i == 4) 
	{
		return false;	// ºóÅžÀÏÀ» žøÃ£ŸÒŽÙ!
	}
	
	Player* pPlayer = pPC->getPlayer();
	Assert(pPlayer);

	GCFastMove gcFastMove;
	gcFastMove.setObjectID(pPC->getObjectID());
	gcFastMove.setXY(x1, y1, x2, y2);
	gcFastMove.setSkillType( skillType );

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + gcFastMove.getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + gcFastMove.getPacketSize() + 2 );
#endif
	gcFastMove.writeHeaderNBody( outputStream );

	pPlayer->sendStream( &outputStream );

	// ÄùœºÆ®..
	dynamic_cast<PlayerCreature*>(pPC)->getGQuestManager()->fastMove();

	//////////////////////////////////////////////////////////////
	// moveÀÇ ÁŸ·ù....
	// ÀÌ¿¡µû¶ó GCDelete³ª AddµîÀ» ºž³»ÁàŸß ÇÒ Œö µµ ÀÖŽÙ.
	
	// PCÀÇ ÁÂÇ¥ º¯°æ.
	pPC->setXYDir(x2, y2, dir);
	// ÀÌÀü ÅžÀÏ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÑŽÙ.

	try {
		m_pTiles[x1][y1].deleteCreature(pPC->getObjectID());	
	} catch (Error& e) {
		filelog("assertTile.txt", "moveFastPC : %s", e.toString().c_str());
		throw;
	}

	// »õ ÅžÀÏ¿¡ Å©ž®Ã³žŠ Ãß°¡ÇÑŽÙ.
	m_pTiles[x2][y2].addCreature(pPC);

	try {
		checkMine(this, pPC, x2, y2);
		checkTrap(this, pPC);
	} catch ( Throwable & t ) {
		filelog("CheckMineBug.txt", "%s : %s", "moveFastPC", t.toString().c_str());
	}

	if (pPC->isFlag(Effect::EFFECT_CLASS_GHOST))
	{
//		return false;
	}


	//--------------------------------------------------------------------------------
	// GCAddSlayer/GCAddVampire ÆÐÅ¶À» žžµéŸîµÐŽÙ.
	// ÇöÀçÀÇ Á€Ã¥¿¡ ÀÇÇÏžé, GCAdd ÆÐÅ¶Àº ÇöÀçÀÇ ÁÂÇ¥žŠ ¹ÙÅÁÀž·Î ÇÑŽÙ.
	//--------------------------------------------------------------------------------
	Packet* pGCAddXXX = NULL;

	if (pPC->getCreatureClass() == Creature::CREATURE_CLASS_SLAYER) 
	{
		Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);
/*		GCAddSlayer* pGCAddSlayer = new GCAddSlayer(pSlayer->getSlayerInfo3());
		pGCAddSlayer->setEffectInfo(pSlayer->getEffectInfo());*/
		GCAddSlayer* pGCAddSlayer = new GCAddSlayer;
		makeGCAddSlayer( pGCAddSlayer, pSlayer );

		pGCAddXXX = pGCAddSlayer;
	} 
	else if (pPC->getCreatureClass() == Creature::CREATURE_CLASS_VAMPIRE) 
	{
		Vampire* pVampire = dynamic_cast<Vampire*>(pPC);

		// Àœ.. hide»óÅÂ¿¡Œ­ ¿òÁ÷ÀÏ ŒöŽÂ ŸøÁöžž..
		// ¹Ì·¡žŠ Žëºñ.
		if (pPC->isFlag(Effect::EFFECT_CLASS_HIDE))
		{
			GCAddBurrowingCreature* pGCABC = new GCAddBurrowingCreature();
			pGCABC->setObjectID(pVampire->getObjectID());
			pGCABC->setName(pVampire->getName());
			pGCABC->setX(x2);
			pGCABC->setY(y2);
			pGCAddXXX = pGCABC;	
		}
		else
		{
//			GCAddVampire* pGCAddVampire = new GCAddVampire(pVampire->getVampireInfo3());
//			pGCAddVampire->setEffectInfo(pVampire->getEffectInfo());
			GCAddVampire* pGCAddVampire = new GCAddVampire;
			makeGCAddVampire( pGCAddVampire, pVampire );

			pGCAddXXX = pGCAddVampire;
		}
	}
	else if (pPC->getCreatureClass() == Creature::CREATURE_CLASS_OUSTERS) 
	{
		Ousters* pOusters = dynamic_cast<Ousters*>(pPC);
//		GCAddOusters* pGCAddOusters = new GCAddOusters(pOusters->getOustersInfo3());
//		pGCAddOusters->setEffectInfo(pOusters->getEffectInfo());
		GCAddOusters* pGCAddOusters = new GCAddOusters;
		makeGCAddOusters( pGCAddOusters, pOusters );

		pGCAddXXX = pGCAddOusters;
	} 

	//--------------------------------------------------------------------------------
	// GCDeleteObject ÆÐÅ¶À» žžµéŸîµÐŽÙ.
	//--------------------------------------------------------------------------------
	GCDeleteObject gcDeleteObject;
	gcDeleteObject.setObjectID(pPC->getObjectID());


	// ÃÑ œÃŸßÀÇ ¹üÀ§žŠ ±žÇÑŽÙ.
	ZoneCoord_t minX, maxX, minY, maxY;
	if (x1 < x2)
	{
		minX = max(0, x1 - maxViewportWidth);
		maxX = min(m_Width-1, x2 + maxViewportWidth);
	}
	else
	{
		minX = max(0, x2 - maxViewportWidth);
		maxX = min(m_Width-1, x1 + maxViewportWidth);
	}
	if (y1 < y2)
	{
		minY = max(0, y1 - maxViewportUpperHeight);
		maxY = min(m_Height-1, y2 + maxViewportLowerHeight);
	}
	else
	{
		minY = max(0, y2 - maxViewportUpperHeight);
		maxY = min(m_Height-1, y1 + maxViewportLowerHeight);
	}

//	Sight_t sight = pPC->getSight();
//	VisionInfo* pVisionInfo = g_pVisionInfoManager->getVisionInfo(sight, pPC->getDir());

	// ObservingEye ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//	EffectObservingEye* pEffectObservingEye = NULL;
//	if ( pPC->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//	{
//		pEffectObservingEye = dynamic_cast<EffectObservingEye*>( pPC->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
//		//Assert( pEffectObservingEye != NULL );
//	}
//
	for (ZoneCoord_t ix = minX ; ix <= maxX ; ix++) 
	{
		for (ZoneCoord_t iy = minY ; iy <= maxY ; iy++) 
		{
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

			slist<Object*>::const_iterator itr = objectList.begin();

			// visionInfo ¶§¹®¿¡..
			// if - do~while()·Î ±žÁ¶ º¯°æ by sigi. 2002.5.8
			if (itr != objectList.end())
			{

				// ÀÌÀü ÁÂÇ¥ P(x1,y1)¿¡Œ­ I(ix,iy)°¡ Ÿî¶»°Ô ºžÀÌŽÂ°¡?
//				VisionState prevVisionState = pVisionInfo->getVisionState(x1,y1,ix,iy);
				VisionState prevVisionState = VisionInfoManager::getVisionState(x1,y1,ix,iy);
				// ÇöÀç ÁÂÇ¥ Q(x2,y2)¿¡Œ­ I(ix,iy)°¡ Ÿî¶»°Ô ºžÀÌŽÂ°¡?
//				VisionState curVisionState = pVisionInfo->getVisionState(x2,y2,ix,iy);
				VisionState curVisionState = VisionInfoManager::getVisionState(x2,y2,ix,iy);

				do
				{
					Assert(*itr != NULL);

					//--------------------------------------------------------------------------------
					//
					// °¢ °ŽÃŒÀÇ OBJECT CLASS¿¡ µû¶óŒ­ ÀûÇÕÇÑ GCAddXXX ÆÐÅ¶À» žžµéŸîŒ­
					// owner ¿¡°Ô ÀüŒÛÇÑŽÙ. 
					//
					// *NOTES*
					//
					// °¡Àå ÃâÇö È®·üÀÌ ³ôÀº °ŽÃŒ CLASS °¡ case ŸÕºÎºÐ¿¡ ³ª¿ÍŸß ÇÑŽÙ.
					//
					//--------------------------------------------------------------------------------
					switch ((*itr)->getObjectClass()) 
					{
						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ Å©ž®Ã³°¡ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_CREATURE :
							{
								Creature* pCreature = dynamic_cast<Creature*>(*itr);
								Assert(pCreature != NULL);

								// ÀÚ±â ÀÚœÅÀÇ Á€ºžŽÂ ¹ÞÀ» ÇÊ¿ä°¡ ŸøŽÙ.
								if (pCreature == pPC) continue;

								switch (pCreature->getCreatureClass()) 
								{
	
									case Creature::CREATURE_CLASS_MONSTER :
										{
											Monster* pMonster = dynamic_cast<Monster*>(pCreature);

											//--------------------------------------------------------------------------------
											//
											// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ÀÌ žóœºÅÍžŠ ºŒ Œö ŸøŸúÀž³ª, µµÂø ÁÂÇ¥¿¡Œ­ ÀÌ žóœºÅÍžŠ ºž°Ô µÉ
											// °æ¿ì GCAddMonster ÆÐÅ¶À» ÀüŒÛÇÑŽÙ.
											//
											//--------------------------------------------------------------------------------
											if (prevVisionState == OUT_OF_SIGHT && curVisionState >= IN_SIGHT) 
											{
												Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, pPC );

												if (pAddMonsterPacket!=NULL)
												{
													pPlayer->sendPacket( pAddMonsterPacket );
													delete pAddMonsterPacket;
												}
											}

											//--------------------------------------------------------------------------------
											// PCžŠ žóœºÅÍÀÇ ÀáÀçÀûÀÎ ÀûÀž·Î ÁöÁ€ÇØÁØŽÙ.
											//--------------------------------------------------------------------------------
											VisionState vs = pMonster->getVisionState(x2,y2);

											// Aggressive žóœºÅÍ¿¡°Ôžž ÀûÀž·Î µî·ÏœÃÄÑÁØŽÙ.
											if (vs >= IN_SIGHT && pMonster->getAlignment() == ALIGNMENT_AGGRESSIVE) 
											{
												if (isPotentialEnemy(pMonster, pPC))
												{
													pMonster->addPotentialEnemy(pPC);
												}
											}

										}
										break;

									//--------------------------------------------------------------------------------
									//
									//--------------------------------------------------------------------------------
									case Creature::CREATURE_CLASS_SLAYER :
										{
											//--------------------------------------------------------------------------------
											// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ºžÀÌÁö ŸÊŽÙ°¡, ÀÌ¹ø ÁÂÇ¥¿¡Œ­ »õ·Î ºžÀÌ°Ô µÈ Å©ž®Ã³žž
											// GCAddXXX žŠ ¹ÞŸÆ¿ÂŽÙ. °èŒÓ ºžÀÏ °æ¿ì¿¡ŽÂ ¹ÞŸÆ¿ÀÁö ŸÊŽÂŽÙ.
											//--------------------------------------------------------------------------------
											if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT) 
											{
												// ºžŽÂ ÀÌ°¡ œº³ªÀÌÇÎ »óÅÂ¶óžé µðÅØÆ® µÇŸî ÀÖŸîŸß ÇÑŽÙ.
//												if (!pCreature->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE)
//													|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) )
//													|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeSniping( pCreature ) ) ) 
												if ( canSee( pPC, pCreature ) )
												{
													Slayer* pSlayer = dynamic_cast<Slayer*>(pCreature);
//													GCAddSlayer gcAddSlayer(pSlayer->getSlayerInfo3()); 
//													gcAddSlayer.setEffectInfo(pSlayer->getEffectInfo());
													GCAddSlayer gcAddSlayer;
													makeGCAddSlayer( &gcAddSlayer, pSlayer );

													pPlayer->sendPacket(&gcAddSlayer);
												}
												
											}

											Assert(pCreature->getPlayer() != NULL);

											//--------------------------------------------------------------------------------
											//
											// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
											// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
											// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
											// ºž³»Ÿßžž ÇÑŽÙ.
											//
											// ¿äŸàÇÏžé,
											//
											// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
											// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
											//
											//--------------------------------------------------------------------------------
											VisionState prevVS = pCreature->getVisionState(x1,y1);
											VisionState currVS = pCreature->getVisionState(x2,y2);

											// ºžÀÌÁö ŸÊŽÂ ¿µ¿ª¿¡Œ­, °æ°è ¿µ¿ªÀ» °ÅÄ¡Áö ŸÊ°í ¹Ù·Î
											// œÃŸß ³»ºÎ ¿µ¿ªÀž·Î µéŸî¿ÂŽÙŽÂ °ÍÀº ºÒ°¡ŽÉÇÏŽÙ.

											// canSee ·Î ŽëÃŒ. by bezz 2003.05.29
											if ( canSee( pCreature, pPC ) )
											{
												if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
												{
													pCreature->getPlayer()->sendPacket(pGCAddXXX);
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream( &outputStream );
												} 
												else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
												{
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream( &outputStream );
												}
												else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
												{
													pCreature->getPlayer()->sendPacket(&gcDeleteObject);
												}
											}
										}
										break;

									case Creature::CREATURE_CLASS_VAMPIRE :
										{
											//--------------------------------------------------------------------------------
											// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ºžÀÌÁö ŸÊŽÙ°¡, ÀÌ¹ø ÁÂÇ¥¿¡Œ­ »õ·Î ºžÀÌ°Ô µÈ Å©ž®Ã³žž
											// GCAddXXX žŠ ¹ÞŸÆ¿ÂŽÙ. ÀÌÀü¿¡µµ NEW_SIGHT ÀÌ°í, Áö±Ýµµ NEW_SIGHT ÀÌžé,
											// »õ·Î ¹ÞŸÆ¿ÀÁö ŸÊŽÂŽÙ.
											//--------------------------------------------------------------------------------
											if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT) 
											{
												if ( canSee( pPC, pCreature ) )
												{
													if (pCreature->isFlag(Effect::EFFECT_CLASS_HIDE)) 
													{
												//		if (pPC->isVampire() || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) )
	//														|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide( pCreature ) ) ) 
														{
															GCAddBurrowingCreature gcABC;
															gcABC.setObjectID(pCreature->getObjectID());
															gcABC.setName(pCreature->getName());
															gcABC.setX(ix);
															gcABC.setY(iy);
															pPlayer->sendPacket(&gcABC);
														}
													} 
													else 
													{
	//													if (!pCreature->isFlag(Effect::EFFECT_CLASS_INVISIBILITY))
	//													{
															Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
//															GCAddVampire gcAddVampire(pVampire->getVampireInfo3());
//															gcAddVampire.setEffectInfo(pVampire->getEffectInfo());
															GCAddVampire gcAddVampire;
															makeGCAddVampire( &gcAddVampire, pVampire );
															pPlayer->sendPacket(&gcAddVampire);
	//													}
														// pCreatureŽÂ invisibility»óÅÂ..
	//													else if (pPC->isVampire() || pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) 
	//															|| ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pCreature ) ) )
	//													{
	//														Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
	//														GCAddVampire gcAddVampire(pVampire->getVampireInfo3());
	//														gcAddVampire.setEffectInfo(pVampire->getEffectInfo());
	//														pPlayer->sendPacket(&gcAddVampire);
	//													}
													}
												}
											}

											Assert(pCreature->getPlayer() != NULL);

											//--------------------------------------------------------------------------------
											// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
											// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
											// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
											// ºž³»Ÿßžž ÇÑŽÙ.
											//
											// ¿äŸàÇÏžé,
											//
											// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
											// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
											//
											//--------------------------------------------------------------------------------
											VisionState prevVS = pCreature->getVisionState(x1,y1);
											VisionState currVS = pCreature->getVisionState(x2,y2);

											// »óŽëŽÂ ¹ìÆÄÀÌŸîÀÌ¹Ç·Î ³ªÀÇ darkness»óÅÂŽÂ °ü°èŸøŽÙ.
											// Hideµµ °ü°èŸøŽÙ.
											// *NOTE
											// »óŽë°¡ œœ·¹ÀÌŸî¶óžé œœ·¹ÀÌŸî°¡ œº³ªÀÌÇÎ »óÅÂÀÎÁöžŠ ÃŒÅ© ÇØŸß ÇÑŽÙ.
//											if (!pPC->isSlayer() || !pPC->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE)) 
											if ( canSee( pCreature, pPC ) )
											{
												if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
												{
													pCreature->getPlayer()->sendPacket(pGCAddXXX);
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream( &outputStream );
												}
												else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
												{
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream( &outputStream );
												}
												else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
												{
													pCreature->getPlayer()->sendPacket(&gcDeleteObject);
												}
											}
										}
										break;

									case Creature::CREATURE_CLASS_OUSTERS :
										{
											//--------------------------------------------------------------------------------
											// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ºžÀÌÁö ŸÊŽÙ°¡, ÀÌ¹ø ÁÂÇ¥¿¡Œ­ »õ·Î ºžÀÌ°Ô µÈ Å©ž®Ã³žž
											// GCAddXXX žŠ ¹ÞŸÆ¿ÂŽÙ. ÀÌÀü¿¡µµ NEW_SIGHT ÀÌ°í, Áö±Ýµµ NEW_SIGHT ÀÌžé,
											// »õ·Î ¹ÞŸÆ¿ÀÁö ŸÊŽÂŽÙ.
											//--------------------------------------------------------------------------------
											if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT && canSee( pPC, pCreature)) 
											{
												Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);
//												GCAddOusters gcAddOusters(pOusters->getOustersInfo3());
//												gcAddOusters.setEffectInfo(pOusters->getEffectInfo());
												GCAddOusters gcAddOusters;
												makeGCAddOusters( &gcAddOusters, pOusters );
												pPlayer->sendPacket(&gcAddOusters);
											}

											Assert(pCreature->getPlayer() != NULL);

											//--------------------------------------------------------------------------------
											// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
											// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
											// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
											// ºž³»Ÿßžž ÇÑŽÙ.
											//
											// ¿äŸàÇÏžé,
											//
											// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
											// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
											//
											//--------------------------------------------------------------------------------
											VisionState prevVS = pCreature->getVisionState(x1,y1);
											VisionState currVS = pCreature->getVisionState(x2,y2);

											// »óŽëŽÂ ¹ìÆÄÀÌŸîÀÌ¹Ç·Î ³ªÀÇ darkness»óÅÂŽÂ °ü°èŸøŽÙ.
											// Hideµµ °ü°èŸøŽÙ.
											// *NOTE
											// »óŽë°¡ œœ·¹ÀÌŸî¶óžé œœ·¹ÀÌŸî°¡ œº³ªÀÌÇÎ »óÅÂÀÎÁöžŠ ÃŒÅ© ÇØŸß ÇÑŽÙ.
											if ( canSee( pCreature, pPC ) )
											{
												if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
												{
													pCreature->getPlayer()->sendPacket(pGCAddXXX);
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream( &outputStream );
												}
												else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
												{
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream( &outputStream );
												}
												else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
												{
													pCreature->getPlayer()->sendPacket(&gcDeleteObject);
												}
											}
										}
										break;
							
									case Creature::CREATURE_CLASS_NPC :
										{
											NPC* pNPC = dynamic_cast<NPC*>(pCreature);

											//--------------------------------------------------------------------------------
											//
											// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ÀÌ žóœºÅÍžŠ ºŒ Œö ŸøŸúÀž³ª, µµÂø ÁÂÇ¥¿¡Œ­ ÀÌ žóœºÅÍžŠ ºž°Ô µÉ
											// °æ¿ì GCAddMonster ÆÐÅ¶À» ÀüŒÛÇÑŽÙ.
											//
											//--------------------------------------------------------------------------------
											if (prevVisionState == OUT_OF_SIGHT && curVisionState >= IN_SIGHT) 
											{
												GCAddNPC gcAddNPC;
												makeGCAddNPC(&gcAddNPC, pNPC);
												pPlayer->sendPacket(&gcAddNPC);
											}
										}
										break;

									default :
										throw Error("invalid creature class");
		
								}//switch (pCreature->getCreatureClass())
			
							}//case Object::OBJECT_CLASS_CREATURE :
		
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ ŸÆÀÌÅÛÀÌ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_ITEM :
							{
								if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT)
								{
									Item* pItem = dynamic_cast<Item*>(*itr);

									if (pItem->getItemClass() == Item::ITEM_CLASS_CORPSE) 
									{
										switch (pItem->getItemType()) 
										{
											case SLAYER_CORPSE :
												{
													SlayerCorpse* pSlayerCorpse = dynamic_cast<SlayerCorpse*>(pItem);
													GCAddSlayerCorpse gcAddSlayerCorpse;
													makeGCAddSlayerCorpse(&gcAddSlayerCorpse, pSlayerCorpse);
													pPlayer->sendPacket(&gcAddSlayerCorpse);
												}
												break;
											case VAMPIRE_CORPSE :
												{
													VampireCorpse* pVampireCorpse = dynamic_cast<VampireCorpse*>(pItem);
													GCAddVampireCorpse gcAddVampireCorpse;
													makeGCAddVampireCorpse(&gcAddVampireCorpse, pVampireCorpse);
													pPlayer->sendPacket(&gcAddVampireCorpse);
												}
												break;
											case OUSTERS_CORPSE :
												{
													OustersCorpse* pOustersCorpse = dynamic_cast<OustersCorpse*>(pItem);
													GCAddOustersCorpse gcAddOustersCorpse;
													makeGCAddOustersCorpse(&gcAddOustersCorpse, pOustersCorpse);
													pPlayer->sendPacket(&gcAddOustersCorpse);
												}
												break;
											case NPC_CORPSE :
												{
													throw UnsupportedError(__PRETTY_FUNCTION__);
												}
												break;
											case MONSTER_CORPSE :
												{
													MonsterCorpse* pMonsterCorpse = dynamic_cast<MonsterCorpse*>(pItem);
													GCAddMonsterCorpse gcAddMonsterCorpse;
													makeGCAddMonsterCorpse(&gcAddMonsterCorpse, pMonsterCorpse, ix, iy);
													pPlayer->sendPacket(&gcAddMonsterCorpse);

													sendRelicEffect( pMonsterCorpse, pPlayer );
												}
												break;
										}//switch
									}
									else if (pItem->getItemClass() == Item::ITEM_CLASS_MINE
											&& pItem->isFlag(Effect::EFFECT_CLASS_INSTALL))
									{	
										if (	pPC->isFlag(Effect::EFFECT_CLASS_REVEALER) )
										{
											GCAddInstalledMineToZone gcAddMine;
											
											makeGCAddInstalledMineToZone(&gcAddMine, pItem, ix, iy);
											pPlayer->sendPacket(&gcAddMine);
										}
									} 
									else 
									{
										GCAddNewItemToZone gcAddNewItemToZone;
										makeGCAddNewItemToZone(&gcAddNewItemToZone, pItem, ix, iy);
										pPlayer->sendPacket(&gcAddNewItemToZone);
									}
								}
							}
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ ÀÌÆåÆ®°¡ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_EFFECT :
							{
								Effect* pEffect = dynamic_cast<Effect*>(*itr);
								
								if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT) 
								{
									if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_VAMPIRE_PORTAL)
									{
										EffectVampirePortal* pEffectVampirePortal = dynamic_cast<EffectVampirePortal*>(pEffect);
										ZONE_COORD zonecoord = pEffectVampirePortal->getZoneCoord();

										GCAddVampirePortal gcAddVampirePortal;
										gcAddVampirePortal.setObjectID(pEffect->getObjectID());
										gcAddVampirePortal.setOwnerID(pEffectVampirePortal->getOwnerID());
										gcAddVampirePortal.setX(ix);
										gcAddVampirePortal.setY(iy);
										gcAddVampirePortal.setTargetZoneID(zonecoord.id);
										gcAddVampirePortal.setTargetX(zonecoord.x);
										gcAddVampirePortal.setTargetY(zonecoord.y);
										gcAddVampirePortal.setDuration(pEffectVampirePortal->getRemainDuration());
										gcAddVampirePortal.setCreateFlag(0);

										pPlayer->sendPacket(&gcAddVampirePortal);
									}
									// by sigi. 2002.6.10
									else if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_SANCTUARY)
									{
										EffectSanctuary* pEffectSanctuary = dynamic_cast<EffectSanctuary*>(pEffect);

										ZoneCoord_t centerX = pEffectSanctuary->getCenterX();
										ZoneCoord_t centerY = pEffectSanctuary->getCenterY();
										
										// sanctuaryŽÂ ÁßœÉÁÂÇ¥ÀÎ °æ¿ìžž packetÀ» ºž³œŽÙ.
										if (centerX==ix && centerY==iy)
										{
											GCAddEffectToTile gcAddEffectToTile;

											gcAddEffectToTile.setObjectID(pEffect->getObjectID());
											gcAddEffectToTile.setXY(ix, iy); 
											gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
											gcAddEffectToTile.setDuration(pEffect->getRemainDuration());

											pPlayer->sendPacket(&gcAddEffectToTile);
										}
									}
									// Broadcasting Effect ÃŒÅ© Ãß°¡ by Sequoia 2003.3.31
									else if (pEffect->isBroadcastingEffect())
									{
										GCAddEffectToTile gcAddEffectToTile;

										gcAddEffectToTile.setObjectID(pEffect->getObjectID());
										gcAddEffectToTile.setXY(ix, iy); 
										gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
										gcAddEffectToTile.setDuration(pEffect->getRemainDuration());
			
										pPlayer->sendPacket(&gcAddEffectToTile);
									}
								}
							}
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ ÀåŸÖ¹°ÀÌ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_OBSTACLE :
							{
								// darkness
							}
							break;

						//--------------------------------------------------------------------------------
						// ÅžÀÏ À§¿¡ Æ÷Å»ÀÌ ÀÖÀ» °æ¿ì
						//--------------------------------------------------------------------------------
						case Object::OBJECT_CLASS_PORTAL :
							{
								// darkness
							}
							break;

						default :
							throw Error("invalid object class");

					}//switch ((*itr)->getObjectClass())
				} while ( ++itr != objectList.end() );	// do ~ while
			}//if
		}//for
	}//for

	SAFE_DELETE(pGCAddXXX);

	return true;
	
	__END_DEBUG 
	__END_CATCH
}


//////////////////////////////////////////////////////////////////////////////
// P(x1,y1)¿¡Œ­ Q(x2,y2)·Î ºüž¥ ÀÌµ¿ÇÑ Å©ž®Ã³°¡ ÁÖº¯ ¿µ¿ª¿¡ ÁžÀçÇÏŽÂ PCµé¿¡°Ô 
// ºê·ÎµåÄ³œºÆ®ÇÏŽÂ žÞœîµåÀÌŽÙ.
// for Skill FlashSliding, ShadowWalk
//////////////////////////////////////////////////////////////////////////////
bool Zone::moveFastMonster(Monster* pMonster, ZoneCoord_t x1, ZoneCoord_t y1, ZoneCoord_t x2, ZoneCoord_t y2, SkillType_t skillType)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY 
	__BEGIN_DEBUG

	if (
/*		pMonster->isFlag(Effect::EFFECT_CLASS_PARALYZE) 
		|| pMonster->isFlag(Effect::EFFECT_CLASS_HIDE) 
		|| pMonster->isFlag(Effect::EFFECT_CLASS_CAUSE_CRITICAL_WOUNDS) 
		|| pMonster->isFlag(Effect::EFFECT_CLASS_SLEEP) 
		|| pMonster->isFlag(Effect::EFFECT_CLASS_ARMAGEDDON) */
		!isAbleToMove( pMonster )
	) {
		// do nothing
		return false;
	} 

	ZoneLevel_t ZoneLevel = getZoneLevel(x2, y2);

	// ŸÈÀü ÁöŽë¿¡ žø µéŸî°£ŽÙ.
	if ((ZoneLevel & SLAYER_SAFE_ZONE)
		|| (ZoneLevel & VAMPIRE_SAFE_ZONE)
		|| (ZoneLevel & COMPLETE_SAFE_ZONE))
	{
		return false;
	}

	// ÀûŽçÇÑ ÁŸÂøÁöÁ¡À» Ã£ŽÂŽÙ.
	// ÀüžéºÎ¿¡Œ­ ÀûŽçÇÑ ÁöÁ¡..4°³ °Ë»ö
	Dir_t dir = calcDirection(x1, y1, x2, y2);

	// g_FastMoveSearchX, Y·Î Ã£Àžžé µÈŽÙ. by sigi. 2002.5.8
	int* searchX = g_FastMoveSearchX[dir];
	int* searchY = g_FastMoveSearchY[dir];

	// ºó ÅžÀÏÀÎÁö È®ÀÎ.
	int i=0;
	for(i = 0; i< 4; i++)
	{
		int targetX = x2 + searchX[i], targetY = y2 + searchY[i];
		if (targetX >= 0 && targetX < m_Width 
			&& targetY >= 0 && targetY < m_Height 
			&& !m_pTiles[targetX][targetY].isBlocked(pMonster->getMoveMode()) 
			&& !m_pTiles[targetX][targetY].hasPortal())
		{
			x2 = targetX;
			y2 = targetY;
			break;
		}
	}
	if (i == 4) 
	{
		return false;	// ºóÅžÀÏÀ» žøÃ£ŸÒŽÙ!
	}
	
	// ÀÏŽÜ ÆÐÅ¶À» žžµéŸîµÎ°í ¹Ø¿¡Œ­ ºž³œŽÙ.
	GCFastMove gcFastMove;
	gcFastMove.setObjectID(pMonster->getObjectID());
	gcFastMove.setXY(x1, y1, x2, y2);
	gcFastMove.setSkillType( skillType );

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + gcFastMove.getPacketSize() + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + gcFastMove.getPacketSize() + 2 );
#endif
	gcFastMove.writeHeaderNBody( outputStream );

	// žóœºÅÍÇÑÅ×ŽÂ ºž³Ÿ ÇÊ¿ä°¡ ŸøŽÙ.
	//pPlayer->sendPacket(&gcFastMove);
	
	//////////////////////////////////////////////////////////////
	// moveÀÇ ÁŸ·ù....
	// ÀÌ¿¡µû¶ó GCDelete³ª AddµîÀ» ºž³»ÁàŸß ÇÒ Œö µµ ÀÖŽÙ.
	
	// Monster ÁÂÇ¥ º¯°æ.
	pMonster->setXYDir(x2, y2, dir);
	// ÀÌÀü ÅžÀÏ¿¡Œ­ Å©ž®Ã³žŠ »èÁŠÇÑŽÙ.

	try {
		m_pTiles[x1][y1].deleteCreature(pMonster->getObjectID());	
	} catch (Error& e) {
		filelog("assertTile.txt", "moveFastMonster : %s", e.toString().c_str());
		throw;
	}

	// »õ ÅžÀÏ¿¡ Å©ž®Ã³žŠ Ãß°¡ÇÑŽÙ.
	m_pTiles[x2][y2].addCreature(pMonster);

	try {
		checkMine(this, pMonster, x2, y2);
		checkTrap(this, pMonster);
	} catch ( Throwable & t ) {
		filelog("CheckMineBug.txt", "%s : %s", "moveFastMonster", t.toString().c_str());
	}


	//--------------------------------------------------------------------------------
	// GCAddSlayer/GCAddVampire ÆÐÅ¶À» žžµéŸîµÐŽÙ.
	// ÇöÀçÀÇ Á€Ã¥¿¡ ÀÇÇÏžé, GCAdd ÆÐÅ¶Àº ÇöÀçÀÇ ÁÂÇ¥žŠ ¹ÙÅÁÀž·Î ÇÑŽÙ.
	//--------------------------------------------------------------------------------
	Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, NULL );

	if (pAddMonsterPacket!=NULL)
	{
		//--------------------------------------------------------------------------------
		// GCDeleteObject ÆÐÅ¶À» žžµéŸîµÐŽÙ.
		//--------------------------------------------------------------------------------
		GCDeleteObject gcDeleteObject;
		gcDeleteObject.setObjectID(pMonster->getObjectID());


		// ÃÑ œÃŸßÀÇ ¹üÀ§žŠ ±žÇÑŽÙ.
		ZoneCoord_t minX, maxX, minY, maxY;
		if (x1 < x2)
		{
			minX = max(0, x1 - maxViewportWidth);
			maxX = min(m_Width-1, x2 + maxViewportWidth);
		}
		else
		{
			minX = max(0, x2 - maxViewportWidth);
			maxX = min(m_Width-1, x1 + maxViewportWidth);
		}
		if (y1 < y2)
		{
			minY = max(0, y1 - maxViewportUpperHeight);
			maxY = min(m_Height-1, y2 + maxViewportLowerHeight);
		}
		else
		{
			minY = max(0, y2 - maxViewportUpperHeight);
			maxY = min(m_Height-1, y1 + maxViewportLowerHeight);
		}

		//Sight_t sight = pMonster->getSight();

		//VisionInfo* pVisionInfo = g_pVisionInfoManager->getVisionInfo(sight, pMonster->getDir());

		for (ZoneCoord_t ix = minX ; ix <= maxX ; ix++) 
		{
			for (ZoneCoord_t iy = minY ; iy <= maxY ; iy++) 
			{
				const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();

				slist<Object*>::const_iterator itr = objectList.begin();

				// visionInfo ¶§¹®¿¡..
				// if - do~while()·Î ±žÁ¶ º¯°æ by sigi. 2002.5.8
				if (itr != objectList.end())
				{

					// ÀÌÀü ÁÂÇ¥ P(x1,y1)¿¡Œ­ I(ix,iy)°¡ Ÿî¶»°Ô ºžÀÌŽÂ°¡?
					//VisionState prevVisionState = pVisionInfo->getVisionState(x1,y1,ix,iy);
					// ÇöÀç ÁÂÇ¥ Q(x2,y2)¿¡Œ­ I(ix,iy)°¡ Ÿî¶»°Ô ºžÀÌŽÂ°¡?
					//VisionState curVisionState = pVisionInfo->getVisionState(x2,y2,ix,iy);

					do
					{
						Assert(*itr != NULL);

						//--------------------------------------------------------------------------------
						//
						// °¢ °ŽÃŒÀÇ OBJECT CLASS¿¡ µû¶óŒ­ ÀûÇÕÇÑ GCAddXXX ÆÐÅ¶À» žžµéŸîŒ­
						// owner ¿¡°Ô ÀüŒÛÇÑŽÙ. 
						//
						// *NOTES*
						//
						// °¡Àå ÃâÇö È®·üÀÌ ³ôÀº °ŽÃŒ CLASS °¡ case ŸÕºÎºÐ¿¡ ³ª¿ÍŸß ÇÑŽÙ.
						//
						//--------------------------------------------------------------------------------
						switch ((*itr)->getObjectClass()) 
						{
							//--------------------------------------------------------------------------------
							// ÅžÀÏ À§¿¡ Å©ž®Ã³°¡ ÀÖÀ» °æ¿ì
							//--------------------------------------------------------------------------------
							case Object::OBJECT_CLASS_CREATURE :
								{
									Creature* pCreature = dynamic_cast<Creature*>(*itr);
									Assert(pCreature != NULL);

									// ÀÚ±â ÀÚœÅÀÇ Á€ºžŽÂ ¹ÞÀ» ÇÊ¿ä°¡ ŸøŽÙ.
									if (pCreature == pMonster) continue;

									switch (pCreature->getCreatureClass()) 
									{
		
										case Creature::CREATURE_CLASS_MONSTER :
											{
												Monster* pOtherMonster = dynamic_cast<Monster*>(pCreature);

												//--------------------------------------------------------------------------------
												// PCžŠ žóœºÅÍÀÇ ÀáÀçÀûÀÎ ÀûÀž·Î ÁöÁ€ÇØÁØŽÙ.
												//--------------------------------------------------------------------------------
												//VisionState vs = pMonster->getVisionState(x2,y2);

												// Aggressive žóœºÅÍ¿¡°Ôžž ÀûÀž·Î µî·ÏœÃÄÑÁØŽÙ.
												//if (vs >= IN_SIGHT && pMonster->getAlignment() == ALIGNMENT_AGGRESSIVE) 
												{
													if (isPotentialEnemy(pOtherMonster, pMonster))
													{
														pMonster->addPotentialEnemy(pOtherMonster);
														pOtherMonster->addPotentialEnemy(pMonster);
													}
												}
											}
											break;

										//--------------------------------------------------------------------------------
										//
										//--------------------------------------------------------------------------------
										case Creature::CREATURE_CLASS_SLAYER :
											{
												Assert(pCreature->getPlayer() != NULL);

												VisionState prevVS = pCreature->getVisionState(x1,y1);
												VisionState currVS = pCreature->getVisionState(x2,y2);

												// Creature °¡ ObservingEye ÀÌÆåÆ®žŠ °¡Áö°í ÀÖŽÙžé °¡Á®¿ÂŽÙ.
//												EffectObservingEye* pEffectObservingEye = NULL;
//												if ( pCreature->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//												{
//													pEffectObservingEye = dynamic_cast<EffectObservingEye*>( pCreature->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
//													//Assert( pEffectObservingEye != NULL );
//												}

												// »óŽë¿¡°Ô PCÀÇ µîÀåÀ» ŸËž®ŽÂ ÆÐÅ¶.
//												if ((!pMonster->isFlag(Effect::EFFECT_CLASS_HIDE) || pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) ) //|| ( pEffectRevealerCreature != NULL && pEffectRevealerCreature->canSeeHide( pPC ) ) ) 
//													&& (!pMonster->isFlag(Effect::EFFECT_CLASS_INVISIBILITY) || pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) || ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pMonster ) ) ) 
//													&& (!pMonster->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE) || pCreature->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) )) //|| ( pEffectRevealerCreature != NULL && pEffectRevealerCreature->canSeeSniping( pPC) ) ) )
												if ( canSee( pCreature, pMonster ) )
												{
													if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
													{
														pCreature->getPlayer()->sendPacket(pAddMonsterPacket);
														//pCreature->getPlayer()->sendPacket(&gcFastMove);
														pCreature->getPlayer()->sendStream(&outputStream);
													} 
													else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
													{
														//pCreature->getPlayer()->sendPacket(&gcFastMove);
														pCreature->getPlayer()->sendStream(&outputStream);
													}
													else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
													{
														pCreature->getPlayer()->sendPacket(&gcDeleteObject);
													}
												}
											}
											break;

										case Creature::CREATURE_CLASS_VAMPIRE :
											{
												Assert(pCreature->getPlayer() != NULL);

												//--------------------------------------------------------------------------------
												// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
												// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
												// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
												// ºž³»Ÿßžž ÇÑŽÙ.
												//
												// ¿äŸàÇÏžé,
												//
												// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
												// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
												//
												//--------------------------------------------------------------------------------
												VisionState prevVS = pCreature->getVisionState(x1,y1);
												VisionState currVS = pCreature->getVisionState(x2,y2);

												// »óŽëŽÂ ¹ìÆÄÀÌŸîÀÌ¹Ç·Î ³ªÀÇ darkness»óÅÂŽÂ °ü°èŸøŽÙ.
												// Hideµµ °ü°èŸøŽÙ.
												// *NOTE
												// »óŽë°¡ œœ·¹ÀÌŸî¶óžé œœ·¹ÀÌŸî°¡ œº³ªÀÌÇÎ »óÅÂÀÎÁöžŠ ÃŒÅ© ÇØŸß ÇÑŽÙ.
												if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
												{
													pCreature->getPlayer()->sendPacket(pAddMonsterPacket);
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream(&outputStream);
												}
												else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
												{
													//pCreature->getPlayer()->sendPacket(&gcFastMove);
													pCreature->getPlayer()->sendStream(&outputStream);
												}
												else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
												{
													pCreature->getPlayer()->sendPacket(&gcDeleteObject);
												}
											}
											break;
								
										case Creature::CREATURE_CLASS_OUSTERS :
											{
												Assert(pCreature->getPlayer() != NULL);

												VisionState prevVS = pCreature->getVisionState(x1,y1);
												VisionState currVS = pCreature->getVisionState(x2,y2);

												// »óŽë¿¡°Ô PCÀÇ µîÀåÀ» ŸËž®ŽÂ ÆÐÅ¶.
												if ( canSee( pCreature, pMonster ) )
												{
													if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
													{
														pCreature->getPlayer()->sendPacket(pAddMonsterPacket);
														//pCreature->getPlayer()->sendPacket(&gcFastMove);
														pCreature->getPlayer()->sendStream(&outputStream);
													} 
													else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
													{
														//pCreature->getPlayer()->sendPacket(&gcFastMove);
														pCreature->getPlayer()->sendStream(&outputStream);
													}
													else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
													{
														pCreature->getPlayer()->sendPacket(&gcDeleteObject);
													}
												}
											}
											break;
										case Creature::CREATURE_CLASS_NPC :
											{
											}
											break;

										default :
											throw Error("invalid creature class");
			
									}//switch (pCreature->getCreatureClass())
				
								}//case Object::OBJECT_CLASS_CREATURE :
			
								break;

							//--------------------------------------------------------------------------------
							// ÅžÀÏ À§¿¡ ŸÆÀÌÅÛÀÌ ÀÖÀ» °æ¿ì
							//--------------------------------------------------------------------------------
							case Object::OBJECT_CLASS_ITEM :
								{
								}
								break;

							//--------------------------------------------------------------------------------
							// ÅžÀÏ À§¿¡ ÀÌÆåÆ®°¡ ÀÖÀ» °æ¿ì
							//--------------------------------------------------------------------------------
							case Object::OBJECT_CLASS_EFFECT :
								{
								}
								break;

							//--------------------------------------------------------------------------------
							// ÅžÀÏ À§¿¡ ÀåŸÖ¹°ÀÌ ÀÖÀ» °æ¿ì
							//--------------------------------------------------------------------------------
							case Object::OBJECT_CLASS_OBSTACLE :
								{
									// darkness
								}
								break;

							//--------------------------------------------------------------------------------
							// ÅžÀÏ À§¿¡ Æ÷Å»ÀÌ ÀÖÀ» °æ¿ì
							//--------------------------------------------------------------------------------
							case Object::OBJECT_CLASS_PORTAL :
								{
									// darkness
								}
								break;

							default :
								throw Error("invalid object class");

						}//switch ((*itr)->getObjectClass())
					} while ( ++itr != objectList.end() );	// do ~ while
				}//if
			}//for
		}//for


		delete pAddMonsterPacket;
	}

	return true;
	
	__END_DEBUG 
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// (x1,y1)¿¡Œ­ (x2,y2)·Î PC°¡ ÀÌµ¿ÇÒ °æ¿ì, ±× PC°¡ ÀÚž®°¡ ¹Ù²ñ¿¡ µû¶ó
// »õ·Î ºž°Ô µÇŽÂ °Íµé¿¡ ŽëÇÑ Á€ºžžŠ ºž³»ÁàŸß ÇÏ°í, ±× PCžŠ »õ·Î ºž°Ô µÇŽÂ
// ŽÙž¥ Å©ž®ÃÄµé¿¡°Ôµµ Á€ºžžŠ ºž³»ÁàŸß ÇÑŽÙ.
//
// bSendMoveŽÂ move packetÀ» ºž³»ŽÂ°¡¿¡ ŽëÇÑ º¯Œö.
// bKnockbackÀº ÇöÀçÀÇ ¿òÁ÷ÀÓÀÌ Á€»óÀûÀÎ ¿òÁ÷ÀÓÀÎ°¡, ŸÆŽÏžé knockback¿¡
// ÀÇÇÑ °­ÁŠÀûÀÎ ¿òÁ÷ÀÓÀÎ°¡žŠ ³ªÅž³»ŽÂ º¯Œö
//////////////////////////////////////////////////////////////////////////////
void Zone::movePCBroadcast (Creature* pPC, ZoneCoord_t x1, ZoneCoord_t y1, ZoneCoord_t x2, ZoneCoord_t y2, bool bSendMove, bool bKnockback)
	throw (ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_MOVEPC");

try
{
	// ÀÌ žÞœîµåŽÂ PC žŠ Žë»óÀž·Î ÇÑŽÙ.
	Assert(pPC->isPC());

	//////////////////////////////////////////////////////////////////////////////
	// ÀÚœÅÀÇ ÀÌµ¿À» ³ªÅž³»ŽÂ GCMove ÆÐÅ¶À» žžµéŸîµÐŽÙ. Å¬¶óÀÌŸðÆ®¿¡°Ô GCMovežŠ 
	// ÀüŒÛÇÒ¶§, (x,y)ŽÂ ÀÌÀü ÁÂÇ¥¿©Ÿß ÇÏžç, dir Àº ¹Ù¶óºžŽÂ(ÀÌµ¿ÇÒ) ¹æÇâÀÌŸîŸß ÇÑŽÙ.
	// ±×°ÍÀÌ ÇöÀçÀÇ Á€Ã¥!
	//////////////////////////////////////////////////////////////////////////////
	GCMove gcMove;
	if (bSendMove)
	{
		gcMove.setObjectID(pPC->getObjectID());
		gcMove.setX(x1);
		gcMove.setY(y1);
		gcMove.setDir(pPC->getDir());
	}
	GCKnockBack gcKnockback;
	if (bKnockback)
	{
		gcKnockback.setObjectID(pPC->getObjectID());
		gcKnockback.setOrigin(x1, y1);
		gcKnockback.setTarget(x2, y2);
	}

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + ( bSendMove ? gcMove.getPacketSize() : gcKnockback.getPacketSize() ) + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + ( bSendMove ? gcMove.getPacketSize() : gcKnockback.getPacketSize() ) + 2 );
#endif
	if ( bSendMove )
		gcMove.writeHeaderNBody( outputStream );
	else
		gcKnockback.writeHeaderNBody( outputStream );

	//////////////////////////////////////////////////////////////////////////////
	// ¿òÁ÷ÀÌŽÂ PCžŠ »õ·Î ºž°ÔµÉ ŽÙž¥ PCµéÀ» À§ÇØŒ­ PCÀÇ ÅžÀÔ¿¡ µû¶ó GCAdd ÆÐÅ¶À»
	// žžµéŸîµÐŽÙ.  ÇöÀçÀÇ Á€Ã¥¿¡ ÀÇÇÏžé, GCAdd ÆÐÅ¶Àº ÇöÀçÀÇ ÁÂÇ¥žŠ ¹ÙÅÁÀž·Î ÇÑŽÙ.
	//////////////////////////////////////////////////////////////////////////////
	Packet* pGCAddXXX = NULL;

	if (pPC->getCreatureClass() == Creature::CREATURE_CLASS_SLAYER) 
	{
		Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);

//		GCAddSlayer* pGCAddSlayer = new GCAddSlayer(pSlayer->getSlayerInfo3());
//		pGCAddSlayer->setEffectInfo(pSlayer->getEffectInfo());
		GCAddSlayer* pGCAddSlayer = new GCAddSlayer;
		makeGCAddSlayer( pGCAddSlayer, pSlayer );
		pGCAddXXX = pGCAddSlayer;
	} 
	else if (pPC->getCreatureClass() == Creature::CREATURE_CLASS_VAMPIRE) 
	{
		Vampire* pVampire = dynamic_cast<Vampire*>(pPC);

		// Àœ.. hide»óÅÂ¿¡Œ­ ¿òÁ÷ÀÏ ŒöŽÂ ŸøÁöžž. ¹Ì·¡žŠ Žëºñ.
		if (pPC->isFlag(Effect::EFFECT_CLASS_HIDE))
		{
			GCAddBurrowingCreature* pGCABC = new GCAddBurrowingCreature();
			pGCABC->setObjectID(pVampire->getObjectID());
			pGCABC->setName(pVampire->getName());
			pGCABC->setX(x2);
			pGCABC->setY(y2);
			pGCAddXXX = pGCABC;	
		}
		else
		{
//			GCAddVampire* pGCAddVampire = new GCAddVampire(pVampire->getVampireInfo3());
//			pGCAddVampire->setEffectInfo(pVampire->getEffectInfo());
			GCAddVampire* pGCAddVampire = new GCAddVampire;
			makeGCAddVampire( pGCAddVampire, pVampire );
			pGCAddXXX = pGCAddVampire;
		}
	}
	else if ( pPC->getCreatureClass() == Creature::CREATURE_CLASS_OUSTERS )
	{
		Ousters* pOusters = dynamic_cast<Ousters*>(pPC);

//		GCAddOusters* pGCAddOusters = new GCAddOusters( pOusters->getOustersInfo3() );
//		pGCAddOusters->setEffectInfo(pOusters->getEffectInfo());
		GCAddOusters* pGCAddOusters = new GCAddOusters;
		makeGCAddOusters( pGCAddOusters, pOusters );
		pGCAddXXX = pGCAddOusters;
	}

	//////////////////////////////////////////////////////////////////////////////
	// PC°¡ ¿òÁ÷ÀÌ¹Ç·Î, ºž°íÀÖŽø ³ðµé Áß¿¡Œ­ ÀÌ PCžŠ žø ºž°Ô
	// µÇŽÂ ³ðµéµµ ÀÖŽÙ. ÀÌµé¿¡°Ô ºž³»ÁÙ GCDeleteObject ÆÐÅ¶À»
	// žžµéŸîµÐŽÙ.
	//////////////////////////////////////////////////////////////////////////////
	GCDeleteObject gcDeleteObject;
	gcDeleteObject.setObjectID(pPC->getObjectID());

	Player* pPlayer = pPC->getPlayer();
	Assert(pPlayer != NULL);

	// loop ŸÈ¿¡ ÀÖŽø°É ÀÌÂÊÀž·Î »°ŽÙ. by sigi. 2002.5.8
//	Sight_t sight = pPC->getSight();
//	VisionInfo* pVisionInfo = g_pVisionInfoManager->getVisionInfo(sight, pPC->getDir());

//    // ObservingEye ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//	EffectObservingEye* pEffectObservingEye = NULL;
//	if ( pPC->isFlag(Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//	{
//		pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pPC->findEffect(Effect::EFFECT_CLASS_OBSERVING_EYE));
//		//Assert( pEffectObservingEye != NULL );
//	}

	//////////////////////////////////////////////////////////////////////////////
	// œÃŸß ¿µ¿ªÀÇ »óÇÏÁÂ¿ì žðµÎ + 1 Ÿ¿ Áõ°¡œÃÅ²ŽÙ. 
	// ÀÌÀ¯ŽÂ ¹æÇâ¿¡ µûž¥ ON_SIGHT ¿µ¿ªÀÌ Áõ°¡µÇ±â ¶§¹®ÀÌŽÙ.
	//////////////////////////////////////////////////////////////////////////////
	for (ZoneCoord_t ix = max(0, x2 - maxViewportWidth - 1), endx = min(m_Width - 1, x2 + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, y2 - maxViewportUpperHeight - 1), endy = min(m_Height - 1, y2 + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			//if (pPC->isFlag(Effect::EFFECT_CLASS_DARKNESS)) sight = DARKNESS_SIGHT;
			
			// ÇöÀç ÅžÀÏ À§¿¡ ÀÖŽÂ žðµç ¿ÀºêÁ§Æ®µé¿¡ ŽëÇØ ¹Ýº¹ÇÑŽÙ.
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
	
			slist<Object*>::const_iterator itr = objectList.begin();

			// 
			// object°¡ ÀÖŽÂ °æ¿ìžž 
			// pVisionInfo->getVisionState()žŠ ÃŒÅ© ÇÏ±â À§ÇØŒ­
			// if - do~while À» »ç¿ëÇßŽÙ. by sigi. 2002.5.8
			//
			if (itr != objectList.end())
			{
				// ÀÌÀü ÁÂÇ¥ P(x1,y1)¿¡Œ­ I(ix,iy)°¡ Ÿî¶»°Ô ºžÀÌŽÂ°¡?
//				VisionState prevVisionState = pVisionInfo->getVisionState(x1,y1,ix,iy);
				VisionState prevVisionState = VisionInfoManager::getVisionState( x1, y1, ix, iy );
				// ÇöÀç ÁÂÇ¥ Q(x2,y2)¿¡Œ­ I(ix,iy)°¡ Ÿî¶»°Ô ºžÀÌŽÂ°¡?
//				VisionState curVisionState = pVisionInfo->getVisionState(x2,y2,ix,iy);
				VisionState curVisionState = VisionInfoManager::getVisionState( x2, y2, ix, iy );

				do		
				{
					Assert(*itr != NULL);

					Object* pDebugObject = *itr;

					Object::ObjectClass OClass = pDebugObject->getObjectClass();

					////////////////////////////////////////////////////////////
					// °¢ °ŽÃŒÀÇ OBJECT CLASS¿¡ µû¶óŒ­ ÀûÇÕÇÑ GCAddXXX ÆÐÅ¶À»
					// žžµéŸîŒ­ owner ¿¡°Ô ÀüŒÛÇÑŽÙ. 
					////////////////////////////////////////////////////////////
					
					////////////////////////////////////////////////////////////
					// ÅžÀÏ À§¿¡ Å©ž®Ã³°¡ ÀÖÀ» °æ¿ì
					////////////////////////////////////////////////////////////
					if (OClass == Object::OBJECT_CLASS_CREATURE)
					{
						Creature* pCreature = dynamic_cast<Creature*>(*itr);
						Assert(pCreature != NULL);

						if (pCreature == pPC)
						{
							// ³Ë¹éÀÏ °æ¿ì, ÀÚœÅÀÇ ÀÇÁö¿¡ ÀÇÇØ ¿òÁ÷ÀÌŽÂ °ÍÀÌ ŸÆŽÏ¶ó, 
							// ÅžÀÎ¿¡ ÀÇÇØ ¿òÁ÷ÀÌŽÂ °ÍÀÌ¹Ç·Î ºž³»ÁàŸß ÇÑŽÙ.
							if (bKnockback)
							{
								//pPC->getPlayer()->sendPacket(&gcKnockback);
								pPC->getPlayer()->sendStream( &outputStream );
								// ³Ë¹éÀ» ºž³»ÁáÀžžé continueÇÑŽÙ.
							}

							// ÀÚ±â ÀÚœÅÀÇ ÀÌµ¿ Á€ºžŽÂ ¹ÞÀ» ÇÊ¿ä°¡ ŸøŽÙ.
							continue;
						}

						Creature::CreatureClass CClass = pCreature->getCreatureClass();

						// Monster > Slayer > Vampire > NPC ŒøÀÌ¶ó°í ÆÇŽÜÇØŒ­
						// if ŒøŒ­žŠ ¹Ù²åŽÙ. ±æµå °Ç¹° °°Àº °÷Àº Á» ŽÙž£°ÚÁöžž?
						// by sigi. 2002.5.8
						if (CClass == Creature::CREATURE_CLASS_MONSTER)
						{
							Monster* pMonster = dynamic_cast<Monster*>(pCreature);

							//--------------------------------------------------------------------------------
							// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ÀÌ žóœºÅÍžŠ ºŒ Œö ŸøŸúÀž³ª, µµÂø ÁÂÇ¥¿¡Œ­ ÀÌ žóœºÅÍžŠ ºž°Ô µÉ
							// °æ¿ì GCAddMonster ÆÐÅ¶À» ÀüŒÛÇÑŽÙ.
							//--------------------------------------------------------------------------------
							if (prevVisionState == OUT_OF_SIGHT && curVisionState >= IN_SIGHT) 
							{											
								// by sigi
								Packet* pAddMonsterPacket = createMonsterAddPacket( pMonster, pPC );

								if (pAddMonsterPacket!=NULL)
								{
									pPlayer->sendPacket( pAddMonsterPacket );

									delete pAddMonsterPacket;
								}
							}

							// PCžŠ žóœºÅÍÀÇ ÀáÀçÀûÀÎ ÀûÀž·Î ÁöÁ€ÇØÁØŽÙ.
							VisionState vs = pMonster->getVisionState(x2,y2);

							// Aggressive žóœºÅÍ¿¡°Ôžž ÀûÀž·Î µî·ÏœÃÄÑÁØŽÙ.
							if (vs >= IN_SIGHT && pMonster->getAlignment() == ALIGNMENT_AGGRESSIVE) 
							{
								if (isPotentialEnemy(pMonster, pPC))
								{
									pMonster->addPotentialEnemy(pPC);
								}
							}
						}
						else if (CClass == Creature::CREATURE_CLASS_SLAYER)
						{
							// ÇöÀç ÅžÀÏÀÌ ¿ø·¡ŽÂ ŸÈ ºžÀÌŽÙ°¡ ÀÌÁŠ ºžÀÌŽÂ °æ¿ì¿¡, 
							// ÀÌ ÅžÀÏ¿¡ Å©ž®ÃÄ°¡ Œ­ ÀÖŽÙžé... 
							// ¿òÁ÷ÀÌ°í ÀÖŽÂ PC¿¡°Ô ÀÌ ÅžÀÏ¿¡ Œ­ ÀÖŽÂ ³ðÀÇ Á€ºžžŠ ºž³»ÁÖŸîŸß ÇÑŽÙ.
							if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT) 
							{
								// ÇöÀç ¿òÁ÷ÀÌŽÂ Å©ž®ÃÄ¿¡°Ô œº³ªÀÌÇÎ »óÅÂ°¡ °É·ÁÀÖÁö ŸÊ°Å³ª,
								// °É·ÁÀÖŽÙžé µðÅØÆ® ÀÎºñÀúºô·¯ÆŒ°¡ °É·ÁÀÖŸîŸß ºŒ Œö ÀÖŽÙ.
								// canSee ·Î ŽëÃŒ. by bezz 2003.05.29
//								if ( canSee( pPC, pCreature, pEffectObservingEye ) )
								if ( canSee( pPC, pCreature ) )
								{
									Slayer* pSlayer = dynamic_cast<Slayer*>(pCreature);
//									GCAddSlayer gcAddSlayer(pSlayer->getSlayerInfo3()); 
//									gcAddSlayer.setEffectInfo(pSlayer->getEffectInfo());
									GCAddSlayer gcAddSlayer;
									makeGCAddSlayer( &gcAddSlayer, pSlayer );
									pPlayer->sendPacket(&gcAddSlayer);
								}
							}

							Assert(pCreature->getPlayer() != NULL);

							//////////////////////////////////////////////////////////////////////////////
							// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
							// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
							// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
							// ºž³»Ÿßžž ÇÑŽÙ.
							//
							// ¿äŸàÇÏžé,
							//
							// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
							// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
							//////////////////////////////////////////////////////////////////////////////
							VisionState prevVS = pCreature->getVisionState(x1,y1);
							VisionState currVS = pCreature->getVisionState(x2,y2);

							// ºžÀÌÁö ŸÊŽÂ ¿µ¿ª¿¡Œ­, °æ°è ¿µ¿ªÀ» °ÅÄ¡Áö ŸÊ°í ¹Ù·Î
							// œÃŸß ³»ºÎ ¿µ¿ªÀž·Î µéŸî¿ÂŽÙŽÂ °ÍÀº ºÒ°¡ŽÉÇÏŽÙ.
							// ÀÌ°Å ÀÌÁŠ œß~ IN_SIGHT¹Û¿¡ ŸøŽÙ.
//							Assert(prevVS != OUT_OF_SIGHT || currVS != IN_SIGHT);

							if ( canSee( pCreature, pPC ) )
							{
								if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
								{
									pCreature->getPlayer()->sendPacket(pGCAddXXX);
								} 
								else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
								{
									//if (bSendMove)
									//	pCreature->getPlayer()->sendPacket(&gcMove);
									//else if (bKnockback)
									//	pCreature->getPlayer()->sendPacket(&gcKnockback);
									pCreature->getPlayer()->sendStream( &outputStream );
								}
								else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
								{
									pCreature->getPlayer()->sendPacket(&gcDeleteObject);
								}
							}
						}
						else if (CClass == Creature::CREATURE_CLASS_VAMPIRE)
						{
							//////////////////////////////////////////////////////////////////////////////
							// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ºžÀÌÁö ŸÊŽÙ°¡, ÀÌ¹ø ÁÂÇ¥¿¡Œ­ »õ·Î ºžÀÌ°Ô µÈ Å©ž®Ã³žž
							// GCAddXXX žŠ ¹ÞŸÆ¿ÂŽÙ. ÀÌÀü¿¡µµ NEW_SIGHT ÀÌ°í, Áö±Ýµµ NEW_SIGHT ÀÌžé,
							// »õ·Î ¹ÞŸÆ¿ÀÁö ŸÊŽÂŽÙ.
							//////////////////////////////////////////////////////////////////////////////
							if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT) 
							{
								if ( canSee( pPC, pCreature ) )
								{
									if (pCreature->isFlag(Effect::EFFECT_CLASS_HIDE)) 
									{
//										if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST)
//											&& (pPC->isVampire() 
//												|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) )// || ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide( pCreature ) ) ) 
//											)
										{
											GCAddBurrowingCreature gcABC;
											gcABC.setObjectID(pCreature->getObjectID());
											gcABC.setName(pCreature->getName());
											gcABC.setX(ix);
											gcABC.setY(iy);
											pPlayer->sendPacket(&gcABC);
										}
									} 
									else 
									{
//										if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST)
//											&& (!pCreature->isFlag(Effect::EFFECT_CLASS_INVISIBILITY)
//												|| pPC->isVampire() 
//												|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY) || ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pCreature ) ) )
//											)
										{
											Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
//											GCAddVampire gcAddVampire(pVampire->getVampireInfo3());
//											gcAddVampire.setEffectInfo(pVampire->getEffectInfo());
											GCAddVampire gcAddVampire;
											makeGCAddVampire( &gcAddVampire, pVampire );

											pPlayer->sendPacket(&gcAddVampire);
										}
									}
								}
							}

							Assert(pCreature->getPlayer() != NULL);

							//////////////////////////////////////////////////////////////////////////////
							// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
							// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
							// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
							// ºž³»Ÿßžž ÇÑŽÙ.
							//
							// ¿äŸàÇÏžé,
							//
							// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
							// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
							//////////////////////////////////////////////////////////////////////////////
							VisionState prevVS = pCreature->getVisionState(x1,y1);
							VisionState currVS = pCreature->getVisionState(x2,y2);

							// ºžÀÌÁö ŸÊŽÂ ¿µ¿ª¿¡Œ­, °æ°è ¿µ¿ªÀ» °ÅÄ¡Áö ŸÊ°í ¹Ù·Î
							// œÃŸß ³»ºÎ ¿µ¿ªÀž·Î µéŸî¿ÂŽÙŽÂ °ÍÀº ºÒ°¡ŽÉÇÏŽÙ.
							// ÀÌ°Å ÀÌÁŠ œß~ IN_SIGHT¹Û¿¡ ŸøŽÙ.
//							Assert(prevVS != OUT_OF_SIGHT || currVS != IN_SIGHT);

							// »óŽëŽÂ ¹ìÆÄÀÌŸîÀÌ¹Ç·Î ³ªÀÇ darkness»óÅÂŽÂ °ü°èŸøŽÙ.
							// Hideµµ °ü°èŸøŽÙ.
//							if (!pPC->isFlag(Effect::EFFECT_CLASS_GHOST)
//								&& (!pPC->isSlayer() 
//									|| !pPC->isFlag(Effect::EFFECT_CLASS_SNIPING_MODE)) 
//								)
							if ( canSee( pCreature, pPC ) )
							{
								if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
								{
									pCreature->getPlayer()->sendPacket(pGCAddXXX);
								}
								else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
								{
									//if (bSendMove) pCreature->getPlayer()->sendPacket(&gcMove);
									////else if (bKnockback) pCreature->getPlayer()->sendPacket(&gcKnockback);
									pCreature->getPlayer()->sendStream( &outputStream );
								}
								else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
								{
									pCreature->getPlayer()->sendPacket(&gcDeleteObject);
								}
							}
						}

						else if (CClass == Creature::CREATURE_CLASS_OUSTERS)
						{
							//////////////////////////////////////////////////////////////////////////////
							// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ºžÀÌÁö ŸÊŽÙ°¡, ÀÌ¹ø ÁÂÇ¥¿¡Œ­ »õ·Î ºžÀÌ°Ô µÈ Å©ž®Ã³žž
							// GCAddXXX žŠ ¹ÞŸÆ¿ÂŽÙ. ÀÌÀü¿¡µµ NEW_SIGHT ÀÌ°í, Áö±Ýµµ NEW_SIGHT ÀÌžé,
							// »õ·Î ¹ÞŸÆ¿ÀÁö ŸÊŽÂŽÙ.
							//////////////////////////////////////////////////////////////////////////////
							if (curVisionState >= IN_SIGHT  && prevVisionState == OUT_OF_SIGHT) 
							{
//								if (!pCreature->isFlag(Effect::EFFECT_CLASS_GHOST) )
								if ( canSee( pPC, pCreature ) )
								{
									Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);
//									GCAddOusters gcAddOusters(pOusters->getOustersInfo3());
//									gcAddOusters.setEffectInfo(pOusters->getEffectInfo());
									GCAddOusters gcAddOusters;
									makeGCAddOusters( &gcAddOusters, pOusters );
									pPlayer->sendPacket(&gcAddOusters);
								}
							}

							Assert(pCreature->getPlayer() != NULL);

							//////////////////////////////////////////////////////////////////////////////
							// Q(x2,y2)°¡ ÀÌ Å©ž®Ã³ÀÇ œÃŸß »ç°¢ÇüÀÇ °æ°è¿¡ À§Ä¡ÇÏžéŒ­, P(x1,y1)Àº »ç°¢ÇüÀÇ ¿ÜºÎ, 
							// Áï ºžÀÌÁö ŸÊŽÂ °æ¿ì¿¡žž GCAddXXX ÆÐÅ¶À» ÀüŒÛÇÑŽÙ. ÀÌ·ž°Ô ÇÏÁö ŸÊÀžžé, PC
							// Å©ž®Ã³°¡ pCreatureÀÇ œÃŸß °æ°è¿¡Œ­ °èŒÓ ¿òÁ÷ÀÌ°Ô µÇžé °èŒÓ Œ­¹öŽÂ GCAddXXX ÆÐÅ¶À»
							// ºž³»Ÿßžž ÇÑŽÙ.
							//
							// ¿äŸàÇÏžé,
							//
							// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
							// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
							//////////////////////////////////////////////////////////////////////////////
							VisionState prevVS = pCreature->getVisionState(x1,y1);
							VisionState currVS = pCreature->getVisionState(x2,y2);

							// ºžÀÌÁö ŸÊŽÂ ¿µ¿ª¿¡Œ­, °æ°è ¿µ¿ªÀ» °ÅÄ¡Áö ŸÊ°í ¹Ù·Î
							// œÃŸß ³»ºÎ ¿µ¿ªÀž·Î µéŸî¿ÂŽÙŽÂ °ÍÀº ºÒ°¡ŽÉÇÏŽÙ.
//							Assert(prevVS != OUT_OF_SIGHT || currVS != IN_SIGHT);

							if ( canSee( pCreature, pPC ) )
							{
								if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
								{
									pCreature->getPlayer()->sendPacket(pGCAddXXX);
								}
								else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
								{
									//if (bSendMove) pCreature->getPlayer()->sendPacket(&gcMove);
									//else if (bKnockback) pCreature->getPlayer()->sendPacket(&gcKnockback);
									pCreature->getPlayer()->sendStream( &outputStream );
								}
								else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT)
								{
									pCreature->getPlayer()->sendPacket(&gcDeleteObject);
								}
							}
						}
						
						else if (CClass == Creature::CREATURE_CLASS_NPC)
						{
							NPC* pNPC = dynamic_cast<NPC*>(pCreature);

							//--------------------------------------------------------------------------------
							//
							// ÀÌÀü ÁÂÇ¥¿¡Œ­ŽÂ ÀÌ žóœºÅÍžŠ ºŒ Œö ŸøŸúÀž³ª, µµÂø ÁÂÇ¥¿¡Œ­ ÀÌ žóœºÅÍžŠ ºž°Ô µÉ
							// °æ¿ì GCAddMonster ÆÐÅ¶À» ÀüŒÛÇÑŽÙ.
							//
							//--------------------------------------------------------------------------------
							if (prevVisionState == OUT_OF_SIGHT && curVisionState >= IN_SIGHT) 
							{
								GCAddNPC gcAddNPC;
								makeGCAddNPC(&gcAddNPC, pNPC);
								pPlayer->sendPacket(&gcAddNPC);
							}
						}
						else 
						{
							throw Error("invalid creature class");
						}
					}
					////////////////////////////////////////////////////////////
					// ÅžÀÏ À§¿¡ ŸÆÀÌÅÛÀÌ ÀÖÀ» °æ¿ì
					////////////////////////////////////////////////////////////
					else if (OClass == Object::OBJECT_CLASS_ITEM)
					{
						if (curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT)
						{
							Item* pItem = dynamic_cast<Item*>(*itr);

							Item::ItemClass IClass = pItem->getItemClass();

							if (IClass == Item::ITEM_CLASS_CORPSE)
							{
								ItemType_t IType = pItem->getItemType();

								if (IType == SLAYER_CORPSE)
								{
									SlayerCorpse* pSlayerCorpse = dynamic_cast<SlayerCorpse*>(pItem);
									GCAddSlayerCorpse gcAddSlayerCorpse;
									makeGCAddSlayerCorpse(&gcAddSlayerCorpse, pSlayerCorpse);
									pPlayer->sendPacket(&gcAddSlayerCorpse);
								}
								else if (IType == VAMPIRE_CORPSE)
								{
									VampireCorpse* pVampireCorpse = dynamic_cast<VampireCorpse*>(pItem);
									GCAddVampireCorpse gcAddVampireCorpse;
									makeGCAddVampireCorpse(&gcAddVampireCorpse, pVampireCorpse);
									pPlayer->sendPacket(&gcAddVampireCorpse);
								}
								else if (IType == OUSTERS_CORPSE)
								{
									OustersCorpse* pOustersCorpse = dynamic_cast<OustersCorpse*>(pItem);
									GCAddOustersCorpse gcAddOustersCorpse;
									makeGCAddOustersCorpse(&gcAddOustersCorpse, pOustersCorpse);
									pPlayer->sendPacket(&gcAddOustersCorpse);
								}
								else if (IType == NPC_CORPSE)
								{
									throw UnsupportedError(__PRETTY_FUNCTION__);
								}
								else if (MONSTER_CORPSE)
								{
									MonsterCorpse* pMonsterCorpse = dynamic_cast<MonsterCorpse*>(pItem);
									GCAddMonsterCorpse gcAddMonsterCorpse;
									makeGCAddMonsterCorpse(&gcAddMonsterCorpse, pMonsterCorpse, ix, iy);
									pPlayer->sendPacket(&gcAddMonsterCorpse);

									sendRelicEffect( pMonsterCorpse, pPlayer );
								}
								else
								{
									Assert(false);
								}
							} 
							else if (pItem->getItemClass() == Item::ITEM_CLASS_MINE && pItem->isFlag(Effect::EFFECT_CLASS_INSTALL))
							{	
								if (pPC->isFlag(Effect::EFFECT_CLASS_REVEALER) )
								{
									GCAddInstalledMineToZone gcAddMine;

									makeGCAddInstalledMineToZone(&gcAddMine, pItem, ix, iy);
									pPlayer->sendPacket(&gcAddMine);
								} 
							}
							else 
							{
								GCAddNewItemToZone gcAddNewItemToZone;
								makeGCAddNewItemToZone(&gcAddNewItemToZone, pItem, ix, iy);
								pPlayer->sendPacket(&gcAddNewItemToZone);
							}
						}
					}
					////////////////////////////////////////////////////////////
					// ÅžÀÏ À§¿¡ ÀÌÆåÆ®°¡ ÀÖÀ» °æ¿ì
					////////////////////////////////////////////////////////////
					else if (OClass == Object::OBJECT_CLASS_EFFECT)
					{
						Effect* pEffect = dynamic_cast<Effect*>(*itr);
						
						// broadcasting Effect ÀÎÁö ÃŒÅ© Ãß°¡ 2003.3.31 by Sequoia
						if (pEffect->isBroadcastingEffect() && 
							curVisionState >= IN_SIGHT && prevVisionState == OUT_OF_SIGHT)
						{
							if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_VAMPIRE_PORTAL)
							{
								EffectVampirePortal* pEffectVampirePortal = dynamic_cast<EffectVampirePortal*>(pEffect);
								ZONE_COORD zonecoord = pEffectVampirePortal->getZoneCoord();

								GCAddVampirePortal gcAddVampirePortal;
								gcAddVampirePortal.setObjectID(pEffect->getObjectID());
								gcAddVampirePortal.setOwnerID(pEffectVampirePortal->getOwnerID());
								gcAddVampirePortal.setX(ix);
								gcAddVampirePortal.setY(iy);
								gcAddVampirePortal.setTargetZoneID(zonecoord.id);
								gcAddVampirePortal.setTargetX(zonecoord.x);
								gcAddVampirePortal.setTargetY(zonecoord.y);
								gcAddVampirePortal.setDuration(pEffectVampirePortal->getRemainDuration());
								gcAddVampirePortal.setCreateFlag(0);

								pPlayer->sendPacket(&gcAddVampirePortal);
							}
							// by sigi. 2002.6.10
							else if (pEffect->getEffectClass() == Effect::EFFECT_CLASS_SANCTUARY)
							{
								EffectSanctuary* pEffectSanctuary = dynamic_cast<EffectSanctuary*>(pEffect);

								ZoneCoord_t centerX = pEffectSanctuary->getCenterX();
								ZoneCoord_t centerY = pEffectSanctuary->getCenterY();
								
								// sanctuaryŽÂ ÁßœÉÁÂÇ¥ÀÎ °æ¿ìžž packetÀ» ºž³œŽÙ.
								if (centerX==ix && centerY==iy)
								{
									GCAddEffectToTile gcAddEffectToTile;

									gcAddEffectToTile.setObjectID(pEffect->getObjectID());
									gcAddEffectToTile.setXY(ix, iy); 
									gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
									gcAddEffectToTile.setDuration(pEffect->getRemainDuration());

									pPlayer->sendPacket(&gcAddEffectToTile);
								}
							}
							else
							{
								GCAddEffectToTile gcAddEffectToTile;

								gcAddEffectToTile.setObjectID(pEffect->getObjectID());
								gcAddEffectToTile.setXY(ix, iy); 
								gcAddEffectToTile.setEffectID(pEffect->getSendEffectClass());
								gcAddEffectToTile.setDuration(pEffect->getRemainDuration());

								pPlayer->sendPacket(&gcAddEffectToTile);
							}
						}
					}
					////////////////////////////////////////////////////////////
					// ÅžÀÏ À§¿¡ ÀåŸÖ¹°ÀÌ ÀÖÀ» °æ¿ì
					////////////////////////////////////////////////////////////
					else if (OClass == Object::OBJECT_CLASS_OBSTACLE)
					{
					}
					////////////////////////////////////////////////////////////
					// ÅžÀÏ À§¿¡ Æ÷Å»ÀÌ ÀÖÀ» °æ¿ì
					////////////////////////////////////////////////////////////
					else if (OClass == Object::OBJECT_CLASS_PORTAL)
					{
						// darkness
					}
					else
					{
						throw Error("invalid object class");
					}

				} while ( ++itr != objectList.end() );	// by sigi. 2002.5.8
			}//for ¿ÀºêÁ§Æ®µé¿¡ ŽëÇÑ ¹Ýº¹
		}//for Y ÁÂÇ¥¿¡ ŽëÇÑ ¹Ýº¹
	}//for X ÁÂÇ¥¿¡ ŽëÇÑ ¹Ýº¹

	SAFE_DELETE(pGCAddXXX);

}
catch ( Throwable& t )
{
	filelog( "Zone_movePCBroadcast.log", "%s", t.toString().c_str() );
	throw t;
}

	__END_PROFILE_ZONE("Z_BC_MOVEPC");

	__END_CATCH
}


//////////////////////////////////////////////////////////////////////////////
// moveCreatureBroadcast
//
// PC°¡ ŸÆŽÑ Å©ž®Ã³(NPC,žóœºÅÍ)°¡ P(x1,y1)¿¡Œ­ Q(x2,y2)·Î ÀÌµ¿ÇßÀ» ¶§,
// ÁÖº¯ ¿µ¿ª¿¡ ÁžÀçÇÏŽÂ PCµé¿¡°Ô ºê·ÎµåÄ³œºÆ®ÇÏŽÂ žÞœîµåÀÌŽÙ.
//
// ÀÌ žÞœîµåžŠ È£ÃâÇÏ±â Àü¿¡, 3 °¡Áö ÆÐÅ¶Àº žžµéŸîµÖŸßžž ÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::moveCreatureBroadcast(Creature* pCreature, ZoneCoord_t x1, ZoneCoord_t y1, ZoneCoord_t x2, ZoneCoord_t y2, bool bSendMove, bool bKnockback)
	throw(ProtocolException, Error)
{
	__BEGIN_TRY

	__BEGIN_PROFILE_ZONE("Z_BC_MOVE_CREATURE")

	try {

	Monster* pMonster = NULL;
	NPC* pNPC = NULL;

	Assert(pCreature != NULL);
	Assert(pCreature->isNPC() || pCreature->isMonster());

	// ÇöÀçÀÇ Á€Ã¥¿¡ ÀÇÇÏžé, GCMove ÆÐÅ¶Àº ÀÌÀü ÁÂÇ¥¿Í ÇöÀç ¹æÇâÀ» ÀüŒÛÇÏ°Ô µÇŸîÀÖŽÙ.
	GCMove gcMove;
	if (bSendMove)
	{
		gcMove.setObjectID(pCreature->getObjectID());
		gcMove.setX(x1);
		gcMove.setY(y1);
		gcMove.setDir(pCreature->getDir());
	}
	GCKnockBack gcKnockback;
	if (bKnockback)
	{
		gcKnockback.setObjectID(pCreature->getObjectID());
		gcKnockback.setOrigin(x1, y1);
		gcKnockback.setTarget(x2, y2);
	}

#ifdef __USE_ENCRYPTER__
	SocketEncryptOutputStream outputStream( NULL, szPacketHeader + ( bSendMove ? gcMove.getPacketSize() : gcKnockback.getPacketSize() ) + 2 );
	outputStream.setEncryptCode( m_EncryptCode );
#else
	SocketOutputStream outputStream( NULL, szPacketHeader + ( bSendMove ? gcMove.getPacketSize() : gcKnockback.getPacketSize() ) + 2 );
#endif
	if ( bSendMove )
		gcMove.writeHeaderNBody( outputStream );
	else
		gcKnockback.writeHeaderNBody( outputStream );

	// GCAddNPC/GCAddMonster ÆÐÅ¶À» žžµéŸîµÐŽÙ.
	Packet* pGCAddXXX = NULL;

	bool isMonster = !pCreature->isNPC();
//	bool isMonsterHide = false;
//	bool isMonsterInvisibility = false;

	if (!isMonster)
	{
		pNPC = dynamic_cast<NPC*>(pCreature);
		GCAddNPC* pGCAddNPC = new GCAddNPC();
		makeGCAddNPC(pGCAddNPC, pNPC);
		pGCAddXXX = pGCAddNPC;
	} 
	else // case of Monster
	{ 
		pMonster = dynamic_cast<Monster*>(pCreature);

		// ÀÏŽÜ ŽÙ ºŒ Œö ÀÖŽÂ »óÅÂ(NULL)·Î Œ³Á€ÇØŒ­ packetÀ» »ýŒºÇÑŽÙ. by sigi
		pGCAddXXX = createMonsterAddPacket( pMonster, NULL );

		// monsterÀÇ »óÅÂžŠ ±âŸïÇØµÐŽÙ.
//		isMonsterHide = pMonster->isFlag(Effect::EFFECT_CLASS_HIDE);
//		isMonsterInvisibility = pMonster->isFlag(Effect::EFFECT_CLASS_INVISIBILITY);
	}

	// œÃŸß¿¡Œ­ ¹þŸî³¯ ¶§, GCDeleteObject ÆÐÅ¶À» ºž³œŽÙ.
	GCDeleteObject gcDeleteObject;
	gcDeleteObject.setObjectID(pCreature->getObjectID());

	//////////////////////////////////////////////////////////////////////////////
	// œÃŸß ¿µ¿ªÀÇ »óÇÏÁÂ¿ì žðµÎ + 1 Ÿ¿ Áõ°¡œÃÅ²ŽÙ. 
	// ÀÌÀ¯ŽÂ ¹æÇâ¿¡ µûž¥ ON_SIGHT ¿µ¿ªÀÌ Áõ°¡µÇ±â ¶§¹®ÀÌŽÙ.
	//////////////////////////////////////////////////////////////////////////////
	
	Object *pObject;
	
	for (ZoneCoord_t ix = max(0, x2 - maxViewportWidth - 1), endx = min(m_Width - 1, x2 + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, y2 - maxViewportUpperHeight - 1), endy = min(m_Height - 1, y2 + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
			slist<Object*>::const_iterator itr = objectList.begin();
			
			for (; itr != objectList.end() ; itr++) 
			{
				pObject = (*itr);
				
				if ( pObject == NULL || pObject->getObjectPriority() > OBJECT_PRIORITY_BURROWING_CREATURE )
				{
					continue;
				}
				
				Creature* pPC = dynamic_cast<Creature*>(pObject);

				Assert(pPC != NULL);

				// PC ÀÏ °æ¿ì¿¡žž GCMove, GCAddMonster ÆÐÅ¶À» ºž³»ÁØŽÙ. žóœºÅÍÇÑÅ×ŽÂ ºž³Ÿ ÇÊ¿ä°¡ ŸøÁã~
				if (pPC->isPC()) 
				{
					Assert(pPC->getPlayer() != NULL);

					//////////////////////////////////////////////////////////////////////////////
					// OUT_OF_SIGHT -> ON_SIGHT/NEW_SIGHT : GCAddXXX 
					// IN_SIGHT/ON_SIGHT/NEW_SIGHT -> IN_SIGHT/ON_SIGHT/NEW_SIGHT : GCMove
					//////////////////////////////////////////////////////////////////////////////
					VisionState prevVS = pPC->getVisionState(x1,y1);
					VisionState currVS = pPC->getVisionState(x2,y2);

					// ºžÀÌÁö ŸÊŽÂ ¿µ¿ª¿¡Œ­, °æ°è ¿µ¿ªÀ» °ÅÄ¡Áö ŸÊ°í ¹Ù·Î
					// œÃŸß ³»ºÎ ¿µ¿ªÀž·Î µéŸî¿ÂŽÙŽÂ °ÍÀº ºÒ°¡ŽÉÇÏŽÙ.
					// ÀÌÁŠ œß~ IN_SIGHT¹Û¿¡ ŸøŽÙ.
//					Assert(prevVS != OUT_OF_SIGHT || currVS != IN_SIGHT);

					// ObservingEye ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//					EffectObservingEye* pEffectObservingEye = NULL;
//					if ( pPC->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//					{
//						pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pPC->findEffect(Effect::EFFECT_CLASS_OBSERVING_EYE));
//						//Assert( pEffectObservingEye != NULL );
//					}
//
					if (prevVS == OUT_OF_SIGHT && currVS >= IN_SIGHT) 
					{
						if (isMonster)
						{
							if ( canSee( pPC, pMonster ) )
							{
								pPC->getPlayer()->sendPacket(pGCAddXXX);
							}
						}
						else
						{
							pPC->getPlayer()->sendPacket(pGCAddXXX);
						}
					} 
					else if (prevVS >= IN_SIGHT && currVS >= IN_SIGHT) 
					{
						//if (bSendMove)
						//{
						//	pPC->getPlayer()->sendPacket(&gcMove);
						//}
						//else if (bKnockback)
						//{
						//	pPC->getPlayer()->sendPacket(&gcKnockback);
						//}
						pPC->getPlayer()->sendStream( &outputStream );
					} 
					else if (prevVS >= IN_SIGHT && currVS == OUT_OF_SIGHT) 
					{
						pPC->getPlayer()->sendPacket(&gcDeleteObject);
					}

					//--------------------------------------------------------------------------------
					// ºê·ÎµåÄ³œºÆ®žŠ ÇßÀžžé, ÀÌÁŠ ÀÌ PCžŠ ÀáÀçÀûÀÎ ÀûÀž·Î µî·ÏÇØ¹öž®ÀÚ.
					//--------------------------------------------------------------------------------
					if (pCreature->isMonster())
					{
						// Àú À§¿¡Œ­ ÀÌ¹Ì dynamic_cast µÈ »óÅÂÀÌŽÙ.
						VisionState vs = pMonster->getVisionState(ix,iy);
						if (vs >= IN_SIGHT && pMonster->getAlignment() == ALIGNMENT_AGGRESSIVE) 
						{
							if (isPotentialEnemy(pMonster, pPC))
							{
								pMonster->addPotentialEnemy(pPC);
							}
						}
					}
					
				}//if

			}//for

		}//for

	}//for

	// »ýŒºÇÑ ÆÐÅ¶À» »èÁŠÇÑŽÙ.
	SAFE_DELETE(pGCAddXXX);

	// by sigi. 2002.12.15
	} catch (Throwable& t) {
		filelog("moveCreatureBroadcastError.log", "%s", t.toString().c_str());

		// ŽÙœÃ ŽøÁ®Œ­ Á×ÀÌÀÚ - -;
		throw;
	}

	__END_PROFILE_ZONE("Z_BC_MOVE_CREATURE")

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// ÀÏÁ€ ÁÖ±âž¶ŽÙ ÇØÁàŸß ÇÏŽÂ ±âŽÉµéÀ» ¿©±â¿¡ Ãß°¡ÇÏµµ·Ï ÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
void Zone::heartbeat ()
	throw(Error)
{
	__BEGIN_TRY
	__BEGIN_DEBUG

	try
	{
		__ENTER_CRITICAL_SECTION(m_Mutex)

		beginProfileEx("Z_PCQUEUE");

		// PCQueueÀÇ PCžŠ Áž¿¡ Ãß°¡ÇÑŽÙ.	
		while(! m_PCListQueue.empty()) 
		{
			Creature* pCreature = m_PCListQueue.front();
			Assert(pCreature != NULL);
			Assert(pCreature->getZone() == this);

			// Áž¿¡ Ãß°¡ÇÏ°í, ÁÖº¯ PCµé¿¡°Ô ºê·ÎµåÄ³œºÆ®ÇÑŽÙ.
			addPC(pCreature, pCreature->getX(), pCreature->getY(), DOWN);

			m_PCListQueue.pop_front();
		}

		endProfileEx("Z_PCQUEUE");

		beginProfileEx("Z_PC");
		m_pPCManager->processCreatures(); // process all PC
		endProfileEx("Z_PC");

		ProcessLogoutPC();
		
		// ž¶œºÅÍ ·¹Ÿî žÅŽÏÀú°¡ ÀÖŽÙžé ž¶œºÅÍ ·¹ŸîÀÌŽÙ
		// by sigi. 2002.9.2
		if (m_pMasterLairManager!=NULL)
			m_pMasterLairManager->heartbeat(); // process master lair

		// ¹ÌÅ¬ž®Áî ·¹Ÿî žÅŽÏÀú°¡ ÀÖŽÙžé ¹ÌÅ¬ž®Áî ·¹ŸîÀÌŽÙ.
		if ( m_pMikllizzLairManager != NULL )
		{
			m_pMikllizzLairManager->heartbeat();
//			cout << m_pMikllizzLairManager->toString() << endl;
		}

		// Çï°¡µç žÅŽÏÀú°¡ ÀÖŽÙžé Çï°¡µç ·¹ŸîÀÌŽÙ.
		if ( m_pHellGardenTowerManager != NULL )
		{
			m_pHellGardenTowerManager->heartbeat();
			//			cout << m_pHellGardenTowerManager->toString() << endl;
		}

#ifdef __MENEGROTH_DOUNGEON_SYSTEM__
		if ( m_pMenegrothDoungeonZoneManager != NULL )
		{
			m_pMenegrothDoungeonZoneManager->heartbeat();
		}
#endif

		if ( m_pEventSurvivalZoneManager != NULL )
		{
			m_pEventSurvivalZoneManager->heartbeat();
		}

		// WarScheduler°¡ ÀÖŽÙžé ŒºÀÌÁö..
		// by sigi. 2003.1.24
		if (m_pWarScheduler!=NULL
			&& g_pVariableManager->isWarActive())
		{
			Work* pWork = m_pWarScheduler->heartbeat();

			if (pWork!=NULL)
			{
				War* pWar = dynamic_cast<War*>(pWork);
				Assert(pWar!=NULL);

				g_pWarSystem->addWarDelayed( pWar );
			}
		}

		if ( m_pLevelWarManager != NULL
			&& g_pVariableManager->isActiveLevelWar() )
		{
			m_pLevelWarManager->heartbeat();
		// LevelWar Zone ¿¡ŽÂ œÃ°£ º°·Î À¯·á ¹«·á »ç¿ëÀÚ ÃâÀÔÁŠÇÑÀÌ ÀÌ»óÇØŒ­ ÇØÁàŸß ÇÔ.
			m_pLevelWarManager->freeUserTimeCheck();
		}

//		if ( m_pLevelWarManager != NULL )
//		{
//		}

		// player°¡ ÀÖŸîŸß monsteržŠ heartbeatÇÑŽÙ.
		// Áï, player°¡ ŸøŽÂ zoneÀº monster°¡ °¡žžÈ÷ ÀÖŽÂŽÙ.
		// monsterÀÇ EffectManager°¡ ŸÈ µ¹ŸÆ°¡¹Ç·Î ¹®ÁŠ°¡ µÉ Œöµµ ÀÖÁöžž,
		// Å©°Ô ¹®ÁŠ°¡ ŸøŽÙ°í ºž°í.. -_-; .. by sigi. 2002.5.6
		//if ( m_ZoneID >= 1121 && m_ZoneID <= 1124)
		//	m_pCombatMonsterManager->processCreatures(); // ÀüÅõ¿ë žóœºÅÍÀÇ AIžŠ Ã³ž®ÇÏŽÂ ºÎºÐ, ±è°æŒ®
		//else
		//{
			if ( getPCCount() > 0 || ( isDynamicZone() && ( m_pDynamicZone->getStatus() == DYNAMIC_ZONE_STATUS_RUNNING ) ) )
			{
				beginProfileEx("Z_MONSTER");
				m_pMonsterManager->processCreatures(); // process all monsters
				endProfileEx("Z_MONSTER");
			}

//			m_pEventMonsterManager->processCreatures();
		//}

		beginProfileEx("Z_NPC");
		m_pNPCManager->processCreatures(); // process all npcs
		endProfileEx("Z_NPC");

		beginProfileEx("Z_ESCH");
		// žÕÀú ÀÌÆåÆ® œºÄÉÁìÀ» žÕÀú œÇÇàœÃÅ²ŽÙ.
		m_pEffectScheduleManager->heartbeat();
		endProfileEx("Z_ESCH");

		// ItemÀÇ EffectManager¿¡Œ­ getCurrentTimeÀ» È£ÃâÇÏÁö ŸÊ°Ô ÇÏ±â À§ÇØŒ­.
		// by sigi. 2002.5.8
		Timeval currentTime;
	    getCurrentTime(currentTime);

		// Delete expired effects
		beginProfileEx("Z_EFFECT");
		m_pVampirePortalManager->heartbeat(currentTime);

		__ENTER_CRITICAL_SECTION(m_MutexEffect)
		m_pLockedEffectManager->heartbeat(currentTime);
		__LEAVE_CRITICAL_SECTION(m_MutexEffect)

		m_pEffectManager->heartbeat(currentTime);

		endProfileEx("Z_EFFECT");

		beginProfileEx("Z_WEATHER");
		// weather changing...
		m_pWeatherManager->heartbeat();
		endProfileEx("Z_WEATHER");

		beginProfileEx("Z_ITEM");
		// item heartbeaet

		int i = 0;

		for (hash_map<ObjectID_t, Item*>::iterator itr = m_Items.begin(); itr != m_Items.end() ; itr++)
		{
			Item* pItem = itr->second;

			if ( pItem != NULL )
			{
				// by sigi. for debugging. 2002.12.23
				m_LastItemClass = (int)pItem->getItemClass();
	
				EffectManager& rEffectManager = pItem->getEffectManager();
				rEffectManager.heartbeat(currentTime);
				i++;
			}
		}

		endProfileEx("Z_ITEM");

		beginProfileEx("Z_PARTY");
		// party heartbeat
		m_pLocalPartyManager->heartbeat();
		endProfileEx("Z_PARTY");

		__LEAVE_CRITICAL_SECTION(m_Mutex)

		Timeval currentTime;
	    getCurrentTime(currentTime);

		// time band žŠ °»œÅÇÑŽÙ.
		if ( m_UpdateTimebandTime < currentTime )
		{
			if ( !m_bTimeStop )
			{
				m_Timeband = g_pTimeManager->getTimeband();
			}

			// 5ÃÊž¶ŽÙ timeband žŠ °»œÅÇÑŽÙ. °ÔÀÓ œÃ°£Àž·Î 2ºÐ
			m_UpdateTimebandTime.tv_sec += 5;
		}

		// DynamicZone ÀÏ °æ¿ì
		if ( isDynamicZone() )
			m_pDynamicZone->heartbeat();

		// broadcast packet queue žŠ Ã³ž®ÇÑŽÙ.
		if ( !m_BroadcaseQueue.empty() )
			flushBroadcastPacket();
	}
	catch (Throwable & t)
	{
		filelog("ZoneBug.txt", "%s : %s", "Zone::heartbeat(2)", t.toString().c_str());
		cerr << t.toString() << endl;
		throw;
	}

	m_LoadValue ++;

	__END_DEBUG
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// PCManager, MonsterManager, NPCManager ¿¡Œ­ ÁöÁ€µÈ OID žŠ °¡Áø Å©ž®Ã³žŠ
// Ã£ŸÆŒ­ ž®ÅÏÇÑŽÙ. ŸøÀ» °æ¿ì NoSuchElementException À» ŽøÁøŽÙ.
//
// ÀÌ žÞœîµåŽÂ Ã£°íÀÚ ÇÏŽÂ Å©ž®Ã³ÀÇ ÅžÀÔ(PC,NPC,Monster)žŠ žðžŠ °æ¿ì¿¡
// »ç¿ëÇÑŽÙ. À¢žžÇÏžé, ÅžÀÔÀ» ŸËŸÆ³»Œ­ getCreature(Creature::CreatureClass,ObjectID_t) 
// žÞœîµåžŠ »ç¿ëÇÏµµ·Ï ÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
Creature* Zone::getCreature(ObjectID_t objectID) const
	throw()//NoSuchElementException, Error)
{
	__BEGIN_TRY

	// NoSuchElementExceptionÀ» ŸÈ Ÿ²ŽÂ ¹öÀü by sigi. 2002.5.2
	Creature* pCreature = NULL;

	pCreature = m_pMonsterManager->getCreature(objectID);

	if (pCreature==NULL)
	{
		pCreature = m_pPCManager->getCreature(objectID);

		if (pCreature==NULL)
		{
			pCreature = m_pNPCManager->getCreature(objectID);

//			if (pCreature==NULL)
//			{
//				pCreature = m_pEventMonsterManager->getCreature(objectID);
//			}

		}
	}

	return pCreature;

	/*
	try 
	{
		return m_pMonsterManager->getCreature(objectID);
	} 
	catch (NoSuchElementException) 
	{
		// not exist? go next
	} 
	*/

/*
//#ifdef __XMAS_EVENT_CODE__
	try 
	{
		return m_pEventMonsterManager->getCreature(objectID);
	} 
	catch (NoSuchElementException) 
	{
		// not exist? go next
	} 
//#endif
*/
	/*
	try 
	{
		return m_pPCManager->getCreature(objectID);
	} 
	catch (NoSuchElementException) 
	{
		// not exist? go next
	} 

	try 
	{
		return m_pNPCManager->getCreature(objectID);
	} 
	catch (NoSuchElementException) 
	{
		throw;
	}
	*/

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// PCManager, MonsterManager, NPCManager ¿¡Œ­ ÁöÁ€µÈ NameÀ» °¡Áø Å©ž®Ã³žŠ Ã£ŸÆŒ­
// ž®ÅÏÇÑŽÙ. ŸøÀ» °æ¿ì NoSuchElementException À» ŽøÁøŽÙ.
//
// ÀÌ žÞœîµåŽÂ Ã£°íÀÚ ÇÏŽÂ Å©ž®Ã³ÀÇ ÅžÀÔ(PC,NPC,Monster)žŠ žðžŠ °æ¿ì¿¡ »ç¿ëÇÑŽÙ.
// À¢žžÇÏžé, ÅžÀÔÀ» ŸËŸÆ³»Œ­ getCreature(Creature::CreatureClass,Name) 
// žÞœîµåžŠ »ç¿ëÇÏµµ·Ï ÇÑŽÙ.
//////////////////////////////////////////////////////////////////////////////
Creature* Zone::getCreature(const string& Name) const
	throw()//NoSuchElementException, Error)
{
	__BEGIN_TRY

	// NoSuchElementExceptionÀ» ŸÈ Ÿ²ŽÂ ¹öÀü by sigi. 2002.5.2
	Creature* pCreature = NULL;

	pCreature = m_pPCManager->getCreature(Name);

	if (pCreature==NULL)
	{
		pCreature = m_pMonsterManager->getCreature(Name);

		if (pCreature==NULL)
		{
			pCreature = m_pNPCManager->getCreature(Name);

//			if(pCreature==NULL)
//			{
//				pCreature = m_pEventMonsterManager->getCreature(Name);
//			}
		}

		
	}

	return pCreature;

	/*
	try 
	{
		return m_pPCManager->getCreature(Name);
	} 
	catch (NoSuchElementException) 
	{
		// not exist? go next
	} 

	try 
	{
		return m_pMonsterManager->getCreature(Name);
	} 
	catch (NoSuchElementException) 
	{
		// not exist? go next
	} 
	*/

/*
#ifdef __XMAS_EVENT_CODE__
	try 
	{
		return m_pEventMonsterManager->getCreature(Name);
	} 
	catch (NoSuchElementException) 
	{
		// not exist? go next
	} 
#endif
*/

	/*
	try 
	{
		return m_pNPCManager->getCreature(Name);
	} 
	catch (NoSuchElementException) 
	{
		throw;
	}
	*/

	__END_CATCH
}

//--------------------------------------------------------------------------------
//
// Áž¿¡Œ­ Æ¯Á€ OIDžŠ °¡Áø Æ¯Á€ Å©ž®Ã³ ÅžÀÔÀ» °¡Áø Å©ž®Ã³žŠ Ã£ŸÆŒ­ ž®ÅÏÇÑŽÙ.
//
//--------------------------------------------------------------------------------
Creature* Zone::getCreature(Creature::CreatureClass creatureClass, ObjectID_t objectID) const
	throw(NoSuchElementException, Error)
{
	__BEGIN_TRY

	if (creatureClass == Creature::CREATURE_CLASS_SLAYER)
	{
		return m_pPCManager->getCreature(objectID);
	}
	else if (creatureClass == Creature::CREATURE_CLASS_VAMPIRE)
	{
		return m_pPCManager->getCreature(objectID);
	}
	else if (creatureClass == Creature::CREATURE_CLASS_OUSTERS)
	{
		return m_pPCManager->getCreature(objectID);
	}
	else if (creatureClass == Creature::CREATURE_CLASS_NPC)
	{
		return m_pNPCManager->getCreature(objectID);
	}
	else if (creatureClass == Creature::CREATURE_CLASS_MONSTER)
	{
		return m_pMonsterManager->getCreature(objectID);
	}
/*
#ifdef __XMAS_EVENT_CODE__
		try
		{
			return m_pMonsterManager->getCreature(objectID);
		}
		catch (NoSuchElementException& nsee)
		{
		}

		return m_pEventMonsterManager->getCreature(objectID);
#else
*/
/*
#endif
*/

	return NULL; // evade warning.

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// get debug string
//////////////////////////////////////////////////////////////////////////////
string Zone::toString () const
	throw ()
{
	__BEGIN_TRY

	StringStream msg;

	msg << "Zone("
		<< "ZoneID:"          << (int)m_ZoneID
		<< ",ZoneGroupID:"    << (int)m_pZoneGroup->getZoneGroupID() 
		<< ",ZoneType:"       << (int)m_ZoneType
		<< ",ZoneLevel:"      << (int)m_ZoneLevel
		<< ",ZoneAccessMode:" << (int)m_ZoneAccessMode
		<< ",OwnerID:"        << m_OwnerID
		<< ",DarkLevel:"      << (int)m_DarkLevel
		<< ",LightLevel:"     << (int)m_LightLevel
		<< ",WeatherManager:" << m_pWeatherManager->toString();

	msg << ",#NPC:" << (int)m_NPCCount;
	for (uint i = 0 ; i < m_NPCCount ; i++)
		msg << ",NPC[" << i << "] : " << (int)m_NPCTypes[i];

	msg << ",#Monster:" << (int)m_MonsterCount;

	Assert( m_MonsterCount < maxMonsterPerZone );	// by sigi
	for (uint i = 0 ; i < m_MonsterCount ; i++)
		msg << ",Monster[" << i << "] : " << (int)m_MonsterTypes[i];

	msg << ",Width:"  << (int)m_Width
		<< ",Height:" << (int)m_Height
		<< ")";

	return msg.toString();

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
// pTargetCreturežŠ ºŒ Œö ÀÖŽÂ ÀÚ(player)µéÀÇ listžŠ µ¹·ÁÁØŽÙ.
// **********************************
//////////////////////////////////////////////////////////////////////////////
list<Creature*> Zone::getWatcherList(ZoneCoord_t x, ZoneCoord_t y, Creature* pTargetCreature)
	throw (Error)
{
	__BEGIN_TRY

	list<Creature*> cList;

	__BEGIN_PROFILE_ZONE("Z_GET_WATCHERLIST")

	if ( pTargetCreature == NULL )
		return cList;

	////////////////////////////////////////////////////////////
	// œÃŸß ¿µ¿ªÀÇ »óÇÏÁÂ¿ì žðµÎ + 1 Ÿ¿ Áõ°¡œÃÅ²ŽÙ. 
	// ÀÌÀ¯ŽÂ ¹æÇâ¿¡ µûž¥ ON_SIGHT ¿µ¿ªÀÌ Áõ°¡µÇ±â ¶§¹®ÀÌŽÙ.
	////////////////////////////////////////////////////////////
	for (ZoneCoord_t ix = max(0, x - maxViewportWidth - 1), endx = min(m_Width - 1, x + maxViewportWidth + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, y - maxViewportUpperHeight - 1), endy = min(m_Height - 1, y + maxViewportLowerHeight + 1) ; iy <= endy ; iy++) 
		{
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
			slist<Object*>::const_iterator itr = objectList.begin();
			for (; itr != objectList.end() && (*itr)->getObjectPriority() <= OBJECT_PRIORITY_BURROWING_CREATURE; itr++) 
			{
				Assert(*itr != NULL);

				Creature* pCreature = dynamic_cast<Creature*>(*itr);

				Assert(pCreature != NULL);

				if (pCreature->isPC()) 
				{
					Assert(pCreature->getPlayer() != NULL);

					// ÀÚ±â ÀÚœÅÀÇ Á€ºžŽÂ ¹ÞÀ» ÇÊ¿ä°¡ ŸøŽÙ.
					if (pTargetCreature == pCreature
						|| pCreature->isFlag(Effect::EFFECT_CLASS_GHOST)) continue;
				
					VisionState vs = pCreature->getVisionState(x,y);

					if (vs >= IN_SIGHT)
					{
						if ( canSee( pCreature, pTargetCreature ) )
						{
							cList.push_back(pCreature);
						}
					}
				}//if

			}//for

		}//for

	}//for

	__END_PROFILE_ZONE("Z_GET_WATCHERLIST")

	return cList;
	
	__END_CATCH
}

void Zone::addToItemList(Item* pItem) throw()
{
	__BEGIN_TRY

	m_Items[ pItem->getObjectID()] = pItem;

	__END_CATCH
}

void Zone::deleteFromItemList(ObjectID_t id) throw()
{
	__BEGIN_TRY

	hash_map< ObjectID_t, Item*>::iterator itr = m_Items.find(id);

	if (itr == m_Items.end())
		//throw NoSuchElementException();
		// NoSuchÁŠ°Å. by sigi. 2002.5.3
	{
		return;
	}

	m_Items.erase(itr);

	__END_CATCH
}

void Zone::addVampirePortal(ZoneCoord_t cx, ZoneCoord_t cy, Vampire* pVampire, const ZONE_COORD& ZoneCoord) 
	throw()
{
	__BEGIN_TRY

	Assert(m_OuterRect.ptInRect(cx, cy));
	Assert(pVampire != NULL);

	// ¹ìÆÄÀÌŸîÀÇ ŽÉ·Â¿¡ µû¶ó µéŸî°¥ Œö ÀÖŽÂ ÀÎ¿ø°ú, ÁöŒÓ œÃ°£À» °è»êÇÑŽÙ.
	// Áž¿¡ ¹Ù·Î Ãß°¡µÇŽÂ °ÍÀÌ ŸÆŽÏ¹Ç·Î, Ÿà°£ÀÇ µô·¹ÀÌžŠ Ãß°¡ÇØÁØŽÙ.
	Duration_t duration = (60 + (pVampire->getINT(ATTR_CURRENT)-20)/3) * 10 + 20; // 0.1ÃÊ ŽÜÀ§±â ¶§¹®¿¡...
	int        count    = 3 + (pVampire->getINT(ATTR_CURRENT)-20)/10;

	// ÀÏŽÜ ÀÌÆåÆ® °ŽÃŒ ÀÚÃŒžŠ »ýŒºÇÑŽÙ.
	EffectVampirePortal* pEffectVampirePortal = new EffectVampirePortal(this, cx, cy);
	pEffectVampirePortal->setDeadline(duration);
	pEffectVampirePortal->setOwnerID(pVampire->getName());
	pEffectVampirePortal->setZoneCoord(ZoneCoord.id, ZoneCoord.x, ZoneCoord.y);
	pEffectVampirePortal->setCount(count);

	// ÀÌÆåÆ® œºÄÉÁìÀ» »ýŒºÇØŒ­ ŽõÇÑŽÙ.
	EffectSchedule* pEffectSchedule = new EffectSchedule;
	pEffectSchedule->setEffect(pEffectVampirePortal);
	pEffectSchedule->addWork(WORKCODE_ADD_VAMPIRE_PORTAL, NULL);
	m_pEffectScheduleManager->addEffectSchedule(pEffectSchedule);

	__END_CATCH
}

//-------------------------------------------------------------
// deleteMotorcycle( x, y, pMotorcycle )
//-------------------------------------------------------------
// ¹Ù·Î Áö¿ìÁö ŸÊ°í.. zoneÀÇ heartbeatÇÒ¶§ Áö¿ìµµ·Ï
// EffectDecayItemÀ» ºÙ¿©µÐŽÙ.
//-------------------------------------------------------------
void Zone::deleteMotorcycle(ZoneCoord_t cx, ZoneCoord_t cy, Motorcycle* pMotorcycle)
	throw(Error)
{
	__BEGIN_TRY

	Assert(m_OuterRect.ptInRect(cx, cy));
	Assert(pMotorcycle != NULL);

	EffectDecayItem* pEffectDecayItem = new EffectDecayItem(this, cx, cy, (Item*)pMotorcycle, 0, 
															false); // DB¿¡Œ­ŽÂ Áö¿ìÁö ŸÊŽÂŽÙ.
	pEffectDecayItem->setNextTime(999999);
	m_ObjectRegistry.registerObject(pEffectDecayItem);
	addEffect_LOCKING(pEffectDecayItem);
	
	__END_CATCH
}

/*
void Zone::decayMotorcycle(ZoneCoord_t cx, ZoneCoord_t cy, Motorcycle* pMotorcycle, Slayer* pSlayer)
	throw()
{
	__BEGIN_TRY

	cout << "Zone::decayMotorcycle	" << endl;

	Assert(m_OuterRect.ptInRect(cx, cy));
	Assert(pMotorcycle != NULL);

	// Áž¿¡Œ­ ¿ÀÅä¹ÙÀÌžŠ Áö¿ìŽÂ ÀÌÆåÆ®žŠ Ãß°¡ÇÑŽÙ.
	EffectDecayMotorcycle* pEffectDecayMotorcycle = new EffectDecayMotorcycle(this, cx, cy, (Item*)pMotorcycle, 0, 
															      false); // DB¿¡Œ­ŽÂ Áö¿ìÁö ŸÊŽÂŽÙ.
	pEffectDecayMotorcycle->setNextTime(999999);
	m_ObjectRegistry.registerObject(pEffectDecayMotorcycle);
	addEffect_LOCKING(pEffectDecayMotorcycle);
	
	__END_CATCH
}
*/

//-------------------------------------------------------------
// transportItemToCorpse
//-------------------------------------------------------------
// ÇöÀç ÁžÀÇ pItemÀ» pZoneÀÇ (cx, cy)·Î ¿Å±äŽÙ.
// EffectTransportItemÀ» ºÙ¿©Œ­ ¿Å±äŽÙ.
//-------------------------------------------------------------
void Zone::transportItemToCorpse(Item* pItem, Zone* pTargetZone, ObjectID_t corpseObjectID)
	throw(Error)
{
	__BEGIN_TRY

	//cout << "transportItemToCorpse : " << (int)pZone->getZoneID() << ", (" << cx << ", " << cy << ")" << endl;
	Assert(pItem != NULL);

	if (pTargetZone->getZoneGroup()==this->getZoneGroup())
	{
		//cout << "same zone - to corpse" << endl;
		// °°Àº zoneÀÌžé ¹Ù·Î ¿Å±äŽÙ.
		//deleteFromItemList(pItem->getObjectID());

		Item* pCorpseItem = pTargetZone->getItem( corpseObjectID );

		if (pCorpseItem==NULL)
		{
			StringStream msg;
			msg << "[" << (int)m_ZoneID << "] œÃÃŒ°¡ Ÿø³×: corpseObjectID=" << (int)corpseObjectID;

			throw Error(msg.toString());
		}
		else if (pCorpseItem->getItemClass()!=Item::ITEM_CLASS_CORPSE)
		{
			StringStream msg;
			msg << "[" << (int)m_ZoneID << "] œÃÃŒ°¡ ŸÆŽÏ³×: corpseObjectID=" << (int)corpseObjectID
				<< ", itemClass=" << (int)pCorpseItem->getItemClass() 
				<< ", itemType=" << (int)pCorpseItem->getItemType();

			throw Error(msg.toString());
		}
		else
		{
			Corpse* pCorpse = dynamic_cast<Corpse*>(pCorpseItem);
			Assert(pCorpse!=NULL);

			pCorpse->addTreasure( pItem );
		}
	}
	else
	{
		//cout << "transportItemToCorpse" << endl;
		EffectTransportItemToCorpse* pEffectTransportItem = new EffectTransportItemToCorpse(this, pItem, pTargetZone, corpseObjectID, 0);
		pEffectTransportItem->setNextTime(999999);
		m_ObjectRegistry.registerObject(pEffectTransportItem);
		addEffect_LOCKING(pEffectTransportItem);
	}
	
	__END_CATCH
}

//-------------------------------------------------------------
// transportItem
//-------------------------------------------------------------
// ÇöÀç ÁžÀÇ pItemÀ» pZoneÀÇ (cx, cy)·Î ¿Å±äŽÙ.
// EffectTransportItemÀ» ºÙ¿©Œ­ ¿Å±äŽÙ.
//-------------------------------------------------------------
void Zone::transportItem(ZoneCoord_t x, ZoneCoord_t y, Item* pItem, 
						Zone* pZone, ZoneCoord_t cx, ZoneCoord_t cy)
	throw(Error)
{
	__BEGIN_TRY

	//cout << "transportItem : " << (int)pZone->getZoneID() << ", (" << cx << ", " << cy << ")" << endl;

	// ÀÌ°Å ÀßžøÇØ³ö°¡ ŽÙ¿îµÅŽÙ. €Ì.€Ì; by sigi
	Assert(m_OuterRect.ptInRect(x, y));
	Assert(pItem != NULL);

	if (pZone->getZoneGroup()==this->getZoneGroup())
	{
		//cout << "same zone" << endl;
		// °°Àº zone group ÀÌžé ¹Ù·Î ¿Å±äŽÙ.
		deleteFromItemList(pItem->getObjectID());
		getTile(x, y).deleteItem();

		// ŸÆÀÌÅÛÀÌ »ç¶óÁ³ŽÙŽÂ ÆÐÅ¶À» ³¯ž°ŽÙ.
		GCDeleteObject gcDeleteObject;
		gcDeleteObject.setObjectID(pItem->getObjectID());

		broadcastPacket(x, y , &gcDeleteObject);

		pZone->getObjectRegistry().registerObject(pItem);
		pZone->addItem(pItem, cx, cy);
	}
	else
	{
		//cout << "transportItem" << endl;
		EffectTransportItem* pEffectTransportItem = new EffectTransportItem(this, x, y, pZone, cx, cy, pItem, 0);
		pEffectTransportItem->setNextTime(999999);
		m_ObjectRegistry.registerObject(pEffectTransportItem);
		addEffect_LOCKING(pEffectTransportItem);
	}
	
	__END_CATCH
}

//-------------------------------------------------------------
// add Item To Corpse Delayed
//-------------------------------------------------------------
// ŸÆÀÌÅÛÀ» Ãß°¡ÇÏŽÂµ¥.. ŽÙž¥ thread¿¡Œ­ ÇØµµ µÈŽÙ.
// ŽÙž¥ heartbeat¿¡Œ­ Ãß°¡µÈŽÙ.
//-------------------------------------------------------------
void Zone::addItemToCorpseDelayed(Item* pItem, ObjectID_t corpseItemID)
	throw(Error)
{
	__BEGIN_TRY

	Assert(pItem != NULL);

	EffectAddItemToCorpse* pEffectAddItem = new EffectAddItemToCorpse(this, pItem, corpseItemID, 0);
	pEffectAddItem->setNextTime(999999);
	m_ObjectRegistry.registerObject(pEffectAddItem);
	addEffect_LOCKING(pEffectAddItem);
	
	__END_CATCH
}

//-------------------------------------------------------------
// add Item Delayed
//-------------------------------------------------------------
// ŸÆÀÌÅÛÀ» Ãß°¡ÇÏŽÂµ¥.. ŽÙž¥ thread¿¡Œ­ ÇØµµ µÈŽÙ.
// ŽÙž¥ heartbeat¿¡Œ­ Ãß°¡µÈŽÙ.
//-------------------------------------------------------------
void Zone::addItemDelayed(Item* pItem, ZoneCoord_t cx, ZoneCoord_t cy, bool bAllowCreature)
	throw(Error)
{
	__BEGIN_TRY

	Assert(m_OuterRect.ptInRect(cx, cy));
	Assert(pItem != NULL);

	EffectAddItem* pEffectAddItem = new EffectAddItem(this, cx, cy, pItem, 0, bAllowCreature);
	pEffectAddItem->setNextTime(999999);
	m_ObjectRegistry.registerObject(pEffectAddItem);
	addEffect_LOCKING(pEffectAddItem);
	
	__END_CATCH
}

// ŸÆÁ÷ Å×œºÆ® ŸÈ ÇØº» ÄÚµå.
void Zone::deleteItemDelayed(Object* pObject, ZoneCoord_t x, ZoneCoord_t y)
	throw(Error)
{
	__BEGIN_TRY
	
	Assert(m_OuterRect.ptInRect(x, y));
	Assert( pObject != NULL );

	EffectDeleteItem* pEffectDeleteItem = new EffectDeleteItem(this, x, y, pObject, 0);
	pEffectDeleteItem->setNextTime(999999);
	m_ObjectRegistry.registerObject(pEffectDeleteItem);
	addEffect_LOCKING(pEffectDeleteItem);

	__END_CATCH
}

//-------------------------------------------------------------
// add Relic Item
//-------------------------------------------------------------
// ŸÆÀÌÅÛÀ» Ãß°¡ÇÏŽÂµ¥.. ŽÙž¥ thread¿¡Œ­ ÇØµµ µÈŽÙ.
// ŽÙž¥ heartbeat¿¡Œ­ Ãß°¡µÈŽÙ.
//-------------------------------------------------------------
bool Zone::addRelicItem(int relicIndex)
	throw(Error)
{
	__BEGIN_TRY

	//cout << "[addRelicItem] ZoneID=" << (int)m_ZoneID << ", relicIndex=" << relicIndex << endl;

	const RelicInfo* pRelicInfo = dynamic_cast<RelicInfo*>(g_pRelicInfoManager->getItemInfo(relicIndex));

	int cx = pRelicInfo->x;
	int cy = pRelicInfo->y;

	Assert(m_OuterRect.ptInRect(cx, cy));

	// ÀÌ¹Ì Œº¹° ºž°üŽë°¡ ÀÖŽÂ °æ¿ì
	if (m_bHasRelicTable)
	{
		return false;
		// ÇöÀç ÁžÀÇ Œº¹° ºž°üŽëžŠ Ã£ŽÂŽÙ. (addItemµÉ¶§ Zone¿¡ ÁÂÇ¥ x,yžŠ ±âŸïÇØµÎÀÚ)
        // Œº¹° ºž°üŽë¿¡ ŸÆ¹«·± Œº¹°µµ ŸøŽÙžé return
        // ŸÆŽÏžé, ÀÚ±â Œº¹°ÀÌ ŸÆŽÑ Œº¹°À» ¿ø·¡ÀÇ Œº¹°ºž°üŽë¿¡ ³ÖŽÂŽÙ.
		// addItemDelayedžŠ »ç¿ëÇØŒ­ ¿ø·¡ÀÇ Zone¿¡ Ãß°¡ÇØ¹öž®žé µÈŽÙ.
	}
	else
	{
		// MonsteržŠ »ýŒºÇÑŽÙ.
		Monster* pMonster = NULL;
		try {
			pMonster = new Monster(pRelicInfo->monsterType);

			m_ObjectRegistry.registerObject(pMonster);

		} catch (Throwable& ) {
			SAFE_DELETE(pMonster);
			return false;
		}

		//cout << "new Monster OK" << endl;

		// MonsterCorpsežŠ »ýŒºÇÑŽÙ. (Œº¹° ºž°üŽë)
		MonsterCorpse* pMonsterCorpse = NULL;
		try {
			pMonsterCorpse = new MonsterCorpse(pMonster);
			pMonsterCorpse->setDir( 2 );
			pMonsterCorpse->setZone( this );
			pMonsterCorpse->setX( cx );
			pMonsterCorpse->setY( cy );
			Assert(pMonsterCorpse != NULL);
		} catch (Throwable& t) {
			//cout << t.toString().c_str() << endl;
		}

		//cout << "new MonsterCorpse OK" << endl;

		if (pRelicInfo->relicType==RELIC_TYPE_SLAYER)
		{
			Effect* pRelicTable = new EffectSlayerRelicTable(pMonsterCorpse);
			pRelicTable->setNextTime(999999);
			m_ObjectRegistry.registerObject(pRelicTable);

			pMonsterCorpse->getEffectManager().addEffect( pRelicTable );
			pMonsterCorpse->setFlag( Effect::EFFECT_CLASS_SLAYER_RELIC_TABLE );

			g_pCombatInfoManager->setRelicOwner(relicIndex, CombatInfoManager::RELIC_OWNER_SLAYER);
		}
		else
		{
			Effect* pRelicTable = new EffectVampireRelicTable(pMonsterCorpse);
			pRelicTable->setNextTime(999999);
			m_ObjectRegistry.registerObject(pRelicTable);

			pMonsterCorpse->getEffectManager().addEffect( pRelicTable );
			pMonsterCorpse->setFlag( Effect::EFFECT_CLASS_VAMPIRE_RELIC_TABLE );

			g_pCombatInfoManager->setRelicOwner(relicIndex, CombatInfoManager::RELIC_OWNER_VAMPIRE);
		}

		// RelicÀ» »ýŒºÇÑŽÙ.
		list<OptionType_t> optionNULL;
		Item* pItem = g_pItemFactoryManager->createItem(Item::ITEM_CLASS_RELIC, relicIndex, optionNULL);
		Assert(pItem!=NULL);

		//cout << "new RelicItem OK" << endl;

		// ÀÌ ZoneÀº RelicTableÀ» °®°í ÀÖŽÙ°í Ç¥œÃÇÑŽÙ.
		m_bHasRelicTable = true;

		pMonsterCorpse->addTreasure(pItem);

		// ÀÏŽÜ relicÀº DB¿¡ »ýŒºÇÑŽÙ.
		// ŽëœÅ CGDissectionCorpseHandler¿¡Œ­ createÇÏÁö ŸÊŽÂŽÙ.
		// ºž°üŽë¿¡Œ­ ²š³Ÿ¶§ž¶ŽÙ createµÇÁö ŸÊ°ÔÇÏ±â À§ÇØŒ­ÀÌŽÙ.
		pItem->create("", STORAGE_CORPSE, pMonsterCorpse->getObjectID(), 0, 0);

		if (pRelicInfo->relicType==RELIC_TYPE_SLAYER)
		{
			EffectSlayerRelic* pEffect = new EffectSlayerRelic(pMonsterCorpse);
			pMonsterCorpse->getEffectManager().addEffect( pEffect );
			pMonsterCorpse->setFlag(Effect::EFFECT_CLASS_SLAYER_RELIC);
			pEffect->affect(pMonsterCorpse);
			g_pCombatInfoManager->setRelicOwner(relicIndex, CombatInfoManager::RELIC_OWNER_SLAYER);
		}
		else
		{
			EffectVampireRelic* pEffect = new EffectVampireRelic(pMonsterCorpse);
			pMonsterCorpse->getEffectManager().addEffect( pEffect );
			pMonsterCorpse->setFlag(Effect::EFFECT_CLASS_VAMPIRE_RELIC);
			pEffect->affect(pMonsterCorpse);
			g_pCombatInfoManager->setRelicOwner(relicIndex, CombatInfoManager::RELIC_OWNER_VAMPIRE);
		}

		//cout << "addTreasure OK" << endl;

		// ¹Ù·Î Zone¿¡ Ãß°¡ÇÏžé ŸÈµÇ¹Ç·Î(µ¿±âÈ­ ¹®ÁŠ)
		// EffectžŠ »ç¿ëÇØŒ­ Ãß°¡ÇÏµµ·Ï ÇÑŽÙ.
		EffectAddItem* pEffectAddItem = new EffectAddItem(this, cx, cy, pMonsterCorpse, 0, false);
		pEffectAddItem->setNextTime(999999);
		m_ObjectRegistry.registerObject(pEffectAddItem);

		addEffect_LOCKING(pEffectAddItem);

		//cout << "addRelic OK" << endl;
	}

	return true;
	
	__END_CATCH
}

//-------------------------------------------------------------
// delete Relic Item
//-------------------------------------------------------------
// ŸÆÀÌÅÛÀ» »èÁŠÇÏŽÂµ¥.. ŽÙž¥ thread¿¡Œ­ ÇØµµ µÈŽÙ.
// ŽÙž¥ heartbeat¿¡Œ­ »èÁŠµÈŽÙ.
//-------------------------------------------------------------
bool Zone::deleteRelicItem()
	throw(Error)
{
	__BEGIN_TRY

	// Œº¹° ºž°üŽë°¡ ŸøŽÙžé ž®ÅÏ
	if (!m_bHasRelicTable)
	{
		return false;
	}

	// Œº¹° ºž°üŽëžŠ Ã£ŽÂŽÙ.
	Item* pItem = dynamic_cast<Item*>( getTile( m_RelicTableX, m_RelicTableY ).getObject( m_RelicTableOID ) );
	Assert( pItem != NULL );

	// ¹Ù·Î Zone¿¡ Ãß°¡ÇÏžé ŸÈµÇ¹Ç·Î(µ¿±âÈ­ ¹®ÁŠ)
	// EffectžŠ »ç¿ëÇØŒ­ Ãß°¡ÇÏµµ·Ï ÇÑŽÙ.
	EffectDeleteItem* pEffectDeleteItem = new EffectDeleteItem( this, m_RelicTableX, m_RelicTableY, pItem, 0 );
	pEffectDeleteItem->setNextTime( 999999 );
	m_ObjectRegistry.registerObject( pEffectDeleteItem );

	addEffect_LOCKING( pEffectDeleteItem );

	//cout << "delete Relic OK" << endl;

	m_bHasRelicTable = false;

	return true;
	
	__END_CATCH
}

//-------------------------------------------------------------
// create MonsterAddPacket
//-------------------------------------------------------------
// monsterÀÇ »óÅÂ¿¡ µû¶óŒ­ GCAddXXX packetÀ» »ýŒºÇÑŽÙ. by sigi
//-------------------------------------------------------------
Packet* Zone::createMonsterAddPacket(Monster* pMonster, Creature* pPC) const
	throw()
{
	Assert( pMonster != NULL );

	// ºžŽÂ »ç¶÷ÀÌ Œ³Á€µÇÁö ŸÊÀº °æ¿ì
	// ŽÙ~ ºŒ Œö ÀÖŽÂ »óÅÂ¶ó°í Œ³Á€ÇÑŽÙ.
	// ÀÏŽÜ packetÀ» »ýŒºÇØµÎ°í ÃŒÅ©ÇÏ±â À§ÇØŒ­ŽÙ.
	if ( pPC != NULL && !canSee( pPC, pMonster ) ) return NULL;
//	bool canSeeAll = (pPC==NULL);

	// ObservingEye ÀÌÆåÆ®žŠ °¡Á®¿ÂŽÙ.
//	EffectObservingEye* pEffectObservingEye = NULL;
//	if ( pPC != NULL && pPC->isFlag( Effect::EFFECT_CLASS_OBSERVING_EYE ) )
//	{
//		pEffectObservingEye = dynamic_cast<EffectObservingEye*>(pPC->findEffect( Effect::EFFECT_CLASS_OBSERVING_EYE ) );
//		//Assert( pEffectObservingEye );
//	}

	if (pMonster->isFlag(Effect::EFFECT_CLASS_HIDE)) 
	{
		// ¹ìÆÄ°Å³ª ºŒ Œö ÀÖŽÙžé..
//		if (canSeeAll 
//			|| pPC->isVampire() 
//			|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_HIDDEN) )
//			|| ( pEffectRevealer != NULL && pEffectRevealer->canSeeHide( pMonster ) ) ) 	
		{
			GCAddBurrowingCreature* pPacket = new GCAddBurrowingCreature();

			pPacket->setObjectID(pMonster->getObjectID());
			pPacket->setName(pMonster->getName());
			//pPacket->setName(pMonster->getEName());//by viva
			pPacket->setX(pMonster->getX());
			pPacket->setY(pMonster->getY());

			return pPacket;
		}

	} 
	// ¹ÚÁãÀÎ »óÅÂ
	else if (pMonster->isFlag(Effect::EFFECT_CLASS_TRANSFORM_TO_BAT))
	{
		GCAddBat* pPacket = new GCAddBat();
		pPacket->setObjectID(pMonster->getObjectID());
		pPacket->setName(pMonster->getName());
		pPacket->setXYDir(pMonster->getX(), pMonster->getY(), pMonster->getDir());
		pPacket->setItemType( 0 );	// ŸÆÁ÷ ŸÈ ŸŽŽÙ.
		pPacket->setMaxHP( pMonster->getHP(ATTR_MAX) );
		pPacket->setCurrentHP( pMonster->getHP(ATTR_CURRENT) );
		pPacket->setGuildID( 1 );
		pPacket->setColor( 0 );

		return pPacket;
	} 
	// ŽÁŽëÀÎ »óÅÂ
	else if (pMonster->isFlag(Effect::EFFECT_CLASS_TRANSFORM_TO_WOLF))
	{
		GCAddWolf* pPacket = new GCAddWolf();
		pPacket->setObjectID(pMonster->getObjectID());
		pPacket->setName(pMonster->getName());
		pPacket->setXYDir(pMonster->getX(), pMonster->getY(), pMonster->getDir());
		pPacket->setItemType( 0 );	// ŸÆÁ÷ ŸÈ ŸŽŽÙ.
		pPacket->setMaxHP( pMonster->getHP(ATTR_MAX) );
		pPacket->setCurrentHP( pMonster->getHP(ATTR_CURRENT) );
		pPacket->setGuildID( 1 );

		return pPacket;
	}
	// invisiblity »óÅÂ
	else if (pMonster->isFlag(Effect::EFFECT_CLASS_INVISIBILITY))
	{
		// ºžÀÌ³ª? ¹ìÆÄ°Å³ª ºŒŒö ÀÖŽÙžé..
//		if (canSeeAll 
//			|| pPC->isVampire() 
//			|| pPC->isFlag(Effect::EFFECT_CLASS_DETECT_INVISIBILITY)
//			|| ( pEffectObservingEye != NULL && pEffectObservingEye->canSeeInvisibility( pMonster ) ) )
		{
			// FIXME
			// Œ³Á€¿¡µû¶óŒ­ Ÿî¶»°Ô ºžÀÏÁö °áÁ€µÈ ÈÄ..
			GCAddMonster* pPacket = new GCAddMonster();
			makeGCAddMonster(pPacket, pMonster);
			pPacket->setEffectInfo(pMonster->getEffectInfo());

			return pPacket;
		}
	}
	else
	{
		GCAddMonster* pPacket = new GCAddMonster();
		makeGCAddMonster(pPacket, pMonster);

		return pPacket;
	}

	return NULL;
}

list<NPCInfo*>* Zone::getNPCInfos(void)
{ 
	return &m_NPCInfos; 
}

void Zone::addNPCInfo(NPCInfo* pInfo) 
{ 
	// ÀÌ°Å zone deleteÇÒ¶§ Áö¿öŸßµÈµ¥ÀÌ.. - -;	by sigi
	m_NPCInfos.push_back(pInfo); 
}

const BPOINT& Zone::getRandomMonsterRegenPosition() const
{
	return m_MonsterRegenPositions[rand() % m_MonsterRegenPositions.size()];
}

const BPOINT& Zone::getRandomEmptyTilePosition() const
{
	return m_EmptyTilePositions[rand() % m_EmptyTilePositions.size()];
}

void Zone::initLoadValue()
{
	m_LoadValue = 0;
	getCurrentTime( m_LoadValueStartTime );
}

DWORD Zone::getLoadValue() const
{
	Timeval currentTime;
	getCurrentTime( currentTime );

	Timeval elapsedTime = timediff(currentTime, m_LoadValueStartTime);

	if (elapsedTime.tv_sec==0)
	{
		return 200;
	}

	// 10ÃÊŽç loopŒö
	DWORD loadValue = m_LoadValue*10 / elapsedTime.tv_sec;

	return loadValue;
}

void Zone::monsterScan(Monster* pMonster, ZoneCoord_t x, ZoneCoord_t y, Dir_t dir) 
	throw(Error)
{
	__BEGIN_TRY

//#ifdef __MONSTER_FIGHTING__

	// [TEST CODE]

	switch ( pMonster->getMonsterType() )
	{
		case 717:
		case 721:
		case 723:
		case 724:
		case 725:
			{
				hash_map<ObjectID_t, Creature*>::iterator itr = m_pPCManager->getCreatures().begin();
				hash_map<ObjectID_t, Creature*>::iterator endItr = m_pPCManager->getCreatures().end();

				for ( ; itr != endItr ; ++itr )
				{
					pMonster->addPotentialEnemy( itr->second );
				}
				break;
			}
		default:
			break;
	}

	ZoneCoord_t x2 = x;
	ZoneCoord_t y2 = y;

	//////////////////////////////////////////////////////////////////////////////
	// œÃŸß ¿µ¿ªÀÇ »óÇÏÁÂ¿ì žðµÎ + 1 Ÿ¿ Áõ°¡œÃÅ²ŽÙ. 
	// ÀÌÀ¯ŽÂ ¹æÇâ¿¡ µûž¥ ON_SIGHT ¿µ¿ªÀÌ Áõ°¡µÇ±â ¶§¹®ÀÌŽÙ.
	//////////////////////////////////////////////////////////////////////////////
	int sight = pMonster->getSight();

	for (ZoneCoord_t ix = max(0, x2 - sight - 1), endx = min(m_Width - 1, x2 + sight + 1) ; ix <= endx ; ix++) 
	{
		for (ZoneCoord_t iy = max(0, y2 - sight - 1), endy = min(m_Height - 1, y2 + sight + 1) ; iy <= endy ; iy++) 
		{
			//if (pPC->isFlag(Effect::EFFECT_CLASS_DARKNESS)) sight = DARKNESS_SIGHT;
			
			// ÇöÀç ÅžÀÏ À§¿¡ ÀÖŽÂ žðµç ¿ÀºêÁ§Æ®µé¿¡ ŽëÇØ ¹Ýº¹ÇÑŽÙ.
			//const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
			const slist<Object*> & objectList = m_pTiles[ix][iy].getObjectList();
	
			slist<Object*>::const_iterator itr = objectList.begin();

			// 
			// object°¡ ÀÖŽÂ °æ¿ìžž 
			// pVisionInfo->getVisionState()žŠ ÃŒÅ© ÇÏ±â À§ÇØŒ­
			// if - do~while À» »ç¿ëÇßŽÙ. by sigi. 2002.5.8
			//
			if (itr != objectList.end())
			{
				do		
				{
					Assert(*itr != NULL);

					Object::ObjectClass OClass = (*itr)->getObjectClass();

					////////////////////////////////////////////////////////////
					// °¢ °ŽÃŒÀÇ OBJECT CLASS¿¡ µû¶óŒ­ ÀûÇÕÇÑ GCAddXXX ÆÐÅ¶À»
					// žžµéŸîŒ­ owner ¿¡°Ô ÀüŒÛÇÑŽÙ. 
					////////////////////////////////////////////////////////////
					
					////////////////////////////////////////////////////////////
					// ÅžÀÏ À§¿¡ Å©ž®Ã³°¡ ÀÖÀ» °æ¿ì
					////////////////////////////////////////////////////////////
					if (OClass == Object::OBJECT_CLASS_CREATURE)
					{
						Creature* pCreature = dynamic_cast<Creature*>(*itr);
						Assert(pCreature != NULL);

						Creature::CreatureClass CClass = pCreature->getCreatureClass();

						if (pCreature->isPC())
						{
							if (pMonster->isEnemyToAttack( pCreature ))
							{
								pMonster->addPotentialEnemy(pCreature);
							}
						}
						else if (CClass == Creature::CREATURE_CLASS_MONSTER)
						{
							Monster* pOtherMonster = dynamic_cast<Monster*>(pCreature);

							VisionState vs = pOtherMonster->getVisionState(x2,y2);

							// Aggressive žóœºÅÍ¿¡°Ôžž ÀûÀž·Î µî·ÏœÃÄÑÁØŽÙ.
							if (vs >= IN_SIGHT) 
							{
								if (isPotentialEnemy(pMonster, pOtherMonster))
								{
									pMonster->addPotentialEnemy(pOtherMonster);
									pOtherMonster->addPotentialEnemy(pMonster);
								}
							}
						}
					}	// if (OClass==OBJECT_CLASS_CREATURE)
				} while ( ++itr != objectList.end() ); // do
			}	// if (itr != objectList.end())
		}	// for iy
	}	// for ix

//#endif

	__END_CATCH
}

/*
void Zone::setNPCMarketCondition(MarketCond_t NPCSell, MarketCond_t NPCBuy) 
	throw (Error)
{
	__BEGIN_TRY

	hash_map<ObjectID_t, Creature*> NPCMap = m_pNPCManager->getCreatures();
	for (hash_map<ObjectID_t, Creature*>::const_iterator i = NPCMap.begin(); i != NPCMap.end(); i++)
	{
		NPC* pNPC = dynamic_cast<NPC*>(i->second);

		pNPC->setMarketCondBuy( NPCBuy );
		pNPC->setMarketCondSell( NPCSell );
	
		pNPC->increaseShopVersion(SHOP_RACK_SPECIAL);
	}

	__END_CATCH
}
*/


bool Zone::deleteNPC(Creature* pCreature) 
	throw(Error)
{
	__BEGIN_TRY

	if (pCreature==NULL 
		|| !pCreature->isNPC())
		return false;

	try {

		deleteCreature(pCreature, pCreature->getX(), pCreature->getY());
		g_pPCFinder->deleteNPC(pCreature->getName());

	} catch (NoSuchElementException) {
		cout << "NoSuchNPC : " << pCreature->getName().c_str() 
				<< ", (" << pCreature->getX() << ", " << pCreature->getY() << ")" << endl;

		return false;
	}

	NPC* pNPC = dynamic_cast<NPC*>(pCreature);
	removeNPCInfo( pNPC );

	SAFE_DELETE(pCreature);

	return true;

	__END_CATCH
}

void Zone::sendNPCInfo()
	throw(Error)
{
	__BEGIN_TRY

	// NPC¿¡ ŽëÇÑ Á€ºžžŠ Å¬¶óÀÌŸðÆ®¿¡°Ô ºž³»ÁØŽÙ.
	GCNPCInfo gcNPCInfo;

	list<NPCInfo*>::const_iterator itr = m_NPCInfos.begin();
	for (; itr != m_NPCInfos.end(); itr++)
	{
		NPCInfo* pInfo = *itr;
		gcNPCInfo.addNPCInfo(pInfo);
	}
	
	broadcastPacket( &gcNPCInfo );

	__END_CATCH
}


void Zone::loadNPCs(Race_t race) 
	throw(Error)
{
	__BEGIN_TRY

	m_pNPCManager->load( getZoneID(), race );

	sendNPCInfo();

	__END_CATCH
}

void Zone::deleteNPCs(Race_t race) 
	throw(Error)
{
	__BEGIN_TRY

	const hash_map< ObjectID_t, Creature* >& NPCs = m_pNPCManager->getCreatures();	// hash_mapÀ» º¹»çÇØŒ­ œáŸßÇÑŽÙ.
	hash_map< ObjectID_t, Creature* >::const_iterator itr = NPCs.begin();

	list<ObjectID_t> creatures;

	// ÀÏŽÜ ObjectIDµéÀ» ÀúÀåÇØµÐŽÙ.
	for (; itr!=NPCs.end(); itr++)
	{
		Creature* pCreature = itr->second;
		creatures.push_back( pCreature->getObjectID() );
	}

	list<ObjectID_t>::iterator oitr = creatures.begin();

	// NPCžŠ Áö¿îŽÙ.	
	for (; oitr!=creatures.end(); oitr++)
	{
		Creature* pCreature = m_pNPCManager->getCreature( *oitr );

		if (pCreature!=NULL)
		{
			Assert(pCreature->isNPC());
			
			NPC* pNPC = dynamic_cast<NPC*>(pCreature);

			if (pNPC->getRace()==race)
			{
				deleteNPC( pCreature );
			}
		}
	}

	sendNPCInfo();

	__END_CATCH
}

bool Zone::removeNPCInfo(NPC* pNPC)
{
	__BEGIN_TRY

	list<NPCInfo*>::iterator itr = m_NPCInfos.begin();

	for (; itr!=m_NPCInfos.end(); itr++)
	{
		NPCInfo* pNPCInfo = *itr;

		if ( pNPCInfo->getNPCID() == pNPC->getNPCID() )
		{
			SAFE_DELETE(pNPCInfo);
			m_NPCInfos.erase( itr );

			return true;
		}
	}

	return false;

	__END_CATCH
}

void Zone::loadEffect()
	throw(Error)
{
	__BEGIN_TRY

	Statement* pStmt = NULL;
	Result*	pResult = NULL;

	BEGIN_DB
	{
		pStmt = g_pDatabaseManager->getConnection("DARKEDEN")->createStatement();

		///////////////////////////////////////////////////////////////////////////////
		// EffectPKZoneRegen ·Îµå
		///////////////////////////////////////////////////////////////////////////////
		pResult = pStmt->executeQuery("SELECT LeftX, TopY, RightX, BottomY FROM EffectPKZoneRegen WHERE ZoneID=%u", getZoneID());

		while (pResult->next()) 
		{
			int count = 0;

			ZoneCoord_t left = pResult->getInt( ++count );
			ZoneCoord_t top = pResult->getInt( ++count );
			ZoneCoord_t right = pResult->getInt( ++count );
			ZoneCoord_t bottom = pResult->getInt( ++count );

			EffectPKZoneRegen *pEffect = new EffectPKZoneRegen( this, left, top, right, bottom );
			pEffect->setSlayer();
			pEffect->setVampire();
			pEffect->setOusters();
			pEffect->setTurn( 10 );
			pEffect->setHP( 40 );
			pEffect->setNextTime(0);

			registerObject( pEffect );
			addEffect( pEffect );
		}

		///////////////////////////////////////////////////////////////////////////////
		// Gnome's HornÀÇ Waypoint ·Îµå
		// WayPoint ÁÖÀ§ÀÇ 3X3 ÅžÀÏ¿¡ ÀÖŽÂ ŸÆ¿ìœºÅÍÁîŽÂ ÃÊŽç 1Ÿ¿ HP,MP °¡ Èžº¹µÈŽÙ.
		///////////////////////////////////////////////////////////////////////////////
		pResult = pStmt->executeQuery("SELECT X, Y FROM WayPointInfo WHERE ZoneID = %u AND Race = %d", getZoneID(), RACE_OUSTERS);

		while ( pResult->next() )
		{
			ZoneCoord_t X = pResult->getInt( 1 );
			ZoneCoord_t Y = pResult->getInt( 2 );

			if ( isValidZoneCoord( this, X-1, Y-1 )
				&& isValidZoneCoord( this, X+1, Y+1 )
			   )
			{
				EffectPKZoneRegen *pEffect = new EffectPKZoneRegen( this, X-1, Y-1, X+1, Y+1 );
				pEffect->setOusters();
				pEffect->setTurn( 10 );
//				pEffect->setHP( 4 );
				pEffect->setHP( 10 );
				pEffect->setNextTime(0);

				registerObject( pEffect );
				addEffect( pEffect );
			}
		}

		SAFE_DELETE(pStmt);
	}
	END_DB(pStmt)

//	if ( m_ZoneID == 3001 || m_ZoneID == 71 || m_ZoneID == 72 || m_ZoneID == 73 )
	g_pEffectLoaderManager->load(this);

	if ( m_ZoneID == 3002 )
	{
		EffectContinualGroundAttack* pEffect = new EffectContinualGroundAttack( this, Effect::EFFECT_CLASS_GROUND_ATTACK, 3 );
		pEffect->setDeadline(99999999);
		pEffect->setNumber( 7, 11 );

		registerObject( pEffect );
		addEffect( pEffect );
	}

	__END_CATCH
}

void Zone::releaseSafeZone()
	throw()
{
	__BEGIN_TRY

	m_ZoneLevel = NO_SAFE_ZONE;

	// Áž ·¹º§À» ÃÊ±âÈ­œÃÅ²ŽÙ.
	for (ZoneCoord_t x = 0; x < m_Width; x++)
		for (ZoneCoord_t y = 0; y < m_Height; y++)
			m_ppLevel[x][y] = m_ZoneLevel;

	__END_CATCH
}

void Zone::resetSafeZone()
	throw()
{
	__BEGIN_TRY

	m_ZoneLevel = g_pZoneInfoManager->getZoneInfo( m_ZoneID )->getZoneLevel();

	// Áž ·¹º§À» ÃÊ±âÈ­œÃÅ²ŽÙ.
	for (ZoneCoord_t x = 0; x < m_Width; x++)
		for (ZoneCoord_t y = 0; y < m_Height; y++)
			m_ppLevel[x][y] = m_ZoneLevel;

	__END_CATCH
}

void Zone::resetDarkLightInfo()
	throw()
{
	__BEGIN_TRY

	m_pWeatherManager->resetDarkLightInfo();

	__END_CATCH
}

void
Zone::killAllMonsters() 
	throw(Error)
{
	__BEGIN_TRY

	__ENTER_CRITICAL_SECTION(m_Mutex)

	hash_map< ObjectID_t, Creature* > & monsters = m_pMonsterManager->getCreatures();
	hash_map< ObjectID_t, Creature* >::iterator itr = monsters.begin();

	for (; itr!=monsters.end(); itr++)
	{
		Creature* pCreature = itr->second;
		Monster* pMonster = dynamic_cast<Monster*>(pCreature);

		if (pMonster != NULL && !pMonster->isFlag(Effect::EFFECT_CLASS_NO_DAMAGE))
		{
			pMonster->setHP( 0 );
		}
	}

	__LEAVE_CRITICAL_SECTION(m_Mutex)

	__END_CATCH
}

void
Zone::killAllMonsters_UNLOCK() 
	throw(Error)
{
	__BEGIN_TRY

	hash_map< ObjectID_t, Creature* > & monsters = m_pMonsterManager->getCreatures();
	hash_map< ObjectID_t, Creature* >::iterator itr = monsters.begin();

	for (; itr!=monsters.end(); itr++)
	{
		Creature* pCreature = itr->second;
		Monster* pMonster = dynamic_cast<Monster*>(pCreature);

		if (pMonster != NULL && !pMonster->isFlag(Effect::EFFECT_CLASS_NO_DAMAGE)) // Monster°¡ NULLÀÏ ¶§°¡ ÀÖŽÙ. ÃŒÅ©...
		{
			pMonster->setHP( 0 );
		}
	}

	__END_CATCH
}

void Zone::killAllPCs() throw(Error)
{
	__BEGIN_TRY

	hash_map< ObjectID_t, Creature* > & pcs = m_pPCManager->getCreatures();
	hash_map< ObjectID_t, Creature* >::iterator itr = pcs.begin();

	for (; itr!=pcs.end(); itr++)
	{
		Creature* pCreature = itr->second;

		if ( pCreature->isSlayer() )
		{
			dynamic_cast<Slayer*>(pCreature)->setHP(0);
		}
		else if ( pCreature->isVampire() )
		{
			dynamic_cast<Vampire*>(pCreature)->setHP(0);
		}
		else if ( pCreature->isOusters() )
		{
			dynamic_cast<Ousters*>(pCreature)->setHP(0);
		}
	}

	__END_CATCH
}

// ÁŸÁ· ÀüÀï¿¡ Âü°¡ÇÏŽÂ »ç¶÷žž ³²±äŽÙ. ³ªžÓÁöŽÂ kickÇÑŽÙ.
void    Zone::remainRaceWarPlayers() 
	throw(Error)
{
	__BEGIN_TRY

	try {

	// Âü°¡ ÀÎ¿ø ÁŠÇÑÀ» ÇÏÁö ŸÊŽÂŽÙžé ¹«œÃÇÑŽÙ.
	if (!g_pVariableManager->isActiveRaceWarLimiter())
		return;

	__ENTER_CRITICAL_SECTION(m_Mutex)

	hash_map< ObjectID_t, Creature* > & creatures = m_pPCManager->getCreatures();
	hash_map< ObjectID_t, Creature* >::iterator itr = creatures.begin();

	for (; itr!=creatures.end(); itr++)
	{
		Creature* pCreature = itr->second;

		if (pCreature->isFlag( Effect::EFFECT_CLASS_RACE_WAR_JOIN_TICKET ))
			continue;

		Player* pPlayer = pCreature->getPlayer();
		Assert(pPlayer != NULL);

		GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);

		Event* pEvent = pGamePlayer->getEvent(Event::EVENT_CLASS_TRANSPORT);
		if (pEvent==NULL)
		{
			PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
			Assert(pPC!=NULL);

			ZONE_COORD   ZC;
			g_pResurrectLocationManager->getPosition( pPC, ZC );

			ZoneInfo* pZoneInfo = g_pZoneInfoManager->getZoneInfo( ZC.id );
			Assert(pZoneInfo!=NULL);

			EventTransport* pEventTransport = new EventTransport(pGamePlayer);

			pEventTransport->setDeadline( 15*10 );
			pEventTransport->setTargetZone(ZC.id, ZC.x, ZC.y);
			pEventTransport->setZoneName( pZoneInfo->getFullName() );

			// žî ÃÊÈÄ¿¡ Ÿîµð·Î ÀÌµ¿ÇÑŽÙ.°í ºž³»ÁØŽÙ.
			pEventTransport->sendMessage();

			pGamePlayer->addEvent(pEventTransport);
		}
		else
		{
			EventTransport* pEventTransport = dynamic_cast<EventTransport*>(pEvent);
			pEventTransport->sendMessage();
		}
	}

	__LEAVE_CRITICAL_SECTION(m_Mutex)

	} catch (Throwable& t) {
		cout << t.toString().c_str() << endl;
		throw;
	}

	__END_CATCH
}

bool Zone::isLevelWarZone() const
{
	switch ( m_ZoneID )
	{
		case 1131:
		case 1132:
		case 1133:
		case 1134:
			{
				return true;
			}
			break;
		default:
			{
				return false;
			}
			break;
	}
}

void    Zone::remainPayPlayer()
    throw(Error)
{
	__BEGIN_TRY

	try {

		hash_map< ObjectID_t, Creature* > & creatures = m_pPCManager->getCreatures();
		hash_map< ObjectID_t, Creature* >::iterator itr = creatures.begin();

		for (; itr!=creatures.end(); itr++)
		{
			Creature* pCreature = itr->second;
			Player* pPlayer = pCreature->getPlayer();
			Assert(pPlayer != NULL);

			GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);

			if ( pGamePlayer->isPayPlaying() )
				continue;

			Event* pEvent = pGamePlayer->getEvent(Event::EVENT_CLASS_TRANSPORT);
			if (pEvent==NULL)
			{
				PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
				Assert(pPC!=NULL);

				ZONE_COORD   ZC;
				g_pResurrectLocationManager->getPosition( pPC, ZC );

				ZoneInfo* pZoneInfo = g_pZoneInfoManager->getZoneInfo( ZC.id );
				Assert(pZoneInfo!=NULL);

				EventTransport* pEventTransport = new EventTransport(pGamePlayer);

				pEventTransport->setDeadline( 60*10 );
				pEventTransport->setTargetZone(ZC.id, ZC.x, ZC.y);
				pEventTransport->setZoneName( pZoneInfo->getFullName() );

				char msg[100];

				sprintf( msg, g_pStringPool->c_str( STRID_LEVEL_WAR_ZONE_FREE_CLOSE_1 ) );

				GCSystemMessage gcSystemMessage;
				gcSystemMessage.setMessage( msg );
				pPlayer->sendPacket( &gcSystemMessage );

				sprintf( msg, g_pStringPool->c_str( STRID_LEVEL_WAR_ZONE_FREE_CLOSE_2 ),
				//pZoneInfo->getFullName().c_str() );by viva
				pZoneInfo->getEName().c_str() );

				gcSystemMessage.setMessage( msg );
				pPlayer->sendPacket( &gcSystemMessage );

				// žî ÃÊÈÄ¿¡ Ÿîµð·Î ÀÌµ¿ÇÑŽÙ.°í ºž³»ÁØŽÙ.
				//              pEventTransport->sendMessage();

				pGamePlayer->addEvent(pEventTransport);
			}
			else
			{
				EventTransport* pEventTransport = dynamic_cast<EventTransport*>(pEvent);
				pEventTransport->sendMessage();
			}
		}
	} catch (Throwable& t) {
		cout << t.toString().c_str() << endl;
		throw;
	}

	__END_CATCH
}

#ifdef __CONTRIBUTION_SYSTEM__
bool	Zone::hasLevelWar()
{ 
	if(m_pLevelWarManager != NULL)
		return m_pLevelWarManager->hasWar();
	else
		return false;
}

void	Zone::warpToLevelWarItemDefaultPosition(Creature* pCreature)
{ 
	if(m_pLevelWarManager != NULL)
		m_pLevelWarManager->warpToDefaultPosition(pCreature); 
}

int Zone::expLevelWarBonusTimeCheck(Race_t race) 
{ 
	if(m_pLevelWarManager != NULL)
		return m_pLevelWarManager->expBonusTimeCheck(race); 
	else 
		return 0;
} 

void    Zone::giveHolyWarContributePoint()
throw(Error)
{
	__BEGIN_TRY


		hash_map< ObjectID_t, Creature* > & creatures = m_pPCManager->getCreatures();
		hash_map< ObjectID_t, Creature* >::iterator itr = creatures.begin();

		for (; itr!=creatures.end(); itr++)
		{
			try {
				Creature* pCreature = itr->second;
				Player* pPlayer = pCreature->getPlayer();
				Assert(pPlayer != NULL);

				GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);

				PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
				Assert(pPC!=NULL);

				float BloodBibleWinPoint = g_pShrineInfoManager->getBloodBibleWinPoint(pPC->getRace());
				int ContributePoint = 500.0 * ( 1.0 + BloodBibleWinPoint / 5.0 ) * ( ( 1.0 + ( (float)pPC->getHolyWarCheckPoint() - 1.0 ) * 0.1 ) ) ;

				ContributePoint = getPercentValue(ContributePoint, g_pVariableManager->getVariable( CONTRIBUTE_POINT_BONUS )); 
				cout << "BloodBibleWinPoint : " << BloodBibleWinPoint << endl;
				cout << "pPC->getHolyWarCheckPoint() : " << pPC->getHolyWarCheckPoint() << endl;
				cout << "ContributePoint : " << ContributePoint << endl;

				if(pPC->isSlayer())
				{
					Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);
					Assert( pSlayer != NULL );

					SLAYER_RECORD prev;
					pSlayer->getSlayerRecord( prev );

					pPC->addContributePoint(1);

//					pSlayer->initAllStat();
					pSlayer->sendModifyInfo(prev);
				}
				else if(pPC->isVampire())
				{
					Vampire* pVampire = dynamic_cast<Vampire*>(pPC);
					Assert( pVampire != NULL );

					VAMPIRE_RECORD prev;
					pVampire->getVampireRecord( prev );

					pPC->addContributePoint(1);

//					pVampire->initAllStat();
					pVampire->sendModifyInfo( prev );
				}
				else if(pPC->isOusters())
				{
					Ousters* pOusters = dynamic_cast<Ousters*>(pPC);
					Assert( pOusters != NULL );

					OUSTERS_RECORD prev;
					pOusters->getOustersRecord( prev );

					pPC->addContributePoint(1);

//					pOusters->initAllStat();
					pOusters->sendModifyInfo( prev );
				}
			} catch (Throwable& t) {
				cout << t.toString().c_str() << endl;
				filelog("ContributePointException.log", "%s", t.toString().c_str());
				//throw;
			}
		}

	__END_CATCH	
}

void    Zone::SendNewWarInfo()
throw(Error)
{
	__BEGIN_TRY


		hash_map< ObjectID_t, Creature* > & creatures = m_pPCManager->getCreatures();
		hash_map< ObjectID_t, Creature* >::iterator itr = creatures.begin();

		for (; itr!=creatures.end(); itr++)
		{
			try {
				Creature* pCreature = itr->second;
				Player* pPlayer = pCreature->getPlayer();
				Assert(pPlayer != NULL);

				GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);

				PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
				Assert(pPC!=NULL);

////////////////////////////////////////////////////Race Info Start ///////////////////////////////////////////////////////////
				GCSendNewWarInfo gcSendNewWarInfo;

				uint slayerKillCount  = 0;
				uint vampireKillCount = 0;
				uint oustersKillCount = 0;

				uint slayerDeadCount  = 0;
				uint vampireDeadCount = 0;
				uint oustersDeadCount = 0;


				list<ItemType_t>     slayerBook;
				list<ItemType_t>     vampireBook;
				list<ItemType_t>     oustersBook;

				Statement* pStmt    = NULL;
				Result*    pResult  = NULL;
	
				BEGIN_DB
				{
					pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();
					pResult = pStmt->executeQuery("SELECT Race, SUM(KillCount), SUM(DeadCount) FROM NewWarLog GROUP BY Race");

					while (pResult->next())
					{
						uint race = pResult->getInt(1);
						uint KillCount  = pResult->getInt(2);
						uint DeadCount  = pResult->getInt(3);

						if ( race == 0 )
							{
								slayerKillCount = KillCount;
								slayerDeadCount = DeadCount;
							}
						else if ( race == 1 )
							{
								vampireKillCount = KillCount;
								vampireDeadCount = DeadCount;
							}
						else if ( race == 2 )
							{
								oustersKillCount = KillCount;
								oustersDeadCount = DeadCount;
							}
					}
		
					SAFE_DELETE(pStmt);
				}
				END_DB(pStmt)

				Statement* pStmt2 = NULL;
				Result* pResult2  = NULL;

				BEGIN_DB
				{
					pStmt2 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();

					pResult2 = pStmt2->executeQuery("SELECT ID, OwnerRace FROM ShrineInfo");

					while (pResult2->next())
					{
						uint id   		= pResult2->getInt(1);
						uint ownerRace	= pResult2->getInt(2);

						if ( ownerRace == 0 )
							{
								slayerBook.push_back(id);
							}
						else if ( ownerRace == 1 )
							{
								vampireBook.push_back(id);
							}
						else if ( ownerRace == 2 )
							{
								oustersBook.push_back(id);
							}
					}

					SAFE_DELETE( pStmt2 );
				}
				END_DB(pStmt2)

				int SlayerBookCount = slayerBook.size();
				int SlayerPoint = SlayerBookCount*500;

				int vampireBookCount = vampireBook.size();
				int vampirePoint = vampireBookCount*500;

				int oustersBookCount = oustersBook.size();
				int oustersPoint = oustersBookCount*500;

				RaceData* pGI = new RaceData();
				pGI->BookCount = SlayerBookCount;
				pGI->RaceBookType =  slayerBook;
				pGI->RaceKillCount = slayerKillCount;
				pGI->RaceDeadCount = slayerDeadCount;
				pGI->RacePoint = SlayerPoint;
				gcSendNewWarInfo.addRaceData(pGI);

				RaceData* pGII = new RaceData();
				pGII->BookCount = vampireBookCount;
				pGII->RaceBookType =  vampireBook;
				pGII->RaceKillCount = vampireKillCount;
				pGII->RaceDeadCount = vampireDeadCount;
				pGII->RacePoint = vampirePoint;
				gcSendNewWarInfo.addRaceData(pGII);

				RaceData* pGIII = new RaceData();
				pGIII->BookCount = oustersBookCount;
				pGIII->RaceBookType =  oustersBook;
				pGIII->RaceKillCount = oustersKillCount;
				pGIII->RaceDeadCount = oustersDeadCount;
				pGIII->RacePoint = oustersPoint;
				gcSendNewWarInfo.addRaceData(pGIII);
/////////////////////////////////////////////////////////////////////////Rank List Start/////////////////////////////////////////////////////////////////

				Statement* pStmt3 = NULL;
				Result* pResult3  = NULL;

				BEGIN_DB
				{
					pStmt3 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();

					pResult3 = pStmt3->executeQuery("SELECT Name,KillCount,DeadCount FROM NewWarLog WHERE Race = '0' ORDER BY KillCount DESC LIMIT 10");

					while (pResult3->next())
					{

						int Playerkillcount = pResult3->getInt(2);
						int Playerdeadcount = pResult3->getInt(3);
						int secPoint;
						if(Playerdeadcount >= Playerkillcount)
						{
							secPoint = 0;
						}
						else
						{
							secPoint = Playerkillcount - Playerdeadcount;
						}
	
						ScoreListSlayer* pScoreList = new ScoreListSlayer();

						pScoreList->RankName 	    = pResult3->getString(1);
						pScoreList->RankKillCount = Playerkillcount;
						pScoreList->RankDeadCount = Playerdeadcount;
						pScoreList->RankPoint     = secPoint*10;

						gcSendNewWarInfo.addScoreListSlayer(pScoreList);			
					}

					SAFE_DELETE( pStmt3 );
				}
				END_DB(pStmt3)

				Statement* pStmt4 = NULL;
				Result* pResult4  = NULL;

				BEGIN_DB
				{
					pStmt4 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();

					pResult4 = pStmt4->executeQuery("SELECT Name,KillCount,DeadCount  FROM NewWarLog WHERE Race = '1' ORDER BY KillCount DESC LIMIT 10");

					while (pResult4->next())
					{

						int Playerkillcount = pResult4->getInt(2);
						int Playerdeadcount = pResult4->getInt(3);
						int secPoint;
						if(Playerdeadcount >= Playerkillcount)
						{
							secPoint = 0;
						}
						else
						{
							secPoint = Playerkillcount - Playerdeadcount;
						}

						ScoreListVampire* pScoreListt = new ScoreListVampire();

						pScoreListt->RankName 	    = pResult4->getString(1);
						pScoreListt->RankKillCount = Playerkillcount;
						pScoreListt->RankDeadCount = Playerdeadcount;
						pScoreListt->RankPoint     = secPoint*10;

						gcSendNewWarInfo.addScoreListVampire(pScoreListt);			
					}

					SAFE_DELETE( pStmt4 );
				}
				END_DB(pStmt4)

				Statement* pStmt5 = NULL;
				Result* pResult5  = NULL;

				BEGIN_DB
				{
					pStmt5 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();

					pResult5 = pStmt5->executeQuery("SELECT Name,KillCount,DeadCount  FROM NewWarLog WHERE Race = '2' ORDER BY KillCount DESC LIMIT 10");

					while (pResult5->next())
					{


						int Playerkillcount = pResult5->getInt(2);
						int Playerdeadcount = pResult5->getInt(3);
						int secPoint;
						if(Playerdeadcount >= Playerkillcount)
						{
							secPoint = 0;
						}
						else
						{
							secPoint = Playerkillcount - Playerdeadcount;
						}

						ScoreListOusters* pScoreListtt = new ScoreListOusters();

						pScoreListtt->RankName 	    = pResult5->getString(1);
						pScoreListtt->RankKillCount = Playerkillcount;
						pScoreListtt->RankDeadCount = Playerdeadcount;
						pScoreListtt->RankPoint     = secPoint*10;

						gcSendNewWarInfo.addScoreListOusters(pScoreListtt);			
					}

					SAFE_DELETE( pStmt5 );
				}
				END_DB(pStmt5)
///////////////////////////////////////////////////Rank List End/////////////////////////////////////////////////

/////////////////////////////////////////////////////player start///////////////////////////////////////////////
				Statement* pStmt6 = NULL;
				Result* pResult6  = NULL;

				BEGIN_DB
				{
					pStmt6 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();

					pResult6 = pStmt6->executeQuery("SELECT KillCount,DeadCount FROM NewWarLog WHERE Name='%s'",
									pPC->getName().c_str());

					while (pResult6->next())
					{

							int Playerkillcount = pResult6->getInt(1);
							int Playerdeadcount = pResult6->getInt(2);
							int secPoint;
							if(Playerdeadcount >= Playerkillcount)
							{
								secPoint = 0;
							}
							else
							{
								secPoint = Playerkillcount - Playerdeadcount;
							}

							gcSendNewWarInfo.setPlayerKillCount(Playerkillcount);
							gcSendNewWarInfo.setPlayerDeadCount(Playerdeadcount);

						if(pPC->isSlayer())
						{
							gcSendNewWarInfo.setPlayerRacePoint( SlayerPoint );

							gcSendNewWarInfo.setPlayerKillPoint( secPoint*10 );

							gcSendNewWarInfo.setPlayerTotalPoint( SlayerPoint + secPoint*10 );

							Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);
							Assert( pSlayer != NULL );

							SLAYER_RECORD prev;
							pSlayer->getSlayerRecord( prev );

							pPC->addContributePoint(SlayerPoint + secPoint*10);

							pSlayer->sendModifyInfo(prev);
						}
						else if(pPC->isVampire())
						{
							gcSendNewWarInfo.setPlayerRacePoint( vampirePoint );
							gcSendNewWarInfo.setPlayerKillPoint( secPoint*10  );
							gcSendNewWarInfo.setPlayerTotalPoint( vampirePoint + secPoint*10 );	

							Vampire* pVampire = dynamic_cast<Vampire*>(pPC);
							Assert( pVampire != NULL );

							VAMPIRE_RECORD prev;
							pVampire->getVampireRecord( prev );

							pPC->addContributePoint(vampirePoint + secPoint*10);

							pVampire->sendModifyInfo( prev );

						}
						else if(pPC->isOusters())
						{
							gcSendNewWarInfo.setPlayerRacePoint( oustersPoint );
							gcSendNewWarInfo.setPlayerKillPoint( secPoint*10 );
							gcSendNewWarInfo.setPlayerTotalPoint( oustersPoint + secPoint*10 );

							Ousters* pOusters = dynamic_cast<Ousters*>(pPC);
							Assert( pOusters != NULL );

							OUSTERS_RECORD prev;
							pOusters->getOustersRecord( prev );

							pPC->addContributePoint(oustersPoint + secPoint*10);

							pOusters->sendModifyInfo( prev );
	
						}		
					}

					SAFE_DELETE( pStmt6 );
				}
				END_DB(pStmt6)

				pPlayer->sendPacket(&gcSendNewWarInfo);

			} catch (Throwable& t) {
				//cout << t.toString().c_str() << endl;
				//filelog("ContributePointException.log", "%s", t.toString().c_str());
				//throw;
			}
		}

	__END_CATCH	
}

void    Zone::giveLevelWarContributePoint()
throw(Error)
{
	__BEGIN_TRY


		hash_map< ObjectID_t, Creature* > & creatures = m_pPCManager->getCreatures();
		hash_map< ObjectID_t, Creature* >::iterator itr = creatures.begin();

		for (; itr!=creatures.end(); itr++)
		{
			try {
				Creature* pCreature = itr->second;
				Player* pPlayer = pCreature->getPlayer();
				Assert(pPlayer != NULL);

				GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);

				PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
				Assert(pPC!=NULL);

				float LevelWarWinPoint = m_pLevelWarManager->getSweeperWinPoint(pPC->getRace());
				int ContributePoint = 50.0 * ( 1.0 + LevelWarWinPoint / 5.0 ) * ( ( 1.0 + ( (float)pPC->getLevelWarCheckPoint() - 1.0) * 0.1 ) ) ;
				
				ContributePoint = getPercentValue(ContributePoint, g_pVariableManager->getVariable( CONTRIBUTE_POINT_BONUS ));
				
				if(pPC->isSlayer())
				{
					Slayer* pSlayer = dynamic_cast<Slayer*>(pPC);
					Assert( pSlayer != NULL );

					SLAYER_RECORD prev;
					pSlayer->getSlayerRecord( prev );

					pPC->addContributePoint(ContributePoint);

					//					pSlayer->initAllStat();
					pSlayer->sendModifyInfo(prev);
				}
				else if(pPC->isVampire())
				{
					Vampire* pVampire = dynamic_cast<Vampire*>(pPC);
					Assert( pVampire != NULL );

					VAMPIRE_RECORD prev;
					pVampire->getVampireRecord( prev );

					pPC->addContributePoint(ContributePoint);

					//					pVampire->initAllStat();
					pVampire->sendModifyInfo( prev );
				}
				else if(pPC->isOusters())
				{
					Ousters* pOusters = dynamic_cast<Ousters*>(pPC);
					Assert( pOusters != NULL );

					OUSTERS_RECORD prev;
					pOusters->getOustersRecord( prev );

					pPC->addContributePoint(ContributePoint);

					//					pOusters->initAllStat();
					pOusters->sendModifyInfo( prev );
				}

			} catch (Throwable& t) {
				cout << t.toString().c_str() << endl;
				filelog("ContributePointException.log", "%s", t.toString().c_str());
				//throw;
			}
		}

	__END_CATCH	
}

void    Zone::giveLevelWarReward()
throw(Error)
{
	__BEGIN_TRY


		hash_map< ObjectID_t, Creature* > & creatures = m_pPCManager->getCreatures();
		hash_map< ObjectID_t, Creature* >::iterator itr = creatures.begin();

		for (; itr!=creatures.end(); itr++)
		{
			try {
				Creature* pCreature = itr->second;
				Player* pPlayer = pCreature->getPlayer();
				Assert(pPlayer != NULL);

				GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);

				PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
				Assert(pPC!=NULL);

				VSDateTime dt = VSDateTime::currentDateTime();
				int secsLast = pPC->getLevelWarCheckDate().secsTo(dt);
				if(secsLast < 1200)
					continue;

				Inventory* pInventory = pPC->getInventory();

				Grade_t grade;
				ItemType_t createItemType;

				do
				{
					Item* pItem = NULL;
					// Â¡Ç¥žŠ ³ÖŸîÁØŽÙ.
					list<OptionType_t> nullList;
					if(pPC->isSlayer())
					{
						createItemType = 15 + (m_pLevelWarManager->getLevel() * 3);
					}
					else if(pPC->isVampire())
					{
						createItemType = 16 + (m_pLevelWarManager->getLevel() * 3);
					}
					else if(pPC->isOusters())
					{
						createItemType = 17 + (m_pLevelWarManager->getLevel() * 3);
					}

					pItem = g_pItemFactoryManager->createItem(Item::ITEM_CLASS_COMMON_QUEST_ITEM, createItemType, nullList);
					pItem->setGrade(grade);

					ItemInfo* pItemInfo = g_pItemInfoManager->getItemInfo(Item::ITEM_CLASS_COMMON_QUEST_ITEM, createItemType);
					// ÀÎº¥Åäž®ÀÇ °°Àº ŸÆÀÌÅÛÀÌ ÀÖŽÂÁö Ã£ŽÂŽÙ.
					_TPOINT pt;
					// ÀÎº¥Åäž®¿¡ ³ÖŸî ÁÙ ŸÆÀÌÅÛÀÇ °ø°£ÀÌ ÀÖŽÂÁö ÃŒÅ© ÇÑŽÙ.
					if( !pInventory->getEmptySlot( pItem, pt) )
					{
						char msg[128];
						sprintf(msg, g_pStringPool->c_str(STRID_NOT_ENOUGH_INVENTORY_SPACE_NOT_GET_ITEM), pItemInfo->getName().c_str()); 
						GCSystemMessage gcSystemMessage;
						gcSystemMessage.setMessage(msg);
						pPC->getPlayer()->sendPacket(&gcSystemMessage);
						break;
					}


					(getObjectRegistry()).registerObject(pItem);

					if( pInventory->addItem( pItem, pt ) )
					{
						pItem->create( pPC->getName(), STORAGE_INVENTORY, 0, pt.x, pt.y );
						filelog( "LevelWar.log", "%s°¡ %sžŠ ¹ÞŸÒœÀŽÏŽÙ.", pPC->getName().c_str(), pItemInfo->getName().c_str());

						remainTraceLog( pItem, "LevelWar", pPC->getName(), ITEM_LOG_CREATE, DETAIL_PICKUP );
						
						GCCreateItem gcCreateItem;
						makeGCCreateItem(&gcCreateItem, pItem, pt.x, pt.y);

						pPlayer->sendPacket( &gcCreateItem );
					}
					else
					{
						pInventory->deleteItem( pItem->getObjectID() );
						char msg[128];
						sprintf(msg, g_pStringPool->c_str(STRID_NOT_ENOUGH_INVENTORY_SPACE_NOT_GET_ITEM), pItemInfo->getName().c_str());
						GCSystemMessage gcSystemMessage;
						gcSystemMessage.setMessage(msg);
						pPC->getPlayer()->sendPacket(&gcSystemMessage);
						break;
					}

				}while(false);

			} catch (Throwable& t) {
				cout << t.toString().c_str() << endl;
				filelog("ContributePointException.log", "%s", t.toString().c_str());
				//throw;
			}
		}

	__END_CATCH	
}
#endif


void Zone::NotifyAttackCreature(Creature *pAttackerCreature, Creature *pDefenderCreature)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyAttackCreature(pAttackerCreature, pDefenderCreature);
	}
	else
	{
		OnAttackCreature(pAttackerCreature, pDefenderCreature);
	}	
}

void Zone::NotifyKillCreature(Creature *pAttackerCreature, Creature *pDeadCreature)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyKillCreature(pAttackerCreature, pDeadCreature);
	}
	else
	{
		OnKillCreature(pAttackerCreature, pDeadCreature);
	}
}
void Zone::NotifyPK(Creature *pAttackerCreature, Creature *pDeadCreature)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyPK(pAttackerCreature, pDeadCreature);
	}
	else
	{
		OnPK(pAttackerCreature, pDeadCreature);


		if ( isHolyLand())

			{
				if(g_pWarSystem->hasActiveRaceWar())
				  {
     					if(pAttackerCreature->isPC() && pDeadCreature->isPC() && pAttackerCreature !=NULL &&  pDeadCreature !=NULL )				
						{
							if(pAttackerCreature->getRace() != pDeadCreature->getRace())
								{
									PlayerCreature* killer = dynamic_cast<PlayerCreature*>(pAttackerCreature);
									Assert( killer != NULL );
									PlayerCreature* deader = dynamic_cast<PlayerCreature*>(pDeadCreature);
									Assert( deader != NULL );
									int num =0;

									Statement* pStmt = NULL;
									BEGIN_DB
									{
										pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
										Result* pResult = pStmt->executeQuery("SELECT Name,KillCount FROM NewWarLog WHERE Name = '%s'", killer->getName().c_str());

										if(pResult->next())

										{
											num = pResult->getInt(2);
											pStmt->executeQuery("UPDATE NewWarLog SET KillCount=KillCount+1 WHERE Name = '%s'", killer->getName().c_str());

											char race[15];
											if ( killer->isSlayer() )
											{
												sprintf( race, g_pStringPool->c_str( STRID_SLAYER ) );
											}
											else if ( killer->isVampire() )
											{
												sprintf( race, g_pStringPool->c_str( STRID_VAMPIRE ) );
											}
											else if ( killer->isOusters() )
											{
												sprintf( race, g_pStringPool->c_str( STRID_OUSTERS ) );
											}
											else
											{
												Assert(false);
											}		
	
											char msg[100];
											GCSystemMessage gcSystemMessage;
											switch (num)
											{
												case 10:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_10 ) ,
																race,
																killer->getName().c_str()
																);
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;		
												case 50:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_50 ) ,
														race,
														killer->getName().c_str()
														);
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 100:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_100 ) ,
														race,
														killer->getName().c_str()
														);
														//GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;

												case 200:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_200 ) ,
														race,
														killer->getName().c_str()
														);
														//GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 300:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_300 ) ,
														race,
														killer->getName().c_str()
														);
														//GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 400:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_400 ) ,
														race,
														killer->getName().c_str()
														);
														//GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 500:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_500 ) ,
														race,
														killer->getName().c_str()
														);
													//	GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 600:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_600 ) ,
														race,
														killer->getName().c_str()
														);
													//	GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 700:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_700 ) ,
														race,
														killer->getName().c_str()
														);
													//	GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 800:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_800 ) ,
														race,
														killer->getName().c_str()
														);
													//	GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 900:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_900 ) ,
														race,
														killer->getName().c_str()
														);
													//	GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
												case 1000:
														sprintf( msg , g_pStringPool->c_str( STRID_WAR_KILL_COUNT_1000 ) ,
														race,
														killer->getName().c_str()
														);
														//GCSystemMessage gcSystemMessage;
														gcSystemMessage.setType( SYSTEM_MESSAGE_EVENT );
														gcSystemMessage.setMessage( msg );
														broadcastPacket( &gcSystemMessage );
														break;
											}

										}
										else
										{
										pStmt->executeQuery("INSERT INTO NewWarLog (Name,Race, KillCount, DeadCount) VALUES ('%s',%d, 1, 0)",
													killer->getName().c_str(),
													(int)killer->getRace()
													);
										}
				
										SAFE_DELETE(pStmt);
									}
									END_DB(pStmt)


									Statement* pStmt2 = NULL;
									BEGIN_DB
									{
										pStmt2 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
										Result* pResult2 = pStmt2->executeQuery("SELECT Name FROM NewWarLog WHERE Name = '%s'", deader->getName().c_str());

										if(pResult2->next())

										{

											pStmt2->executeQuery("UPDATE NewWarLog SET DeadCount=DeadCount+1 WHERE Name = '%s'", deader->getName().c_str());

										}
										else
										{
											pStmt2->executeQuery("INSERT INTO NewWarLog (Name,Race, KillCount, DeadCount) VALUES ('%s',%d, 0, 1)",
													deader->getName().c_str(),
													(int)deader->getRace()
													);
										}
				
										SAFE_DELETE(pStmt2);
									}
									END_DB(pStmt2)
							
								}
						}
				}
			}
	}
}
bool Zone::NotifyBeforeEnterZone(Creature *pCreature)
{
	bool bResult;
	
	if ( isDynamicZone() )
	{
		bResult = getDynamicZone()->NotifyBeforeEnterZone(pCreature);
		
		{
			char strLog[256];
			sprintf(strLog, 
				"DynamicZone : before enter, ZoneID=%d, Creature=%s, EnterResult=%d",
				getZoneID(),
				pCreature->getName().c_str(),
				bResult
			);	
			filelog("CreateDynamicZone.log", strLog);
		}
		
		if ( bResult )
		{
			if (pCreature->isSlayer())
			{
				Slayer* pSlayer = dynamic_cast<Slayer*>(pCreature);
				
				if (pSlayer->hasRideMotorcycle())
				{
					pSlayer->getOffMotorcycle();

					GCGetOffMotorCycle _GCGetOffMotorCycle;
					_GCGetOffMotorCycle.setObjectID(pSlayer->getObjectID());
					
					broadcastPacket(pSlayer->getX(), pSlayer->getY(), &_GCGetOffMotorCycle);
				}
				
				SkillHandler* pSkillHandler = g_pSkillHandlerManager->getSkillHandler(SKILL_UN_TRANSFORM);
				if ( pSkillHandler != NULL )
				{
					pSkillHandler->execute(pSlayer, NULL, (CEffectID_t)0);
				}
			}
			else if (pCreature->isVampire())
			{
				Vampire* pVampire = dynamic_cast<Vampire*>(pCreature);
				
				SkillHandler* pSkillHandler = g_pSkillHandlerManager->getSkillHandler(SKILL_UN_TRANSFORM);
				if ( pSkillHandler != NULL )
				{
					pSkillHandler->execute(pVampire);
				}
			}
			else if (pCreature->isOusters())
			{
				Ousters* pOusters = dynamic_cast<Ousters*>(pCreature);
				
				SkillHandler* pSkillHandler = g_pSkillHandlerManager->getSkillHandler(SKILL_UN_TRANSFORM);
				if ( pSkillHandler != NULL )
				{
					pSkillHandler->execute(pOusters);
				}
			}
		}
	}
	else
	{
		bResult = OnBeforeEnterZone(pCreature);
	}
	
	return bResult;
}

void Zone::NotifyAfterEnterZone(Creature *pCreature)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyAfterEnterZone(pCreature);
		
		{
			char strLog[256];
			sprintf(strLog, 
				"DynamicZone : after enter, ZoneID=%d, Creature=%s",
				getZoneID(),
				pCreature->getName().c_str()
			);	
			filelog("CreateDynamicZone.log", strLog);
		}
	}
	else
	{
		OnAfterEnterZone(pCreature);

		if ( isHolyLand())

			{
				if(g_pWarSystem->hasActiveRaceWar())
				  {
					if(pCreature->isPC())
					{

						PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
						Assert( pPC != NULL );

						Statement* pStmt = NULL;

						BEGIN_DB
						{
							pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
							Result* pResult = pStmt->executeQuery("SELECT Name FROM NewWarLog WHERE Name = '%s'", pPC->getName().c_str());

							if( pResult->getRowCount() == 0)
							{

								pStmt->executeQuery("INSERT INTO NewWarLog (Name,Race, KillCount, DeadCount) VALUES ('%s',%d, 0, 0)",
											pPC->getName().c_str(),
											(int)pCreature->getRace()
											);

							}
				
							SAFE_DELETE(pStmt);
						}
						END_DB(pStmt)
					}
				}
			}
	}
}

void Zone::NotifyBeforeLeaveZone(Creature *pCreature)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyBeforeLeaveZone(pCreature);
		
		{
			char strLog[256];
			sprintf(strLog, 
				"DynamicZone : before leave, ZoneID=%d, Creature=%s",
				getZoneID(),
				pCreature->getName().c_str()
			);	
			filelog("CreateDynamicZone.log", strLog);
		}
	}
	else
	{
		OnBeforeLeaveZone(pCreature);
	}
}

void Zone::NotifyAfterLeaveZone(Creature *pCreature)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyAfterLeaveZone(pCreature);
		
		{
			char strLog[256];
			sprintf(strLog, 
				"DynamicZone : after leave, ZoneID=%d, Creature=%s",
				getZoneID(),
				pCreature->getName().c_str()
			);	
			filelog("CreateDynamicZone.log", strLog);
		}
	}
	else
	{
		OnAfterLeaveZone(pCreature);
	}
}

void Zone::NotifyAddMonster(Monster *pMonster)
{
	if ( isDynamicZone() )
	{
		getDynamicZone()->NotifyAddMonster(pMonster);
	}
	else
	{
		OnAddMonster(pMonster);
	}
}

bool Zone::NotifyResurrectCreature(Creature *pCreature, ZONE_COORD& zoneCoord)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyResurrectCreature(pCreature, zoneCoord);
	}
	else
	{
		return OnResurrectCreature(pCreature, zoneCoord);
	}
}

bool Zone::NotifySay(Creature *pCreature, string& strMesg)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifySay(pCreature, strMesg);
	}
	else
	{
		return OnSay(pCreature, strMesg);
	}
}

bool Zone::NotifyUseItemInGear(Creature *pCreature, ItemClass_t ItemClass, ItemType_t ItemType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseItemInGear(pCreature, ItemClass, ItemType);
	}
	else
	{
		return OnUseItemInGear(pCreature, ItemClass, ItemType);
	}	
}

bool Zone::NotifyUseItemInInventory(Creature *pCreature, ItemClass_t ItemClass, ItemType_t ItemType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseItemInInventory(pCreature, ItemClass, ItemType);
	}
	else
	{
		return OnUseItemInInventory(pCreature, ItemClass, ItemType);
	}	
}

bool Zone::NotifyUseItemInQuick(Creature *pCreature, ItemClass_t ItemClass, ItemType_t ItemType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseItemInQuick(pCreature, ItemClass, ItemType);
	}
	else
	{
		return OnUseItemInQuick(pCreature, ItemClass, ItemType);
	}	
}


bool Zone::NotifyUseInventorySkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseInventorySkill(pCreature, SkillType);
	}
	else
	{
		return OnUseInventorySkill(pCreature, SkillType);
	}	
}

bool Zone::NotifyUseObjectSkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseObjectSkill(pCreature, SkillType);
	}
	else
	{
		return OnUseObjectSkill(pCreature, SkillType);
	}
}

bool Zone::NotifyUseNamedSkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseNamedSkill(pCreature, SkillType);
	}
	else
	{
		return OnUseNamedSkill(pCreature, SkillType);
	}	
}

bool Zone::NotifyUseSelfSkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseSelfSkill(pCreature, SkillType);
	}
	else
	{
		return OnUseSelfSkill(pCreature, SkillType);
	}
}

bool Zone::NotifyUseTileSkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyUseTileSkill(pCreature, SkillType);
	}
	else
	{
		return OnUseTileSkill(pCreature, SkillType);
	}
}

bool Zone::NotifyBeforeUseMonsterSkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyBeforeUseMonsterSkill(pCreature, SkillType);
	}
	else
	{
		return OnBeforeUseMonsterSkill(pCreature, SkillType);
	}	
}

void Zone::NotifyAfterUseMonsterSkill(Creature *pCreature, SkillType_t SkillType)
{
	if ( isDynamicZone() )
	{
		return getDynamicZone()->NotifyAfterUseMonsterSkill(pCreature, SkillType);
	}
	else
	{
		return OnAfterUseMonsterSkill(pCreature, SkillType);
	}	
}

bool Zone::IsGiveExperience()
{
	if (isDynamicZone())
	{
		return m_pDynamicZone->IsGiveExperience();
	}
	
	return true;
}

void Zone::IncreaseEntranceCount()
{
	__ENTER_CRITICAL_SECTION(m_Mutex)
	
	++m_iEntranceCount;
	
	__LEAVE_CRITICAL_SECTION(m_Mutex)
}

void Zone::DecreaseEntranceCount() 
{ 
	__ENTER_CRITICAL_SECTION(m_Mutex)
	
	--m_iEntranceCount; 
	if ( m_iEntranceCount < 0 ) 
	{
		m_iEntranceCount = 0;
	}
	
	__LEAVE_CRITICAL_SECTION(m_Mutex)
		
}
int Zone::GetEntranceCount() 
{ 
	int iEntranceCount;
	
	__ENTER_CRITICAL_SECTION(m_Mutex)
	
	iEntranceCount = m_iEntranceCount;
	
	__LEAVE_CRITICAL_SECTION(m_Mutex)
	
	return iEntranceCount; 
}

void Zone::pushLogoutPC(Creature* pCreature)
	throw(Error)
{
	__BEGIN_TRY 

	Assert(pCreature != NULL);

	__ENTER_CRITICAL_SECTION(m_Mutex)
	
	TPCLogoutQueue::iterator iter;
	
	iter = m_PCLogoutQueue.find(pCreature->getName());
	if ( iter == m_PCLogoutQueue.end() )
	{
		m_PCLogoutQueue[pCreature->getName()] = pCreature;
	}
	
	__LEAVE_CRITICAL_SECTION(m_Mutex)

	__END_CATCH
}

void Zone::ProcessLogoutPC()
{
	if ( m_PCLogoutQueue.empty() )
	{
		return;
	}
	
	Creature *pLogoutCreature;
	TPCLogoutQueue::iterator iter;
	
	iter = m_PCLogoutQueue.begin();
	for( ; iter != m_PCLogoutQueue.end(); ++iter )
	{
		pLogoutCreature = iter->second;
		if ( pLogoutCreature == NULL )
		{
			continue;
		}

		PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pLogoutCreature);
		GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPC->getPlayer());
		Zone *pZone = pPC->getZone();
		ZoneInfo *pZoneInfo = g_pZoneInfoManager->getZoneInfo(pZone->getZoneID());
		
		filelog("Logout.log", "Name=%s ZoneID=%d ZoneName=%s", 
			pPC->getName().c_str(), 
			pZone->getZoneID(),
			pZoneInfo != NULL ? pZoneInfo->getFullName().c_str() : "(unknown)"
		);
		
		NotifyBeforeLeaveZone(pPC);
		
		pPC->OnLogOut();

		try
		{
			// Áž±×·ìÀÇ ZPM¿¡Œ­ ÇÃ·¹ÀÌŸîžŠ »èÁŠÇÑŽÙ.
			getZoneGroup()->getZonePlayerManager()->deletePlayer(pGamePlayer->getSocket()->getSOCKET());
			// CoreÀÇ ±žÁ¶žŠ ¹Ù²ÙžéŒ­ Ÿ²·¹µå·Î ºÎÅÍ µ¶ž³ÀûÀž·Î ÇàÇÏ±â À§ÇÏ¿© µÚ¿¡ ÇÑ²š¹ø¿¡ Ã³ž®ÇÏ±â À§ÇØŒ­
			// OutList·Î ³ÖŽÂŽÙ.
			getZoneGroup()->getZonePlayerManager()->pushOutPlayer(pGamePlayer);
		}
		catch (Throwable & t)
		{
			filelog("ZoneBug.txt", "%s : %s", "Zone::ProcessLogoutPC()", t.toString().c_str());
			cerr << t.toString() << endl;
		}
		
		NotifyAfterLeaveZone(pPC);
		
		pGamePlayer->setPlayerStatus(GPS_AFTER_SENDING_GL_INCOMING_CONNECTION);

	}
	
	m_PCLogoutQueue.clear();
	
}
