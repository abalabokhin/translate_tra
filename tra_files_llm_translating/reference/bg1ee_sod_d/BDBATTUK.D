// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBATTUK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBATTUK~

IF ~  Global("BD_SDD251","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #51636 /* ~Стой, ни шагу больше, <PRO_RACE>.~ [BD51636] */
  IF ~  IsValidForPartyDialogue("MKHIIN")
Range("MKHIIN",100)
~ THEN REPLY #51637 /* ~Я <CHARNAME>, герой Врат Балдура. У меня есть дело к Освободительному походу.~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDSICKLY~ 0
  IF ~  OR(2)
!IsValidForPartyDialogue("MKHIIN")
!Range("MKHIIN",100)
~ THEN REPLY #51637 /* ~Я <CHARNAME>, герой Врат Балдура. У меня есть дело к Освободительному походу.~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDRAGGEM~ 1
  IF ~  IsValidForPartyDialogue("MKHIIN")
Range("MKHIIN",100)
~ THEN REPLY #51638 /* ~Ты думаешь, что можешь командовать члену священного Освободительного похода Каэлар? Мне стоило бы оторвать тебе голову за такое оскорбление!~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDSICKLY~ 0
  IF ~  OR(2)
!IsValidForPartyDialogue("MKHIIN")
!Range("MKHIIN",100)
~ THEN REPLY #51638 /* ~Ты думаешь, что можешь командовать члену священного Освободительного похода Каэлар? Мне стоило бы оторвать тебе голову за такое оскорбление!~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDSICKLY~ 2
  IF ~  IsValidForPartyDialogue("MKHIIN")
Range("MKHIIN",100)
~ THEN REPLY #51640 /* ~Хорошо, буду стоять, и ни каких шагов.~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDSICKLY~ 0
  IF ~  OR(2)
!IsValidForPartyDialogue("MKHIIN")
!Range("MKHIIN",100)
~ THEN REPLY #51640 /* ~Хорошо, буду стоять, и ни каких шагов.~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ GOTO 2
  IF ~  IsValidForPartyDialogue("MKHIIN")
Range("MKHIIN",100)
~ THEN REPLY #51642 /* ~Хорошо. Какие ещё предложения есть, чтобы ты пропустил меня вперёд, кроме как мучительно убить тебя?~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDSICKLY~ 0
  IF ~  OR(2)
!IsValidForPartyDialogue("MKHIIN")
!Range("MKHIIN",100)
~ THEN REPLY #51642 /* ~Хорошо. Какие ещё предложения есть, чтобы ты пропустил меня вперёд, кроме как мучительно убить тебя?~ */ DO ~SetGlobal("BD_SDD251","GLOBAL",1)
~ EXTERN ~BDRAGGEM~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51645 /* ~Заткнись, Раггемос! Я с этим сам разберусь! Ты, <CHARNAME>. Хочешь пройти, должен заплатить пошлину.~ [BD51645] */
  IF ~~ THEN REPLY #51646 /* ~Сколько?~ */ EXTERN ~BDSICKLY~ 3
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #51647 /* ~Ты идёшь по опасному пути, хобгоблин. Я слуга Каэлар Аргент. Вот, смотри, у меня есть её печать.~ */ GOTO 6
  IF ~~ THEN REPLY #51648 /* ~Тогда, я думаю, пройду где-нибудь в другом месте.~ */ GOTO 2
  IF ~  CheckStatGT(LastTalkedToBy,16,STR)
~ THEN REPLY #51649 /* ~Прочь с дороги, или тебе это дорого обойдётся, я обещаю тебе это.~ */ GOTO 4
  IF ~  !CheckStatGT(LastTalkedToBy,16,STR)
~ THEN REPLY #51649 /* ~Прочь с дороги, или тебе это дорого обойдётся, я обещаю тебе это.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.5 1.2
  SAY #51656 /* ~Постой... ты не хочешь драться?~ */
  IF ~~ THEN REPLY #51657 /* ~Нет, вообще-то, не хочу. Если мы больше не можем сделать и шагу вперёд, то так тому и быть.~ */ EXTERN ~BDSICKLY~ 1
  IF ~  CheckStatGT(LastTalkedToBy,16,STR)
~ THEN REPLY #51658 /* ~Я не хочу драться с тобой. Я имею в виду, посмотри на себя. Это не потребует МНОГО сил, не так ли?~ */ GOTO 4
  IF ~  !CheckStatGT(LastTalkedToBy,16,STR)
~ THEN REPLY #51658 /* ~Я не хочу драться с тобой. Я имею в виду, посмотри на себя. Это не потребует МНОГО сил, не так ли?~ */ GOTO 3
  IF ~  CheckStatGT(LastTalkedToBy,17,STR)
~ THEN REPLY #51659 /* ~Драться? Нет. Залить землю кровью гоблинов-идиотов? Да. О да.~ */ GOTO 11
  IF ~  !CheckStatGT(LastTalkedToBy,17,STR)
~ THEN REPLY #51659 /* ~Драться? Нет. Залить землю кровью гоблинов-идиотов? Да. О да.~ */ GOTO 13
END

IF ~~ THEN BEGIN 3 // from: 1.4 2.2
  SAY #51665 /* ~Тебе не нужно платить пошлину, если ты из освободителей. Ты из их числа?~ */
  IF ~~ THEN REPLY #51666 /* ~Я скорее заплачу, чем пролью твою кровь, хобгоблин. Сколько это мне обойдётся?~ */ EXTERN ~BDSICKLY~ 3
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #51667 /* ~Конечно! Какого дьявола мне быть в этом богом забытом месте, если только не с Освободительным походом?~ */ GOTO 7
  IF ~  !CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #51667 /* ~Конечно! Какого дьявола мне быть в этом богом забытом месте, если только не с Освободительным походом?~ */ EXTERN ~BDSICKLY~ 2
  IF ~  CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #51668 /* ~Если тебе от этого станет легче, да, я с Освободительным походом.~ */ GOTO 4
  IF ~  !CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #51668 /* ~Если тебе от этого станет легче, да, я с Освободительным походом.~ */ GOTO 13
  IF ~  CheckStatGT(LastTalkedToBy,16,STR)
~ THEN REPLY #51669 /* ~Я состою в Освободительном походе, своего рода. Но мой сильно отличается от Каэлар.~ */ GOTO 4
  IF ~  !CheckStatGT(LastTalkedToBy,16,STR)
~ THEN REPLY #51669 /* ~Я состою в Освободительном походе, своего рода. Но мой сильно отличается от Каэлар.~ */ GOTO 13
END

IF ~~ THEN BEGIN 4 // from: 1.3 2.1 3.3 3.5 5.4
  SAY #51670 /* ~Ай, ладно. Иди своей дорогой.~ */
  IF ~~ THEN DO ~AddJournalEntry(57027,INFO)
SetGlobal("bd_sdd251_ot_banter","bd5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #51680 /* ~Заткнись, Сикли! Я сам разберусь в этом. Так значит ты с Леди, да?~ */
  IF ~  PartyHasItem("BDMISC04")
CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #51681 /* ~Сомневаешься в этом? Вот, у меня есть её печать.~ */ GOTO 6
  IF ~  PartyHasItem("BDMISC04")
!CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #51681 /* ~Сомневаешься в этом? Вот, у меня есть её печать.~ */ EXTERN ~BDRAGGEM~ 3
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #51682 /* ~Я не думаю, что было бы ложью сказать, что я участвую в планах Каэлар.~ */ GOTO 7
  IF ~  !CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #51682 /* ~Я не думаю, что было бы ложью сказать, что я участвую в планах Каэлар.~ */ EXTERN ~BDRAGGEM~ 3
  IF ~  CheckStatGT(LastTalkedToBy,17,STR)
~ THEN REPLY #51683 /* ~Можешь считать так. Я бы не стал, так как я ценю точность, но если это убережёт меня от пошлины или драки, не стесняйся.~ */ GOTO 4
  IF ~  !CheckStatGT(LastTalkedToBy,17,STR)
~ THEN REPLY #51683 /* ~Можешь считать так. Я бы не стал, так как я ценю точность, но если это убережёт меня от пошлины или драки, не стесняйся.~ */ EXTERN ~BDRAGGEM~ 3
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #51684 /* ~Я ещё не с ней, но я с нетерпением жду момента, когда буду.~ */ GOTO 7
  IF ~  !CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #51684 /* ~Я ещё не с ней, но я с нетерпением жду момента, когда буду.~ */ EXTERN ~BDRAGGEM~ 3
END

IF ~~ THEN BEGIN 6 // from: 1.1 5.0
  SAY #51685 /* ~Да, есть, да, есть. Ладно тогда. Ты можешь пройти.~ */
  IF ~~ THEN DO ~AddJournalEntry(57027,INFO)
AddexperienceParty(2500)
SetGlobal("bd_sdd251_ot_banter","bd5000",11)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1 5.2 5.6
  SAY #51688 /* ~Ладно тогда. Можешь идти.~ */
  IF ~~ THEN DO ~AddJournalEntry(57027,INFO)
AddexperienceParty(2500)
SetGlobal("bd_sdd251_ot_banter","bd5000",11)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #51696 /* ~Ладно. Тогда проваливай.~ */
  IF ~~ THEN DO ~AddJournalEntry(57025,INFO)
SetGlobal("BD_SDD251","GLOBAL",3)
DisplayStringHead("bdraggem",51697)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #51698 /* ~Они не собираются платить! Взять их!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",10)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #51699 /* ~Что? Мы не будем тебе платить!~ */
  IF ~  CheckStatGT(LastTalkedToBy,15,STR)
~ THEN REPLY #51700 /* ~Это печально. Для тебя.~ */ GOTO 11
  IF ~  !CheckStatGT(LastTalkedToBy,15,STR)
~ THEN REPLY #51700 /* ~Это печально. Для тебя.~ */ GOTO 13
  IF ~~ THEN REPLY #51701 /* ~Создаётся впечатление, что мы зашли в тупик. Что ты предлагаешь нам теперь делать?~ */ GOTO 13
  IF ~~ THEN REPLY #51702 /* ~Ох, ты заплатишь, гоблин. Так или иначе.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 2.3 10.0 10.3
  SAY #51703 /* ~Давай просто это назовём ничьёй, а? Ты продолжишь свой путь, мы свой.~ */
  IF ~~ THEN REPLY #51704 /* ~Согласен.~ */ GOTO 12
  IF ~~ THEN REPLY #51705 /* ~Боюсь, что уже слишком поздно для этого. На данном этапе, я могу принять не что иное, как кровавую кончину. Ты можешь проткнуть себя сам своим мечём, или, если хочешь, я могу убить тебя. Что ты выбераешь?~ */ GOTO 13
  IF ~~ THEN REPLY #51706 /* ~Твой путь подошёл к концу, когда ты пересёк мне дорогу, гоблин.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #51707 /* ~Ладно. Тогда проваливай.~ */
  IF ~~ THEN DO ~AddJournalEntry(57027,INFO)
AddexperienceParty(2500)
SetGlobal("bd_sdd251_ot_banter","bd5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 2.4 3.4 3.6 10.1 10.2 11.1 11.2
  SAY #51708 /* ~Взять их!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",10)
Enemy()
~ EXIT
  IF ~  OR(2)
CheckStatGT(LastTalkedToBy,17,STR)
Kit(LastTalkedToBy,BARBARIAN)
~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",10)
SetGlobal("bd_sdd251_scared","bd5000",1)
SetGlobalTimer("BD_SDD251_ugmr08b_delay","bd5000",3)
DisplayStringHead("bdgobbo1",51709)
DisplayStringHead("bdgobbo2",51710)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #51726 /* ~Ха, у неё язык острый как нож. Следи за языком, сестричка. Мы с этим разберёмся.~ [BD51726] */
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #51727 /* ~Отойди в сторону, хобгоблин. Я не стану больше тебя предупреждать.~ */ EXTERN ~BDDORNJ~ 144
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #51727 /* ~Отойди в сторону, хобгоблин. Я не стану больше тебя предупреждать.~ */ EXTERN ~BDMKHIIJ~ 128
  IF ~~ THEN REPLY #51728 /* ~Хобгоблины считаются умными, да? Советую вам внимательно рассмотреть ваш следующий шаг ОЧЕНЬ тщательно.~ */ EXTERN ~BDMKHIIJ~ 129
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #51730 /* ~Как ужасно благородно с твоей стороны. Однако, вопрос: если ты собираешься «спасти» М'Кхиин, кто спасёт тебя?~ */ EXTERN ~BDDORNJ~ 144
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #51730 /* ~Как ужасно благородно с твоей стороны. Однако, вопрос: если ты собираешься «спасти» М'Кхиин, кто спасёт тебя?~ */ EXTERN ~BDMKHIIJ~ 128
END

IF ~~ THEN BEGIN 15 // from:
  SAY #51744 /* ~50 золотых с головы. И гоблин, мы не оставим одного из наших.~ */
  IF ~  !Class(Player1,FIGHTER_ALL)
!Class(Player1,RANGER_ALL)
!Class(Player1,PALADIN_ALL)
!IsValidForPartyDialogue("DORN")
~ THEN REPLY #51745 /* ~В таком случае, боюсь, у нас проблема.~ */ GOTO 16
  IF ~  !Class(Player1,FIGHTER_ALL)
!Class(Player1,RANGER_ALL)
!Class(Player1,PALADIN_ALL)
IsValidForPartyDialogue("DORN")
~ THEN REPLY #51745 /* ~В таком случае, боюсь, у нас проблема.~ */ EXTERN ~BDDORNJ~ 145
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
!IsValidForPartyDialogue("DORN")
~ THEN REPLY #51746 /* ~Тогда у нас проблема. Или, ещё точнее, у вас проблема.~ */ GOTO 16
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
IsValidForPartyDialogue("DORN")
~ THEN REPLY #51746 /* ~Тогда у нас проблема. Или, ещё точнее, у вас проблема.~ */ EXTERN ~BDDORNJ~ 145
  IF ~~ THEN REPLY #51747 /* ~Я дам тебе золото, но М'Кхиин сама себе хозяин. Она может остаться со мной или нет, как ей заблагорассудится.~ */ GOTO 17
  IF ~~ THEN REPLY #51748 /* ~Очень хорошо, М'Кхиин, иди с ними.~ */ EXTERN ~BDMKHIIJ~ 131
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.2
  SAY #51750 /* ~Да, я думаю, мы попытаемся. ПОКАЖЕМ ИМ!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",4)
SetGlobal("BDSDD251_TALK","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.4
  SAY #51752 /* ~Она гоблин. Она должна быть со своими подобными.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 130
END

IF ~  Global("BD_SDD251","GLOBAL",2)
~ THEN BEGIN 18 // from:
  SAY #56432 /* ~Пощады! Пощады!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",3)
~ EXTERN ~BDRAGGEM~ 10
END

IF ~~ THEN BEGIN 19 // from:
  SAY #56438 /* ~Сестрёнка, ух... мамулька. У тебя есть дар. Ты должна быть со своим народом. Присоединяйтесь к нам. Веди нас. С твоей силой мир может стать нашим.~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 11
END

IF ~~ THEN BEGIN 20 // from:
  SAY #56461 /* ~<PRO_RACE> издевается над призрачным танцором!~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 15
END

IF ~~ THEN BEGIN 21 // from:
  SAY #56462 /* ~Угу. Ага. Золото поможет тебе пройти. Всегда поможет.~ */
  IF ~~ THEN DO ~TakePartyGold(100)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #56463 /* ~Ладно. Послушай, сестрёнка. Когда тебе полностью надоест этот <PRO_RACE>, ты придёшь к Баттукс, да? У нас всегда найдётся место для тебя.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 136
END

IF ~~ THEN BEGIN 23 // from:
  SAY #56465 /* ~Мы получим больше золота с призрачным танцором на нашей стороне. Мы забираем её.~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 15
END
