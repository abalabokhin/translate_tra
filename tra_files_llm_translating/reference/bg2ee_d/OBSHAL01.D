// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OBSHAL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OBSHAL01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33111 /* ~You have crossed into the wrong territory. I am starving, and I must eat. Please die quietly, I hate it when my meals make a fuss.~ */
  IF ~~ THEN REPLY #33112 /* ~I'm sorry, I didn't mean to intrude. I'll just be leaving now. Bye.~ */ GOTO 1
  IF ~~ THEN REPLY #33113 /* ~Actually, I don't think I'd be much of a meal.~ */ GOTO 2
  IF ~~ THEN REPLY #33114 /* ~Maybe it'll be me who's eating you.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #33115 /* ~There is nowhere to run to now, my prey.~ */
  IF ~~ THEN DO ~Enemy()
ChangeEnemyAlly("obshal03",ENEMY)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #33116 /* ~I'm sure you'll do fine. I'm so hungry I could eat a tasty <RACE>. Ha ha.~ */
  IF ~~ THEN DO ~Enemy()
ChangeEnemyAlly("obshal03",ENEMY)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #33117 /* ~Think again. I'll have digested your heart by day's end.~ */
  IF ~~ THEN DO ~Enemy()
ChangeEnemyAlly("obshal03",ENEMY)~ EXIT
END
