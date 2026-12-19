// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BILLIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BILLIA~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #20552 /* ~Hush now, lassie. Yes, I stand before ye a liar. Go figure. Now we'll just finish ye and... hold still ye... OW! Me hand!~ */
  IF ~~ THEN REPLY #20553 /* ~Fight as best you can, <CHARNAME>—I am free of him!~ */ GOTO 1
  IF ~~ THEN REPLY #20555 /* ~Gllgghh!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20554 /* ~Oh, for shame. That was simply a mistake, especially for the little lassie. Oops, there goes my shaky wrist. Aw, that has got to sting.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20567 /* ~Well, that was the most stunning display of bravado I have ever had the pleasure of seeing. Could you possibly have stooped any lower?~ [JAHEIR89] */
  IF ~~ THEN EXIT
END
