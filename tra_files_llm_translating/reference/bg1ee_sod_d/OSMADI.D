// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OSMADI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OSMADI~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19536 /* ~Тупица! Возвращаешься на собственноручно устроенную бойню. Земля пропитается твоей кровью прежде, чем я позволю тебе уйти! Я отомщу за смерть своих собратьев!~ */
  IF ~~ THEN REPLY #19538 /* ~О чём ты говоришь? Я не имею отношения ни к какой бойне. Кажется, у тебя немного помутилось в голове, тебе лучше успокоиться, а я попробую выяснить, кто же на самом деле убил твоих «собратьев».~ */ GOTO 1
  IF ~~ THEN REPLY #19540 /* ~Мне пришлось убить твоих собратьев. Я открыто признаю это. А потом еще выпить их кровь и съесть их селезенки.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19537 /* ~Думаешь, на меня подействуют твои оправдания?! Я знаю, кто ты! Пусть гнев Малара уничтожит тебя.~ */
  IF ~~ THEN DO ~CreateCreature("CORSONE",[4677.625],S)
CreateCreature("BEARCA",[4371.625],S)
CreateCreature("BEARCA",[4122.648],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19541 /* ~Ты заплатишь за свои преступления! Гнев Малара обрушится на тебя.~ */
  IF ~~ THEN DO ~CreateCreature("CORSONE",[4677.625],S)
CreateCreature("BEARCA",[4371.625],S)
CreateCreature("BEARCA",[4122.648],S)
Enemy()
~ EXIT
END
