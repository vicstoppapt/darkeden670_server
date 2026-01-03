#include "EffectGivePoint.h"
#include "PlayerCreature.h"
#include "Player.h"
#include "DB.h"
#include "Gpackets/GCRemoveEffect.h"

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
EffectGivePoint::EffectGivePoint(Creature* pCreature)
throw(Error)
{
	__BEGIN_TRY 

		setTarget(pCreature);

	__END_CATCH
}
void EffectGivePoint::affect()
	throw(Error)
{
	__BEGIN_TRY

	Creature* pCreature = dynamic_cast<Creature*>(m_pTarget);
	affect( pCreature );

	__END_CATCH
}
//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
void EffectGivePoint::affect(Creature* pCreature)
throw(Error)
{
	__BEGIN_TRY 
	setNextTime(6000);
	PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pCreature);
	Assert( pPC != NULL );
	int level = pPC->getAdvancementClassLevel();

	if (level > 50 && level < 101)
	{
		pPC->increaseJiFenEx(1);
	}
	if (level > 100 && level < 151)
	{
		pPC->increaseJiFenEx(2);
	}
	if (level > 150 && level < 501)
	{
		pPC->increaseJiFenEx(3);
	}

	__END_CATCH
}


//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
void EffectGivePoint::unaffect(Creature* pFromCreature)
throw(Error)
{
	__BEGIN_TRY 

		Assert(pFromCreature != NULL);

	PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pFromCreature);
	Assert( pPC != NULL );

	Player* pPlayer = pPC->getPlayer();
	Assert( pPlayer != NULL );

	pPC->removeFlag( getEffectClass() );

	GCRemoveEffect gcRemoveEffect;
	gcRemoveEffect.setObjectID( pPC->getObjectID() );
	gcRemoveEffect.addEffectList( getEffectClass() );

	pPlayer->sendPacket( &gcRemoveEffect );

	destroy( pPC->getPlayer()->getID() );

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
void EffectGivePoint::unaffect()
throw(Error)
{
	__BEGIN_TRY

		Creature* pCreature = dynamic_cast<Creature *>(m_pTarget);
	unaffect(pCreature);

	__END_CATCH
}

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
string EffectGivePoint::toString()
const throw()
{
	__BEGIN_TRY

		StringStream msg;

	msg << "EffectGivePoint("
		<< "ObjectID:" << getObjectID()
		<< ")";

	return msg.toString();

	__END_CATCH

}

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
void EffectGivePointLoader::load(Creature* pCreature) 
throw(Error)
{
	__BEGIN_TRY
	__END_CATCH
}

EffectGivePointLoader* g_pEffectGivePointLoader = NULL;

