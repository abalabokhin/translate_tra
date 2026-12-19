// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDILSLA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDILSLA1~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #57507 /* ~I... please, I can't... I can't face one of those creatures...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #57508 /* ~I hope we will be able to find our way out of these caverns. I cannot wait to see the sun again!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #57509 /* ~We cannot thank you enough for releasing us! They... they would have used our minds until we were... husks... *shiver*~ */
  IF ~~ THEN EXIT
END
