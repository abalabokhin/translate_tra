// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSIREN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSIREN~

IF ~Global("CutScene01","AR0700",0)
~ THEN BEGIN 0 // from:
  SAY #16791 /* ~You dare to attack me here?! Do you even know whom you face?!~ [IRENIC02] */
  IF ~~ THEN EXTERN ~CSGAYL~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #16792 /* ~You know nothing of me! You know nothing of what I must do! You will suffer! You will all suffer!~ [IRENIC07] */
  IF ~~ THEN EXTERN ~CSGAYL~ 1
END

IF ~Global("CutScene01","AR0700",2)
~ THEN BEGIN 2 // from:
  SAY #16802 /* ~Child, you escape? I did not foresee this! I am not done with you! You... you have angered me! Do you know what that takes?!~ [IRENIC08] */
  IF ~~ THEN DO ~StartCutScene("Cut01d")~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16805 /* ~Rage! Hate! This is your death! I will end your petty little lives!~ [IRENIC09] */
  IF ~~ THEN DO ~StartCutScene("Cut01e")
~ EXIT
END

IF ~False()~ THEN BEGIN 4 // from:
  SAY #59571 /* ~Enough! I haven't the time for this!~ [DPJON129] */
  IF ~~ THEN EXTERN ~CSCOWL1~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #59770 /* ~Your pathetic magics are useless. Let this end!~ [DPJON130] */
  IF ~~ THEN EXTERN ~CSCOWL1~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #59774 /* ~You bore me, mageling. You may take me in, but you WILL take the girl as well!~ [DPJON131] */
  IF ~~ THEN EXTERN ~CSIMOEN~ 1
END
