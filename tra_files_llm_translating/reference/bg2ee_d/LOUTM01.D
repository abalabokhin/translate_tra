// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOUTM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOUTM01~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #28646 /* ~You should have heard of us around here. We're famous all over Amn.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #28647 /* ~Riatavin, to the far south, is rebelling against the council... we be mercenaries hired to fight against Lady Aura and her kin.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #28654 /* ~If you want to discuss business, you must speak with the cap'n.~ */
  IF ~~ THEN EXIT
END
