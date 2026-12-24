// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KARAN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KARAN1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #9714 /* ~Я слышал крик, <CHARNAME>! Ты в порядке?~ */
  IF ~~ THEN REPLY #9715 /* ~Он... он мертв, кем бы он ни был. Он кинулся на меня с ножом. О, Каран, что происходит в этом месте?~ */ GOTO 1
  IF ~~ THEN REPLY #9716 /* ~Лучше не спрашивай, Каран. Ты наставлял и вдохновлял меня с самого детства и сильно расстроишься, увидев то, что сейчас здесь произошло.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9717 /* ~Дело не в этом месте, дитя. Дело в тебе, и они уже ищут тебя. Горион ожидает тебя у входа в главную библиотеку и желает видеть тебя немедленно, как только ты закупишь в гостинице всё необходимое. Ох, <CHARNAME>, я был твоим наставником многие годы, но сейчас меня впервые посетило чувство, что я еще многому не успел научить тебя. Поспеши к Гориону, дитя. Тебе небезопасно здесь оставаться.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9718 /* ~Ох, дитя мое! У тебя еще слишком неподходящий возраст для той жизни, которую тебе навязывают... Если у тебя всё готово для путешествия, прошу, беги к Гориону, он у входа в библиотеку, вам нужно уходить как можно скорее.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  NumInPartyGT(1)
~ THEN BEGIN 3 // from:
  SAY #20643 /* ~Тебе нужно быть осторожнее. Некие странные личности спрашивали о ком-то по имени <CHARNAME>.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
