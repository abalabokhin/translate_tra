// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DROTH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DROTH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
!Dead("Shoal")
~ THEN BEGIN 0 // from:
  SAY #2001 /* ~В чём проблема, Шоал? Почему ты не грохнула это мелкое отродье? Не заставляй меня злиться, дочь воды!~ */
  IF ~~ THEN EXTERN ~SHOAL~ 10
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2002 /* ~Тьфу! Это мясо для кладовых и золото для кошелька! Разорвем на куски, вот что мы сейчас сделаем!~ */
  IF ~~ THEN EXTERN ~SHOAL~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2003 /* ~Она тебе это сказала? Должно быть, кто-то здорово стукнул ее по голове, раз она так повредилась умом. Это правда, у меня есть ее накидка, но эта дочь воды — моя женщина. Мне завидуют все! Я огр-маг Дрот! Я умею убивать, очень ХОРОШО умею убивать!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2004 /* ~Ты не в том положении, чтобы обещать, что никто не пострадает! Перед тобой огр-маг Дрот, господин этого места и этой дочери воды. Никто не уйдет отсюда!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2005 /* ~Не смей говорить плохо о дочери воды, мешок с костями! Я огр-маг Дрот, а она — моя женщина!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2006 /* ~Дочь воды Шоал погибла от твоей руки?! Ты умрешь за это, ведь ее жизнь стоит намного больше, чем твоя!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Dead("Shoal")
~ THEN BEGIN 6 // from:
  SAY #11763 /* ~Моя любимая игрушка мертва! Умри, человекоподобное отродье!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
