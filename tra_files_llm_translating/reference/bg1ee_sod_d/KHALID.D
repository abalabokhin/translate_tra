// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KHALID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KHALID~

IF ~~ THEN BEGIN 0 // from:
  SAY #305 /* ~П-приятно познакомиться с тобой.~ */
  IF ~~ THEN EXTERN ~JAHEIR~ 3
END

IF ~  Global("SpokeToKhalid","GLOBAL",0)
NumberOfTimesTalkedTo(0)
!Dead("Jaheira")
~ THEN BEGIN 1 // from:
  SAY #306 /* ~Что-то есть в тебе з-знакомое, дитя. Твои манеры напоминают мне об одном мудреце, которого я знал, п-по имени Горион.~ */
  IF ~~ THEN DO ~SetGlobal("SpokeToKhalid","GLOBAL",1)
~ EXTERN ~JAHEIR~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #307 /* ~Если... если он погиб, мы разделим твою утрату.~ */
  IF ~~ THEN EXTERN ~JAHEIR~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #308 /* ~Мы могли бы п-путешествовать с тобой, пока ты не устроишься где-то, помогли бы тебе найти свое м-место в жизни.~ */
  IF ~~ THEN EXTERN ~JAHEIR~ 5
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXTERN ~JAHEIR~ 15
END

IF ~~ THEN BEGIN 4 // from:
  SAY #309 /* ~Джахейра! С-следи за своими м-м-манерами! Это, должно быть, дитя, о котором так часто писал Горион.~ */
  IF ~~ THEN EXTERN ~JAHEIR~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #311 /* ~Боюсь, я тоже д-должен уйти. Джахейра и я неразлучны.~ */
  IF ~~ THEN DO ~LeaveParty()
~ EXIT
END

IF ~  Global("SpokeToKhalid","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #15438 /* ~Я... желаю удачи тебе в... приключениях.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 7 // from:
  SAY #16076 /* ~Оч-ч-чень хорошо. Хотя я сомневаюсь, что Г-горион одобрил бы мой уход, но я не могу навязывать тебе свое общество. Это твой выбор.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 8 // from:
  SAY #16077 /* ~Оч-ч-чень хорошо. Хотя я сомневаюсь, что Г-горион одобрил бы мой уход, но я не могу навязывать тебе свое общество. Это твой выбор. Пойдем, Джахейра, нам пора уходить.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 9 // from:
  SAY #16078 /* ~Н-не могу сказать, что мне было п-приятно проведенное вместе с тобой время, но ради Гориона я не буду возражать против твоих действий. Если в тебе есть хоть что-то от него, то, в конце концов, все будет в порядке... хотя на данный момент это кажется весьма сомнительным.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 10 // from:
  SAY #16079 /* ~Н-не могу сказать, что мне было п-приятно проведенное вместе с тобой время, но ради Гориона я не буду возражать против твоих действий. Если в тебе есть хоть что-то от него, то, в конце концов, все будет в порядке... хотя на данный момент это кажется весьма сомнительным. Пойдем, д-дорогая Джахейра. Оставим <PRO_HISHER>, пусть идет своим путем.~ */
  IF ~~ THEN EXIT
END
