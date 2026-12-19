// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBALD.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBALD~

IF ~  Global("OHD_beachescape","OH5500",1)
NumInParty(1)
GlobalLT("OHD_silver","OH5500",6)
~ THEN BEGIN 0 // from:
  SAY #92212 /* ~Hurry, seal the portals! Dolrassa will be— Oh no! The defiler approaches!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_beachescape","OH5500",2)
Enemy()
~ EXIT
END

IF ~  Global("OHD_beachescape","OH5500",1)
NumInPartyGT(1)
GlobalLT("OHD_silver","OH5500",6)
~ THEN BEGIN 1 // from:
  SAY #92214 /* ~Hurry, seal the portals! Dolrassa will be— Beware! The defilers approach!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_beachescape","OH5500",2)
Enemy()
~ EXIT
END

IF ~  Global("OHD_silver","OH5500",6)
!IfValidForPartyDialogue("dorn")
~ THEN BEGIN 2 // from:
  SAY #92133 /* ~You'll not leave this place. Not alive.~ */
  IF ~~ THEN REPLY #92165 /* ~You heard the dragons. Stand aside.~ */ DO ~SetGlobal("OHD_silver","OH5500",7)
~ GOTO 3
  IF ~~ THEN REPLY #92166 /* ~If I had a copper for every time someone told me that, I'd have... a lot of coppers. A LOT.~ */ DO ~SetGlobal("OHD_silver","OH5500",7)
~ GOTO 5
  IF ~~ THEN REPLY #92198 /* ~Try and stop me.~ */ DO ~SetGlobal("OHD_silver","OH5500",7)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #92134 /* ~Ixthezzys and Dolrassa value their honor above all else.~ */
  IF ~~ THEN REPLY #92168 /* ~And you do not?~ */ GOTO 4
  IF ~~ THEN REPLY #92169 /* ~An admirable trait that all Tyr's followers aspire to, surely?~ */ GOTO 4
  IF ~~ THEN REPLY #92171 /* ~If you don't value your honor, value your life.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 6.0
  SAY #92135 /* ~I trust that Tyr will forgive the sins of those whose cause is just.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1 2.2
  SAY #92194 /* ~Death to the defiler!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #92137 /* ~My life would mean nothing if I let you walk away from this place.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #92103 /* ~We shall do so immediately, great one—but it will take several minutes to seal all of them.~ */
  IF ~~ THEN EXTERN ~OHDDDOLR~ 11
END

IF ~  Global("OHD_silver","OH5500",6)
IfValidForPartyDialogue("dorn")
~ THEN BEGIN 8 // from:
  SAY #92133 /* ~You'll not leave this place. Not alive.~ */
  IF ~~ THEN REPLY #92165 /* ~You heard the dragons. Stand aside.~ */ DO ~SetGlobal("OHD_silver","OH5500",7)
~ GOTO 9
  IF ~~ THEN REPLY #92166 /* ~If I had a copper for every time someone told me that, I'd have... a lot of coppers. A LOT.~ */ DO ~SetGlobal("OHD_silver","OH5500",7)
~ EXTERN ~DORN25J~ 144
  IF ~~ THEN REPLY #92167 /* ~Try and stop me.~ */ DO ~SetGlobal("OHD_silver","OH5500",7)
~ EXTERN ~DORN25J~ 144
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #92134 /* ~Ixthezzys and Dolrassa value their honor above all else.~ */
  IF ~~ THEN REPLY #92168 /* ~And you do not?~ */ GOTO 10
  IF ~~ THEN REPLY #92169 /* ~An admirable trait that all Tyr's followers aspire to, surely?~ */ GOTO 10
  IF ~~ THEN REPLY #92171 /* ~If you don't value your honor, value your life.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 11.0
  SAY #92135 /* ~I trust that Tyr will forgive the sins of those whose cause is just.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.2
  SAY #92137 /* ~My life would mean nothing if I let you walk away from this place.~ */
  IF ~~ THEN GOTO 10
END
