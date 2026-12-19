// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSIMOEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSIMOEN~

IF ~Global("CutScene01","AR0700",1)
~ THEN BEGIN 0 // from:
  SAY #16797 /* ~That's... that's him! That's the guy that hurt me... hurt us! I won't let him do it again!~ [CSIMO65] */
  IF ~~ THEN DO ~StartCutScene("Cut01c")
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #17321 /* ~What? No! I've done nothing wrong!~ [CSIMO04] */
  IF ~~ THEN EXTERN ~CSCOWL1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #39164 /* ~I'm not going with him! I'm not! Help me! Please!~ [CSIMO67] */
  IF ~~ THEN DO ~StartCutScene("Cut01f")
~ EXIT
END
