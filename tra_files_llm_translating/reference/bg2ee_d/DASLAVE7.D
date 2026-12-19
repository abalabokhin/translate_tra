// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DASLAVE7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DASLAVE7~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #56902 /* ~My... my entire family... why? *sob* Why?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #56903 /* ~How... *sob*... how can there be such... such evil...?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #56904 /* ~I'm just a halfling... *sob*... oh, please, Yondalla, save me! *sob*~ */
  IF ~~ THEN EXIT
END
