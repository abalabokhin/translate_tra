// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NESQRL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NESQRL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #28260 /* ~Кар-р! Кар-р!~ [NEF1] */
  IF ~~ THEN REPLY #28261 /* ~Хм, ничего себе.~ */ EXTERN ~NEERAJ~ 132
  IF ~~ THEN REPLY #28262 /* ~И что бы это значило?~ */ EXTERN ~NEERAJ~ 132
  IF ~~ THEN REPLY #28263 /* ~Я сплю, или эта белка каркнула на нас?~ */ EXTERN ~NEERAJ~ 132
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #28260 /* ~Кар-р! Кар-р!~ [NEF1] */
  IF ~~ THEN EXIT
END
