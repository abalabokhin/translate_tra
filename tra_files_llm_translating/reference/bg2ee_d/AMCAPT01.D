// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCAPT01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCAPT01~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #71670 /* ~The mercenaries are in the employ of the monastic order. Speak to the order if you have dealings with us.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #71671 /* ~Leave me alone. We are very busy preparing.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #71672 /* ~What we're here for is none of your business. We won't even know until our employer wishes us to, got it?~ */
  IF ~~ THEN EXIT
END
