                feature_default REGION_EU_DATA

aExtraBall:     string_def '** EXTRA BALL **'
aLaunchingExtra:string_def 'LAUNCHING EXTRA BALL'
aSwitchLoops:   string_def '* SWITCH LOOPS *'
aPressureLoops: string_def '* PRESSURE LOOPS *'
aPistonLights:  string_def '* PISTON LIGHTS *'
aChimneyRamps:  string_def '* CHIMNEY RAMPS *'
aWormLoops:     string_def '* WORM LOOPS *'
aCoolLoops:     string_def '* COOL LOOPS *'
aPowerChambers: string_def '* POWER CHAMBERS *'
aRumblingLoops: string_def '* RUMBLING LOOPS *'
aTimeBonus:     string_def 'TIME BONUS'
aRingsBonus:    string_def 'RINGS BONUS'
aJackpotBonus:  string_def '* JACKPOT BONUS *'
aBallBonus:     string_def '* BALL BONUS *'
aP1Total:       string_def 'P1 TOTAL   '
aGamePaused:    string_def 'GAME PAUSED'
aJackpotRising: string_def 'JACKPOT RISING'
aLetSGo:        string_def 'LET',$27,'S GO!'

aWelcomeBack:   dc.b 'WELCOME BACK!'
                dcb.b   1,0                    ; align 4
aCongratulation:string_def '* CONGRATULATIONS *'

aLevelCompleted:string_def '* LEVEL COMPLETED *'
aMissionAccompl:string_def 'MISSION ACCOMPLISHED'
aTooBaaad:      string_def '() TOO BAAAD ()'
aGameOver:      string_def '() GAME OVER ()'
aYoMoveIt:      string_def 'YO, MOVE IT!'
aHeyAnybodyHome:string_def 'HEY, ANYBODY HOME?'

aEmeraldPower:  string_def '** EMERALD POWER **'

a500000:        string_def '500,000'
aAllEmeraldsCol:string_def 'ALL EMERALDS COLLECTED'

aSorryYouNeedDM:string_def 'SORRY, YOU NEED %d MORE EMERALD%s...'

s_suffix_plural_2:      dc.b $53 ; S
                dcb.b   1,0                    ; align 4
s_suffix_no_plural_2:   dc.b 0, $FF

; ---------------------------------------------
; TOXIC CAVES
; ---------------------------------------------

aCorkPoppingUp_:string_def 'CORK POPPING UP...'
aGoSewers___:   string_def 'GO SEWERS...'
aWastingTime?:  string_def 'WASTING TIME?'
aDrainingSlime: string_def '* DRAINING SLIME *'
aGetTheEmerald: string_def 'GET THE EMERALD!'
aSafetyLidsOpen:string_def 'SAFETY LIDS OPEN'
aWayToGoSonic:  string_def 'WAY TO GO, SONIC!'
aLoopDeForce:   string_def 'LOOP DE FORCE'
aSewerWarp___:  string_def 'SEWER WARP...'
aExcellent:     string_def 'EXCELLENT!'
aWatchOut:      string_def 'WATCH OUT!!!'
aOoops___:      string_def 'OOOPS...'
aSewerTime:     string_def 'SEWER TIME!!!'
aHitTheTargets: string_def 'HIT THE TARGETS!'
aWormBagged:    string_def 'WORM BAGGED'
aTargetDown:    string_def 'TARGET DOWN!'
aBridgeIsUp:    string_def 'BRIDGE IS UP'
aSwitchLoopBonu:string_def 'SWITCH LOOP BONUS'
aEntranceClear: string_def 'ENTRANCE CLEAR'
aWormLoop:      string_def '() WORM LOOP ()'
aBarrelBustin:  string_def 'BARREL BUSTIN',$27
aCleanupComplet:string_def 'CLEANUP COMPLETE'
aHowAboutARide?:string_def 'HOW ABOUT A RIDE?'
aWrongMove___:  string_def 'WRONG MOVE...'
aCluckAlert:    string_def 'CLUCK ALERT!'
aRockNRoll:     string_def '* ROCK N',$27,' ROLL *'
aRadicalDamage: string_def 'RADICAL DAMAGE!!!'
aGoingAnywhere?:string_def 'GOING ANYWHERE?'
aAaaaaAaaAaAAA_:string_def 'AAAAA AAA AA A A  A...'
aMoveIt:        string_def 'MOVE IT!'
aHangOnSonic:   string_def 'HANG ON, SONIC!'
aDetour100000:  string_def 'DETOUR 100,000'
aRoughRide?:    string_def 'ROUGH RIDE?'
aHeyCutItOut:   string_def 'HEY, CUT IT OUT!'
aJumpUp___:     string_def 'JUMP UP...'
aTheButtons:    string_def 'THE BUTTONS!!!'
aGreatEscape:   string_def '* GREAT ESCAPE *'
aLaunchingUp:   string_def 'LAUNCHING UP'
aArghhH:        string_def '() ARGHH H ()'
aKeepItUp:      string_def 'KEEP IT UP!!!'
aBonus200000:   string_def '* BONUS 200,000 *'
aMovingUp___:   string_def 'MOVING UP...'
aOops___Oops___:string_def 'OOPS... OOPS... OOPS...'
aQuickJumpInsid:string_def 'QUICK, JUMP INSIDE!'
aRaisingRailBri:string_def 'RAISING RAIL BRIDGE...'
aGoForTheCart:  string_def 'GO FOR THE CART!'
aPullSwitchFirs:string_def 'PULL SWITCH FIRST!'
aTailDestroyed: string_def 'TAIL DESTROYED'
aFinishScorpius:string_def 'FINISH SCORPIUS!!!'
aDestroyScorpiu:string_def 'DESTROY SCORPIUS!!!'

; ---------------------------------------------
; LAVA POWERHOUSE
; ---------------------------------------------

aGotcha:        string_def 'GOTCHA!'
aTeleporting___:string_def 'TELEPORTING...'
aClosingDrainPl:string_def 'CLOSING DRAIN PLUGS!'
aPlugsAreClosed:string_def 'PLUGS ARE CLOSED'
aFerronAlarm:   string_def 'FERRON ALARM!'
aLuckyAgain?:   string_def 'LUCKY AGAIN?'
aBogusMan___:   string_def 'BOGUS, MAN...'
aPressureBonus: string_def '* PRESSURE BONUS *'
aCoolingDownBon:string_def '** COOLING DOWN BONUS **'
aSteamArena:    string_def '() STEAM ARENA ()'
aClucksAreComin:string_def 'CLUCKS ARE COMING!'
aBustingDoor___:string_def 'BUSTING DOOR...'
aGoingDown?:    string_def '() GOING DOWN? ()'
aDestroyTheEvil:string_def 'DESTROY THE EVIL ROBOILER!'
aGettingScared?:string_def 'GETTING SCARED?'
aGoingDown?_0:  string_def '() GOING DOWN? ()'
aOhNoooOO___:   string_def 'OH, NOOO O O...'
aGotHim:        string_def 'GOT HIM!'
aRightOnSonic:  string_def 'RIGHT ON, SONIC!'
aTotalAction:   string_def '** TOTAL ACTION **'
aLightAllGatesF:string_def 'LIGHT ALL GATES FOR EXTRA MULTIPLIER'
aCoolLoop:      string_def '** COOL LOOP **'
aYeaah:         string_def 'YEAAH!!'
aJumpToDropDown:string_def 'JUMP TO DROP DOWN'
aJumpInsideRobo:string_def 'JUMP INSIDE ROBOILER!'
aHitItAgain___: string_def 'HIT IT AGAIN...'
a500000_0:      string_def '500,000'
aEmeraldShaft:  string_def '* EMERALD SHAFT *'
aLetSBoogie___: string_def 'LET',$27,'S BOOGIE...'
aRoboheadDown:  string_def 'ROBOHEAD DOWN!'
aBustSFirst___: string_def 'BUST %s FIRST...'
aDoor:          string_def 'DOOR'
aCork:          string_def 'CORK'
aDoorOpen:      string_def 'DOOR OPEN!'

; ---------------------------------------------
; THE MACHINE
; ---------------------------------------------

aEnteringLiftSh:string_def 'ENTERING LIFT SHAFT'
aFindOtherGems: string_def 'FIND OTHER GEMS!'
aPowerChamberDx:string_def 'POWER CHAMBER %dX'
aSWheelStopped: string_def '* %s WHEEL STOPPED *'
aSpinningSWheel:string_def 'SPINNING %s WHEEL...'
aShortCircuit:  string_def '!!! SHORT CIRCUIT !!!'
aSDrainPlugOn:  string_def '%s DRAIN PLUG ON'
aRadicalShootin:string_def 'RADICAL SHOOTIN',$27
aRightOnTarget: string_def 'RIGHT ON TARGET!'
aPlugBusted:    string_def 'PLUG BUSTED!'
aRapidTransport:string_def 'RAPID TRANSPORT...'
aSorryGoingNowh:string_def 'SORRY, GOING NOWHERE'
aFindHiddenEmer:string_def 'FIND HIDDEN EMERALD'
aTotalMega_looo:string_def 'TOTAL MEGA_LOOO OO O P...'
aBigMistake:    string_def '() BIG MISTAKE ()'
aUltraCoolSlide:string_def '* ULTRA COOL SLIDE *'
aBusterBusted:  string_def 'BUSTER BUSTED!'
aDoTheFlipperCa:string_def 'DO THE FLIPPER CATCH!'
aPistonLightsDx:string_def 'PISTON LIGHTS %dX'
aBadMoveBro___: string_def 'BAD MOVE, BRO...'
aFlipperUp:     string_def 'FLIPPER UP!'
aCellOpen:      string_def '* CELL OPEN *'
aEmeraldRelease:string_def 'EMERALD RELEASED'
aAllCellsOpen:  string_def 'ALL CELLS OPEN'
a500000_1:      string_def '** 500,000 **'
aUnlocking___:  string_def 'UNLOCKING...'
aDestroyTheVeg_:string_def 'DESTROY THE VEG_O MACHINE!!!'
aSurgeActivated:string_def 'SURGE ACTIVATED'
aCMonLetSDoIt:  string_def 'C',$27,'MON, LET',$27,'S DO IT!'
aNeverGiveUp:   string_def 'NEVER GIVE UP!'
aPlatformStoppe:string_def 'PLATFORM STOPPED'
aPlatformStarte:string_def 'PLATFORM STARTED'
aLoopOfDeceptio:string_def 'LOOP OF DECEPTION'
aWrongWay?:     string_def 'WRONG WAY?'
aAnimalPrison:  string_def '() ANIMAL PRISON ()'
aYeaahSonic:    string_def 'YEAAH, SONIC!'
aGoingDoooOOWN_:string_def 'GOING DOOO O O W N...'
aSmashing:      string_def 'SMASHING!!!'
aBothTubesBuste:string_def 'BOTH TUBES BUSTED... ALL ANIMALS FREE!!!'
aNowShootInside:string_def 'NOW, SHOOT INSIDE!'
aInfluxTubeDest:string_def 'INFLUX TUBE DESTROYED...'
aGetTheOtherOne:string_def 'GET THE OTHER ONE!'
aBustTubesFirst:string_def 'BUST TUBES FIRST!'
aYeahYeahYeah:  string_def 'YEAH! YEAH! YEAH!'
aOverheating:   string_def '! OVERHEATING !'

; ---------------------------------------------
; SHOWDOWN
; ---------------------------------------------

aChimney3x:     string_def 'CHIMNEY 3X'
                if REGION_EU_DATA
aChimneyRamp:
                dc.b    $2A,$2A,$20,$43,$48,$49,$4D,$4E,$45,$59,$20,$52,$41,$4D,$50,$20
                dc.b    $2A,$2A,$00,$FF
aDxMultiplier_0:
                dc.b    $2A,$2A,$20,$25,$64,$58,$20,$4D,$55,$4C,$54,$49,$50,$4C,$49,$45
                dc.b    $52,$20,$2A,$2A,$00,$FF
aLightAllGate_0:
                dc.b    $4C,$49,$47,$48,$54,$20,$41,$4C,$4C,$20,$47,$41,$54,$45,$53,$20
                dc.b    $46,$4F,$52,$20,$45,$58,$54,$52,$41,$20,$4D,$55,$4C,$54,$49,$50
                dc.b    $4C,$49,$45,$52,$00,$FF
aHitOtherTarget:
                dc.b    $48,$49,$54,$20,$4F,$54,$48,$45,$52,$20,$54,$41,$52,$47,$45,$54
                dc.b    $53,$00
aReadyToFry?:
                dc.b    $28,$29,$20,$52,$45,$41,$44,$59,$20,$54,$4F,$20,$46,$52,$59,$3F
                dc.b    $20,$28,$29,$00
                else
aChimneyRamp:   string_def '** CHIMNEY RAMP **'
aDxMultiplier_0:string_def '** %dX MULTIPLIER **'
aLightAllGate_0:string_def 'LIGHT ALL GATES FOR EXTRA MULTIPIER'
aHitOtherTarget:string_def 'HIT OTHER TARGETS'
aReadyToFry?:   string_def '() READY TO FRY? ()'
                endc

aEruptionBonus: string_def '!! ERUPTION BONUS !!'
aRumblingLoop4x:string_def 'RUMBLING LOOP 4X'
aRumblingLoop:  string_def '** RUMBLING LOOP **'
aDashAway:      string_def 'DASH AWAY!'
aKeepGoing___:  string_def '  KEEP GOING...'
aAlreadyLitMan_:string_def 'ALREADY LIT, MAN...'
aAirSurfingDude:string_def 'AIR SURFING, DUDE!'
aBalloonMania:  string_def '* BALLOON MANIA *'
aPartyTime:     string_def '* PARTY TIME *'
aDemolition:    string_def '*()* DEMOLITION'
aRockNRoll_0:   string_def '* ROCK N',$27,' ROLL *'
aEruptionTimerD:string_def 'ERUPTION TIMER: %d'
aRockIt:        string_def 'ROCK IT !!'
aNailedIt:      string_def 'NAILED IT !'
aSRockWillShoot:string_def '%s ROCK WILL SHOOT'
aTargetsReset:  string_def 'TARGETS RESET'
aGetDMore:      string_def 'GET %d MORE!'
unk_BEEBC:      dc.b $20
                dcb.b   1,0                    ; align 2
aBlockDestroyed:string_def 'BLOCK DESTROYED !'
aHitTriggerAgai:string_def 'HIT TRIGGER AGAIN'
aRampOpen:      string_def 'RAMP OPEN !!'
aTrigger:       string_def 'TRIGGER '
aRobotnikBonusX:string_def 'ROBOTNIK BONUS X %d'
aGotHim_0:      string_def 'GOT HIM !!'
aEerrr___click: string_def 'EERRR...CLICK !'
asc_BEF2A:      string_def '!! * () * !!'
asc_BEF38:      string_def '()()()()()()()()()()'
aRobotnikSShip: string_def ' ()ROBOTNIK',$27,'S SHIP()'
aBustBlocksFirs:string_def 'BUST BLOCKS FIRST!'
aSmellMySocks:  string_def 'SMELL MY SOCKS !!'
aIGotYou:       string_def 'I GOT YOU !!'
aNotMuchTime:   string_def 'NOT MUCH TIME !!'
aRobotnikIsGett:string_def '() ROBOTNIK IS GETTING AWAY...'
aGoGetHim:      string_def 'GO GET HIM !!'
aStrike3YerOut: string_def 'STRIKE 3 YER OUT !'
aStrike1:       string_def 'STRIKE 1 !'
aStrike2:       string_def 'STRIKE 2 !'
aOuch:          string_def 'OUCH !'
aDX100kD:       string_def '%d X 100K =  %d'
aDMoreToGo:     string_def '%d MORE TO GO !'
aTotalRobotnikB:string_def '() TOTAL ROBOTNIK BONUS ADDED...'
aGoodbyeRobotni:string_def 'GOODBYE ROBOTNIK !'

; ---------------------------------------------
; LEVEL NAMES
; ---------------------------------------------

aToxicCaves:    string_def '* TOXIC CAVES *'
aLavaPowerhouse:string_def '* LAVA POWERHOUSE *'
aTheMachine:    string_def '* THE MACHINE *'
aShowdown:      string_def '* SHOWDOWN *'

; ---------------------------------------------
; COMMON STRINGS
; ---------------------------------------------

s_player_start_format_string:  string_def 'PLAYER %d START'

s_you_need_x_emeralds:string_def 'YOU NEED %d EMERALD%s... GOOD LUCK!'

s_suffix_plural:       dc.b 'S',0
s_suffix_no_plural:    dc.w $FF

aAllRingsCollec:string_def 'ALL RINGS COLLECTED'
aFindTheBonusGa:string_def 'FIND THE BONUS GATES!'
aEnteringMultiB:string_def '* ENTERING MULTI BALL *'
aCountdown___D: string_def 'COUNTDOWN... %d'
aChainUnstable: string_def '!!! CHAIN UNSTABLE !!!'
aQuickGetOff___:string_def 'QUICK, GET OFF...'
aWhoaThatWasClo:string_def 'WHOA! THAT WAS CLOSE, DUDE...'
aHipHop:        string_def '* HIP * HOP *'

; ---------------------------------------------
; BONUS STAGES
; ---------------------------------------------

aArrggg___:     string_def '  ARRGGG. . .                     '
aSonicJammin:   string_def '     SONIC          JAMMIN',$27,'    '
aPumpItUp:      string_def '  PUMP IT UP                     '
aJackpot:       string_def '   JACKPOT                       '
aSlamminShot:   string_def '   SLAMMIN',$27,'         SHOT      '
aWayCoolMove:   string_def '  WAY COOL         MOVE      '
aHipHopBounce:  string_def '    HIP HOP        BOUNCE    '
aInYourFace:    string_def '    IN YOUR          FACE      '
aHedgehogWild:  string_def '  HEDGEHOG        WILD       '
aSlamminItDown: string_def '   SLAMMIN',$27,'       IT DOWN    '
aWeakMove:      string_def '  WEAK MOVE                     '
aYouLose:       string_def '  YOU LOSE                       '
aWeakShot:      string_def '  WEAK SHOT                     '
aHogWild:       string_def '   HOG WILD                       '
aGrandSlam:     string_def 'GRAND SLAM                     '
aSadMoveHedgeho:string_def '  SAD MOVE,    HEDGEHOG  '
aShakeIt:       string_def '   SHAKE IT                       '
aTilt:          string_def '       TILT                          '
aReady?:        string_def '    READY?                        '
aGo:            string_def '       GO!                            '
aHaHaHa:        string_def '   HA HA HA                       '
aTooBadHog:     string_def 'TOO BAD HOG                    '
aSonicVictory:  string_def '     SONIC         VICTORY    '
aGoSonic:       string_def '   GO SONIC                       '
aExtraBall_0:   string_def ' EXTRA BALL                    '
aRoboSmile:     string_def ' ROBO SMILE                     '
aBustTeeth:     string_def 'BUST TEETH                     '
aTheMarch:      string_def ' THE MARCH                      '
aOpenIt:        string_def 'OPEN IT                    '
aTrappedAlive:  string_def '   TRAPPED         ALIVE     '
aFreeThem:      string_def ' FREE THEM                      '
aCluckerSDefens:string_def ' CLUCKER',$27,'S     DEFENSE   '
aNailTheCrab:   string_def '   NAIL THE         CRAB      '
aAlmost:        string_def 'ALMOST                    '
aFreedom:       string_def 'FREEDOM!                    '
aHeadache:      string_def 'HEADACHE!                    '
aRobotnikDethro:string_def '  ROBOTNIK    DETHRONED '
aNailed:        string_def 'NAILED!                    '
aScoreMove:     string_def 'SCORE MOVE                     '
aFaced:         string_def 'FACED!!!                    '
aHogPower:      string_def 'HOG POWER                    '
aPaused:        string_def 'PAUSED                    '
unk_BF6C6:      dc.b $20
                dc.b $20
                dc.b $20, 0
aBonusStage:    string_def '     BONUS          STAGE     '
aBonus:         string_def 'BONUS                    '
aMultiBallStage:string_def ' MULTI BALL      STAGE     '
aBall1:         string_def 'BALL 1                    '
aBall2:         string_def 'BALL 2                    '
aBall3:         string_def 'BALL 3                    '
aRisingJackpot: string_def '  RISING        JACKPOT'

; ---------------------------------------------
; OPTIONS MENU
; ---------------------------------------------

aMode1Pl:       string_def '  MODE      1 PL       '
aMode2Pl:       string_def '  MODE      2 PL       '
aMode3Pl:       string_def '  MODE      3 PL       '
aMode4Pl:       string_def '  MODE      4 PL       '
aSpeedNormal:   string_def '  SPEED    NORMAL  '
aSpeedFast:     string_def '  SPEED    FAST      '
aMusicOn:       string_def '  MUSIC     ON          '
aMusicOff:      string_def '  MUSIC     OFF        '
aFlipperA_left: string_def '  FLIPPER A_LEFT  '
aB_right:       string_def '                B_RIGHT'
aC_all:         string_def '                C_ALL    '
aFlipperA_left_0:string_def '  FLIPPER A_LEFT  '
aB_all:         string_def '                B_ALL    '
aC_right:       string_def '                C_RIGHT'
aFlipperA_all:  string_def '  FLIPPER A_ALL    '
aB_left:        string_def '                B_LEFT  '
aC_right_0:     dc.b       '                C_RIGHT',0
aNullString_0:  dc.w $FF

; ---------------------------------------------
; CREDITS
; ---------------------------------------------

aTheEnd:        string_def 'THE END'
aDevelopment:   string_def 'DEVELOPMENT'
aStaff:         string_def 'STAFF'
aGameConcept:   string_def 'GAME CONCEPT'
aPeterMorawiec: string_def 'PETER MORAWIEC'
aProgramming:   string_def '* PROGRAMMING *'
aDennisKoble:   string_def 'DENNIS KOBLE'
aLeeActor:      string_def 'LEE ACTOR'
aKenRose:       string_def 'KEN ROSE'
aSteveWoita:    string_def 'STEVE WOITA'
aJasonPlumb:    string_def 'JASON PLUMB'
aEarlStratton:  string_def 'EARL STRATTON'
aDaveSanner:    string_def 'DAVE SANNER'
aScottChandler: string_def 'SCOTT CHANDLER'
aGameDesign:    string_def 'GAME DESIGN'
aHoytNg:        string_def 'HOYT NG'
aArt:           string_def 'ART'
aKatsuhikoSato: string_def 'KATSUHIKO SATO'
aTomPayne:      string_def 'TOM PAYNE'
aCraigStitt:    string_def 'CRAIG STITT'
aBrendaRoss:    string_def 'BRENDA ROSS'
aKurtPeterson:  string_def 'KURT PETERSON'
aMusicAnd:      string_def 'MUSIC AND'
aSoundEffects:  string_def 'SOUND EFFECTS'
aHowardDrossin: string_def 'HOWARD DROSSIN'
aOuiMultimedia: string_def 'OUI MULTIMEDIA'
aTesters:       string_def 'TESTERS'
aJoeCain:       string_def 'JOE CAIN'
aWesleyGittens: string_def 'WESLEY GITTENS'
aRickGreer:     string_def 'RICK GREER'
aKirkRogers:    string_def 'KIRK ROGERS'
aKimberlyRogers:string_def 'KIMBERLY ROGERS'
aDanielDunn:    string_def 'DANIEL DUNN'
aDavidForster:  string_def 'DAVID FORSTER'
aSimonLu:       string_def 'SIMON LU'
aSteveBourdet:  string_def 'STEVE BOURDET'
aCaseyGrimm:    string_def 'CASEY GRIMM'
aJasonKuo:      string_def 'JASON KUO'
aMikeBench:     string_def 'MIKE BENCH'
aBillPerson:    string_def 'BILL PERSON'
aDermotLyons:   string_def 'DERMOT LYONS'
aManagement:    string_def 'MANAGEMENT'
aYutakaSugano:  string_def 'YUTAKA SUGANO'
aProducer:      string_def 'PRODUCER'
aJohnDuggan:    string_def 'JOHN DUGGAN'
aArtDirector:   string_def 'ART DIRECTOR'
aAnd:           string_def 'AND'
aRogerHector:   string_def 'ROGER HECTOR'
aDirectorOf:    string_def 'DIRECTOR OF'
aSegaTechnical: string_def 'SEGA TECHNICAL'
aInstitute:     string_def 'INSTITUTE'
aMarketing:     string_def 'MARKETING'
aDianeFornasier:string_def 'DIANE FORNASIER'
aFranceTantiado:string_def 'FRANCE TANTIADO'
aTomAbramson:   string_def 'TOM ABRAMSON'
aBrianCoburn:   string_def 'BRIAN COBURN'
aBarryBlum:     string_def 'BARRY BLUM'
unk_BFBD8:      dc.b $20
                string_def '     '
