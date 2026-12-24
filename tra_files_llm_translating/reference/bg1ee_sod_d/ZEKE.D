// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ZEKE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ZEKE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  HasItem("SCRLPET",Myself)
!StateCheck("BRANWEN",STATE_DEAD)
StateCheck("BRANWEN",STATE_STONE_DEATH)
~ THEN BEGIN 0 // from:
  SAY #10692 /* ~Давайте, подходите! Взгляните на каменную деву-воительницу. Как долго она уже в ловушке этой каменной формы, никто не знает! Узнайте это первыми всего за 500 золотых. За эти деньги я дам магический свиток, с помощью которого можно освободить деву из ее каменной тюрьмы. Только подумайте, как она будет благодарна тому, кто спасет ее. Может, она принцесса из далекой страны, а, может, могущественная колдунья, которая подыскивает себе жениха! Нельзя упускать такую возможность! Покупайте мой свиток!~ */
  IF ~~ THEN REPLY #10694 /* ~Извини, меня это не интересует.~ */ GOTO 1
  IF ~  PartyGoldGT(499)
~ THEN REPLY #10695 /* ~Хорошо, давай сюда свиток.~ */ GOTO 2
  IF ~~ THEN REPLY #10696 /* ~Сейчас у меня нет таких денег.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10702 /* ~Тебе же хуже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10703 /* ~Ты не пожалеешь об этом! Вот свиток, и я желаю тебе удачи. Прощай.~ */
  IF ~~ THEN DO ~GiveItem("SCRLPET",LastTalkedToBy)
TakePartyGold(500)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10704 /* ~Ну, если достанешь деньги, приходи, я буду ждать здесь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  !StateCheck("BRANWEN",STATE_STONE_DEATH)
!StateCheck("BRANWEN",STATE_DEAD)
~ THEN BEGIN 4 // from:
  SAY #20680 /* ~Статуя ожила!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
