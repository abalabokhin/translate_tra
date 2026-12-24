// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBFORT4.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBFORT4~

IF ~  GlobalLT("bd_205_status","global",2)
~ THEN BEGIN 0 // from:
  SAY #43652 /* ~Приведи Фраира Тажика! Этот мужчина нуждается в исцелении!~ */
  IF ~  !HaveSpellRES("spin101")
OR(7)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
Class(Player1,MONK)
PartyHasItem("potn08")
PartyHasItem("potn52")
~ THEN REPLY #43653 /* ~Возможно, я смогу помочь.~ */ GOTO 1
  IF ~  NumInParty(1)
HaveSpellRES("spin101")
~ THEN REPLY #43654 /* ~Я могу помочь ему.~ */ GOTO 4
  IF ~  !Class(Player1,CLERIC_ALL)
!Class(Player1,DRUID_ALL)
!Class(Player1,RANGER_ALL)
!Class(Player1,PALADIN_ALL)
!Class(Player1,MONK)
!PartyHasItem("potn08")
!PartyHasItem("potn52")
OR(25)
Class(Player2,CLERIC_ALL)
Class(Player3,CLERIC_ALL)
Class(Player4,CLERIC_ALL)
Class(Player5,CLERIC_ALL)
Class(Player6,CLERIC_ALL)
Class(Player2,DRUID_ALL)
Class(Player3,DRUID_ALL)
Class(Player4,DRUID_ALL)
Class(Player5,DRUID_ALL)
Class(Player6,DRUID_ALL)
Class(Player2,RANGER_ALL)
Class(Player3,RANGER_ALL)
Class(Player4,RANGER_ALL)
Class(Player5,RANGER_ALL)
Class(Player6,RANGER_ALL)
Class(Player2,PALADIN_ALL)
Class(Player3,PALADIN_ALL)
Class(Player4,PALADIN_ALL)
Class(Player5,PALADIN_ALL)
Class(Player6,PALADIN_ALL)
Class(Player2,MONK)
Class(Player3,MONK)
Class(Player4,MONK)
Class(Player5,MONK)
Class(Player6,MONK)
~ THEN REPLY #55733 /* ~Я верю, что мы можем помочь.~ */ GOTO 2
  IF ~~ THEN REPLY #43655 /* ~Что случилось с ним?~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43656 /* ~Ты священник?~ */
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #43657 /* ~Да.~ */ GOTO 2
  IF ~  OR(2)
PartyHasItem("potn08")
PartyHasItem("potn52")
~ THEN REPLY #43658 /* ~У меня есть целебные зелья.~ */ GOTO 2
  IF ~  !Class(Player1,CLERIC_ALL)
OR(2)
PartyHasItem("potn08")
PartyHasItem("potn52")
~ THEN REPLY #43659 /* ~Нет, но у меня есть лучшие компоненты священников в бутылке и без вычурной и крикливой хвалы богам.~ */ GOTO 2
  IF ~  OR(4)
Class(Player1,DRUID_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
Class(Player1,MONK)
~ THEN REPLY #55734 /* ~Священники не единственные, кто могут исцелять людей.~ */ GOTO 2
  IF ~  NumInParty(1)
~ THEN REPLY #43660 /* ~Я могу помочь этому мужчине... за подходящую цену.~ */ GOTO 3
  IF ~  NumInPartyGT(1)
~ THEN REPLY #55735 /* ~Мы можем помочь - если в цене сойдёмся.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1 1.2 1.3
  SAY #43661 /* ~Тогда, помоги ему!~ */
  IF ~  PartyHasItem("potn08")
~ THEN REPLY #43662 /* ~Хорошо.~ */ DO ~TakePartyItemNum("potn08",1)
GiveItem("potn08","bdroark")
ActionOverride("bdroark",UseItem("potn08",Myself))
~ GOTO 4
  IF ~  !PartyHasItem("potn08")
PartyHasItem("potn52")
~ THEN REPLY #43662 /* ~Хорошо.~ */ DO ~TakePartyItemNum("potn52",1)
GiveItem("potn52","bdroark")
ActionOverride("bdroark",UseItem("potn08",Myself))
~ GOTO 4
  IF ~  !PartyHasItem("potn08")
!PartyHasItem("potn52")
~ THEN REPLY #43663 /* ~Освободи пространство. Я исцелю его.~ */ GOTO 4
  IF ~  NumInParty(1)
~ THEN REPLY #43664 /* ~Сколько ты заплатишь мне за помощь?~ */ GOTO 3
  IF ~  NumInPartyGT(1)
~ THEN REPLY #55736 /* ~И во сколько ты оцениваешь нашу помощь?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.4 1.5 2.3 2.4
  SAY #43665 /* ~Этот мужчина страдает, а ты говоришь об оплате? Это мерзко.~ */
  IF ~~ THEN EXTERN ~BDFRAIR~ 0
END

IF ~~ THEN BEGIN 4 // from: 0.1 2.0 2.1 2.2
  SAY #43666 /* ~Спасибо, <PRO_LADYLORD>. На мгновение, я подумал, что Роарку конец.~ */
  IF ~~ THEN DO ~SetGlobal("bd_205_status","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #43668 /* ~Пращнику освободителей повезло. Роарк получил камень в голову и упал со стены. С ним всё будет хорошо?~ */
  IF ~~ THEN EXTERN ~BDFRAIR~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #43676 /* ~Я думаю, что, возможно, освободители не такие уж везунчики. Взгляните на снаряд, поразивший Роарка.~ */
  IF ~~ THEN EXTERN ~BDFRAIR~ 1
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 50
END

IF ~~ THEN BEGIN 7 // from:
  SAY #43680 /* ~Я не понимаю этот язык. Ты понимаешь?~ */
  IF ~  IsValidForPartyDialogue("Khalid")
CheckStatGT(Player1,13,INT)
~ THEN REPLY #43681 /* ~Это не язык. Я всегда могу узнать шифр и это он. К сожалению, я не могу его расшифровывать.~ */ DO ~GiveItemCreate("bdscrl3a",Player1,0,0,0)
~ EXTERN ~BDKHALIJ~ 14
  IF ~  !IsValidForPartyDialogue("Khalid")
CheckStatGT(Player1,13,INT)
~ THEN REPLY #43681 /* ~Это не язык. Я всегда могу узнать шифр и это он. К сожалению, я не могу его расшифровывать.~ */ DO ~GiveItemCreate("bdscrl3a",Player1,0,0,0)
~ EXTERN ~BDFRAIR~ 3
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #43682 /* ~Это не язык. Это шифр, используемый бардами для тайной передачи сплетен туда и обратно.~ */ DO ~GiveItemCreate("bdscrl3b",Player1,0,0,0)
~ GOTO 9
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #43683 /* ~Нет. Дай мне свиток. Я постараюсь найти того, кто сможет.~ */ DO ~GiveItemCreate("bdscrl3a",Player1,0,0,0)
~ EXTERN ~BDKHALIJ~ 14
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #43683 /* ~Нет. Дай мне свиток. Я постараюсь найти того, кто сможет.~ */ DO ~GiveItemCreate("bdscrl3a",Player1,0,0,0)
~ EXTERN ~BDFRAIR~ 2
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #43684 /* ~Проклятье, я <PRO_CLASS>, а не писарь!~ */ DO ~GiveItemCreate("bdscrl3a",Player1,0,0,0)
~ EXTERN ~BDKHALIJ~ 14
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #43684 /* ~Проклятье, я <PRO_CLASS>, а не писарь!~ */ DO ~GiveItemCreate("bdscrl3a",Player1,0,0,0)
~ EXTERN ~BDFRAIR~ 2
  IF ~~ THEN REPLY #43685 /* ~Мне не интересно, что там написано. У меня есть дела поважнее.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.7
  SAY #43690 /* ~Эм... я думаю, что тогда оставлю тебя с этим. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #43691 /* ~Тогда бери. Ты наверняка извлечешь из него больше пользы, чем я.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #43693 /* ~Постой, Роарк. Ты должен знать... ты не был целью снаряда, который срубил тебя. Видишь, вот он.~ */
  IF ~~ THEN EXTERN ~BDFRAIR~ 1
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 50
END
