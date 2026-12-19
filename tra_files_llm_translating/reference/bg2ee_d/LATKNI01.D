// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LATKNI01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LATKNI01~

IF ~ReputationLT(LastTalkedToBy,15)
ReputationGT(LastTalkedToBy,6)
~ THEN BEGIN 0 // from:
  SAY #28144 /* ~Strive always to aid, to foster new hope. Perfect thyself and be not prideful.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,14)
~ THEN BEGIN 1 // from:
  SAY #28152 /* ~May the Morninglord's dawn find you ever renewed, my friend.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,7)
~ THEN BEGIN 2 // from:
  SAY #28154 /* ~The sun shall burn you from the earth! Repent and you may be spared!~ */
  IF ~~ THEN EXIT
END
