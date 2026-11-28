/* Spinball bonus-stage flipper state machines ($FA248). */
#include "SPIN.H"

extern short rightFlipperButton;    /* $FFAB74 */
extern short leftFlipperButton;     /* $FF7846 */
extern char FlipperFrame0[], FlipperFrame1[], FlipperFrame2[], FlipperFrame3[], FlipperFrame4[], FlipperFrame5[];

void FlipperStateMachine(void){
  if(rightFlipperButton && !rightFlipperCounter)
    rightFlipperCounter = 1;
  switch(rightFlipperCounter){
    case 1:
      StartSound(GEMS_AUDIO_SFX_FLIPPER_TRIGGER);
    case 13:
      things[ballCount + 5].dl->frame = FlipperFrame1;
      rightFlipperCounter++;
      rightFlipperPhase = 1;
      break;
    case 2:
    case 12:
      things[ballCount + 5].dl->frame = FlipperFrame2;
      rightFlipperCounter++;
      rightFlipperPhase = 2;
      break;
    case 3:
    case 11:
      things[ballCount + 5].dl->frame = FlipperFrame3;
      rightFlipperCounter++;
      rightFlipperPhase = 3;
      break;
    case 4:
    case 10:
      things[ballCount + 5].dl->frame = FlipperFrame4;
      rightFlipperCounter++;
      rightFlipperPhase = 4;
      break;
    case 5:
      things[ballCount + 5].dl->frame = FlipperFrame5;
      rightFlipperCounter++;
      rightFlipperPhase = 5;
      break;
    case 6:
      rightFlipperCounter++;
      rightFlipperPhase = 6;
      break;
    case 7:
    case 8:
      rightFlipperCounter++;
      break;
    case 9:
      if(powerOff || !rightFlipperButton)
        rightFlipperCounter++;
      break;
    case 14:
      things[ballCount + 5].dl->frame = FlipperFrame0;
      rightFlipperCounter = 0;
      rightFlipperPhase = 0;
      break;
  }
  rightFlipperButton = 0;

  if(leftFlipperButton && !leftFlipperCounter)
    leftFlipperCounter = 1;
  switch(leftFlipperCounter){
    case 1:
      StartSound(GEMS_AUDIO_SFX_FLIPPER_TRIGGER);
    case 13:
      things[ballCount + 4].dl->frame = FlipperFrame1;
      leftFlipperCounter++;
      leftFlipperPhase = 1;
      break;
    case 2:
    case 12:
      things[ballCount + 4].dl->frame = FlipperFrame2;
      leftFlipperCounter++;
      leftFlipperPhase = 2;
      break;
    case 3:
    case 11:
      things[ballCount + 4].dl->frame = FlipperFrame3;
      leftFlipperCounter++;
      leftFlipperPhase = 3;
      break;
    case 4:
    case 10:
      things[ballCount + 4].dl->frame = FlipperFrame4;
      leftFlipperCounter++;
      leftFlipperPhase = 4;
      break;
    case 5:
      things[ballCount + 4].dl->frame = FlipperFrame5;
      leftFlipperCounter++;
      leftFlipperPhase = 5;
      break;
    case 6:
      leftFlipperCounter++;
      leftFlipperPhase = 6;
      break;
    case 7:
    case 8:
      leftFlipperCounter++;
      break;
    case 9:
      if(!leftFlipperButton)
        leftFlipperCounter++;
      break;
    case 14:
      things[ballCount + 4].dl->frame = FlipperFrame0;
      leftFlipperCounter = 0;
      leftFlipperPhase = 0;
      break;
  }
  leftFlipperButton = 0;
}
