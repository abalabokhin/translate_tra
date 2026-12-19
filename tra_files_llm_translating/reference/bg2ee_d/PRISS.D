// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRISS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRISS~

IF ~~ THEN BEGIN 0 // from:
  SAY #24954 /* ~*giggle* She sure is, my sweetums! *giggle*~ */
  IF ~~ THEN EXTERN ~RUMAR~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #24961 /* ~*giggle* Uh-huh... *giggle*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #24963 /* ~*giggle* No, never!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #24965 /* ~*giggle* You're so silly, Rumie!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #24971 /* ~No! You can't have him! He's mine!~ [PRISSX01] */
  IF ~~ THEN EXTERN ~TIANA~ 10
END

IF ~~ THEN BEGIN 5 // from:
  SAY #24974 /* ~Wench?! WENCH?! Listen here, you old harpy—!~ */
  IF ~~ THEN EXTERN ~TIANA~ 11
END

IF ~~ THEN BEGIN 6 // from:
  SAY #24984 /* ~I... I'm all right, Rumie. The witch didn't hurt me too bad.~ */
  IF ~~ THEN EXTERN ~RUMAR~ 12
END

IF ~~ THEN BEGIN 7 // from:
  SAY #24986 /* ~Sorry, nothing. We're getting married, Rumie... NOW.~ */
  IF ~~ THEN DO ~SetGlobal("RumarDidSpeak","AR0406",1)
ActionOverride("Rumar",EscapeAreaObject("Tran0400"))
EscapeAreaObject("Tran0400")
~ EXIT
END

IF ~True()~ THEN BEGIN 8 // from:
  SAY #8722 /* ~*giggle* Uh... you should probably talk to Rumie here. Okay?~ */
  IF ~~ THEN EXIT
END
