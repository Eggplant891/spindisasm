/* Spinball bonus-stage StartMessage ($F65A2): shows a bonus-stage OSD message. */
#include "SPIN.H"

extern short partsMoving;              /* $FF547C */
extern short lastMessage;             /* $FFEE7A */
extern void OSD_ClearMessageQueue(void);
extern void QueueMessage(long, long, long, long, long, char *);
extern char aArrggg___[], aSonicJammin[], aPumpItUp[], aJackpot[], aSlamminShot[], aWayCoolMove[], aHipHopBounce[], aInYourFace[], aHedgehogWild[], aSlamminItDown[], aWeakMove[], aYouLose[], aWeakShot[], aHogWild[], aGrandSlam[], aSadMoveHedgeho[], aShakeIt[], aTilt[], aReady[], aGo[], aHaHaHa[], aTooBadHog[], aSonicVictory[], aGoSonic[], aExtraBall_0[], aRoboSmile[], aBustTeeth[], aTheMarch[], aOpenIt[], aTrappedAlive[], aFreeThem[], aCluckerSDefens[], aNailTheCrab[], aAlmost[], aFreedom[], aHeadache[], aRobotnikDethro[], aNailed[], aScoreMove[], aFaced[], aHogPower[], aPaused[], aBlank[], aBonusStage[], aBonus[], aMultiBallStage[], aBall1[], aBall2[], aBall3[], aRisingJackpot[];

void StartMessage(short n){
  if(n == 12 && partsMoving) return;
  if(lastMessage == 18) return;
  lastMessage = n;
  OSD_ClearMessageQueue();
  StartSound(122);
  switch(n){
    case 1:
      QueueMessage(2, 0, 4, 120, 6, aArrggg___);
      break;
    case 2:
      QueueMessage(4, 2, 0, 120, 1, aSonicJammin);
      break;
    case 3:
      QueueMessage(1, 0, 4, 120, 3, aPumpItUp);
      break;
    case 4:
      QueueMessage(7, 2, 3, 120, 4, aJackpot);
      break;
    case 5:
      QueueMessage(5, 1, 0, 120, 6, aSlamminShot);
      break;
    case 6:
      QueueMessage(3, 0, 0, 120, 2, aWayCoolMove);
      break;
    case 7:
      QueueMessage(7, 1, 6, 120, 6, aHipHopBounce);
      break;
    case 8:
      QueueMessage(5, 0, 6, 120, 4, aInYourFace);
      break;
    case 9:
      QueueMessage(3, 2, 0, 120, 2, aHedgehogWild);
      break;
    case 10:
      QueueMessage(6, 2, 6, 120, 3, aSlamminItDown);
      break;
    case 11:
      QueueMessage(4, 1, 4, 120, 3, aWeakMove);
      break;
    case 12:
      QueueMessage(2, 1, 4, 60, 5, aYouLose);
      break;
    case 13:
      QueueMessage(1, 2, 5, 120, 6, aWeakShot);
      break;
    case 14:
      QueueMessage(3, 1, 4, 120, 5, aHogWild);
      break;
    case 15:
      QueueMessage(7, 2, 0, 120, 6, aGrandSlam);
      break;
    case 16:
      QueueMessage(3, 1, 3, 120, 4, aSadMoveHedgeho);
      break;
    case 17:
      QueueMessage(1, 1, 4, 120, 5, aShakeIt);
      break;
    case 18:
      QueueMessage(2, 1, 4, 12000, 6, aTilt);
      break;
    case 19:
      QueueMessage(4, 0, 0, 80, 1, aReady);
      break;
    case 20:
      QueueMessage(2, 0, 0, 30, 1, aGo);
      break;
    case 21:
      QueueMessage(3, 1, 5, 120, 6, aHaHaHa);
      break;
    case 22:
      QueueMessage(1, 1, 5, 120, 6, aTooBadHog);
      break;
    case 23:
      QueueMessage(4, 0, 5, 120, 6, aSonicVictory);
      break;
    case 24:
      QueueMessage(7, 2, 0, 120, 6, aGoSonic);
      break;
    case 25:
      QueueMessage(3, 1, 3, 120, 4, aExtraBall_0);
      break;
    case 26:
      QueueMessage(3, 4, 0, 120, 4, aRoboSmile);
      break;
    case 27:
      QueueMessage(1, 4, 0, 120, 4, aBustTeeth);
      break;
    case 28:
      QueueMessage(3, 4, 0, 120, 4, aTheMarch);
      break;
    case 29:
      QueueMessage(3, 4, 0, 120, 6, aOpenIt);
      break;
    case 30:
      QueueMessage(3, 4, 0, 120, 4, aTrappedAlive);
      break;
    case 31:
      QueueMessage(2, 4, 0, 120, 6, aFreeThem);
      break;
    case 32:
      QueueMessage(3, 4, 0, 120, 4, aCluckerSDefens);
      break;
    case 33:
      QueueMessage(3, 4, 0, 120, 4, aNailTheCrab);
      break;
    case 34:
      QueueMessage(3, 4, 0, 120, 0, aAlmost);
      break;
    case 35:
      QueueMessage(6, 1, 0, 120, 6, aFreedom);
      break;
    case 36:
      QueueMessage(2, 1, 0, 120, 6, aHeadache);
      break;
    case 37:
      QueueMessage(1, 1, 0, 120, 6, aRobotnikDethro);
      break;
    case 39:
      QueueMessage(3, 0, 0, 120, 1, aNailed);
      break;
    case 40:
      QueueMessage(7, 1, 6, 120, 6, aScoreMove);
      break;
    case 41:
      QueueMessage(5, 0, 6, 120, 4, aFaced);
      break;
    case 42:
      QueueMessage(3, 2, 0, 120, 1, aHogPower);
      break;
    case 43:
      QueueMessage(4, 0, 0, 120, 0, aPaused);
      break;
    case 44:
      QueueMessage(4, 0, 0, 10, 0, aBlank);
      break;
    case 45:
      QueueMessage(5, 0, 0, 60, 0, aBonusStage);
      break;
    case 46:
      QueueMessage(5, 0, 0, 60, 0, aBonus);
      break;
    case 47:
      QueueMessage(5, 0, 0, 60, 0, aMultiBallStage);
      break;
    case 48:
      QueueMessage(6, 0, 0, 60, 0, aBall1);
      break;
    case 49:
      QueueMessage(6, 0, 0, 60, 0, aBall2);
      break;
    case 50:
      QueueMessage(6, 0, 0, 60, 0, aBall3);
      break;
    case 51:
      QueueMessage(4, 1, 4, 120, 6, aRisingJackpot);
      break;
  }
}
