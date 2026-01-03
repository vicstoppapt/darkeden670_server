//////////////////////////////////////////////////////////////////////////////
// Filename    : CGBuyStoreItemHandler.cpp
// Written By  : ±èŒº¹Î
// Description : 
//////////////////////////////////////////////////////////////////////////////

#include "CGBuyTmallGoods.h"

#ifdef __GAME_SERVER__
	#include "GamePlayer.h"
	#include "Assert.h"
	#include "Store.h"
	#include "Inventory.h"
	#include "ItemUtil.h"
	#include "Zone.h"
	#include "PlayerCreature.h"
	#include "CreatureUtil.h"
	#include "PacketUtil.h"
	#include "DB.h"
	#include "VariableManager.h"
	#include "ContractOfBloodUtil.h"
	#include "item/SubInventory.h"
	#include "Gpackets/GCMyStoreInfo.h"
	#include "Gpackets/GCRemoveStoreItem.h"
	#include "Gpackets/GCShopSellOK.h"
	#include "Gpackets/GCModifyInformation.h"
	#include "Gpackets/GCCreateItem.h"
	#include "Gpackets/GCSystemMessage.h"
	#include "Gpackets/GCNoticeEvent.h"
	#include <cstdio>

	#include "DBExecuteManager.h"
	#include <sstream>

	#include "StringPool.h"
	#include "Properties.h"
#endif

void CGBuyTmallGoodsHandler::execute (CGBuyTmallGoods* pPacket , Player* pPlayer)
	 throw (ProtocolException , Error)
{
	__BEGIN_TRY __BEGIN_DEBUG_EX

#ifdef __GAME_SERVER__
	
	Assert(pPacket != NULL);
	Assert(pPlayer != NULL);

	GamePlayer* pGamePlayer = dynamic_cast<GamePlayer*>(pPlayer);
	Assert(pGamePlayer != NULL);

	PlayerCreature* pPC = dynamic_cast<PlayerCreature*>(pGamePlayer->getCreature());
	Assert( pPC != NULL );

	GCSystemMessage errorMsg;
	GCNoticeEvent errorNotice;

	Gold_t Cash ;
	Gold_t Point ;
	int Kind;
	int num =1;
/////////////////////////////////////////////////begin DB//////////////////////////////////////////////////////////////////////////
	Statement* pStmt    = NULL;
	Result*    pResult  = NULL;
	
	BEGIN_DB
	{
		pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();
		pResult = pStmt->executeQuery("SELECT Cash,Point,Kind FROM TmallListInfo WHERE GoodsID = '%d'",
		(int)pPacket->getGoodsID()
		);
		while (pResult->next()) 
		{
			int i = 0;

			Cash =  pResult->getInt(++i);
			Point = pResult->getInt(++i);
			Kind = pResult->getInt(++i);
		}
		
		SAFE_DELETE(pStmt);
	}
	END_DB(pStmt)
//////////////////////////////////////////////////////////////end db/////////////////////////////////////////////////////////////////////////////
	if (Kind == (int)pPacket->getKind())

	{
		if (Kind <5)
		{
			pPC->loadDianJuan();
				if ( pPC->getDianJuan() < Cash )
				{
					errorNotice.setCode(NOTICE_EVENT_NO_ENOUGH_DIANJUAN);
					pGamePlayer->sendPacket( &errorNotice );

					GCModifyInformation gcMI;
					gcMI.addLongData( MODIFY_DIANJUAN, pPC->getDianJuan() );
					pGamePlayer->sendPacket( &gcMI );

					return;
				}

					pPC->decreaseDianJuanEx( Cash );

					Statement* pStmt = NULL;
					Statement* pStmt2 = NULL;
					Statement* pStmt3 = NULL;
					Statement* pStmt4 = NULL;
		
					BEGIN_DB
					{
						pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt->executeQuery("INSERT IGNORE INTO GoodsListObject VALUES ('%s', '', %d, '%s', '%s', %d, %d, 'NOT', now())",
							"TMALLBUYDianJuan",
							g_pConfig->getPropertyInt("WorldID"),
							pGamePlayer->getID().c_str(),
							pPC->getName().c_str(),
							pPacket->getGoodsID(),
							num
						);					
						SAFE_DELETE(pStmt);
					}
	
					END_DB(pStmt)
		
					BEGIN_DB
					{
						pStmt2 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt2->executeQuery("UPDATE TmallListInfo set TotalNum=TotalNum+1 where GoodsID ='%d'",pPacket->getGoodsID() );
						SAFE_DELETE(pStmt2);
					}
	
					END_DB(pStmt2)

					BEGIN_DB
					{
						pStmt3 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt3->executeQuery("UPDATE TmallListInfo set TotalCash=TotalCash+%d where GoodsID ='%d'",Cash,pPacket->getGoodsID() );
						SAFE_DELETE(pStmt3);
					}
	
					END_DB(pStmt3)

					BEGIN_DB
					{
						pStmt4 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt4->executeQuery("INSERT IGNORE INTO TmallListInfolog VALUES ('',%d, '%s', '%s', %d, %d,'','', '%s','CashBuy', now())",
							pPacket->getGoodsID(),
							pGamePlayer->getID().c_str(),
							pPC->getName().c_str(),
							pPC->getDianJuan(),
							Cash,
							pPC->getPlayer()->getSocket()->getHost().c_str()
						);					
						SAFE_DELETE(pStmt4);
					}
	
					END_DB(pStmt4)

					errorNotice.setCode(NOTICE_EVENT_TMALL_BUY_OKY);
					pGamePlayer->sendPacket( &errorNotice );

					pPC->loadGoods();
					pPC->registerGoodsInventory( pPC->getZone()->getObjectRegistry() );

					GCModifyInformation gcMI;
					gcMI.addLongData( MODIFY_DIANJUAN, pPC->getDianJuan() );
					pGamePlayer->sendPacket( &gcMI );
		 }
		else if(Kind == 5)
			{
				pPC->loadJiFen();

				if ( pPC->getJiFen() < Point )

				{
					errorNotice.setCode(NOTICE_EVENT_NO_ENOUGH_JIFEN);
					pGamePlayer->sendPacket( &errorNotice );

					GCModifyInformation gcMI;
					gcMI.addLongData( MODIFY_JIFEN, pPC->getJiFen() );
					pGamePlayer->sendPacket( &gcMI );

					return;
				}

					pPC->decreaseJiFenEx( Point );

					Statement* pStmt = NULL;
					Statement* pStmt2 = NULL;
					Statement* pStmt3 = NULL;
					Statement* pStmt4 = NULL;
		
					BEGIN_DB
					{
						pStmt = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt->executeQuery("INSERT IGNORE INTO GoodsListObject VALUES ('%s', '', %d, '%s', '%s', %d, %d, 'NOT', now())",
							"TMALLBUYJiFen",
							g_pConfig->getPropertyInt("WorldID"),
							pGamePlayer->getID().c_str(),
							pPC->getName().c_str(),
							pPacket->getGoodsID(),
							num
						);					
						SAFE_DELETE(pStmt);
					}
	
					END_DB(pStmt)

					BEGIN_DB
					{
						pStmt2 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt2->executeQuery("UPDATE TmallListInfo set TotalNum=TotalNum+1 where GoodsID ='%d'",pPacket->getGoodsID() );
						SAFE_DELETE(pStmt2);
					}
	
					END_DB(pStmt2)

					BEGIN_DB
					{
						pStmt3 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt3->executeQuery("UPDATE TmallListInfo set TotalPoint=TotalPoint+%d where GoodsID ='%d'",Point,pPacket->getGoodsID() );
						SAFE_DELETE(pStmt3);
					}
	
					END_DB(pStmt3)

					BEGIN_DB
					{
						pStmt4 = g_pDatabaseManager->getDistConnection("PLAYER_DB")->createStatement();		
		
						pStmt4->executeQuery("INSERT IGNORE INTO TmallListInfolog VALUES ('',%d, '%s', '%s', '', '', %d, %d, '%s','PointBuy', now())",
							pPacket->getGoodsID(),
							pGamePlayer->getID().c_str(),
							pPC->getName().c_str(),
							pPC->getJiFen(),
							Point,
							pPC->getPlayer()->getSocket()->getHost().c_str()
						);					
						SAFE_DELETE(pStmt4);
					}
	
					END_DB(pStmt4)

					errorNotice.setCode(NOTICE_EVENT_TMALL_BUY_OKY);
					pGamePlayer->sendPacket( &errorNotice );

					pPC->loadGoods();
					pPC->registerGoodsInventory( pPC->getZone()->getObjectRegistry() );

					GCModifyInformation gcMI;
					gcMI.addLongData( MODIFY_JIFEN, pPC->getJiFen() );
					pGamePlayer->sendPacket( &gcMI );
			}
	 }

#endif

	__END_DEBUG_EX __END_CATCH
}


