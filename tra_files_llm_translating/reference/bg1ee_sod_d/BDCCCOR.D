// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCCOR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCCOR~

IF ~  Global("bd_ddd3_scene","BD0072",1)
~ THEN BEGIN 0 // from:
  SAY #67229 /* ~Королева не уступает. «Ты должен отдать корону», - говорит она, - «или случится худшее.»~ [BD67229] */
  IF ~~ THEN EXTERN ~BDCCROH~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67231 /* ~Долг. Долг вынуждает нас, прежде всего.~ [BD67231] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd3b",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67233 /* ~Теперь твоя очередь. Исполни свой долг.~ [BD67233] */
  IF ~~ THEN REPLY #67234 /* ~Никогда! Я не буду этого делать!~ */ EXTERN ~BDCCIRE~ 17
  IF ~~ THEN REPLY #67235 /* ~Прощай, Корвин. Хотел бы я что-то сделать для тебя.~ */ EXTERN ~BDCCIRE~ 18
  IF ~~ THEN REPLY #67236 /* ~Какой мой долг? Я не понимаю.~ */ EXTERN ~BDCCIRE~ 19
END

IF ~~ THEN BEGIN 3 // from:
  SAY #67237 /* ~Мой долг исполнен. Последствия - это всё, что осталось.~ [BD67237] */
  IF ~~ THEN EXTERN ~BDCCIRE~ 19
END
