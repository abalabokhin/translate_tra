// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CEFGT03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CEFGT03~

IF ~!Dead("cefald01")~ THEN BEGIN 0 // from:
  SAY #46954 /* ~The earth has been raped and plundered for too long! Harsh justice shall prevail under Faldorn's hand!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")~ THEN BEGIN 1 // from:
  SAY #46955 /* ~You are a savior to us all. Thank you for destroying Faldorn's reign of terror. Truly, this was a terrible time for us all. We must make amends to the townspeople of Trademeet. ~ */
  IF ~~ THEN EXIT
END
