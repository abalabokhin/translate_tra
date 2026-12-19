// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSGUA1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSGUA1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82713 /* ~Intruders! Kill them all!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXTERN ~OHRSGUA2~ 0
  IF ~  Dead("OHRSGUA2")
~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82715 /* ~For Alorgoth!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Hexxat")
~ THEN EXTERN ~HEXXA25J~ 5
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 15
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN EXTERN ~DORN25J~ 3
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 193
END
