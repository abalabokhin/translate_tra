// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : EDWINJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~EDWINJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Dead("Dynaheir")
Global("DynaheirDeath","GLOBAL",0)
Global("BeenInPartyTogether","GLOBAL",0)
Global("EdwinReward","GLOBAL",1)
Global("bd_accepted_edwin_quest","GLOBAL",1)
OR(3)
Global("KickDynaheirOut","GLOBAL",1)
Global("FindDynaheir","GLOBAL",2)
NextTriggerObject("dynaheir")
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16738 /* ~Итак, ведьма Динахейр мертва! Я думал, она более могущественна, раз оказалась так далеко от своей родины. Зачем она вообще приходила сюда? Ее гибель это не мат, как я надеялся, а только шах. Что? Что ты хочешь?! (Ах да, вопрос оплаты, хотя я начинаю сомневаться, что <PRO_HISHER> вклад был настолько существенным. И всё же за беспокойство нужно как-то заплатить, хотя бы, чтобы успокоить <PRO_HISHER>.) Поскольку мы не обговаривали цену, то, как оплату, я предлагаю свои услуги в качестве волшебника в течение года. Уверен, ты согласишься, что мое наставление будет для тебя гораздо ценнее, чем любая денежная сумма.~ */
  IF ~~ THEN REPLY #16739 /* ~Думаю, этого будет достаточно, хотя это и не совсем честно.~ */ DO ~SetGlobal("DynaheirDeath","GLOBAL",1)
EraseJournalEntry(27031)
EraseJournalEntry(27171)
EraseJournalEntry(27274)
EraseJournalEntry(27275)
~ SOLVED_JOURNAL #27033 /* ~Эдвин и Динахейр
Динахейр мертва, как и хотел Эдвин. Полагаю, это определенный успех.~ */ EXIT
  IF ~~ THEN REPLY #16740 /* ~Я не сомневаюсь в твоих способностях, но предпочту оплату монетами.~ */ DO ~SetGlobal("DynaheirDeath","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #16741 /* ~(Подобные желания говорят об отсутствии дальновидности и оригинальности.) Если обычные монеты это все, что тебе нужно, тогда, пожалуй, мне понадобится в компаньоны искате<PRO_SONDAUGHTER> приключений с более развитым чувством «предприимчивости». Возьми то, что у меня есть, и вспомни о своем выборе после того, как потратишь все деньги.~ */
  IF ~~ THEN DO ~SetGlobal("FindDynaheir","GLOBAL",2)
EraseJournalEntry(27031)
EraseJournalEntry(27171)
EraseJournalEntry(27274)
EraseJournalEntry(27275)
GiveGoldForce(500)
LeaveParty()
EscapeArea()
~ SOLVED_JOURNAL #27033 /* ~Эдвин и Динахейр
Динахейр мертва, как и хотел Эдвин. Полагаю, это определенный успех.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~  HappinessLT(Myself,-290)
~ THEN BEGIN 2 // from:
  SAY #16742 /* ~Ты собираешься выгнать меня, будто какого-то слугу? (Кое-кто заплатит потом за свою наглость!)~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 4 even though they appear after this state */
~  False()
~ THEN BEGIN 3 // from:
  SAY #16743 /* ~Ты хочешь, чтобы я ушел? Я сделаю это, но только потому, что сейчас это совпадает с моими целями. (Я буду ждать здесь, но терпением я не отличаюсь.)~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("EdwinP")
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Edwin","GLOBAL")
Global("FindDynaheir","GLOBAL",0)
!Dead("Dynaheir")
~ THEN BEGIN 4 // from:
  SAY #17218 /* ~Я нанял тебя для определенной цели и жду результатов. Если в ближайшее время мы не найдем ведьму, я буду вынужден прервать наши отношения (и думаю, с удовольствием).~ */
  IF ~~ THEN DO ~SetGlobalTimer("Edwin","GLOBAL",SIX_DAYS)
SetGlobal("FindDynaheir","GLOBAL",1)
~ EXIT
END

IF WEIGHT #2 ~  GlobalTimerExpired("Edwin","GLOBAL")
Global("FindDynaheir","GLOBAL",1)
!Dead("Dynaheir")
~ THEN BEGIN 5 // from:
  SAY #17220 /* ~(Если <PRO_HESHE> не выполнит задание, наша сделка будет расторгнута!) Я и так уже потратил на тебя слишком много времени. Найду себе слугу поактивнее для исполнения своих указаний. Скатертью дорога!~ */
  IF ~~ THEN DO ~SetGlobal("FindDynaheir","GLOBAL",2)
EraseJournalEntry(27274)
EraseJournalEntry(27031)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #10682 /* ~Почему ты медлишь?! Убей ее!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #10683 /* ~Не слушай ложь этой ведьмы! У нас же был уговор!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 9
END

IF ~~ THEN BEGIN 8 // from:
  SAY #10684 /* ~Мудро, хотя и трусливо. Убирайся, нам с этой ведьмой нужно уладить наши разногласия! (Теперь она точно моя!) Теперь тебя некому защитить, ведьма!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 19
END

IF ~~ THEN BEGIN 9 // from:
  SAY #10685 /* ~(Ее сила — ничто, без желания ее использовать!) Хватит прятаться за оправданиями, давай покончим с этим прямо сейчас!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 14
END

IF ~~ THEN BEGIN 10 // from:
  SAY #10686 /* ~Расстояние ничего не меняет! Ты — Вичларан Рашемена, а я — Волшебник Тэя! Раз ты здесь, значит, я тоже должен быть здесь!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 15
END

IF ~~ THEN BEGIN 11 // from:
  SAY #10687 /* ~(Я не потерплю ее оскорблений!) Умри, как тебе и суждено!~ */
  IF ~~ THEN DO ~ActionOverride("Dynaheir",DialogueInterrupt(FALSE))
EraseJournalEntry(27171)
EraseJournalEntry(27274)
EraseJournalEntry(27275)
EraseJournalEntry(27031)
LeaveParty()
ChangeAIScript("",DEFAULT)
SetDialogue("edwin")
ActionOverride("dynaheir",SetDialogue("dynahe"))
SetGlobal("Handle_it_yourselves","GLOBAL",1)
SetGlobal("Edwinfight2","GLOBAL",1)
~ SOLVED_JOURNAL #27034 /* ~Эдвин и Динахейр
Я разорвал союз с Эдвином, поскольку мне не понравилось его влияние на тех, кто меня окружает.~ */ EXIT
  IF ~  InParty("Minsc")
~ THEN DO ~ActionOverride("Dynaheir",DialogueInterrupt(FALSE))
EraseJournalEntry(27171)
EraseJournalEntry(27274)
EraseJournalEntry(27275)
EraseJournalEntry(27031)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",SetDialogue("minsc"))
LeaveParty()
SetDialogue("edwin")
ActionOverride("dynaheir",SetDialogue("dynahe"))
SetGlobal("Handle_it_yourselves","GLOBAL",1)
SetGlobal("minsc_with_dynaheir","GLOBAL",1)
SetGlobal("Edwinfight2","GLOBAL",1)
~ JOURNAL #27034 /* ~Эдвин и Динахейр
Я разорвал союз с Эдвином, поскольку мне не понравилось его влияние на тех, кто меня окружает.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #10688 /* ~(Если <PRO_HESHE> не выполнит задание, нашей сделке конец!) Если ты встанешь на сторону ведьмы, то умрешь вместе с ней! Опасайся моего возвращения!~ */
  IF ~~ THEN DO ~SetGlobal("EdwinAbandoned","GLOBAL",1)
SetGlobalTimer("EdwinReturn","GLOBAL",TEN_DAYS)
EraseJournalEntry(27031)
LeaveParty()
EscapeArea()
~ SOLVED_JOURNAL #27034 /* ~Эдвин и Динахейр
Я разорвал союз с Эдвином, поскольку мне не понравилось его влияние на тех, кто меня окружает.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #28162 /* ~Секундочку! Экандор? Это ты? Почему вы преследуете столь неприметную женщину?~ [NEA6A] */
  IF ~~ THEN EXTERN ~NEEKANDO~ 1
END

IF ~~ THEN BEGIN 14 // from:
  SAY #28163 /* ~Предпочитаю? В любом случае я возношу это неотесанное хулиганье одним только своим присутствием! Я никому не прислуживаю, а скорее наоборот! И какая же польза от этой девчонки?~ [NEA6C] */
  IF ~~ THEN EXTERN ~NEEKANDO~ 2
END

IF ~~ THEN BEGIN 15 // from:
  SAY #28164 /* ~Хм, <CHARNAME>, возможно будет лучше, если мы позволим Экандору забрать эту женщину. Хотя его интеллект и повыше твоего, среди моих бывших коллег, он, скажем так, не самый «уравновешенный».~ [NEA6F] */
  IF ~~ THEN EXTERN ~NEEKANDO~ 3
END

IF ~~ THEN BEGIN 16 // from:
  SAY #28165 /* ~Ты смеешь нападать на своего собрата, Волшебника Тэя? Отступи, не то я сокрушу тебя и отправлю твои обугленные останки твоим покровителям. Пока Экандора нет, я тут самый главный!~ [NEA18] */
  IF ~~ THEN EXTERN ~NETHAY01~ 1
END

IF ~~ THEN BEGIN 17 // from:
  SAY #28166 /* ~Я не намерен терпеть подобную нелепость! Одно дело разобраться с моими же собратьями Красными Волшебниками, но раз они охотятся за этой женщиной, я не стану помогать ей! Если приютишь эту беспризорницу, мне придется покинуть тебя.~ [NEB8] */
  IF ~~ THEN EXTERN ~NEERA~ 14
END

IF ~~ THEN BEGIN 18 // from:
  SAY #28167 /* ~Прекрасно! Посмотрим, как долго ты с ней продержишься! Я уйду, и твои причитания по поводу моего ухода будет слышны по всем королевствам!~ [NEB10] */
  IF ~  False()
~ THEN DO ~LeaveParty()
SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
ActionOverride("NEERA",DestroySelf())
CreateCreatureObjectOffset("NEERA",Player1,[0.0])
ActionOverride("NEERA",JoinPartyOverride())
~ EXIT
  IF ~  False()
XPLT(Player1,39999)
~ THEN DO ~LeaveParty()
SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
ActionOverride("NEERA",DestroySelf())
CreateCreatureObjectOffset("NEERA",Player1,[0.0])
ActionOverride("NEERA",JoinPartyOverride())
~ EXIT
  IF ~  False()
XPLT(Player1,10000)
~ THEN DO ~LeaveParty()
SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
ActionOverride("NEERA",DestroySelf())
CreateCreatureObjectOffset("NEERA",Player1,[0.0])
ActionOverride("NEERA",JoinPartyOverride())
~ EXIT
  IF ~  
~ THEN DO ~LeaveParty()
AddJournalEntry(31609,INFO)
SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
SetGlobal("NEERAPARTY","GLOBAL",1)
ActionOverride("NEERA",JoinParty())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #28334 /* ~Ох, поплачь еще, орочье отродье. Твоим друзьям просто надоело играться с тобой. А теперь ты и нас хочешь утомить своей жалкой историей?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 57
END

IF ~~ THEN BEGIN 20 // from:
  SAY #28335 /* ~Какая неожиданность! Полуорк угрожает расправой человеку высокого интеллекта. (Я должен каким-то образом сделать рабский ошейник для этого зверя. Он может оказаться хорошим боевым псом.)~ */
  IF ~~ THEN EXTERN ~DORNJ~ 58
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 7
END

IF ~~ THEN BEGIN 21 // from:
  SAY #30403 /* ~Само собой, я низвергну вас, недоразвитые приматы... когда придет время.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 104
END

IF ~~ THEN BEGIN 22 // from:
  SAY #30550 /* ~Ты, наверное, шутишь. Я дурно отзываюсь обо всех в равной...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 155
END

IF ~~ THEN BEGIN 23 // from:
  SAY #30403 /* ~Само собой, я низвергну вас, недоразвитые приматы... когда придет время.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 195
END

IF ~~ THEN BEGIN 24 // from:
  SAY #30550 /* ~Ты, наверное, шутишь. Я дурно отзываюсь обо всех в равной...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 246
END

IF ~~ THEN BEGIN 25 // from:
  SAY #31921 /* ~Извини за насмешку, дроу. Но я сомневаюсь, что ты смог бы попасть в пятерку самых могущественных заклинателей даже среди тех, кто бывает в твоей собственной постели!~ */
  IF ~~ THEN EXTERN ~BAELOTH~ 22
END

IF ~~ THEN BEGIN 26 // from:
  SAY #31923 /* ~Что?! Эта находчивость прослужит тебе недолго, темный эльф. (Если он пойдет с нами, уж я позабочусь о том, чтобы получить щедрое вознаграждение за его голову.)~ */
  IF ~  !InParty("TIAX")
~ THEN EXTERN ~BAELOTH~ 23
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 10
END
