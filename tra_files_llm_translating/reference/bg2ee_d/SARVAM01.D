// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARVAM01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARVAM01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71587 /* ~What?! A child of Bhaal? Here?! Damn the wenches for their lustful hearts... they were warned to stay away from the blood of gods, no matter how sweet!~ */
  IF ~~ THEN REPLY #71588 /* ~I guess I'm just too irresistible for the likes of you.~ */ GOTO 2
  IF ~~ THEN REPLY #71589 /* ~Die, vampire scum!~ */ GOTO 2
  IF ~~ THEN REPLY #71594 /* ~I don't suppose you'd just let me pass by without a fuss?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 2.0
  SAY #71595 /* ~Come, then, my children... we die this night, once and forever, throwing ourselves on the merciless blade that is this godling!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2
  SAY #71596 /* ~You... you are a powerful one of your kind. I can smell the murder in your heart. You shall never let us live, I would think.~ */
  IF ~~ THEN GOTO 1
END
