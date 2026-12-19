// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMTOWN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMTOWN2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #6 /* Triggers after states #: 9 7 6 5 3 2 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #25730 /* ~Ye haven't been down in the sewers, have ye? I swear the whole ancient lot is going to explode and flood Athkatla one day.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 9 7 6 5 3 2 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #25731 /* ~Me wife keeps naggin' me to go to the promenade and do some shoppin' for her. Ach, but 'tis such a far walk... maybe I'll go to the tavern and just say I was robbed, aye?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("MurdersSolved","GLOBAL",0)
RandomNum(3,1)
~ THEN BEGIN 2 // from:
  SAY #25732 /* ~There's a murderer on the loose, there is... Ye're a stranger; mayhap it's you!~ */
  IF ~~ THEN DO ~SetGlobal("knowsmurders","GLOBAL",1)~ EXIT
END

IF WEIGHT #1 ~Global("MurdersSolved","GLOBAL",1)
RandomNum(3,1)
~ THEN BEGIN 3 // from:
  SAY #25733 /* ~Did I hears right? Did you have somethin' to do with solvin' those murders? We be mighty grateful to ye.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 9 7 6 5 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 4 // from:
  SAY #25734 /* ~*belch* Oh, do excuse me poor manners!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("InteractAnomen","LOCALS",0)
InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25735 /* ~Aye now! Ain't ye Cor's son? I used to work for yer father, I did.~ */
  IF ~~ THEN DO ~SetGlobal("InteractAnomen","LOCALS",1)
~ EXTERN ~ANOMENJ~ 137
END

IF WEIGHT #3 ~Global("InteractJaheira","LOCALS",0)
InParty("Jaheira")
See("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 6 // from:
  SAY #25737 /* ~Ye should be careful, miss... I understand even elven lasses aren't safe at night here, with that murderer on th' loose, an' all.~ */
  IF ~~ THEN DO ~SetGlobal("InteractJaheira","LOCALS",1)
~ EXTERN ~JAHEIRAJ~ 243
END

IF WEIGHT #4 ~Global("InteractJan","LOCALS",0)
See("Jan")
InParty("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #48726 /* ~Well, I'll be... ye're the bloody gnome I bought that gizmo from! Fourteen coppers and the blasted thing doesn't even work! Give me my money back, ye thief!~ */
  IF ~~ THEN DO ~SetGlobal("InteractJan","LOCALS",0)~ EXTERN ~JANJ~ 106
END

IF ~~ THEN BEGIN 8 // from:
  SAY #48727 /* ~Er... no...~ */
  IF ~~ THEN EXTERN ~JANJ~ 107
END

IF WEIGHT #5 ~Global("InteractValygar","LOCALS",0)
See("Valygar")
InParty("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
RandomNum(2,1)~ THEN BEGIN 9 // from:
  SAY #48728 /* ~You there... in them dirty leathers... ye aren't one of them Corthalas, are ye? I thought ye and yer kind were all dead an' buried by now. Least, that's what I've heard.~ */
  IF ~~ THEN DO ~SetGlobal("InteractValygar","LOCALS",1)~ EXTERN ~VALYGARJ~ 47
END
