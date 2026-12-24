// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JAHEIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JAHEIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 3 2 5 4 even though they appear after this state */
~  False()
~ THEN BEGIN 0 // from:
  SAY #16687 /* ~Очень сомневаюсь в правильности твоего решения, но выбор за тобой. В тебе есть задатки лидерства, и я буду рада помочь тебе в будущем.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("JaheiP")
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 3 2 5 4 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16688 /* ~Очень сомневаюсь в правильности твоего решения, но выбор за тобой. В тебе есть задатки лидерства, и я буду рада помочь тебе в будущем. Пойдем, Кхалид, нам пора уходить.~ */
  IF ~~ THEN DO ~ActionOverride("Khalid",ChangeAIScript("",DEFAULT))
ActionOverride("Khalid",LeaveParty())
ActionOverride("Khalid",SetDialogue("KhaliP"))
LeaveParty()
SetDialogue("JaheiP")
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 4 even though they appear after this state */
~  HappinessLT(Myself,-290)
!InParty("Khalid")
~ THEN BEGIN 2 // from:
  SAY #16689 /* ~Может, это и к лучшему. Пожалуй, я отправлюсь куда-нибудь еще, поскольку тебе, как мне кажется, уже не помочь. У тебя ум Гориона, но тебе не хватает его мудрости.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~  HappinessLT(Myself,-290)
InParty("Khalid")
~ THEN BEGIN 3 // from:
  SAY #16690 /* ~Может, это и к лучшему. Пожалуй, я отправлюсь куда-нибудь еще, поскольку тебе, как мне кажется, уже не помочь. У тебя ум Гориона, но тебе не хватает его мудрости. Пойдем, Кхалид, для нас найдется место получше.~ */
  IF ~~ THEN DO ~ActionOverride("Khalid",ChangeAIScript("",DEFAULT))
ActionOverride("Khalid",LeaveParty())
ActionOverride("Khalid",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  GlobalTimerExpired("Jaheira","GLOBAL")
Global("Chapter","GLOBAL",1)
Global("GoToNashkell","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #17216 /* ~Как бы меня ни восхищало твое желание идти своим собственным путем, но сейчас я настаиваю на немедленном отправлении в Нашкель.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Jaheira","GLOBAL",FOUR_DAYS)
SetGlobal("GoToNashkell","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Jaheira","GLOBAL")
Global("Chapter","GLOBAL",1)
Global("GoToNashkell","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17217 /* ~Мы всё еще не попали в Нашкель. Откуда в тебе столько лени? Горион был человеком дела.~ */
  IF ~~ THEN DO ~SetGlobal("GoToNashkell","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #24878 /* ~~ */
  IF ~~ THEN EXTERN ~DORN~ 16
END

IF ~~ THEN BEGIN 7 // from:
  SAY #26958 /* ~Расследование деятельности Железного Трона
Я согласился выполнить задание для герцога Эльтана. Теперь мне нужно проникнуть в штаб-квартиру Железного Трона во Вратах Балдура.~ */
  IF ~~ THEN EXTERN ~NEMEKLIN~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #28173 /* ~Следи за своим тоном, когда разговариваешь со мной, полурослик. А то я не побрезгую всадить посох меж твоих ягодиц.~ [NEE2G] */
  IF ~~ THEN EXTERN ~NEMEKLIN~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28313 /* ~Не думаю, что Горион одобрил бы твое сплочение с подобными личностями, <CHARNAME>. Ты продолжаешь отклоняться от того, чему он учил тебя, и это не сулит ничего хорошего.~ */
  IF ~~ THEN EXTERN ~DORN~ 16
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30393 /* ~Ты на меня смотришь, черный страж? Я слежу за тобой.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 99
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30540 /* ~Зачем ты говоришь такую ложь, <CHARNAME>? Я никогда...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 150
END

IF ~~ THEN BEGIN 12 // from:
  SAY #30393 /* ~Ты на меня смотришь, черный страж? Я слежу за тобой.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 190
END

IF ~~ THEN BEGIN 13 // from:
  SAY #30540 /* ~Зачем ты говоришь такую ложь, <CHARNAME>? Я никогда...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 241
END

IF ~~ THEN BEGIN 14 // from:
  SAY #32822 /* ~Сенияд. Рада снова тебя видеть.~ */
  IF ~~ THEN EXTERN ~SENIYA~ 7
END

IF ~~ THEN BEGIN 15 // from:
  SAY #32824 /* ~Это меньшее, что я могла бы сделать. <CHARNAME>?~ */
  IF ~~ THEN REPLY #960 /* ~Извини, Алдет, но я на стороне друидов. У них есть прекрасный бальзам из алоэ, образцы которого они раздают, а мое одеяние немного натирает, понимаешь?~ */ EXTERN ~ALDETH~ 6
  IF ~~ THEN REPLY #961 /* ~Тебе не кажется, что ты слишком груб, Сенияд? Я не могу просто позволить тебе убить Алдета. Ну же, почему бы нам не прийти к мирному решению?~ */ EXTERN ~SENIYA~ 1
END

IF ~~ THEN BEGIN 16 // from:
  SAY #32825 /* ~Нет! <CHARNAME>, не проси меня об этом. Я на такое не пойду!~ */
  IF ~  False()
~ THEN REPLY #32826 /* ~Тогда ты разделишь их судьбу!~ */ DO ~EndCutSceneMode()
ActionOverride("Aldeth",MoveToPoint([2428.1899]))
ActionOverride("Aldeth",Face(SE))
ActionOverride("Seniyad",Enemy())
ActionOverride("Seniyad",Shout(1))
ActionOverride("Khalid",LeaveParty())
LeaveParty()
ActionOverride("Khalid",Enemy())
Enemy()
~ EXIT
  IF ~~ THEN REPLY #32842 /* ~А я прошу тебя, Джахейра.~ */ GOTO 18
  IF ~~ THEN REPLY #32827 /* ~Должен же быть способ разрешить это без кровопролития.~ */ EXTERN ~SENIYA~ 10
  IF ~~ THEN REPLY #32828 /* ~Твоя взяла. Алдет, мои руки связаны.~ */ EXTERN ~ALDETH~ 6
END

IF ~~ THEN BEGIN 17 // from:
  SAY #32833 /* ~Всего хорошего, Сенияд. Всего хорошего.~ */
  IF ~~ THEN DO ~AddexperienceParty(2000)
SetGlobal("SeniyadXP","GLOBAL",1)
EraseJournalEntry(26820)
AddJournalEntry(27430,QUEST_DONE)
ActionOverride("Seniyad",Shout(3))
ActionOverride("Seniyad",EscapeAreaObject("druid_escape"))
~ EXIT
  IF ~  Global("DefusedDruids","GLOBAL",1)
~ THEN DO ~AddexperienceParty(1000)
SetGlobal("SeniyadXP","GLOBAL",1)
ActionOverride("Seniyad",Shout(3))
ActionOverride("Seniyad",EscapeAreaObject("druid_escape"))
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #32843 /* ~Я не могу, <CHARNAME>. Если ты собираешься это сделать, тогда без меня.~ */
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN EXTERN ~KHALIJ~ 11
  IF ~~ THEN REPLY #32845 /* ~Значит, так тому и быть.~ */ DO ~EndCutSceneMode()
ActionOverride("Aldeth",MoveToPoint([2428.1899]))
ActionOverride("Aldeth",Face(SE))
ActionOverride("Seniyad",Enemy())
ActionOverride("Seniyad",Shout(1))
ActionOverride("Khalid",LeaveParty())
LeaveParty()
ActionOverride("Khalid",EscapeArea())
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #32827 /* ~Должен же быть способ разрешить это без кровопролития.~ */ EXTERN ~SENIYA~ 10
  IF ~~ THEN REPLY #32828 /* ~Твоя взяла. Алдет, мои руки связаны.~ */ EXTERN ~ALDETH~ 6
END

IF ~~ THEN BEGIN 19 // from:
  SAY #32831 /* ~Боюсь, что нет.~ */
  IF ~~ THEN EXTERN ~SENIYA~ 9
END
