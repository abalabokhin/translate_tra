// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : MULTIG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MULTIG~

IF ~  !InParty(Myself)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #40143 /* ~Do you want me to leave the party?~ */
  IF ~~ THEN REPLY #40144 /* ~No, stay with the group for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #40145 /* ~Yes, please wait here for a while.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !InParty(Myself)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 1 // from:
  SAY #40146 /* ~Do you require my services once again?~ */
  IF ~~ THEN REPLY #40147 /* ~Yes, please rejoin the party.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #40148 /* ~Not at this time.~ */ EXIT
END
