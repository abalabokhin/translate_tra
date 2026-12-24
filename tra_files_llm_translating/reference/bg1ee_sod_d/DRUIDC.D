// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DRUIDC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DRUIDC~

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
~ THEN BEGIN 0 // from:
  SAY #963 /* ~Мы не потерпим чужаков в нашей священной роще. Уходи немедленно, или узнаешь, какими могут быть последствия!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #4193 /* ~У тебя есть веская причина находиться в нашей священной роще? Обычно мы не позволяем кому попало заходить на эти священные земли.~ */
  IF ~~ THEN REPLY #4200 /* ~Я ищу тех, кто состоит в Железном Троне. Возможно, ты слышал о них?~ */ GOTO 2
  IF ~~ THEN REPLY #4201 /* ~Я хочу найти целителя.~ */ GOTO 3
  IF ~~ THEN REPLY #4207 /* ~Простите за вторжение на ваши священные земли.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #4212 /* ~Да, мы слышали о тех, кого ты называешь Железным Троном. Они устроили лагерь в северо-восточной части леса. А теперь, почему бы тебе не покинуть нашу рощу?~ */
  IF ~~ THEN JOURNAL #6590 /* ~Друиды сказали мне, что у Железного Трона есть база на северо-востоке Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #4220 /* ~Среди на его нет. А теперь, почему бы тебе не покинуть нашу рощу?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #6123 /* ~Наша роща священна, и мы не хотим пускать в нее кого попало. Пожалуйста, покинь это место и не вынуждай нас применять силу.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6124 /* ~Я друид леса Клоаквуда. Мой вышестоящий — друид Сенияд. Могу сообщить тебе лишь то, что недавно какие-то люди построили форт в северо-восточной части леса.~ */
  IF ~~ THEN JOURNAL #6590 /* ~Друиды сказали мне, что у Железного Трона есть база на северо-востоке Клоаквуда.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 6 // from:
  SAY #6869 /* ~Мы предупреждали, что тебе лучше уйти, но, похоже, у тебя проблемы со слухом.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #8979 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
