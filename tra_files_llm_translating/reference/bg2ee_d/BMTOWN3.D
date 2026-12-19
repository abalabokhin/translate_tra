// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMTOWN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMTOWN3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #25742 /* ~The council keeps raisin' the taxes on us poor folk, an' the district gets worse an' worse... it has t' stop, it does!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #25744 /* ~Have ye been by the Five Flagons? 'Tis a grand place t' drink... and I hears that the playhouse in the basement is worth the price t' get in.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #25745 /* ~I used t' know one of the lasses who were murdered... an awful, awful tragedy, this is. Monsters ye almost can't blame, but what about monsters right amongst us?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #25746 /* ~Excuse me, but I have t' be going home now. Me wife is hollerin' by now, surely.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("InteractMazzy","LOCALS",0)
InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 4 // from:
  SAY #25747 /* ~Aye now, don't ye own the Five Flagons?~ */
  IF ~~ THEN DO ~SetGlobal("InteractMazzy","LOCALS",1)
~ EXTERN ~MAZZYJ~ 81
END

IF WEIGHT #1 ~Global("InteractViconia","LOCALS",0)
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25749 /* ~Look, now! A murderer here in the district, and a dark elf walkin' about plain as day!~ */
  IF ~~ THEN DO ~SetGlobal("InteractViconia","LOCALS",1)
~ EXTERN ~VICONIJ~ 18
END

IF WEIGHT #2 ~Global("InteractAerie","LOCALS",0)
See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #48732 /* ~Hm... you there, miss! Didn't I see ye in the circus down in Riatavin? But... ye had, ah...~ */
  IF ~~ THEN DO ~SetGlobal("InteractAerie","LOCALS",1)~ EXTERN ~AERIEJ~ 66
END

IF WEIGHT #3 ~Global("InteractEdwin","LOCALS",0)
See("Edwin")
InParty("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #48733 /* ~Y-you... I remember you there! You're that wizard that... ah...~ */
  IF ~~ THEN DO ~SetGlobal("InteractEdwin","LOCALS",1)~ EXTERN ~EDWINJ~ 55
END
