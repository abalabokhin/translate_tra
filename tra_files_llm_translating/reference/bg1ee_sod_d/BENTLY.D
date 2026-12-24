// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BENTLY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BENTLY~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #1467 /* ~Железо — это жизненная основа нашего региона, и его нехватка отражается, конечно же, болезненно. Итак, что я могу для тебя сделать?~ */
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN REPLY #15248 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("friend",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalLT("chapter","GLOBAL",3)
~ THEN REPLY #15248 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("friend",LastTalkedToBy(Myself))
~ JOURNAL #26875 /* ~Неприятности в регионе
Бентли, владелец гостиницы «Дружеская рука», сказал мне, что торговля железом почти полностью остановилась за последние несколько недель.~ */ EXIT
  IF ~~ THEN REPLY #15249 /* ~Сегодня мне ничего не нужно.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #1468 /* ~Не так уж много путников заходит сюда в последнее время из-за всех этих неприятностей на юге. Итак, что я могу для тебя сделать?~ */
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN REPLY #15251 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("friend",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalLT("chapter","GLOBAL",3)
~ THEN REPLY #15251 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("friend",LastTalkedToBy(Myself))
~ JOURNAL #26876 /* ~Неприятности в регионе
Бентли сказал, что на юге возникли какие-то неприятности. Пожалуй, мне стоит отправиться в Нашкель.~ */ EXIT
  IF ~~ THEN REPLY #15252 /* ~Сегодня ничего, спасибо.~ */ EXIT
END

IF WEIGHT #0 ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #1469 /* ~Извини, у меня как раз закончились дешевые товары. Итак, что я могу для тебя сделать?~ */
  IF ~~ THEN DO ~StartStore("friend",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1470 /* ~В последнее время дела идут вяло из-за неприятностей на юге. Хотя до меня дошли слухи, что шахты в Нашкеле снова открылись. Какие-то отважные герои решили проблемы из-за которых шахты не могли нормально работать. Итак, что я могу для тебя сделать?~ */
  IF ~~ THEN REPLY #15259 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("friend",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15260 /* ~Сегодня ничего.~ */ EXIT
END
