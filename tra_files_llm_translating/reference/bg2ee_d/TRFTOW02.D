// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFTOW02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFTOW02~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #44778 /* ~Oh my! It's the druid that they arrested! Waukeen preserve me!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,90)~ EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #44779 /* ~You must be fine enough folk... I am the wife of the temple superior, and I am pleased to meet you. Perhaps you will talk to Lord Coprith and continue to aid our fair town, yes?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #44781 /* ~Oooh, you must be careful of those godless genies! If Waukeen were still with us, Ao preserve her, she would not allow those creatures to usurp our fair trade as they have!~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 3 // from:
  SAY #44782 /* ~P-please! Leave me alone!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)~ EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 4 // from:
  SAY #44783 /* ~I... I am the wife of the temple superior. Y-you mustn't wander about like this, truly! Strangers just lead to trouble right now!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #44784 /* ~You are such a marvelous <MANWOMAN>! To be so young and be such a hero! Waukeen bless you, truly!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #44785 /* ~You have become so famous here... I must warn you not to get involved with the noble families. The temple superior... my husband... is always forced to intervene between them! It is so awful, how they fight!~ */
  IF ~~ THEN EXIT
END
