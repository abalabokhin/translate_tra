// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIGEN03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIGEN03~

IF ~Global("IgenJob","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #38494 /* ~You have business with us? Speak to Lord Igen. Otherwise, leave me to do my work.~ */
  IF ~~ THEN EXIT
END

IF ~Global("IgenJob","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #38495 /* ~Don't mind the break here at all. You all just watch yourselves... any funny business with Lord Tombelthen and that'll be the end of you.~ */
  IF ~~ THEN EXIT
END
