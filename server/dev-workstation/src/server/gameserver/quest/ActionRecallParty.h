#ifndef __ACTION_RECALL_PARTY_H__
#define __ACTION_RECALL_PARTY_H__

#include "Types.h"
#include "Exception.h"
#include "Action.h"
#include "ActionFactory.h"

//////////////////////////////////////////////////////////////////////////////
// class ActionRecallParty
//////////////////////////////////////////////////////////////////////////////

class ActionRecallParty : public Action 
{
public:
	virtual ActionType_t getActionType() const throw() { return ACTION_RECALL_PARTY; }
	virtual void read(PropertyBuffer & propertyBuffer) throw(Error);
	virtual void execute(Creature* pCreature1, Creature* pCreature2 = NULL) throw(Error);
	virtual string toString() const throw();

};


//////////////////////////////////////////////////////////////////////////////
// class ActionRecallPartyFactory;
//////////////////////////////////////////////////////////////////////////////

class ActionRecallPartyFactory : public ActionFactory 
{
public:
	virtual ActionType_t getActionType() const throw() { return Action::ACTION_RECALL_PARTY; }
	virtual string getActionName() const throw() { return "RecallParty"; }
	virtual Action* createAction() const throw() { return new ActionRecallParty(); }

};


#endif
