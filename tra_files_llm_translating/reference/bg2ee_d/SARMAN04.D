// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARMAN04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARMAN04~

IF ~!Dead("gromnir")
~ THEN BEGIN 0 // from:
  SAY #64273 /* ~Look at our town... refugees everywhere, Gromnir's men wreaking havoc in the streets. Damn that general!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("gromnir")
~ THEN BEGIN 1 // from:
  SAY #64274 /* ~Even with Gromnir dead, you Bhaalspawn continue to torment us! I have nothing of value; please just let me be... leave us all alone!~ */
  IF ~~ THEN EXIT
END
