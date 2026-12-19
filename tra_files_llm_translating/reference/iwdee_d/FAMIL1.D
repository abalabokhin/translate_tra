// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : FAMIL1.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FAMIL1~

IF ~  !IsGabber(FamiliarSummoner)
~ THEN BEGIN 0 // from:
  SAY #35184 /* ~The small dragon-like creature purrs quizzically with wide eyes. Nervously, it backs away towards <FAMILIAR_SUMMONER>. Obviously, it doesn't want to talk to you.~ */
  IF ~~ THEN DO ~MoveToObject(FamiliarSummoner)
~ EXIT
END

IF ~  IsGabber(FamiliarSummoner)
~ THEN BEGIN 1 // from:
  SAY #35185 /* ~The small dragon-like creature flutters its wings happily, looking at you with almost kaleidoscopic eyes. "You wish something?" It awaits your attention, tail flicking.~ */
  IF ~  !InventoryFull(FamiliarSummoner)
OR(2)
Alignment(FamiliarSummoner,MASK_LAWFUL)
Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
~ THEN REPLY #35206 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 2
  IF ~~ THEN REPLY #35207 /* ~*pet and play with it*~ */ GOTO 3
  IF ~~ THEN REPLY #35208 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35209 /* ~How are you? Everything okay down there?~ */ GOTO 13
  IF ~~ THEN REPLY #35210 /* ~No, it's all right. Let's just keep going.~ */ GOTO 20
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_CHAOTIC)
~ THEN REPLY #35211 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 21
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #35186 /* ~Its eyes brighten, and it practically leaps into your arms, ready to be stowed amongst your belongings, where it can sleep and occasionally poke its head out.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMPSD",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #35187 /* ~The dragon coos with delight, its multicolored eyes whirling as you pat its warm, leathery hide. "You are very kind to me, my <LADYLORD>," it purrs.~ */
  IF ~  !InventoryFull(FamiliarSummoner)
OR(2)
Alignment(FamiliarSummoner,MASK_LAWFUL)
Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
~ THEN REPLY #35212 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 2
  IF ~~ THEN REPLY #35213 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35214 /* ~How are you? Everything okay down there?~ */ GOTO 13
  IF ~~ THEN REPLY #35215 /* ~Let's just keep going, then.~ */ GOTO 20
  IF ~  !InventoryFull(FamiliarSummoner)
Alignment(FamiliarSummoner,MASK_CHAOTIC)
~ THEN REPLY #35216 /* ~Come here. I want to pick you up and put you in my pack, where it's a bit safer.~ */ GOTO 21
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.1
  SAY #35188 /* ~The familiar cranes its neck back and looks up at you with a slightly bewildered expression. "You wish to ask *me* for advice, my <LADYLORD>?"~ */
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
~ THEN GOTO 24
  IF ~  GlobalGT("Master_Quest","GLOBAL",0)
GlobalLT("Master_Quest","GLOBAL",7)
~ THEN GOTO 25
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #35189 /* ~The little dragon chuckles to itself musically. "If you seek adventure, my <LADYLORD>, join the caravan."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #35190 /* ~It looks around for a moment, its eyes dimming with fear as its tail curls up under its belly. "We need aid, my <LADYLORD>. We must press on."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #35191 /* ~The little dragon chuckles to itself musically. "We should help the Great Druid, my <LADYLORD>. He seeks the same answers."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3
  SAY #35192 /* ~It ponders for a long moment, flicking its tail absently, before turning back again. "Strange things are afoot in the Eye. We should investigate, my <LADYLORD>."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.4
  SAY #35193 /* ~It thinks for a moment and then its eyes brighten dramatically. "I do not know, my <LADYLORD>. Perhaps the skeletal mage can help."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.5
  SAY #35194 /* ~It ponders for a long moment, flicking its tail absently, before turning back again. "There is so much to investigate, my <LADYLORD>. I do not know where to start."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.6
  SAY #35195 /* ~The dragon looks about quizzically before turning its multifaceted eyes back upon you. "These badges seem important, my <LADYLORD>. Perhaps there are more."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.7
  SAY #35196 /* ~It growls menacingly, but not at you. It flicks its tail wickedly several times. "We know the source of evil, my <LADYLORD>. Now we must end it."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.3 3.2
  SAY #35197 /* ~The dragon flicks its tail with pleasure and gazes up at you with colorful eyes. "So long as you are well, my <LADYLORD>, then I am well."~ */
  IF ~  HPPercentLT(Myself,100)
!HPPercentLT(Myself,50)
~ THEN GOTO 15
  IF ~  HPPercentLT(Myself,50)
~ THEN GOTO 16
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,1)
~ THEN GOTO 14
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

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #35198 /* ~"But since you are asking, I could use a snack. Perhaps a nice gopher. Or some pie... ooooh, yes, I *like* pie!"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #35199 /* ~"I... I am a little hurt, though, my <LADYLORD>. The cuts sting, and I am bleeding. It... it is not pleasant."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #35200 /* ~"I... I am hurt badly, my <LADYLORD>. I don't want to die, my <LADYLORD>. I want to stay with you." The dragon whimpers a little and curls its tail around your leg.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.3
  SAY #35201 /* ~"I do like traveling with you. Very much, my <LADYLORD>. Do you have an apple? I could roast the apple a little and then eat it down. Apples are good!"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.4
  SAY #35202 /* ~"I am amazed at all the new places I see with you. Everything is so wonderful and so colorful! Is all of the world like this, my <LADYLORD>?"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 13.5
  SAY #35203 /* ~"I feel wonderful myself, my <LADYLORD>. My hide is clean, and I stand ready to aid you against danger!"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 1.4 3.3
  SAY #35204 /* ~The dragon flicks its tail contentedly and then turns its eyes back to the path before you. "As you wish, my <LADYLORD>."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.5 3.4
  SAY #35205 /* ~Its eyes brighten, and it practically leaps into your arms, ready to be stowed amongst your belongings, where it can sleep and occasionally poke its head out.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMFAIR",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #40190 /* ~It almost seems to frown, its whirling eyes settling on a baleful yellow before continuing. "I do not know, my <LADYLORD>. We must find a way to broker peace with the tribes."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #40191 /* ~It looks at the surroundings for a long moment before turning its colorful eyes back at you. "We must find a way to escape this place, my <LADYLORD>. That is my advice."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 4.8
  SAY #40190 /* ~It almost seems to frown, its whirling eyes settling on a baleful yellow before continuing. "I do not know, my <LADYLORD>. We must find a way to broker peace with the tribes."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 4.9
  SAY #40191 /* ~It looks at the surroundings for a long moment before turning its colorful eyes back at you. "We must find a way to escape this place, my <LADYLORD>. That is my advice."~ */
  IF ~~ THEN EXIT
END
