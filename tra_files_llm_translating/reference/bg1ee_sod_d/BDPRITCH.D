// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPRITCH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPRITCH~

IF ~  Global("bd_pritchard_pissed","bd3000",3)
~ THEN BEGIN 0 // from:
  SAY #49833 /* ~Что здесь чёрт побери происходит?~ [BD49833] */
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49834 /* ~Притчард Гарднерсон, я так полагаю?~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ EXTERN ~BDGLINTJ~ 28
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49834 /* ~Притчард Гарднерсон, я так полагаю?~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ GOTO 1
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49835 /* ~Успокойся, друг. Опасность миновала.~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ EXTERN ~BDGLINTJ~ 28
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49835 /* ~Успокойся, друг. Опасность миновала.~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ GOTO 10
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49836 /* ~Прошу прощения, ты кто?~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ EXTERN ~BDGLINTJ~ 28
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49836 /* ~Прошу прощения, ты кто?~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ GOTO 6
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49837 /* ~Эти мужчины были предателями, работающие на Каэлар. Я их убил.~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ EXTERN ~BDGLINTJ~ 28
  IF ~  !IsValidForPartyDialogue("Glint")
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49837 /* ~Эти мужчины были предателями, работающие на Каэлар. Я их убил.~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ GOTO 4
  IF ~  !IsValidForPartyDialogue("Glint")
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49837 /* ~Эти мужчины были предателями, работающие на Каэлар. Я их убил.~ */ DO ~SetGlobal("bd_pritchard_pissed","bd3000",2)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #49838 /* ~ГарднерсонСОН. Объяснись! Почему ты убил этих мужчин?~ [BD49838] */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49839 /* ~Они планировали покушение на тебя.~ */ GOTO 4
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49839 /* ~Они планировали покушение на тебя.~ */ GOTO 3
  IF ~~ THEN REPLY #49840 /* ~Это была самооборона. Они набросились на меня, мне пришлось ответить тем же.~ */ GOTO 3
  IF ~  !Race([PC],GNOME)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #49841 /* ~Герой Врат Балдура не должен отчитываться перед тобой, гном.~ */ GOTO 9
  IF ~  !Race([PC],GNOME)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #49841 /* ~Герой Врат Балдура не должен отчитываться перед тобой, гном.~ */ GOTO 7
  IF ~  Race([PC],GNOME)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #49842 /* ~Герой Врат Балдура не должен отчитываться перед тобой.~ */ GOTO 9
  IF ~  Race([PC],GNOME)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #49842 /* ~Герой Врат Балдура не должен отчитываться перед тобой.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #49844 /* ~Глинт? Что ты тут делаешь? Что происходит? Кто-то сейчас же объяснит мне это!~ [BD49844] */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49845 /* ~Простите, что я говорю это, мастер Гарднерсонсон, но эти мужчины планировали покушение на вас.~ */ GOTO 4
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49845 /* ~Простите, что я говорю это, мастер Гарднерсонсон, но эти мужчины планировали покушение на вас.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #49846 /* ~Глинт? Ты не мог бы объяснить это своему кузену?~ */ EXTERN ~BDGLINTJ~ 29
  IF ~~ THEN REPLY #49847 /* ~Это достаточно просто... эти мужчины напали на меня. Я ответил им тем же. Ты видишь результат.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #49848 /* ~Я <CHARNAME>, герой Врат Балдура. Я перед тобой не отчитываюсь. Если у тебя с этим проблемы, обращайся к Пламенному Кулаку. Я здесь по воле Великих Герцогов.~ */ GOTO 9
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #49848 /* ~Я <CHARNAME>, герой Врат Балдура. Я перед тобой не отчитываюсь. Если у тебя с этим проблемы, обращайся к Пламенному Кулаку. Я здесь по воле Великих Герцогов.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.8 1.1 1.2 2.1 6.0 10.0 10.1
  SAY #49849 /* ~Что? Я в это не верю.~ */
  IF ~~ THEN REPLY #49850 /* ~Я понимаю, почему ты не хочешь верить. Тем не менее, я говорю правду. Если ты мне не веришь, обращайся к Пламенному Кулаку. Я здесь по воле Великих Герцогов.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49851 /* ~Очень жаль, но это не означает, что я говорю неправду.~ */ GOTO 7
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49851 /* ~Очень жаль, но это не означает, что я говорю неправду.~ */ GOTO 8
  IF ~~ THEN REPLY #49852 /* ~Ты хочешь сказать, что герой Врат Балдура врёт?~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 0.7 1.0 2.0 2.3 6.1
  SAY #49853 /* ~Что...? Я... я не верю в это.~ */
  IF ~~ THEN REPLY #49854 /* ~Я понимаю, почему ты не хочешь верить. Тем не менее, я говорю правду. Если ты мне не веришь, обращайся к Пламенному Кулаку. Я здесь по воле Великих Герцогов.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49855 /* ~Мне жаль слышать это. Но, хочешь - верь, хочешь - нет, я говорю правду.~ */ GOTO 7
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49855 /* ~Мне жаль слышать это. Но, хочешь - верь, хочешь - нет, я говорю правду.~ */ GOTO 8
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #49856 /* ~Мне без разницы, во что ты там веришь. Пошёл прочь.~ */ GOTO 7
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #49856 /* ~Мне без разницы, во что ты там веришь. Пошёл прочь.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 2.5 3.0 4.0 10.3
  SAY #49857 /* ~Да, да. Я так и поступлю, вот увидишь.~ */
  IF ~~ THEN DO ~AddJournalEntry(71136,QUEST)
AddJournalEntry(71137,QUEST_DONE)
SaveLocation("LOCALS","bd_default_loc",[1470.770])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #49858 /* ~Притчард Гарднерсонсон, лейтенант ополчения Даггерфорда. Кто ты такой, чёрт возьми?~ [BD49858] */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49859 /* ~Я <CHARNAME>. Мне жаль, что я тот, кто тебе это сообщает, но эти мужчины желали тебе зла. Они планировали убить тебя.~ */ GOTO 3
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49859 /* ~Я <CHARNAME>. Мне жаль, что я тот, кто тебе это сообщает, но эти мужчины желали тебе зла. Они планировали убить тебя.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #49860 /* ~Меня зовут <CHARNAME>. Другие называют спасите<PRO_SONDAUGHTER> Врат Балдура. А как ты предпочитаешь?~ */ GOTO 9
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #49860 /* ~Меня зовут <CHARNAME>. Другие называют спасите<PRO_SONDAUGHTER> Врат Балдура. А как ты предпочитаешь?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 1.4 1.6 3.1 4.1 4.3 6.3
  SAY #49861 /* ~Это... это... это ещё не конец! Мы ещё не закончили, ты и я!~ */
  IF ~~ THEN DO ~AddJournalEntry(71136,QUEST)
AddJournalEntry(71137,QUEST_DONE)
SaveLocation("LOCALS","bd_default_loc",[1470.770])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.2 4.2 4.4
  SAY #49862 /* ~Ты убил членов ополчения Даггерфорда! Это станет твоей последней ошибкой, которую ты сделаешь за долгое время.~ */
  IF ~~ THEN DO ~AddJournalEntry(71136,QUEST)
AddJournalEntry(71137,QUEST_DONE)
SaveLocation("LOCALS","bd_default_loc",[1470.770])
SetGlobal("bd_retreat","locals",1)
Wait(2)
DisplayStringHead(Myself,49871)
Wait(3)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.3 1.5 2.4 3.3 6.2 10.2
  SAY #49863 /* ~Герой...? Нет, нет, я не... простите меня, милорд. Я просто... растерялся из-за всего этого. Я... я позволю тебе продолжить свой путь.~ */
  IF ~~ THEN DO ~AddJournalEntry(71136,QUEST)
AddJournalEntry(71137,QUEST_DONE)
SaveLocation("LOCALS","bd_default_loc",[1470.770])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.3
  SAY #49864 /* ~Опасность? Какая опасность? О чём ты говоришь?~ */
  IF ~~ THEN REPLY #49865 /* ~Эти вероломные трусы планировали убийство члена ополчения Даггерфорда по имени Гарднерсон.~ */ GOTO 3
  IF ~~ THEN REPLY #49866 /* ~Это была самооборона. Эти мужчины набросились на меня. У меня не было выбора, как ответить им тем же.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #49867 /* ~Герой Врат Балдура не отчитывается перед тобой. Если у тебя с этим проблемы, обращайся к Пламенному Кулаку.~ */ GOTO 9
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #49867 /* ~Герой Врат Балдура не отчитывается перед тобой. Если у тебя с этим проблемы, обращайся к Пламенному Кулаку.~ */ GOTO 5
END

IF ~  See("bdstoneh")
Global("BD_SDD215_PRITCHARD","GLOBAL",0)
!HPPercentLT(Myself,95)
GlobalLT("bd_pritchard_pissed","bd3000",2)
~ THEN BEGIN 11 // from:
  SAY #49876 /* ~Если мы выдвинемся сейчас, мы можем застать воинов Каэлар врасплох!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",1)
AddJournalEntry(52041,QUEST)
~ EXTERN ~BDSTONEH~ 1
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",1)
AddJournalEntry(52040,QUEST)
~ EXTERN ~BDSTONEH~ 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #49884 /* ~ГарднерсонСОН. А ты кто такой?~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #49886 /* ~Мы знакомы. К большому моему сожалению.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~BDSTONEH~ 3
END

IF ~~ THEN BEGIN 14 // from:
  SAY #49888 /* ~Ах, точно. Ты тот, у кого был... инцидент у моста Боарескир. Откуда ты знаешь моё имя?~ [BD49888] */
  IF ~  Global("bd_glint_plot","global",1)
~ THEN REPLY #49889 /* ~Мне кажется, что я знаю твоего родственника. Глинт?~ */ GOTO 15
  IF ~  OR(2)
Global("SDD215_KILL_PRITCHARD","GLOBAL",3)
Global("SDD215_KILL_PRITCHARD","GLOBAL",4)
~ THEN REPLY #49890 /* ~За углом пара мужчин, которые попросили меня убить тебя. Дамиус и Семпек, ты их знаешь?~ */ GOTO 17
  IF ~  OR(2)
Global("SDD215_KILL_PRITCHARD","GLOBAL",3)
Global("BD_SDD215_PRITCHARD","GLOBAL",4)
~ THEN REPLY #49891 /* ~Меня попросили найти тебя и отвести к интенданту Белегарм. У него есть гномический предмет, который, по его мнению, может заинтересовать тебя.~ */ GOTO 18
  IF ~~ THEN REPLY #49892 /* ~Я, должно быть, где-то его услышал. Прошу прощения.~ */ GOTO 19
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #49893 /* ~Мой кузен здесь? Проклятие. Спрячь золото. Полагаю, мне лучше найти его и поприветстовать. Мы продолжим эту дискуссию позже, Хейтер.~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 4
END

IF ~~ THEN BEGIN 16 // from:
  SAY #49895 /* ~Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.1 25.3
  SAY #49896 /* ~ЧТО? Эти неблагодарные свиньи, я их выпотрошу и четвертую!~ */
  IF ~~ THEN DO ~ActionOverride("bddagf21",EscapeArea())
ActionOverride("bddagf22",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  See("bdstoneh")
~ THEN EXTERN ~BDSTONEH~ 5
END

IF ~~ THEN BEGIN 18 // from: 14.2 25.1
  SAY #49905 /* ~Интересно. Веди.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",5)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 14.3
  SAY #49906 /* ~Всего хорошего. А теперь, Хейтер, где же мы были?~ */
  IF ~~ THEN DO ~DisplayStringHead("bdstoneh",49907)
~ EXIT
END

IF ~  GlobalLT("BD_SDD215_PRITCHARD","GLOBAL",2)
IsValidForPartyDialogue("Glint")
GlobalLT("bd_pritchard_pissed","bd3000",2)
~ THEN BEGIN 20 // from:
  SAY #49910 /* ~Глинт? Что ты тут делаешь?~ [BD49910] */
  IF ~~ THEN REPLY #49911 /* ~Он искал тебя, Притчард.~ */ DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",2)
SetGlobal("bd_glint_pritchard","bd3000",1)
~ EXTERN ~BDGLINTJ~ 31
  IF ~~ THEN REPLY #49912 /* ~Глинт, я позволю тебе объяснить.~ */ DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",2)
SetGlobal("bd_glint_pritchard","bd3000",1)
~ EXTERN ~BDGLINTJ~ 31
  IF ~~ THEN REPLY #49913 /* ~Он уходит. Как и я.~ */ DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",2)
SetGlobal("bd_glint_pritchard","bd3000",1)
~ EXTERN ~BDGLINTJ~ 34
END

IF ~~ THEN BEGIN 21 // from:
  SAY #49915 /* ~Я осмелюсь сказать, что да. Я высокопоставленный член ополчения Даггерфорда. Нас послали сюда, чтобы разобраться с этой помешанной Каэлар.~ */
  IF ~~ THEN REPLY #49916 /* ~Как и нас. Я <CHARNAME>.~ */ GOTO 22
  IF ~~ THEN REPLY #49917 /* ~И как продвигаются дела?~ */ GOTO 24
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #49918 /* ~Тем не менее Каэлар продолжает мешать вам.~ */ EXTERN ~BDBAELOJ~ 19
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #49918 /* ~Тем не менее Каэлар продолжает мешать вам.~ */ GOTO 24
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #49919 /* ~Я слышал о тебе. Ты был причастен в том... инциденте на Мосту Боарескир.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 32
END

IF ~~ THEN BEGIN 23 // from:
  SAY #49921 /* ~Они в порядке, Глинт. Мать и отец, оба в порядке. Передай тётушке в следующий раз, когда увидишь её. А теперь, прошу прощения. У меня есть важные дела, которые трубуют моего внимания. Мы можем поговорить нормально, когда эта ситуация с Каэлар будет окончательно решена.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.1 21.3
  SAY #49922 /* ~Было бы намного лучше, если у командиров лагеря была бы либо хоть какая-то капля смелости, либо намёк на интелект. Мы могли бы покончить с этой осадой за один день, после чего выступили бы и ударили с высокой точностью.~ [BD49922] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 33
END

IF ~  GlobalLT("BD_SDD215_PRITCHARD","GLOBAL",5)
!HPPercentLT(Myself,95)
GlobalLT("bd_pritchard_pissed","bd3000",2)
~ THEN BEGIN 25 // from:
  SAY #60770 /* ~Мы обсуждаем важные стратегические моменты. Что тебе нужно?~ [BD60770] */
  IF ~~ THEN REPLY #60771 /* ~Ничего такого, что не могло бы подождать. Прошу прощения за то, что прервал вас.~ */ GOTO 27
  IF ~  !See("bdstoneh")
OR(2)
Global("SDD215_KILL_PRITCHARD","GLOBAL",3)
Global("BD_SDD215_PRITCHARD","GLOBAL",4)
~ THEN REPLY #60772 /* ~Интендант Белегарм велел мне найти тебя. У него есть гномья вещица, которая, как он полагает, очень тебя заинтересует.~ */ DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",5)
~ GOTO 18
  IF ~  See("bdstoneh")
OR(2)
Global("SDD215_KILL_PRITCHARD","GLOBAL",3)
Global("BD_SDD215_PRITCHARD","GLOBAL",4)
~ THEN REPLY #60772 /* ~Интендант Белегарм велел мне найти тебя. У него есть гномья вещица, которая, как он полагает, очень тебя заинтересует.~ */ DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",5)
~ GOTO 26
  IF ~  OR(2)
Global("SDD215_KILL_PRITCHARD","GLOBAL",3)
Global("SDD215_KILL_PRITCHARD","GLOBAL",4)
~ THEN REPLY #60773 /* ~Я думал, ты знаешь, что я слышал о двух твоих ополченцах, Семпеке и Дамиусе, которые плели против тебя заговор.~ */ GOTO 17
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #60774 /* ~Мне ничего от тебя не нужно, карлик.~ */ GOTO 27
  IF ~  IsValidForPartyDialogue("glint")
Gender(Player1,MALE)
~ THEN REPLY #60774 /* ~Мне ничего от тебя не нужно, карлик.~ */ EXTERN ~BDGLINTJ~ 44
  IF ~  IsValidForPartyDialogue("glint")
Gender(Player1,FEMALE)
~ THEN REPLY #60774 /* ~Мне ничего от тебя не нужно, карлик.~ */ EXTERN ~BDGLINTJ~ 45
END

IF ~~ THEN BEGIN 26 // from: 25.2
  SAY #60775 /* ~О...А сейчас? Интригующе... Генерал Стоунхэнд, прощу прощения, мне пора.~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 12
END

IF ~~ THEN BEGIN 27 // from: 25.0 25.4
  SAY #60778 /* ~Если тебе нечего пожертвовать, проваливай. У меня нет времени на пустые беседы.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD215_PRITCHARD","GLOBAL",5)
!HPPercentLT(Myself,95)
!Range("BDBELEGA",50)
Global("BD_TALK","LOCALS",0)
~ THEN BEGIN 28 // from:
  SAY #49951 /* ~Я думал, что интендант был там.~ */
  IF ~~ THEN DO ~SetGlobal("BD_TALK","LOCALS",1)
~ EXIT
END

IF ~  Global("BD_SDD215_PRITCHARD","GLOBAL",5)
!HPPercentLT(Myself,95)
Range("BDBELEGA",50)
Global("BD_TALK","LOCALS",0)
~ THEN BEGIN 29 // from:
  SAY #49952 /* ~Итак, этот предмет от твоего интенданта для меня... что это?~ */
  IF ~~ THEN DO ~SetGlobal("BD_TALK","LOCALS",1)
~ EXIT
END

IF ~  Global("BD_SDD215_PRITCHARD","GLOBAL",5)
!HPPercentLT(Myself,95)
Global("BD_TALK","LOCALS",1)
~ THEN BEGIN 30 // from:
  SAY #49953 /* ~<CHARNAME>? Что за предмет?~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("BD_SDD215_PRITCHARD","GLOBAL",5)
HPPercentLT(Myself,95)
GlobalLT("BD_TALK","LOCALS",2)
~ THEN BEGIN 31 // from:
  SAY #49954 /* ~Что ты делаешь...?~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #49955 /* ~Помогите! Кто-нибудь, помогите мне!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",5)
SetGlobal("BD_TALK","LOCALS",2)
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
  IF ~  Detect([NEUTRAL.0.0.0.ALLIES])
Global("BD_SDD215_PRITCHARD","GLOBAL",5)
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",5)
SetGlobal("BD_TALK","LOCALS",2)
ReputationInc(-2)
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
  IF ~  !GlobalLT("BD_SDD215_PRITCHARD","GLOBAL",3)
!GlobalGT("BD_SDD215_PRITCHARD","GLOBAL",5)
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",5)
SetGlobal("BD_TALK","LOCALS",2)
ReputationInc(-2)
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
  IF ~  GlobalLT("BD_SDD215_PRITCHARD","GLOBAL",3)
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
SetGlobal("BD_TALK","LOCALS",2)
ReputationInc(-2)
EscapeAreaObject("npc_exit")
~ EXIT
END

IF ~  Global("BD_SDD215_PRITCHARD","GLOBAL",5)
HPPercentLT(Myself,50)
~ THEN BEGIN 33 // from:
  SAY #49956 /* ~Помилуй! Пожалуйста, прояви милосердие, прошу тебя!~ [BD49956] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",6)
ChangeEnemyAlly(Myself,NEUTRAL)
~ GOTO 34
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
ChangeEnemyAlly(Myself,NEUTRAL)
~ EXTERN ~BDGLINTJ~ 51
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #49958 /* ~Оставь меня в живых, прощу, прошу! Я хочу жить!~ */
  IF ~~ THEN REPLY #49959 /* ~Ты будешь жить. Иди, уходи из этого лагеря. Возвращайся в Даггерфорд, к своей семье и никогда не рассказывай, что тут произошло. Ты меня понял?~ */ GOTO 35
  IF ~~ THEN REPLY #49960 /* ~Это прискорбно, так как ты не будешь.~ */ GOTO 36
  IF ~~ THEN REPLY #49961 /* ~Как сильно? Во сколько ты оцениваешь свою жалкую жизнь?~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #49962 /* ~Да, милорд. Спасибо, спасибо вам!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
ClearAllActions()
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  InParty("glint")
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
ClearAllActions()
AddJournalEntry(52047,QUEST)
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  !Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN DO ~AddJournalEntry(71140,QUEST)
SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
ClearAllActions()
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  InParty("glint")
!Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
ClearAllActions()
AddJournalEntry(52047,QUEST)
AddJournalEntry(71140,QUEST)
EscapeAreaObject("npc_exit")
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 34.1 34.2
  SAY #49963 /* ~Вот, возьми этот кинжал. Это семейная реликвия, самая ценная вещь, которая у меня есть. Пожалуйста, возьми его и оставь меня в живых.~ */
  IF ~~ THEN REPLY #56564 /* ~Давай его сюда и проваливай.~ */ GOTO 37
  IF ~~ THEN REPLY #56565 /* ~Найдём компромисс. Я заберу нож, но не позволю тебе жить.~ */ GOTO 38
  IF ~~ THEN REPLY #56566 /* ~Ты мне отвратителен. Смерть слишком хороша для тебя, но этого будет достаточно.~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #56567 /* ~Благодарю, <PRO_SIRMAAM>. Баравар, благословит вас, спасибо вам, большое спасибо.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
GiveItem("BDSW1H07",LastTalkedToBy)
ClearAllActions()
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  InParty("glint")
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
GiveItem("BDSW1H07",LastTalkedToBy)
ClearAllActions()
AddJournalEntry(52047,QUEST)
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  !Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN DO ~AddJournalEntry(71140,QUEST)
SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
GiveItem("BDSW1H07",LastTalkedToBy)
ClearAllActions()
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  InParty("glint")
!Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",7)
GiveItem("BDSW1H07",LastTalkedToBy)
ClearAllActions()
AddJournalEntry(52047,QUEST)
AddJournalEntry(71140,QUEST)
EscapeAreaObject("npc_exit")
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 36.1 36.2
  SAY #56568 /* ~Я не храбрец, но я буду сражаться, если придётся. Я буду бороться за свою жизнь. Защищайся!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
  IF ~  !Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN DO ~AddJournalEntry(71140,QUEST)
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 39 // from:
  SAY #49964 /* ~Глинт! Кузен! Что происходит... я не понимаю...~ [BD49964] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 52
END

IF ~~ THEN BEGIN 40 // from:
  SAY #49966 /* ~Но... почему?~ */
  IF ~~ THEN REPLY #49967 /* ~Глинт боится за твою жизнь, Притчард. Здесь есть люди, которые хотят навредить тебе, даже больше, чем тебе сейчас. В это, правда, может быть трудно поверить, но мы сделали это во имя любви.~ */ EXTERN ~BDGLINTJ~ 53
  IF ~~ THEN REPLY #49968 /* ~Это для твоего же блага.~ */ EXTERN ~BDGLINTJ~ 53
  IF ~~ THEN REPLY #49969 /* ~Это место не для гнома, подобного тебе.~ */ EXTERN ~BDGLINTJ~ 53
END

IF ~~ THEN BEGIN 41 // from:
  SAY #49971 /* ~Это должен был быть мой шанс... Я собирался проявить себя...~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 54
END

IF ~~ THEN BEGIN 42 // from:
  SAY #49973 /* ~Хорошо, хорошо. Я уйду. Вот, возьми этот кинжал. Он принадлежал отцу. Он использовал его во время последних двух воин Драконьего Копья. Он в данный момент только подходит Гарднерсонсону, чтобы сражаться и владеть им. Всего хорошего, кузен. Прощай.~ [BD49973] */
  IF ~~ THEN DO ~GiveItem("BDSW1H07",LastTalkedToBy)
~ EXTERN ~BDGLINTJ~ 55
END

IF ~~ THEN BEGIN 43 // from:
  SAY #60755 /* ~Оно тебе не нравится.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 56
END

IF ~~ THEN BEGIN 44 // from:
  SAY #60757 /* ~Ты не станешь его использовать. Ладно, хорошо. Ты священник. Я всё понимаю. ~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #60758 /* ~Я ухожу. Удачи тебе в... Ну ты знаешь. Во всём этом. Прощай. ~ */
  IF ~~ THEN DO ~ClearAllActions()
AddJournalEntry(52048,QUEST)
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  !Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN DO ~ClearAllActions()
AddJournalEntry(52048,QUEST)
AddJournalEntry(71140,QUEST)
EscapeAreaObject("npc_exit")
~ EXIT
END
