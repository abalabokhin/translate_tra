// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : FAMIL3.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FAMIL3~

IF ~  !IsGabber(FamiliarSummoner)
~ THEN BEGIN 0 // from:
  SAY #35280 /* ~The small creature looks at you with suspicion, and after a moment's inspection, it turns and gives you full view of its rear while it strolls to <FAMILIAR_SUMMONER>.~ */
  IF ~~ THEN DO ~MoveToObject(FamiliarSummoner)
~ EXIT
END

IF ~  IsGabber(FamiliarSummoner)
~ THEN BEGIN 1 // from:
  SAY #35281 /* ~The familiar sighs, its nose twitching slightly with curiosity as it looks up with dark eyes. "What is it now, <MANWOMAN>? I am hungry. I wish to be petted and fed."~ */
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_LAWFUL)
~ THEN REPLY #35308 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 2
  IF ~~ THEN REPLY #35309 /* ~*pet the familiar*~ */ GOTO 3
  IF ~~ THEN REPLY #35310 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35311 /* ~How are you? Everything okay down there?~ */ GOTO 13
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
~ THEN REPLY #35312 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 21
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_CHAOTIC)
~ THEN REPLY #35313 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 22
  IF ~~ THEN REPLY #35314 /* ~Give me anything you have pickpocketed, will you?~ */ GOTO 23
  IF ~~ THEN REPLY #35315 /* ~Perhaps later. Let's just keep going.~ */ GOTO 20
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #35282 /* ~The familiar eyes your pack, and then reluctantly crawls inside. "Very well. It is better that you carry me. Do not bump me around so much this time."~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMFER",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #35283 /* ~"Aahhhh..." The familiar half-closes its eyes with contentment, a pleased smile creeping across its face. "Yes, this is good. Food would also be nice."~ */
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_LAWFUL)
~ THEN REPLY #35316 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 2
  IF ~~ THEN REPLY #35317 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35318 /* ~How are you? Everything okay down there?~ */ GOTO 13
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
~ THEN REPLY #35319 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 21
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_CHAOTIC)
~ THEN REPLY #35320 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 22
  IF ~~ THEN REPLY #35321 /* ~Give me anything you have pickpocketed, will you?~ */ GOTO 27
  IF ~~ THEN REPLY #35322 /* ~Let's just keep going, then.~ */ GOTO 20
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.1
  SAY #35284 /* ~The animal looks at you, fairly close to bewildered. "Me? I suppose I have thoughts that it would amuse me to share, but would you even regard them, <MANWOMAN>?"~ */
  IF ~  Global("AR2000_visited","GLOBAL",0)
Global("Chapter","GLOBAL",0)
~ THEN GOTO 5
  IF ~  Global("AR2000_visited","GLOBAL",1)
Global("Chapter","GLOBAL",0)
~ THEN GOTO 6
  IF ~  Global("AR2100_visited","GLOBAL",1)
Global("Chapter","GLOBAL",1)
~ THEN GOTO 7
  IF ~  Global("Chapter","GLOBAL",2)
~ THEN GOTO 8
  IF ~  Global("Chapter","GLOBAL",3)
~ THEN GOTO 9
  IF ~  GlobalGT("Chapter","GLOBAL",3)
~ THEN GOTO 10
  IF ~  GlobalGT("Chapter","GLOBAL",3)
OR(6)
PartyHasItem("Marketh")
PartyHasItem("Krilag")
PartyHasItem("Maiden")
PartyHasItem("Malavon")
PartyHasItem("Joril")
PartyHasItem("Perdiem")
~ THEN GOTO 11
  IF ~  GlobalGT("Chapter","GLOBAL",3)
Global("ALL_KEYS","GLOBAL",6)
~ THEN GOTO 12
  IF ~  GlobalGT("Hjollder_Quest","GLOBAL",2)
!Global("HOW_COMPLETED","GLOBAL",1)
!Global("Exp_Pause","GLOBAL",1)
~ THEN GOTO 30
  IF ~  GlobalGT("Master_Quest","GLOBAL",0)
GlobalLT("Master_Quest","GLOBAL",7)
~ THEN GOTO 31
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #35285 /* ~The familiar pauses for a moment as it ponders. "There might be something to eat if we join the caravan."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #35286 /* ~Looking about at the surroundings, the familiar turns back with a shrug. "I would say let us be off to the next town, <MANWOMAN>. Surely food is more plentiful there."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #35287 /* ~The little animal thinks to itself for a few moments and then saunters away, presenting its tail and bum to you. Apparently, it has tired of thinking.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,5)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3
  SAY #35288 /* ~It looks intently at its surroundings before turning back to you. "The Eye has a secret, and we should uncover it. That is my advice."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.4
  SAY #35289 /* ~It thinks for a long moment and then seems to drift off, yawning widely. It stares, blinking several times. "Feed me, and then pet me some more. That is my advice."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.5
  SAY #35290 /* ~"There is much to explore here, <MANWOMAN>. But don't forget to feed and pet me."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.6
  SAY #35291 /* ~It thinks for a long moment and then stares, blinking several times. "These badges are important. My advice is to find more of them."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.7
  SAY #35292 /* ~As it thinks, its eyes glow red with uncharacteristic ferocity. "There is only one solution, <MANWOMAN>. For you to survive, this evil must die. That is how it must be."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.3 3.2
  SAY #35293 /* ~It looks up with dark eyes, seemingly content to just be near you. It sighs and looks away briefly. "We are connected, you and I. If you are well, so am I."~ */
  IF ~  HPPercentLT(Myself,100)
!HPPercentLT(Myself,50)
~ THEN GOTO 14
  IF ~  HPPercentLT(Myself,50)
~ THEN GOTO 15
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,1)
~ THEN GOTO 16
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,2)
~ THEN GOTO 17
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,3)
~ THEN GOTO 18
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,4)
~ THEN GOTO 19
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #35294 /* ~"But I myself have a few insignificant injuries. I am strengthened because you are stronger than I. If you could treat my wounds, it would please me."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #35295 /* ~"But I myself am hurt very badly. I bleed, <MANWOMAN>. I may survive, or I may not... we shall see."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.2
  SAY #35296 /* ~"But since you ask, I am possessed of a craving for food. Procure some for me, and I shall allow you to pet me for a while longer."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.3
  SAY #35297 /* ~"But I think you are a good enough traveling companion. I am pleased with the progress we make. Perhaps I shall remain with you for some time to come; we shall see."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.4
  SAY #35298 /* ~The small animal seems to ponder saying something else, but eventually its attention drifts and it finds something more interesting than you elsewhere. Walking away, it presents its tail and bum to you.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,10)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 13.5
  SAY #35299 /* ~"But all is well enough, <MANWOMAN>. Why? Are you not well? You will not sicken and die on me, <MANWOMAN>, would you? If you did, it would sadden me, for a while."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 1.7 3.6
  SAY #35300 /* ~The familiar sighs and turns its eyes disinterestedly to the path before you. "I would prefer to choose our path myself, but you'll no doubt want to be stubborn."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.4 3.3
  SAY #35301 /* ~The familiar eyes your pack for a moment, and then reluctantly crawls inside. "Very well. It is better that you carry me. Do not bump me around so much this time, however."~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMRAB",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 1.5 3.4
  SAY #35302 /* ~The familiar eyes your pack for a moment, and then reluctantly crawls inside. "Very well. It is better that you carry me. Do not bump me around so much this time, however."~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMCAT",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 1.6
  SAY #35303 /* ~The familiar eyes you suspiciously. "But when I take things, they belong to me."~ */
  IF ~~ THEN REPLY #35323 /* ~Never mind that. Hand it over.~ */ GOTO 24
  IF ~~ THEN REPLY #35324 /* ~Pretty please? I'll feed you and pet you...~ */ GOTO 25
  IF ~~ THEN REPLY #35325 /* ~Oh, never mind, then.~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #35304 /* ~The small animal rolls its eyes and sighs petulantly. "Fine. But you are very cruel to me, you know."~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #35305 /* ~The small animal twitches its tail, pondering. "Well... perhaps. But I would not put it past you not to keep your word. *sigh* Oh, very well. It amuses me when you beg."~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #35306 /* ~"As it should be. I earned it, after all."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 3.5
  SAY #35307 /* ~"*sigh* Very well. Although next time, don't expect such cooperation just from a few seconds of petting."~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #40193 /* ~It looks about for several moments, watching its surroundings carefully. It finally turns back, almost startled. "What? Advice? Ah... no. No advice."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #40194 /* ~It looks about balefully, its ears folding back against its head in fear. "This... is a place where I am food. I do not like this place. We should go elsewhere."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 4.8
  SAY #40193 /* ~It looks about for several moments, watching its surroundings carefully. It finally turns back, almost startled. "What? Advice? Ah... no. No advice."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 4.9
  SAY #40194 /* ~It looks about balefully, its ears folding back against its head in fear. "This... is a place where I am food. I do not like this place. We should go elsewhere."~ */
  IF ~~ THEN EXIT
END
