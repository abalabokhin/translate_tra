// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ANDARS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ANDARS~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18749 /* ~Есть две причины, по которым я колочу этой киркой по камням. Хочешь их услышать?~ */
  IF ~~ THEN REPLY #18751 /* ~Да, давай.~ */ GOTO 1
  IF ~~ THEN REPLY #18753 /* ~У меня не хватает терпения выслушивать лепет рабов, будь они мои или моего врага.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18754 /* ~Первая, каждый раз, когда я ударяю киркой, я представляю, что этот камень — череп моего поработителя. Вторая, те жалкие искры, которые высекает моя кирка при ударе — это единственный свет, который я вижу. Если ты тоже попадешь в рабство, как когда-то я, ты быстро это уяснишь.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18756 /* ~Значит, у меня только что появилась третья...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
