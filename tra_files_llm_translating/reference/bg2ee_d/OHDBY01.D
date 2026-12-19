// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBY01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBY01~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #92598 /* ~Gods! GODS!~ */
  IF ~~ THEN EXTERN ~OHDBY02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #92601 /* ~It was an angel—an angel descended from the heavens and struck that man down.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORN25J~ 116
END
