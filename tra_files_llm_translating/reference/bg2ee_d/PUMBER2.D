// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PUMBER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PUMBER2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #8532 /* ~Viconia, by this light, your eyes are a gorgeous shade of alizarin crimson, deep, mysterious and inviting. Has anyone ever told you that?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8533 /* ~I see. There are matters so solemn that only levity cures their sting.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
