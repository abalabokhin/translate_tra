// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HELMKNI1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HELMKNI1~

IF ~ReputationLT(LastTalkedToBy,15)
ReputationGT(LastTalkedToBy,6)
~ THEN BEGIN 0 // from:
  SAY #28164 /* ~He also serves, who stands, waits, and watches carefully.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,7)
~ THEN BEGIN 1 // from:
  SAY #28165 /* ~The taint of evil leaves its stench always. You are being watched.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,14)
~ THEN BEGIN 2 // from:
  SAY #28166 /* ~Remain ever vigilant, friend. The Law must prevail!~ */
  IF ~~ THEN EXIT
END
