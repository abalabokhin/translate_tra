// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMERC07.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMERC07~

IF ~RandomNum(2,1)
GlobalLT("Enclave","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #71673 /* ~Move along, citizen.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
GlobalLT("Enclave","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #71674 /* ~I've orders to discuss nothing. Move on.~ */
  IF ~~ THEN EXIT
END
