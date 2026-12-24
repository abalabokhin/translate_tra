// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPTHESP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPTHESP~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #30292 /* ~Так значит это ты тут теперь на пике славы. Пусть Тимора благоволит тебе... пока мы не встретимся в Темных Копях.~ [BPPT2_01] */
  IF ~~ THEN REPLY #30293 /* ~И тебе удачи... пока мы не встретимся на арене.~ */ GOTO 1
  IF ~~ THEN REPLY #30294 /* ~Удача здесь не причем. Я одолею вас, потому что я всего лишь лучше.~ */ GOTO 2
  IF ~~ THEN REPLY #30295 /* ~Тебе не обмануть меня учтивыми словами, Красная Волшебница. Знаю я твою породу.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30296 /* ~Такой настрой мне по душе. С нетерпением хочу увидеть, как ты проявишь себя в следующих боях.~ [BPPT2_02] */
  IF ~~ THEN EXTERN ~BPTREA~ 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #31089 /* ~Это всего лишь твоя самоуверенность, <CHARNAME>. Она может пойти на пользу... или оказаться фатальной ошибкой.~ [BPPT2_04] */
  IF ~~ THEN EXTERN ~BPTREA~ 0
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #30298 /* ~Вот как? Все Красные Волшебники кажутся для посторонних одинаковыми, но никто из нас не похож друг на друга. А ты судишь только по внешнему виду. Интересно...~ [BPPT2_06] */
  IF ~~ THEN EXTERN ~BPTREA~ 0
END
