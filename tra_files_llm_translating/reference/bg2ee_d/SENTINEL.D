// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SENTINEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SENTINEL~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #59391 /* ~Move along. No loitering near the shopkeep. The goods are under my protection.~ */
  IF ~~ THEN REPLY #59392 /* ~Come now, perhaps I can encourage you to look the other way for a moment or two?~ */ GOTO 1
  IF ~~ THEN REPLY #59393 /* ~As you say, sir. Just browsing.~ */ GOTO 2
  IF ~~ THEN REPLY #59394 /* ~You seem particularly dedicated. Have thieves been much of a problem?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59395 /* ~No, you cannot. My guild fulfills the services it promises, and theft protection is our specialty. You will find no opportunity here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #59396 /* ~Purchase or move on. I will allow no opportunity for thievery.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #59397 /* ~Not any longer. My guild specializes in theft reduction. There will be no opportunity for thievery here.~ */
  IF ~~ THEN EXIT
END
