// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : CDDAEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CDDAEN~

IF ~  GlobalGT("CDDaen","GLOBAL",0)
GlobalLT("CDDaen","GLOBAL",9)
~ THEN BEGIN 0 // from:
  SAY #40406 /* ~:With the song in the air, a ghostly figure appears before you, shimmering and transparent.:~ */
  IF ~  Global("CDDaen","GLOBAL",1)
~ THEN GOTO 2
  IF ~  Global("CDDaen","GLOBAL",2)
~ THEN GOTO 3
  IF ~  Global("CDDaen","GLOBAL",3)
~ THEN GOTO 4
  IF ~  OR(3)
Global("CDDaen","GLOBAL",4)
Global("CDDaen","GLOBAL",5)
Global("CDDaen","GLOBAL",6)
~ THEN GOTO 5
  IF ~  Global("CDDaen","GLOBAL",5)
!PartyHasItem("myrloch")
~ THEN GOTO 10
  IF ~  Global("CDDaen","GLOBAL",6)
!PartyHasItem("myrloch")
~ THEN GOTO 12
END

IF ~~ THEN BEGIN 1 // from: 2.0 3.0 4.0 11.0
  SAY #40407 /* ~:It takes one last, sad look at the party before fading away.:~ */
  IF ~~ THEN DO ~SetGlobal("CDDaen","GLOBAL",99)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #40408 /* ~:The figure moves its mouth as if to speak, but no words come out.:~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #40409 /* ~:The figure moves its mouth as if to speak, but no words come out. It gestures to the empty scabbard on its hip as it tries to speak.:~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #40410 /* ~Blade... my old blade... where's my blade?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #40411 /* ~Ah, my old rousing music. It is good to see this world once again.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #40412 /* ~Only a gifted player could restore me to such clarity. For this, I must thank you, young bard.~ */
  IF ~~ THEN GOTO 7
  IF ~  Global("CDDaen","GLOBAL",5)
~ THEN EXTERN ~DMURDAUG~ 56
  IF ~  Global("CDDaen","GLOBAL",6)
~ THEN EXTERN ~DTEALNIS~ 18
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #40421 /* ~It is also good to see my trusty blade again, The Sword of Myrloch Vale.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #40413 /* ~I can teach you a few tricks with her—I think you'll find her even more useful.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #40414 /* ~Farewell, travelers.~ */
  IF ~~ THEN DO ~TakePartyItem("myrloch")
TakePartyItem("cddaen")
GiveItemCreate("cdmyr",PartySlot1,0,0,0)
GiveItemCreate("cddaen2",PartySlot1,1000,1,1)
SetGlobal("CDDaen","GLOBAL",99)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.4
  SAY #40410 /* ~Blade... my old blade... where's my blade?~ */
  IF ~~ THEN DO ~SetGlobal("CDMurduaghDaen","MYAREA",1)
~ EXTERN ~DMURDAUG~ 58
END

IF ~~ THEN BEGIN 11 // from:
  SAY #40418 /* ~My blade... my blade...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 12 // from: 0.5
  SAY #40410 /* ~Blade... my old blade... where's my blade?~ */
  IF ~~ THEN DO ~SetGlobal("CDTelanisDaen","MYAREA",1)
~ EXTERN ~DTEALNIS~ 21
END

IF ~~ THEN BEGIN 13 // from:
  SAY #40418 /* ~My blade... my blade...~ */
  IF ~~ THEN EXTERN ~DTEALNIS~ 23
END
