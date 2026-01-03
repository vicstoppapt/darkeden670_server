//////////////////////////////////////////////////////////////////////////////
// Filename    : ConditionTalkedBy.cpp
// Written By  : 
// Description :
//////////////////////////////////////////////////////////////////////////////

#include "ConditionTalkedBy.h"

void ConditionTalkedBy::read(PropertyBuffer & propertyBuffer) throw(Error) 
{ 
    __BEGIN_TRY

	try 
	{
		// Read Script Type
		m_ScriptType = propertyBuffer.getPropertyInt("ScriptType");
	} 
	catch (NoSuchElementException & nsee)
	{
		m_ScriptType = 0;
	}
	
    __END_CATCH	
}

bool ConditionTalkedBy::isSatisfied(Creature* pNPC, Creature* pPC, void* pParam) const throw() 
{ 
	int ScriptType;
	ScriptType = (int)pParam;
	
	return pNPC != NULL && 
		pNPC->isNPC() && 
		pPC != NULL && 
		pPC->isPC() && 
		m_ScriptType == 0 ? true : m_ScriptType == ScriptType; 
}
	
