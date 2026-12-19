// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVSHAD6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVSHAD6~

IF ~~ THEN BEGIN 0 // from:
  SAY #41312 /* ~I have told you that I have no interest in betraying my guild! I do not believe your lies. I have heard the stories...~ */
  IF ~~ THEN EXTERN ~VVPARIS~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41315 /* ~No, we have lost some members, but I have heard that many did not go willingly.~ */
  IF ~~ THEN EXTERN ~VVPARIS~ 2
END
