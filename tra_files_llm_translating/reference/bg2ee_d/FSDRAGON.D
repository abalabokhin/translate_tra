// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FSDRAGON.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FSDRAGON~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #73654 /* ~I am the fearsome death that awaits those that would break the seal.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #73655 /* ~You have come to challenge me, or perhaps for the Warrior's Skull. You shall have neither victory nor the skull. Let the slaughter begin.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
