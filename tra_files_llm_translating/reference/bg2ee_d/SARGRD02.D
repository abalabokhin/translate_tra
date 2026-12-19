// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARGRD02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARGRD02~

IF ~!Dead("gromnir")
~ THEN BEGIN 0 // from:
  SAY #65797 /* ~Gromnir is a coward! We could use his men to help repel the invaders, but instead he's locked himself up inside the castle and his soldiers terrorize our citizens!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("gromnir")
~ THEN BEGIN 1 // from:
  SAY #65798 /* ~Even if Saradush falls, I get some satisfaction knowing I've outlived that coward Gromnir!~ */
  IF ~~ THEN EXIT
END
