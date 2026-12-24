// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDOTILDA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDOTILDA~

IF ~  GlobalLT("bd_fists_attack","global",2)
AreaCheck("bd7100")
~ THEN BEGIN 0 // from:
  SAY #42794 /* ~<CHARNAME>. Что ты там видел<PRO_HIMHER>?~ */
  IF ~  Global("bd_bf_attack","global",1)
~ THEN REPLY #42795 /* ~Много освободителей и намного меньше жителей Бриджфорта. Но последние готовы нанести удар вместе с нами. Собери Пламенный Кулак. Пришло время дать бой крестовому походу.~ */ DO ~SetGlobal("bd_fists_attack","global",2)
~ GOTO 1
  IF ~  Global("bd_sdd225_asked","bd7100",0)
~ THEN REPLY #68891 /* ~Ты, кажется, нервничаешь, лейтенант. Всё в порядке?~ */ GOTO 9
  IF ~  Global("bd_sdd225_asked","bd7100",1)
Global("BD_SDD225","GLOBAL",0)
~ THEN REPLY #68892 /* ~Я хотел бы поговорить об этих «нерегулярниках».~ */ GOTO 12
  IF ~  GlobalGT("BD_SDD225","GLOBAL",0)
GlobalLT("BD_SDD225","GLOBAL",10)
~ THEN REPLY #68892 /* ~Я хотел бы поговорить об этих «нерегулярниках».~ */ GOTO 18
  IF ~~ THEN REPLY #42796 /* ~Много чего, но не всё, что мне хотелось. Я скоро отправлюсь туда снова.~ */ GOTO 4
  IF ~~ THEN REPLY #42797 /* ~Мне нечем с тобой поделиться.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #42798 /* ~Я передам капралу Дункану, чтобы он начал собирать всех и готовился к нападению.~ */
  IF ~~ THEN REPLY #42799 /* ~Сделай это немедленно. Я выйду и атакую с вами.~ */ GOTO 2
  IF ~~ THEN REPLY #58015 /* ~Отлично. Жди, пока не услышишь звуки боя из форта. Я собираюсь вернуться туда и сражаться на стороне защитников изнутри.~ */ GOTO 6
  IF ~~ THEN REPLY #42800 /* ~Постой. Я не готов<PRO_HIMHER> к битве... пока нет.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 7.0
  SAY #42801 /* ~Пламенный Кулак строимся! Мы отправляемся освобождать наших друзей! Битва за Бриджфорт начинается!~ */
  IF ~~ THEN DO ~SetGlobal("bd_fists_attack","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.5
  SAY #42802 /* ~Спасибо за помощь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4
  SAY #42803 /* ~Если узнаешь что-нибудь полезное, расскажи Дункану. Освободителей вдвое больше нас. Нам нужно любое преимущество, которое мы сможем использовать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #42804 /* ~Хорошо. Я не понимаю зачем тянуть, но герцоги сказали делать, как ты говоришь. Сообщи мне, когда будешь готов<PRO_HIMHER> выдвигаться.~ */
  IF ~~ THEN DO ~AddJournalEntry(59776,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1 7.4
  SAY #58016 /* ~Как прикажешь.~ */
  IF ~~ THEN DO ~AddJournalEntry(59776,INFO)
~ EXIT
END

IF ~  Global("bd_fists_attack","global",2)
AreaCheck("bd7100")
~ THEN BEGIN 7 // from:
  SAY #42805 /* ~Мы ждем, как ты приказал<PRO_HIMHER>.~ */
  IF ~~ THEN REPLY #42806 /* ~Больше не нужно ждать... Мы немедленно наступаем на лагерь освободителей.~ */ GOTO 2
  IF ~  Global("bd_sdd225_asked","bd7100",0)
~ THEN REPLY #68891 /* ~Ты, кажется, нервничаешь, лейтенант. Всё в порядке?~ */ GOTO 9
  IF ~  Global("bd_sdd225_asked","bd7100",1)
Global("BD_SDD225","GLOBAL",0)
~ THEN REPLY #68892 /* ~Я хотел бы поговорить об этих «нерегулярниках».~ */ GOTO 12
  IF ~  GlobalGT("BD_SDD225","GLOBAL",0)
GlobalLT("BD_SDD225","GLOBAL",10)
~ THEN REPLY #68892 /* ~Я хотел бы поговорить об этих «нерегулярниках».~ */ GOTO 18
  IF ~~ THEN REPLY #42807 /* ~Потерпите еще немного.~ */ GOTO 6
END

IF ~  AreaCheck("bd2000")
~ THEN BEGIN 8 // from:
  SAY #50539 /* ~С тобой мы обязательно победим.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1 7.1
  SAY #50540 /* ~Извини, что беспокою тебя, <PRO_SIRMAAM>. Можно с тобой поговорить?~ */
  IF ~~ THEN REPLY #50541 /* ~В чём дело?~ */ GOTO 11
  IF ~~ THEN REPLY #50542 /* ~Если сделаешь это быстро.~ */ GOTO 11
  IF ~~ THEN REPLY #50543 /* ~Прямо сейчас? Нет, не можешь.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.2 15.3
  SAY #50544 /* ~Возможно, позже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1
  SAY #50548 /* ~Это те полуорки, которые появились прошлой ночью и сказали, что хотят «крушить освободителей»... «нерегулярными», мы их называем. Никто, похоже, не считает, что их присоединение к нам - плохая идея, но я им не доверяю.~ */
  IF ~  !Race(LastTalkedToBy,HALFORC)
~ THEN REPLY #50549 /* ~Они говорят, что будут сражаться против освободителей. Почему вы не доверяете им?~ */ DO ~SetGlobal("bd_sdd225_asked","bd7100",1)
~ GOTO 12
  IF ~  Race(LastTalkedToBy,HALFORC)
~ THEN REPLY #50549 /* ~Они говорят, что будут сражаться против освободителей. Почему вы не доверяете им?~ */ DO ~SetGlobal("bd_sdd225_asked","bd7100",1)
~ GOTO 13
  IF ~~ THEN REPLY #50550 /* ~Ты рассказываешь мне об этом, потому что...?~ */ DO ~SetGlobal("bd_sdd225_asked","bd7100",1)
~ GOTO 15
  IF ~~ THEN REPLY #50551 /* ~Извини, мне нужно идти. Мы можем поговорить позже.~ */ DO ~SetGlobal("bd_sdd225_asked","bd7100",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 12 // from: 0.2 7.2 11.0
  SAY #50552 /* ~Ну, это полуорки - порочные, нецивилизованные твари.~ */
  IF ~~ THEN GOTO 14
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 12
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #56569 /* ~Ну, например, потому что они полуорки, поэтому они порочные и нецивилизованные. Не такие, как ТЫ, конечно... ты герой Врат Балдура. Ты другой.~ */
  IF ~~ THEN GOTO 15
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 12
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #50554 /* ~Реальная проблема в том, что мы ничего не знаем о них. Они могут быть шпионами, преступниками... кем угодно!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 11.2 13.0 14.0
  SAY #50558 /* ~Если ты ввяжешься с ними в драку, их обязательно отправят восвояси - никто не поверит, что это не они начали.~ */
  IF ~  !Race(LastTalkedToBy,HALFORC)
~ THEN REPLY #50559 /* ~Эти «нерегулярники» не сделали ничего плохого. Я не собираюсь драться с теми, кто может нам помочь против Каэлар, независимо от их расы.~ */ DO ~SetGlobal("BD_SDD225","GLOBAL",1)
AddJournalEntry(61775,QUEST)
~ GOTO 16
  IF ~  Race(LastTalkedToBy,HALFORC)
~ THEN REPLY #56570 /* ~Потому что я «другой» тип полуорка. Эти «нерегулярные» не сделали ничего плохого. Если ты действительно думаешь, что я буду потворствовать твоему предубеждению изгнать моих сородичей из наших рядов, тебе лучше ещё раз подумать.~ */ DO ~SetGlobal("BD_SDD225","GLOBAL",1)
AddJournalEntry(61775,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #50560 /* ~Прошло не меньше пятнадцати минут с тех пор, я пролил чью-то кровь. Считай, что с ними покончено.~ */ DO ~SetGlobal("BD_SDD225","GLOBAL",1)
AddJournalEntry(61775,QUEST)
~ GOTO 17
  IF ~~ THEN REPLY #50561 /* ~Я считаю, что эта дискуссия закончена.~ */ GOTO 10
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #50562 /* ~Если это так, как ты это видишь. Это будет на твоей совести, если они нас предадут.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 11.3 15.2
  SAY #50563 /* ~Я буду здесь, если понадоблюсь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 0.3 7.3
  SAY #50690 /* ~Полуорки всё ещё здесь?~ */
  IF ~  OR(3)
!Dead("BDKAVA")
!Dead("BDFARRL")
!Dead("BDREND")
Global("BD_SDD225","GLOBAL",5)
~ THEN REPLY #57028 /* ~Я поговорил с ними. Они не представляют для нас угрозы.~ */ GOTO 22
  IF ~  OR(3)
!Dead("BDKAVA")
!Dead("BDFARRL")
!Dead("BDREND")
Global("BD_SDD225","GLOBAL",3)
~ THEN REPLY #50691 /* ~Нет. Я убедил их уйти отсюда.~ */ GOTO 20
  IF ~  OR(3)
!Dead("BDKAVA")
!Dead("BDFARRL")
!Dead("BDREND")
Global("BD_SDD225","GLOBAL",4)
~ THEN REPLY #50692 /* ~К сожалению. Я пытался избавиться от них, но их было слишком много, чтобы справиться. Я бы присматривал за ними.~ */ GOTO 21
  IF ~  Global("BD_SDD225","GLOBAL",6)
~ THEN REPLY #59885 /* ~Я решил их убить. Они были слишком опасны, чтобы оставлять их в живых.~ */ GOTO 23
  IF ~~ THEN REPLY #50693 /* ~Пока ещё здесь.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.4
  SAY #50694 /* ~Дай мне знать, когда ситуация изменится.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #50695 /* ~Ха! Я знал, что ты справишься. Вот, возьми - пусть это не так много, но мы хотели бы выразить тебе нашу благодарность.~ */
  IF ~~ THEN DO ~AddJournalEntry(67462,QUEST_DONE)
SetGlobal("BD_SDD225","GLOBAL",99)
GivePartyGold(1000)
AddexperienceParty(6000)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 18.2
  SAY #50696 /* ~По крайне мере, ты попытался. Мы присмотрим за ними, можешь в этом не сомневаться.~ */
  IF ~~ THEN DO ~AddJournalEntry(67463,QUEST_DONE)
AddexperienceParty(6000)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 18.0
  SAY #57007 /* ~Значит если они предадут нас, это будет по твоей вине.~ */
  IF ~~ THEN DO ~AddJournalEntry(57240,QUEST_DONE)
SetGlobal("BD_SDD225","GLOBAL",10)
AddexperienceParty(6000)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 18.3
  SAY #59886 /* ~Ты их УБИЛ? Я этого не ожидала. Если ты считаешь, что так лучше, я спорить не буду. Вот твоя награда. Впрочем, это не плата за их убийство. Просто благодарность.~ */
  IF ~~ THEN DO ~AddJournalEntry(67461,QUEST_DONE)
SetGlobal("BD_SDD225","GLOBAL",99)
GivePartyGold(1000)
AddexperienceParty(6000)
~ EXIT
END
