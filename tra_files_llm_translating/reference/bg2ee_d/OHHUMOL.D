// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHUMOL.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHUMOL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #85554 /* ~Oh good, you're finally here.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #85555 /* ~Wait. You're not the bodies I ordered. You're still breathing.~ */
  IF ~~ THEN REPLY #85558 /* ~I am? Good to know. I was starting to have my doubts.~ */ GOTO 2
  IF ~~ THEN REPLY #85559 /* ~You ordered dead bodies? What for? Actually, forget I asked. In fact, forget you saw me at all.~ */ GOTO 3
  IF ~~ THEN REPLY #85560 /* ~That's more than can be said for you.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #85556 /* ~Cheeky <PRO_GIRLBOY>! I'll have your tongue out for that.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #85557 /* ~Well, this is no good. Stand still—let me fix you.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
