// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GNOLL5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GNOLL5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5110 /* ~Стоять! Твоя вторгаться на нашу землю. Твоя не уходить отсюда, пока не заплатить за проход. Мы требовать 50 золотых!~ */
  IF ~~ THEN REPLY #5111 /* ~Жаль у меня нет денег.~ */ GOTO 2
  IF ~  PartyGoldGT(49)
~ THEN REPLY #5112 /* ~Хорошо, вот 50 золотых. А теперь, до свидания!~ */ DO ~TakePartyGold(50)
SetGlobal("GnollFightOver","GLOBAL",2)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #5113 /* ~Вы, волосатые кучи собачьего дерьма, почему бы мне просто не перебить вас всех?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.0
  SAY #5114 /* ~Твоя умереть за это!~ */
  IF ~~ THEN DO ~SetGlobal("GnollFightOver","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #5115 /* ~Нет денег? Это очень плохо. Мы твоя отпустить, если твоя выиграть бой. Бой с нашим лучшим воином.~ */
  IF ~~ THEN REPLY #5116 /* ~Я не стану драться ради развлечения каких-то паршивых псов.~ */ GOTO 1
  IF ~~ THEN REPLY #5117 /* ~Давай! Так и сделаем!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #5118 /* ~Наш лучший воин — Лудруг. Лудруг — это я. Твоя уже приготовиться к бою? Неважно, мы начинать бой!~ */
  IF ~~ THEN DO ~SetGlobal("GnollFightOver","GLOBAL",3)
ActionOverride(StrongestOf,AttackOneRound("gnoll5"))
AttackOneRound(StrongestOf)
~ EXIT
END

IF ~  HPLT(StrongestOf,5)
Global("GnollFightOver","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #6947 /* ~Твоя проиграть! Теперь твоя умирать!~ */
  IF ~~ THEN DO ~SetGlobal("GnollFightOver","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  HPLT(Myself,20)
Global("GnollFightOver","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #6948 /* ~Твоя победить?! Мы позволить твоя проходить. Осторожно, мы будем за твоя наблюдать.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ChangeEnemyAlly(Myself,NEUTRAL)
SetGlobal("GnollFightOver","GLOBAL",2)
~ EXIT
END
