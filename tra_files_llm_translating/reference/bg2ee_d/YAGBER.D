// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : YAGBER.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~YAGBER~

IF ~NumTimesTalkedTo(0)

~ THEN BEGIN 0 // from:
  SAY #65921 /* ~Intruders in the sacred temple! The fire of our master can never be extinguished!~ */
  IF ~~ THEN DO ~SetGlobal("YagberShout","AR5204",1)
~ EXIT
END
