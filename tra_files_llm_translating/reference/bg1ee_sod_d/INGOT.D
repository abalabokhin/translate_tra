// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : INGOT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~INGOT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18251 /* ~Гр-р-ра-а-ар-р... Пр-р-резр-р-ренная кр-р-репость! Если отпр-р-равишься туда, иди побеждать!~ */
  IF ~~ THEN REPLY #18252 /* ~Что за крепость ты имеешь в виду?~ */ GOTO 1
  IF ~~ THEN REPLY #18253 /* ~Я не стану выполнять приказы какого-то жалкого гнолла. Приготовься отправиться в ад...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18254 /* ~Кр-р-репость на западе! Я хотел зажар-р-рить пленницу, но др-р-ругие оставили ее гнить в темнице! Дур-р-раки! А тепер-р-рь мои бр-р-ратья изгнали меня из моего же собственного клана! Слушай меня, я еще испр-р-робую ее плоти!~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #27171 /* ~Пленница гноллов
В крепости гноллов на западе в плену томится женщина! Похоже, она еще жива, поскольку ее пленители изгнали гнолла Ингота, по вполне обоснованному подозрению в том, что тот собирался ее съесть.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18255 /* ~Тогда умр-р-ри, пр-р-резр-р-ренная твар-р-рь!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  InParty("Dynaheir")
~ THEN BEGIN 3 // from:
  SAY #32132 /* ~Гр-ра-а-ах! Ведьма освободилась! Я выпотр-рошу ее, р-разор-рву своими зубами!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
