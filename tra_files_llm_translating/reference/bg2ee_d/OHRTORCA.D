// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTORCA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTORCA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #84869 /* ~All I'm sayin' is, it's a gold mine, but I haven't seen a lot of gold, know what I mean?~ */
  IF ~~ THEN EXTERN ~OHRBRAIT~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84871 /* ~It's not the money I'm concerned about, Braitenbach—it's them crystals you've been digging up down there. ~ */
  IF ~~ THEN EXTERN ~OHRBRAIT~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84873 /* ~That don't matter. What matters is what your master and that she-devil Yxtrazzal have planned.~ */
  IF ~~ THEN EXTERN ~OHRBRAIT~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84877 /* ~My job is to keep me and mine safe—~ */
  IF ~~ THEN EXTERN ~OHRBRAIT~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #84879 /* ~Well, maybe I'll just take this up with him, then.~ */
  IF ~~ THEN EXTERN ~OHRBRAIT~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84881 /* ~Aye. That's the issue, y'bloody shadowshagger—~ */
  IF ~~ THEN DO ~AddJournalEntry(94030,INFO)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #84882 /* ~Hey! Who're you?~ */
  IF ~~ THEN REPLY #84883 /* ~<CHARNAME>.~ */ EXTERN ~OHRBRAIT~ 7
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84884 /* ~Oh, crap.~ */ EXTERN ~RASAA25J~ 187
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84884 /* ~Oh, crap.~ */ EXTERN ~OHRBRAIT~ 6
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84885 /* ~Your death, fool!~ */ EXTERN ~RASAA25J~ 187
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84885 /* ~Your death, fool!~ */ EXTERN ~OHRBRAIT~ 6
END
