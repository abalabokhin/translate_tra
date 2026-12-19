// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6DRIZZ2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6DRIZZ2~

IF ~!Global("AttackedDrizzt","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #53484 /* ~We are here... and right you were, I think, in asking for our aid. These crypts crawl with the undead. This shall be a difficult battle for us all.~ [DRIZZT08] */
  IF ~~ THEN EXIT
END

IF ~Global("AttackedDrizzt","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #53532 /* ~What?! The fool <PRO_MANWOMAN> attacks us even as we aid <PRO_HIMHER>?! Let us leave <PRO_HIMHER> to <PRO_HISHER> fate then!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #55916 /* ~So it ends; the evil is slain. You've done well, friend. I bid you fair journey!~ [DRIZZT09] */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
