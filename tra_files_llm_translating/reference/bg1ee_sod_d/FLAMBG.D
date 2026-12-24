// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMBG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMBG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1519 /* ~По какому делу ты здесь?~ */
  IF ~  !Dead("Scar")
!Global("OpenDialogue","GLOBAL",1)
~ THEN REPLY #1524 /* ~Я здесь, чтобы увидеть Скара.~ */ GOTO 1
  IF ~~ THEN REPLY #1525 /* ~Мне нужна экскурсия.~ */ GOTO 2
  IF ~~ THEN REPLY #1526 /* ~Я хочу вступить в ряды Пламенного Кулака.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1520 /* ~Мне сказали, что ты придешь. Он или на другом этаже, или снаружи, около входа. Он ждал тебя, чтобы поговорить, так что тебе нужно поскорее его найти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1521 /* ~Мы не проводим экскурсий. Не соизволишь ли ты уйти?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1522 /* ~Пламенный Кулак сейчас никого не нанимает.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1523 /* ~Следуй за мной, нечего шататься по всей базе.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  Global("Chapter","GLOBAL",7)
~ THEN BEGIN 5 // from:
  SAY #6926 /* ~Приветствую. Могу я чем-то помочь?.. Погоди-ка, это же тебя разыскивают за убийство!~ */
  IF ~~ THEN DO ~Enemy()
~ JOURNAL #27089 /* ~Солдаты в штаб-квартире Пламенного Кулака считают меня убийцей.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6928 /* ~Я гордый представитель Пламенного Кулака. Наша штаб-квартира находится во Вратах Балдура, хотя мы также действуем в Берегосте и на территории при гостинице «Дружеская рука». Мы весьма обеспокоены внезапной нехваткой железа. Многие полагают, что Амн замышляет войну против нашего великого города. Если это действительно так, даже не могу представить, как мы справимся без такого важного ресурса, как железо.~ */
  IF ~~ THEN JOURNAL #27088 /* ~Обострение отношений с Амном
Под воздействием очарования солдат Пламенного Кулака сказал мне, что между Вратами Балдура и Амном растет напряжение. Кроме того, он отметил, что Пламенный Кулак отчаянно нуждается в железе.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9005 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
