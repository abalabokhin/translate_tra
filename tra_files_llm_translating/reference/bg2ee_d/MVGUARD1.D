// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MVGUARD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MVGUARD1~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #21782 /* ~Move along, will you?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #21783 /* ~Ye can do as ye likes here, but don't get into trouble.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #21784 /* ~Sorry, I'm not here to chat you up.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #21785 /* ~If you have anythin' to say, I suggest you says it to Mae'Var.~ */
  IF ~~ THEN EXIT
END
