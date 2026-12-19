// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW36.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW36~

IF ~NumTimesTalkedToLT(3)~ THEN BEGIN 0 // from:
  SAY #52913 /* ~Do not address me, <MALEFEMALE>. The tentacle rod shall find the flesh of the unfaithful soon enough... do not invite its sting.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(2)
NumTimesTalkedToLT(5)~ THEN BEGIN 1 // from:
  SAY #52914 /* ~I warn you, <MALEFEMALE>. The Handmaidens of the Queen of Spiders do not brook imbeciles. Lolth's angry gaze will fall on you if you continue to be impertinent.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(4)~ THEN BEGIN 2 // from:
  SAY #52915 /* ~Who ARE you that you would DARE to— WHAT?! SURFACERS?! DISGUISED WITH MAGIC?! DROW... IN LOLTH'S NAME! KILL THEM! KILL THEM!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
Enemy()~ EXIT
END
