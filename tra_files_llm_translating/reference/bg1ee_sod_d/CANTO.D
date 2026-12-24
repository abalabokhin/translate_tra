// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CANTO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CANTO~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18447 /* ~За проход через эту землю, <GIRLBOY>, взимается пошлина, и так уж получилось, что это твоя жизнь. Желаешь с ней расстаться?~ */
  IF ~~ THEN REPLY #18454 /* ~Забирай мою жизнь, если сможешь, но предупреждаю, сделаешь хоть шаг и поплатишься своей собственной.~ */ GOTO 1
  IF ~~ THEN REPLY #18458 /* ~Пожалуйста, можешь взять мои деньги, ведь жизнь — это святое.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18459 /* ~Тогда давай поиграем! Стреляйте, парни, обогатимся за счет чужой глупости!~ */
  IF ~~ THEN DO ~ActionOverride("DRIBBEN",Enemy())
ActionOverride("BILLY",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18461 /* ~Посмотрите, парни, на это жалкое зрелище, как идиотина хнычет прямо перед нами! Хорошо, мы заберем у тебя всё до последней монеты и не тронем твою «священную» жизнь. Пусть боги благословят тебя за такое проявление доблести.~ */
  IF ~~ THEN DO ~TakePartyGold(300000)
ActionOverride("DRIBBEN",EscapeArea())
ActionOverride("BILLY",EscapeArea())
EscapeArea()
~ EXIT
END
