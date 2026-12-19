// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6WULF1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6WULF1~

IF ~~ THEN BEGIN 0 // from:
  SAY #53328 /* ~Aye, Drizzt Do'Urden is an honorable warrior and has done many great things. He is also our friend. You quarrel with him, you quarrel with us.~ */
  IF ~~ THEN EXTERN ~C6REGIS1~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #53338 /* ~Eh? The <PRO_RACE> is threatening us? Do you think <PRO_HESHE> is serious?~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #53424 /* ~I did no such thing, dwarf.~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 6
END

IF ~~ THEN BEGIN 3 // from:
  SAY #53442 /* ~I've been there. It was nothing special.~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 45
END
