// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSCHAEL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSCHAEL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 183 even though they appear after this state */
~  OR(5)
AreaCheck("bd0010")
AreaCheck("bd0020")
AreaCheck("bd0030")
AreaCheck("bd0040")
AreaCheck("bd0050")
Global("BD_NOT_RESTED","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #67286 /* ~Здесь никто не отдыхает. Если ты хочешь спать, мы должны вернуться во дворец или найти гостиницу. Я уверен, что они освободят комнату для героя Врат Балдура.~ */
  IF ~~ THEN DO ~SetGlobal("BD_NOT_RESTED","GLOBAL",2)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 183 even though they appear after this state */
~  GlobalLT("bd_001_plot","bd0103",4)
OR(3)
!Dead("bdgass1")
!Dead("bdgass2")
!Dead("bdgass3")
AreaCheck("bd0103")
~ THEN BEGIN 1 // from:
  SAY #64595 /* ~<CHARNAME>, ты здесь? Дворец атакуют, и... О, черт.~ [BD64595] */
  IF ~~ THEN EXTERN ~BDFKSER1~ 4
END

IF WEIGHT #3 /* Triggers after states #: 183 even though they appear after this state */
~  Global("bd_001_plot","bd0103",6)
Dead("bdgass1")
Dead("bdgass2")
Dead("bdgass3")
AreaCheck("bd0103")
~ THEN BEGIN 2 // from:
  SAY #64597 /* ~С тобой всё в порядке?~ [BD64597] */
  IF ~~ THEN REPLY #64598 /* ~Я жив. Но моей подруге Имоен нужна помощь.~ */ GOTO 6
  IF ~~ THEN REPLY #64599 /* ~Ты кто?~ */ GOTO 4
  IF ~~ THEN REPLY #64600 /* ~Поговорим об этом позже. Мы должны действовать, здесь полно убийц.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #64601 /* ~Разве остались ещё?~ [BD64601] */
  IF ~~ THEN REPLY #64602 /* ~Нет, насколько я знаю.~ */ GOTO 4
  IF ~~ THEN REPLY #64603 /* ~Мне всё равно. Моей подруге нужна помощь!~ */ GOTO 6
  IF ~~ THEN REPLY #64604 /* ~Все умерли от моей руки.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0 6.0
  SAY #64605 /* ~Прости... Я Шаэль Корвин, капитан Пламенного Кулака. Силы врага проникли во дворец - я хотела найти тебя раньше их, но... вот.~ [BD64605] */
  IF ~~ THEN REPLY #64606 /* ~Ты сделала всё, что могла, спасибо за это. Все остальные в безопасности?~ */ GOTO 10
  IF ~~ THEN REPLY #66702 /* ~Моя подруга ранена.~ */ GOTO 8
  IF ~~ THEN REPLY #64607 /* ~Я, наверное, хотел бы выслушать эту историю, если б моя подруга не умирала.~ */ GOTO 8
  IF ~~ THEN REPLY #64608 /* ~Я смотрю, традиция Пламенного Кулака — не появляться вовремя — в надежных руках.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #64609 /* ~Похоже, твои друзья готовы к ним присоединиться.~ [BD64609] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 3.1 5.0
  SAY #64610 /* ~Целитель должен скоро прийти.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 4.3
  SAY #64611 /* ~По крайней мере трое из Пламенного Кулака погибли, защищая дворец этой ночью, и защищая тебя. Если ты не в восторге от нашего мастерства, хотя бы уважай их жертву. Герцог Эльтан собирает Совет в главном зале. Ты можешь присоединиться к ним, как только о твоей подруге позаботятся.~ [BD64611] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("bd_001_plot","bd0103",7)
AddJournalEntry(64565,QUEST)
CreateVisualEffect("spdimndr",[739.469])
SmallWait(4)
CreateVisualEffect("spdimndr",[916.479])
SmallWait(4)
CreateVisualEffect("spdimndr",[623.522])
Face(N)
Wait(3)
CreateCreature("bdliia",[739.469],S)
ActionOverride("bdliia",DialogueInterrupt(FALSE))
SmallWait(4)
CreateCreature("bdfistcc",[916.479],S)
ActionOverride("bdfistcc",SetDialogue("bdfist01"))
SmallWait(4)
CreateCreature("bdfistcd",[623.522],S)
ActionOverride("bdfistcd",SetDialogue("bdfist05"))
SmallWait(6)
ActionOverride("bdfistcd",MoveToPoint([520.544]))
ActionOverride("bdfistcc",MoveToPoint([903.629]))
Wait(1)
ActionOverride("bdfistcd",Face(SE))
Wait(1)
ActionOverride("bdfistcc",Face(NW))
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1 4.2
  SAY #64612 /* ~Фенстер, придворный священнослужитель, идет наверх, помогая по пути раненым. Твоей подруге досталось не больше, чем другим...~ [BD64612] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #64613 /* ~...Нет, лучше не рисковать. Я найду Фенстера и приведу сюда немедленно.~ [BD64613] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("bd_001_plot","bd0103",7)
AddJournalEntry(64565,QUEST)
CreateVisualEffect("spdimndr",[739.469])
SmallWait(4)
CreateVisualEffect("spdimndr",[916.479])
SmallWait(4)
CreateVisualEffect("spdimndr",[623.522])
Face(N)
Wait(3)
CreateCreature("bdliia",[739.469],S)
ActionOverride("bdliia",DialogueInterrupt(FALSE))
SmallWait(4)
CreateCreature("bdfistcc",[916.479],S)
ActionOverride("bdfistcc",SetDialogue("bdfist01"))
SmallWait(4)
CreateCreature("bdfistcd",[623.522],S)
ActionOverride("bdfistcd",SetDialogue("bdfist05"))
SmallWait(6)
ActionOverride("bdfistcd",MoveToPoint([520.544]))
ActionOverride("bdfistcc",MoveToPoint([903.629]))
Wait(1)
ActionOverride("bdfistcd",Face(SE))
Wait(1)
ActionOverride("bdfistcc",Face(NW))
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.0
  SAY #64614 /* ~Если бы я знала. Люди герцога Эльтана пытаются собрать Совет Четверых в главном зале. Ты можешь присоединиться к ним, как только о твоей подруге позаботятся.~ [BD64614] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("bd_001_plot","bd0103",7)
AddJournalEntry(64565,QUEST)
CreateVisualEffect("spdimndr",[739.469])
SmallWait(4)
CreateVisualEffect("spdimndr",[916.479])
SmallWait(4)
CreateVisualEffect("spdimndr",[623.522])
Face(N)
Wait(3)
CreateCreature("bdliia",[739.469],S)
ActionOverride("bdliia",DialogueInterrupt(FALSE))
SmallWait(4)
CreateCreature("bdfistcc",[916.479],S)
ActionOverride("bdfistcc",SetDialogue("bdfist01"))
SmallWait(4)
CreateCreature("bdfistcd",[623.522],S)
ActionOverride("bdfistcd",SetDialogue("bdfist05"))
SmallWait(6)
ActionOverride("bdfistcd",MoveToPoint([520.544]))
ActionOverride("bdfistcc",MoveToPoint([903.629]))
Wait(1)
ActionOverride("bdfistcd",Face(SE))
Wait(1)
ActionOverride("bdfistcc",Face(NW))
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #64625 /* ~Выражайся культурно, <CHARNAME>. Ты говоришь с членом Совета Четверых.~ [BD64625] */
  IF ~~ THEN EXTERN ~BDLIIA~ 3
END

IF ~~ THEN BEGIN 12 // from:
  SAY #64628 /* ~Конечно, миледи. Я дам тебе время успокоиться, <CHARNAME>, и жду тебя на втором этаже.~ [BD64628] */
  IF ~~ THEN DO ~AddJournalEntry(64632,QUEST)
EscapeAreaObject("TranBD0100b")
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0100")
Dead("Assassin1")
Dead("Assassin2")
Dead("Assassin3")
~ THEN BEGIN 13 // from:
  SAY #64646 /* ~Со всеми покончено?~ [BD64646] */
  IF ~~ THEN REPLY #64647 /* ~Думаю, что так.~ */ GOTO 14
  IF ~~ THEN REPLY #64648 /* ~Не знаю. Если будут ещё, они тоже падут.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1
  SAY #64649 /* ~Совет захочет убедиться, что с тобой всё в порядке - мы должны спуститься вниз. Пошли.~ [BD64649] */
  IF ~~ THEN DO ~SetGlobal("bd_mdd001_corwin","GLOBAL",1)
EscapeAreaObject("TranBD0102b")
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #34124 /* ~Нам нужен целитель — приведите Фенстера!~ */
  IF ~~ THEN EXTERN ~BDSERV~ 1
END

IF ~~ THEN BEGIN 16 // from:
  SAY #59539 /* ~Взять Фенстера!~ */
  IF ~~ THEN EXTERN ~BDSERV~ 1
END

IF WEIGHT #5 /* Triggers after states #: 183 even though they appear after this state */
~  Global("bd_plot_003","bd0102",0)
~ THEN BEGIN 17 // from:
  SAY #64650 /* ~Спасибо за помощь наверху.~ [BD64650] */
  IF ~~ THEN REPLY #64651 /* ~У вас с охраной было всё под контролем. Я не хотел мешать.~ */ DO ~SetGlobal("bd_plot_003","bd0102",1)
~ GOTO 18
  IF ~~ THEN REPLY #66715 /* ~Считайте это благодарностью в обмен на то, что вы позволили убийцам пробить наши стены, ранили моего друга и чуть не убили меня.~ */ DO ~SetGlobal("bd_plot_003","bd0102",1)
~ GOTO 19
  IF ~~ THEN REPLY #64652 /* ~Ты из Пламенного Кулака, так? Вы могли справиться сами - факт, что ты ещё стоишь на ногах - тому доказательство.~ */ DO ~SetGlobal("bd_plot_003","bd0102",1)
~ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #64653 /* ~Не удивляйся, если в следующий раз найдёшь стрелу в спине, когда случится что-то подобное.~ */
  IF ~~ THEN EXTERN ~BDELTAN~ 0
END

IF ~~ THEN BEGIN 19 // from: 17.1 17.2
  SAY #64654 /* ~Тебя называют спасите<PRO_SONDAUGHTER> Врат Балдура. Веди себя соответствующе.~ */
  IF ~~ THEN EXTERN ~BDELTAN~ 0
END

IF ~~ THEN BEGIN 20 // from:
  SAY #64742 /* ~Да, если хочешь. Я буду у главных дверей, когда ты будешь готов.~ [BD64742] */
  IF ~~ THEN EXTERN ~BDBELT~ 41
END

IF ~~ THEN BEGIN 21 // from:
  SAY #64743 /* ~Я сделаю всё возможное, чтобы нейтрализовать оставшихся убийц. Когда будешь готов, дай мне знать. Я буду у главных дверей.~ [BD64743] */
  IF ~~ THEN EXTERN ~BDBELT~ 41
END

IF ~~ THEN BEGIN 22 // from:
  SAY #34332 /* ~Говоришь, как кто-то, кто едва знает меня, но я рада и этим комплиментам и сделаю всё, что смогу, чтобы не изменить твое мнение.~ [BD34332] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #66717 /* ~Когда будешь готов уйти, <CHARNAME>, иди к главным дверям дворца. Я буду ждать тебя там.~ [BD66717] */
  IF ~~ THEN EXTERN ~BDBELT~ 41
END

IF WEIGHT #6 /* Triggers after states #: 183 even though they appear after this state */
~  False()
Global("bd_plot_003","bd0102",1)
~ THEN BEGIN 24 // from:
  SAY #37303 /* ~Врата Балдура ждут, <CHARNAME>.~ */
  IF ~~ THEN REPLY #37305 /* ~Мне нужно немного времени, чтобы подготовиться. Не мог бы ты подождать меня у главного входа?~ */ GOTO 26
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #57860 /* ~Позволь мне взять мои деньги, и потом пойдём.~ */ GOTO 27
  IF ~~ THEN REPLY #40869 /* ~Тогда в путь, было бы невежливо держать город в ожидании.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.2
  SAY #40870 /* ~Выдвигаемся. Я достаточно хорошо знаю эти улицы и помогу тебе пройти через толпы, которых не избежать. Я буду следовать за тобой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot_003","bd0102",2)
MoveToPoint([400.655])
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0
  SAY #37315 /* ~Хорошо, я последую за тобой. Но поторопись. Времени мало.~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot_003","bd0102",2)
MoveToPoint([400.655])
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.1
  SAY #57861 /* ~Они у казначея Офиллиса. Ты, скорее всего, найдёшь его у хранилища в подвале.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #57862 /* ~Пойдём быстрее. Время дороже золота.~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot_003","bd0102",2)
MoveToPoint([400.655])
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("bd0102")
Global("BD_LEFT_THE_PALACE","GLOBAL",0)
Global("bd_plot","global",52)
~ THEN BEGIN 29 // from:
  SAY #34340 /* ~Врата Балдура ждут, <CHARNAME>.~ */
  IF ~~ THEN REPLY #34341 /* ~По-видимому, как и мои бывшие товарищи.~ */ DO ~SetGlobal("bd_spoken_to","bd0102",1)
~ GOTO 38
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #58053 /* ~Я хотел бы получить мои деньги, прежде чем идти.~ */ DO ~SetGlobal("bd_spoken_to","bd0102",1)
SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #34342 /* ~Я в полной готовности ступить по его улицам еще раз.~ */ DO ~SetGlobal("bd_spoken_to","bd0102",1)
~ GOTO 38
  IF ~~ THEN REPLY #66830 /* ~Это может подождать. Я готов немедленно отправиться на север.~ */ DO ~SetGlobal("bd_spoken_to","bd0102",1)
~ GOTO 30
  IF ~  Global("bd_know_about_companions","locals",0)
~ THEN REPLY #34343 /* ~Давай не будем заставлять его больше ждать.~ */ DO ~SetGlobal("bd_spoken_to","bd0102",1)
~ GOTO 38
  IF ~  Global("bd_know_about_companions","locals",1)
~ THEN REPLY #34343 /* ~Давай не будем заставлять его больше ждать.~ */ GOTO 33
END

IF ~~ THEN BEGIN 30 // from: 29.3
  SAY #66831 /* ~Ты уверен? Ты можешь набрать союзников и приобрести припасы в городе.~ */
  IF ~~ THEN REPLY #66832 /* ~Хорошее дело. Расскажи мне о потенциальных союзниках, которых вы нашли.~ */ GOTO 38
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #66833 /* ~Хм... В таком случае, возможно, я принесу свое золото и отправлюсь в город.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #66834 /* ~Я уверен. Чем быстрее мы уйдем, тем лучше.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.2
  SAY #66835 /* ~Хорошо. Мы Отбываем на рассвете, так что пока отдохни наверху. Когда проснёшься, придет время уходить.~ */
  IF ~~ THEN DO ~AddJournalEntry(66718,QUEST)
SetGlobal("BD_LEFT_THE_PALACE","GLOBAL",1)
SetGlobal("BD_plot","global",54)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 34.0 35.2 37.0 38.3 40.0 41.4 42.4 44.4
  SAY #52662 /* ~Держись рядом. Улицы кишат народом. Это раздолье для грабителей... и убийц.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 29.5 32.0
  SAY #66725 /* ~Выйди за дверь, и я последую за тобой. Пойдём.~ */
  IF ~~ THEN DO ~AddJournalEntry(59624,INFO)
AddJournalEntry(59622,QUEST)
AddJournalEntry(66719,QUEST)
~ EXIT
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
Global("bd_ophyllis_mentioned","locals",1)
~ THEN DO ~AddJournalEntry(59624,INFO)
AddJournalEntry(59622,QUEST)
AddJournalEntry(66719,QUEST)
AddJournalEntry(59625,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 35.4 37.2 38.1 40.5 41.3 42.3 44.2
  SAY #52918 /* ~Тогда тебе стоит посетить «Колдовские припасы». Я могу тебя туда проводить.~ */
  IF ~~ THEN REPLY #66726 /* ~Тогда давай.~ */ GOTO 32
  IF ~~ THEN REPLY #66727 /* ~Расскажи мне о компаньонах, которых вы нашли.~ */ GOTO 39
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #66728 /* ~Где мои деньги? Я собрал приличную кучку золота в своих приключениях, но не могу найти его.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 29.1 30.1 34.2 38.2 40.4 41.2 42.2 44.3
  SAY #58054 /* ~Они у герцогского казначея Офиллиса. Ты найдёшь его в подвале, рядом с хранилищем, или внутри. Я подожду тебя здесь.~ */
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #69693 /* ~Хорошо, я вернусь после того как поговорю с Офиллисом.~ */ GOTO 36
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",1)
~ THEN REPLY #70116 /* ~Я уже говорил с Офилисом.~ */ GOTO 37
  IF ~~ THEN REPLY #66729 /* ~Да ладно, забудь про золото. Давай отправимся в город.~ */ GOTO 32
  IF ~~ THEN REPLY #66730 /* ~Расскажи мне о компаньонах, которых вы нашли.~ */ GOTO 39
  IF ~~ THEN REPLY #66731 /* ~Мне нужно купить кое-какие припасы.~ */ GOTO 34
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #69694 /* ~Как пожелаешь.~ */
  IF ~~ THEN EXIT
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
Global("bd_ophyllis_mentioned","locals",1)
~ THEN DO ~AddJournalEntry(59625,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #70117 /* ~Хорошо, вопрос закрыт. Что ты собираешь теперь делать?~ */
  IF ~~ THEN REPLY #70118 /* ~Пойдем посмотреть город.~ */ GOTO 32
  IF ~~ THEN REPLY #66730 /* ~Расскажи мне о компаньонах, которых вы нашли.~ */ GOTO 39
  IF ~~ THEN REPLY #66731 /* ~Мне нужно купить кое-какие припасы.~ */ GOTO 34
END

IF ~~ THEN BEGIN 38 // from: 29.0 29.2 29.4 30.0
  SAY #34345 /* ~Пламенный Кулак выследил нескольких твоих знакомых компаньонов. К сожалению, некоторые из них вне нашей досягаемости.~ */
  IF ~~ THEN REPLY #58055 /* ~Кого из моих друзей вы нашли?~ */ DO ~SetGlobal("bd_know_about_companions","locals",1)
~ GOTO 39
  IF ~~ THEN REPLY #52919 /* ~Мы можем обсудить это позже. Сейчас мне нужны припасы.~ */ DO ~SetGlobal("bd_know_about_companions","locals",1)
~ GOTO 34
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #52666 /* ~Что я действительно хочу знать, так это куда ушло всё моё золото.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
SetGlobal("bd_know_about_companions","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #52664 /* ~Я готов<PRO_HIMHER> идти.~ */ DO ~SetGlobal("bd_know_about_companions","locals",1)
~ GOTO 32
END

IF ~~ THEN BEGIN 39 // from: 34.1 35.3 37.1 38.0
  SAY #40871 /* ~Есть бард по имени Гаррик и пара бездельников по имени Сафана и Коран. Они в таверне «Эльфийская песня». Ведьма Динахейр и ее телохранитель Минск находятся в «Трёх старых бочонках».~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #40872 /* ~...монах по имени Расаад в данный момент работает в здании Железного Трона — Совет сделал его убежищем для бежавших от Каэлар. А также у нас есть некто по имени Тиакс, который заперт в штабе Пламенного Кулака.~ */
  IF ~~ THEN REPLY #58056 /* ~Хорошо. Я готов идти.~ */ GOTO 32
  IF ~  OR(3)
Global("SOD_fromimport","global",1)
BeenInParty("khalid")
BeenInParty("jaheira")
~ THEN REPLY #34397 /* ~А где Кхалид и Джахейра? Горион хотел, чтобы они защищали меня.~ */ GOTO 41
  IF ~  OR(2)
Global("SOD_fromimport","global",1)
BeenInParty("Neera")
~ THEN REPLY #34398 /* ~Ты не смогла найти Ниру, необузданного мага? Ее трудно не заметить. Нужно искать ее рядом с сожженными постройками.~ */ GOTO 42
  IF ~  OR(2)
Global("SOD_fromimport","global",1)
BeenInParty("Viconia")
~ THEN REPLY #34399 /* ~Не удивляюсь, что ты не смогла обнаружить Виконию ДеВир.~ */ GOTO 43
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #66732 /* ~Где все мои деньги? Я собрал немного золота в своих предыдущих приключениях.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #66733 /* ~Мне нужно купить кое-какие припасы.~ */ GOTO 34
END

IF ~~ THEN BEGIN 41 // from: 40.1 42.0 44.0
  SAY #34401 /* ~Судя по полученным донесениям, они засели на севере, наслаждаясь затишьем после железного кризиса.~ */
  IF ~  OR(2)
Global("SOD_fromimport","global",1)
BeenInParty("Neera")
~ THEN REPLY #58060 /* ~Вы не нашли Ниру, дикого мага? Её трудно пропустить. Просто поищите ближайшее горящее... что угодно.~ */ GOTO 42
  IF ~  OR(2)
Global("SOD_fromimport","global",1)
BeenInParty("Viconia")
~ THEN REPLY #58057 /* ~Вы не нашли Виконию ДеВир? Впрочем, это не удивительно.~ */ GOTO 43
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #66734 /* ~Где все мои деньги? Я собрал немного золота в своих предыдущих приключениях.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #58058 /* ~Больше всего мне нужно снаряжение.~ */ GOTO 34
  IF ~~ THEN REPLY #58059 /* ~Я готов идти сейчас.~ */ GOTO 32
END

IF ~~ THEN BEGIN 42 // from: 40.2 41.0 44.1
  SAY #34402 /* ~Хм-м... Мы получили донесения о внесезонных пожарах рядом с Мостом Боарескира... Не помню других подобных случаев.~ */
  IF ~  OR(3)
Global("SOD_fromimport","global",1)
BeenInParty("khalid")
BeenInParty("jaheira")
~ THEN REPLY #58061 /* ~А где Кхалид и Джахейра? Они поклялись защищать меня.~ */ GOTO 41
  IF ~  OR(2)
Global("SOD_fromimport","global",1)
BeenInParty("Viconia")
~ THEN REPLY #58062 /* ~Вы не нашли Виконию ДеВир? Я не удивлён.~ */ GOTO 43
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #66735 /* ~Где все мои деньги? Я собрал немного золота в своих предыдущих приключениях.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #58063 /* ~Больше всего мне нужно снаряжение.~ */ GOTO 34
  IF ~~ THEN REPLY #58064 /* ~Я готов идти сейчас.~ */ GOTO 32
END

IF ~~ THEN BEGIN 43 // from: 40.3 41.1 42.1
  SAY #66736 /* ~Мы нашли дроу, и в компании с дуэргаром, не меньше. Они были наняты для экспедиции в Драконье Копьё. Ты увидишь их утром, если захочешь поговорить с ними.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #34403 /* ~Не могу понять зачем тебе это нужно. Я против того, чтобы такие, как они присоединялись к нам, но эти отчаянные времена.~ */
  IF ~  OR(3)
Global("SOD_fromimport","global",1)
BeenInParty("khalid")
BeenInParty("jaheira")
~ THEN REPLY #58065 /* ~А где Кхалид и Джахейра? Горайон хотел, чтобы они меня защищали.~ */ GOTO 41
  IF ~  OR(2)
Global("SOD_fromimport","global",1)
BeenInParty("Neera")
~ THEN REPLY #58066 /* ~Вы не нашли Ниру, дикого мага? Её трудно пропустить. Просто поищите ближайшее горящее... что угодно.~ */ GOTO 42
  IF ~~ THEN REPLY #58067 /* ~Больше всего мне нужно снаряжение.~ */ GOTO 34
  IF ~  Global("BD_MET_OPHYLLIS","GLOBAL",0)
~ THEN REPLY #66737 /* ~Где все мои деньги? Я собрал немного золота в своих предыдущих приключениях.~ */ DO ~SetGlobal("bd_ophyllis_mentioned","locals",1)
~ GOTO 35
  IF ~~ THEN REPLY #58068 /* ~Я готов идти сейчас.~ */ GOTO 32
END

IF ~~ THEN BEGIN 45 // from:
  SAY #60725 /* ~Город заполонили беженцы, и Кулаку не хватает людей. За то время, что у нас было, мы нашли тех, кого смогли. Ну всё, пойдём, пора заняться работой.~ */
  IF ~~ THEN DO ~AddJournalEntry(59624,INFO)
AddJournalEntry(59622,QUEST)
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 183 even though they appear after this state */
~  OR(4)
AreaCheck("bd0020")
AreaCheck("bd0030")
AreaCheck("bd0040")
AreaCheck("bd0050")
Global("bd_visited_three_areas","GLOBAL",3)
GlobalLT("bd_visited_three_npcs","GLOBAL",3)
~ THEN BEGIN 46 // from:
  SAY #67277 /* ~Я люблю этот город, как следующего любовника... вероятно, даже больше. Но времени не хватает. Мы должны подумать о возвращении в Дворец Герцогов в ближайшее время.~ [BD67277] */
  IF ~~ THEN REPLY #67278 /* ~В свое время. Я ещё не был везде, куда хотел бы сходить.~ */ GOTO 47
  IF ~~ THEN REPLY #67279 /* ~Поскольку убийцы напали на меня в Герцогском Дворце, я уверен, что ты сможешь понять определенное нежелание с моей стороны туда возвращаться.~ */ GOTO 49
  IF ~~ THEN REPLY #67280 /* ~Мы вернемся, когда я буду готов.~ */ GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #67281 /* ~Кто из нас? Я буду сопровождать тебя по городу столько, сколько ты захочешь, но опять же, вернуться во дворец, это то, что мы должны сделать рано или поздно. Пойдем.~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_three_areas","GLOBAL",4)
AddJournalEntry(67285,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 46.2
  SAY #67282 /* ~Я никогда не говорила, что мы не будем - я просто думала, что ты, может быть, уже готов. Если да - прекрасно, если нет - я всего лишь полагаю, что возвращаться во дворец лучше раньше, чем позже. Пойдем.~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_three_areas","GLOBAL",4)
AddJournalEntry(67285,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 46.1
  SAY #67283 /* ~Я могу это понять. Но и ты должен понять, что там гораздо безопаснее, чем здесь, независимо от того, что произошло.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #67284 /* ~Если ты считаешь, что сделал всё, что необходимо для подготовки к нашему путешествию, Дворец Герцогов — это то место, куда нам надо идти.~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_three_areas","GLOBAL",4)
AddJournalEntry(67285,QUEST)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 183 even though they appear after this state */
~  Global("bd_visited_three_npcs","global",3)
OR(4)
AreaCheck("BD0020")
AreaCheck("BD0030")
AreaCheck("BD0040")
AreaCheck("BD0050")
~ THEN BEGIN 51 // from:
  SAY #62638 /* ~У тебя уже довольно много друзей, <CHARNAME>, и нам пора возвращаться в Дворец Герцогов. Тебе нужно отдохнуть перед тем, как мы отправимся утром.~ [BD62638] */
  IF ~~ THEN REPLY #62639 /* ~Я не всё сделал в городе. Сначала я хочу закончить пару дел.~ */ GOTO 52
  IF ~  Race(Player1,ELF)
~ THEN REPLY #62640 /* ~Мне не нужен отдых, как другим расам. Всё, что мне нужно - это несколько часов медитации.~ */ GOTO 52
  IF ~~ THEN REPLY #62641 /* ~Отлично. Я скоро вернусь во дворец.~ */ GOTO 53
  IF ~~ THEN REPLY #62642 /* ~Твоё предложение принято к сведению, капитан Корвин.~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0 51.1 51.3
  SAY #62643 /* ~Как хочешь. Я буду рядом, пока ты не решишь вернуться во дворец.~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_three_npcs","global",4)
AddJournalEntry(69087,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 53 // from: 51.2
  SAY #62644 /* ~Я буду рядом, пока мы не вернёмся во дворец.~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_three_npcs","global",4)
AddJournalEntry(69087,QUEST)
~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0040")
NumTimesTalkedTo(0)
~ THEN BEGIN 54 // from:
  SAY #64837 /* ~Тут рядом «Три старых бочонка». Там остановилась пара путешественников из Рашемена. Герцог Эльтан считает, что следует с ними поговорить.~ [BD64837] */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0040")
Global("bd_minsc_followup","global",0)
~ THEN BEGIN 55 // from:
  SAY #57277 /* ~Всё хорошо?~ */
  IF ~~ THEN REPLY #57278 /* ~Нормально. С кем мне нужно поговорить здесь?~ */ GOTO 56
  IF ~  Global("BD_VISITED_BD0106","GLOBAL",0)
~ THEN REPLY #57279 /* ~Так будет, когда выпивка окажется внутри меня. Где «Три старых бочонка»?~ */ GOTO 57
  IF ~~ THEN REPLY #57280 /* ~Было бы лучше, если бы ты прекратила попытки заговорить со мной.~ */ GOTO 58
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #57282 /* ~Великие Герцоги решили, что ты захочешь поговорить со следопытом Минском и волшебницей Динахейр. Они в «Трёх старых бочонках».~ */
  IF ~~ THEN REPLY #57283 /* ~И где это?~ */ GOTO 57
  IF ~~ THEN REPLY #57284 /* ~С кем?~ */ GOTO 59
  IF ~~ THEN REPLY #57285 /* ~Я буду говорить с кем захочу, когда, и где захочу, Капитан Корвин.~ */ GOTO 58
END

IF ~~ THEN BEGIN 57 // from: 55.1 56.0
  SAY #57286 /* ~На западной стороне улицы. Держись рядом. Если мы разделимся, на поиск друг друга уйдут часы.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from: 55.2 56.2
  SAY #57287 /* ~Резонно. Опусти голову. Если тебя узнают, люди столпятся вокруг нас. А убийцы любят толпу. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 59 // from: 56.1
  SAY #57288 /* ~Парочка искателей приключений из Рашемена, Минск и Динахейр. Они остановились в «Трёх старых бочонках», это на западной стороне улицы.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0040")
GlobalGT("bd_minsc_followup","global",1)
~ THEN BEGIN 60 // from:
  SAY #62138 /* ~Что ты хочешь делать сейчас?~ */
  IF ~~ THEN REPLY #62139 /* ~Боюсь, то, что я хочу мало волнует Каэлар. Давай двигаться дальше.~ */ GOTO 61
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62140 /* ~Расскажи мне о ворах в таверне «Эльфийская песня».~ */ GOTO 62
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62141 /* ~Где бард, с которым мне надо поговорить?~ */ GOTO 63
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62142 /* ~Я думаю, что поговорю с священником Цирика, запертом в тюрьме Пламенного Кулака.~ */ GOTO 65
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62143 /* ~Припоминаю, что герцог Эльтан предлагал мне поговорить с кем-то в здании Железного Трона.~ */ GOTO 64
END

IF ~~ THEN BEGIN 61 // from: 60.0 62.0 63.0 63.1 64.0 65.0
  SAY #62144 /* ~Отличная идея. Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from: 60.1 63.3 64.1 65.1
  SAY #62145 /* ~Коран и Сафана. Это не те люди, которых я хотела бы видеть рядом, но герцог Эльтан, похоже, другого мнения.~ */
  IF ~~ THEN REPLY #62146 /* ~Ладно. Пойдём.~ */ GOTO 61
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62147 /* ~Что ты думаешь о человеке в здании Железного Трона? Стоит ли с ним говорить?~ */ GOTO 64
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62148 /* ~Что ты думаешь о барде, с которым он предложил связаться?~ */ GOTO 63
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62149 /* ~Расскажи мне о священнике, запертом в тюрьме Пламенного Кулака.~ */ GOTO 65
END

IF ~~ THEN BEGIN 63 // from: 60.2 62.2 64.2 65.3
  SAY #62150 /* ~Гаррик. Он зачастил в таверну «Эльфийская песня», что странно. Это не то место, куда стремятся большинство певцов.~ */
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #62151 /* ~Это таверна, в которой может петь только призрак, да? Ну, это дело Гаррика, не моё. Давай продолжим путь.~ */ GOTO 61
  IF ~  CheckStatLT(Player1,12,WIS)
~ THEN REPLY #62152 /* ~Это странно. Но нам надо решать другие вопросы. Давай продолжим путь.~ */ GOTO 61
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62153 /* ~Значит, здание Железного Трона стало более гостеприимно, чем раньше. С кем мне надо там поговорить?~ */ GOTO 64
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62154 /* ~Ты, кажется, упоминала воров, которых я могу попробовать пригласить?~ */ GOTO 62
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62155 /* ~Что ты можешь сказать о священнике в штаб-квартире Пламенного Кулака?~ */ GOTO 65
END

IF ~~ THEN BEGIN 64 // from: 60.4 62.1 63.2 65.2
  SAY #62156 /* ~Расаад ин Башир. Монах ордена Солнечной Души из секты Селуны... силы, с которой, говорят, надо считаться.~ */
  IF ~~ THEN REPLY #62157 /* ~Пойдём.~ */ GOTO 61
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62158 /* ~Может быть. А что ты можешь сказать мне о ворах в таверне «Эльфийская песня»?~ */ GOTO 62
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62159 /* ~Это объясняет, почему герцог Эльтан посоветовал мне поговорить с ним. Ещё он советовал обратиться к барду, да?~ */ GOTO 63
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62160 /* ~Скажи мне, что ты знаешь о том священнике, которого держит под стражей Пламенный Кулак. Эльтан думает, что я, могу с ним встретиться.~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 60.3 62.3 63.4 64.3
  SAY #62161 /* ~Тиакс? Это маньяк. Ты что, серьёзно хочешь поговорить с ним?~ */
  IF ~~ THEN REPLY #62162 /* ~Я не должен упускать любую возможную помощь. Давай продолжим наше дело.~ */ GOTO 61
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62163 /* ~То, что я хочу мало волнует Каэлар. Что ты можешь сказать мне о ворах в таверне «Эльфийская песня»?~ */ GOTO 62
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62164 /* ~Что ты думаешь о человеке в здании Железного Трона? Стоит ли с ним говорить?~ */ GOTO 64
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62165 /* ~Я ещё не решил<PRO_HIMHER>. Расскажи мне о барде, которого, по мнению Эльтана, я могу пригласить.~ */ GOTO 63
END

IF WEIGHT #13 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0020")
NumTimesTalkedTo(0)
~ THEN BEGIN 66 // from:
  SAY #64838 /* ~Мы недалеко от таверны «Эльфийская песня». Там недавно видели несколько человек, с которыми ты, возможно, захочешь поговорить: Сафану, Корана и барда Гаррика. Или, если хочешь что-нибудь приобрести для похода к Драконьему Копью, мы можем зайти в «Колдовские припасы».~ [BD64838] */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0020")
Global("BD_VISITED_BD0109","GLOBAL",0)
~ THEN BEGIN 67 // from:
  SAY #57295 /* ~Проклятье. Пока мы будем проходить через всю эту толпу, Каэлар уже дойдёт до Вотердипа.~ */
  IF ~~ THEN REPLY #57296 /* ~Напомни, зачем мы здесь?~ */ GOTO 68
  IF ~~ THEN REPLY #57297 /* ~Таверна «Эльфийская песня» здесь рядом, верно? Мне ведь там нужно с кем-то поговорить?~ */ GOTO 70
  IF ~  Global("BD_VISITED_BD0121","GLOBAL",0)
~ THEN REPLY #57298 /* ~«Колдовские припасы» далеко отсюда?~ */ GOTO 71
  IF ~~ THEN REPLY #57299 /* ~Болтовня только замедляет нас, Капитан.~ */ GOTO 72
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #57300 /* ~Если тебе нужно снаряжение, я проведу тебя вперёд всех в «Колдовских припасы». Ты так же можешь посетить таверну «Эльфийская песня». Там находятся три искателя приключений, они, возможно, будут полезны.~ */
  IF ~~ THEN REPLY #57301 /* ~Расскажи мне про этих искателей приключений.~ */ GOTO 70
  IF ~~ THEN REPLY #57302 /* ~Полезность - понятие относительное. Что ты по факту знаешь об этих «искателях приключений»? Кто они такие?~ */ GOTO 70
  IF ~~ THEN REPLY #57303 /* ~Мне не нужна помощь, я сам справлюсь.~ */ GOTO 69
  IF ~~ THEN REPLY #57304 /* ~Могу, но не буду.~ */ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.2 68.3
  SAY #57305 /* ~Это было просто предложение. Никто и не собирался заставлять героя Врат Балдура помогать против <PRO_HIMHER> воли. Но если ты передумаешь, то поторопись. Я был бы просто счастлив, если бы всё это закончилось поскорее.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 67.1 68.0 68.1
  SAY #57306 /* ~Бард, Гаррик, и какие-то раздолбаи, Сафана и Коран. Если тебе интересно, я бы не стала тратить на них время. Им и половины ржавого медяка нельзя доверить, а тем более жизнь. Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from: 67.2 73.1
  SAY #57307 /* ~Недалеко. Ищи длинную очередь людей, на одной стороне которой будет вход в Безделушки, а на другой, толпа недовольных тем, что ты идёшь вне очереди. Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from: 67.3
  SAY #57308 /* ~Верно подмечено. Держись рядом. Эти улицы были опасны и в более лучшие времена чем сейчас.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0020")
Global("BD_VISITED_BD0109","GLOBAL",1)
~ THEN BEGIN 73 // from:
  SAY #62166 /* ~Куда ты пойдёшь теперь?~ */
  IF ~~ THEN REPLY #62167 /* ~Меньше слов, больше дела, капитан. А дел у нас много.~ */ GOTO 74
  IF ~  Global("BD_VISITED_BD0121","GLOBAL",0)
~ THEN REPLY #57298 /* ~«Колдовские припасы» далеко отсюда?~ */ GOTO 71
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62168 /* ~Что ты знаешь о священнике, содержащемся под стражей в Пламенном Кулаке?~ */ GOTO 75
  IF ~  Global("bd_minsc_followup","global",0)
~ THEN REPLY #62169 /* ~Расскажи мне снова о паре путешественников из Рашемена, которые в «Трёх старых бочонках».~ */ GOTO 76
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62170 /* ~Припоминаю, что герцог Эльтан предлагал мне поговорить с кем-то в здании Железного Трона.~ */ GOTO 77
END

IF ~~ THEN BEGIN 74 // from: 73.0 75.0 77.0
  SAY #62171 /* ~Веди. Я за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 75 // from: 73.2 76.2 77.1
  SAY #62172 /* ~Тиакс? Ты в самом деле хочешь поговорить с этим маньяком?~ */
  IF ~~ THEN REPLY #62173 /* ~Посмотрим. Давай продолжим наше дело.~ */ GOTO 74
  IF ~  Global("bd_minsc_followup","global",0)
~ THEN REPLY #62174 /* ~Возможно. Что насчёт этих путешественников из Рашемена?~ */ GOTO 76
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62175 /* ~Что ты думаешь о человеке в здании Железного Трона? Стоит ли с ним говорить?~ */ GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 73.3 75.1 77.2
  SAY #62176 /* ~Это странная пара - ведьма по имени Динахейр и её телохранитель Минск. Она может оказаться полезной. А он... Говорят, у него доброе сердце, но... я бы назвала его непредсказуемым.~ */
  IF ~~ THEN REPLY #62177 /* ~Ладно, давай продолжим наше дело.~ */ GOTO 95
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62178 /* ~В здании Железного Трона есть человек, с которым Эльтан предлагал мне поговорить, да?~ */ GOTO 77
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62179 /* ~Насколько непредсказуем священник, содержащийся в Пламенном Кулаке?~ */ GOTO 75
END

IF ~~ THEN BEGIN 77 // from: 73.4 75.2 76.1
  SAY #62180 /* ~Расаад ин Башир. Монах ордена Солнечной Души из секты Селуны... силы, с которой, говорят, надо считаться.~ */
  IF ~~ THEN REPLY #62181 /* ~Хватит тратить время на разговоры. Нам многое ещё нужно сделать.~ */ GOTO 74
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62182 /* ~А священник, содержащийся в Пламенном Кулаке? Он тоже сила, с которой надо считаться?~ */ GOTO 75
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62183 /* ~Понятно. Расскажи мне о паре путешественников из Рашемена, которые в «Трёх старых бочонках».~ */ GOTO 76
END

IF WEIGHT #16 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0030")
NumTimesTalkedTo(0)
~ THEN BEGIN 78 // from:
  SAY #64839 /* ~Мы у главного управления Пламенного Кулака. Там содержится один священник. Герцог Эльтан считает, что ты, возможно, захочешь поговорить с ним. Хотя, зачем говорить с таким сумасшедшим, как Тиакс, я не понимаю.~ [BD64839] */
  IF ~~ THEN EXIT
END

IF WEIGHT #17 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0030")
Global("BD_VISITED_BD0104","GLOBAL",0)
~ THEN BEGIN 79 // from:
  SAY #57316 /* ~Помёт, безумие, и жалкий гнев. Это ароматы справедливости Пламенного Кулака.~ */
  IF ~~ THEN REPLY #57317 /* ~Зачем ты привела меня в штаб Пламенного Кулака?~ */ GOTO 80
  IF ~~ THEN REPLY #57318 /* ~Да тут всё провоняло Тиаксом. Не уверен, что вообще хочу подходить к нему.~ */ GOTO 82
  IF ~~ THEN REPLY #57319 /* ~Тут на самом деле чем-то воняет. Зачем мы здесь?~ */ GOTO 80
  IF ~~ THEN REPLY #57320 /* ~В Пламенном Кулаке нет ничего, что нужно нам. Пора уходить.~ */ GOTO 84
END

IF ~~ THEN BEGIN 80 // from: 79.0 79.2
  SAY #57321 /* ~Что? Мне казалось ты хотел поговорить с Тиаксом.~ */
  IF ~~ THEN REPLY #57322 /* ~Напомни мне, кто он.~ */ GOTO 85
  IF ~~ THEN REPLY #57323 /* ~Ох ладно. Он чокнутый жрец Цирика. На этом всё. Забыть бы про него поскорее.~ */ GOTO 81
  IF ~~ THEN REPLY #57324 /* ~Тиакс? Впервые слышу о нём.~ */ GOTO 83
  IF ~~ THEN REPLY #57325 /* ~Хватит разговоров на сегодня. Пошли от сюда.~ */ GOTO 84
END

IF ~~ THEN BEGIN 81 // from: 80.1
  SAY #57326 /* ~Ты и все остальные сторожите клетки. Он не очень то ладит с Пламенным Кулаком, это всё что вам нужно знать. Приступайте.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 82 // from: 79.1
  SAY #57327 /* ~Если слухи не врут, то первое что встретит тебя там, это его вонь. Давай зайдем внутрь. Народ в тюрьме более скверный, чем тут, но там они хотя бы за решёткой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from: 80.2
  SAY #57328 /* ~Тебе предстоит много всякого выслушать, если ты решишься на разговор с ним.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 84 // from: 79.3 80.3
  SAY #57329 /* ~Как пожелаешь. Я пойду за тобой, веди.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 85 // from: 80.0
  SAY #57330 /* ~Я бы сказала, но не хочу портить сюрприз.~ */
  IF ~~ THEN REPLY #57331 /* ~В моей жизни было уже достаточно сюрпризов. Будь добра, напомни мне кто такой Тиакс.~ */ GOTO 87
  IF ~~ THEN REPLY #57332 /* ~Последний сюрприз чуть не убил моего друга. Так что расскажи мне о Тиаксе.~ */ GOTO 87
  IF ~~ THEN REPLY #57333 /* ~Сюрприз, говоришь? Ты мне начинаешь нравится, Корвин.~ */ GOTO 86
  IF ~~ THEN REPLY #57334 /* ~У меня нет времени на эти глупости, Капитан. Выкладывай всё, что знаешь о Тиаксе.~ */ GOTO 87
END

IF ~~ THEN BEGIN 86 // from: 85.2
  SAY #57335 /* ~А ты обладатель утонченного, если не сомнительного вкуса, <CHARNAME>. Пойдём.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 85.0 85.1 85.3
  SAY #57336 /* ~Он жрец Цирика, и он такой же нервный - как заяц в стае волков. Кроме того, что этот чокнутый всем и каждому в подробностях рассказывает о своей важности, о нём особо то и нечего сказать. Советники предлагают амнистию любому преступнику, который готов вступить в противостояние с Каэлар Аргент. Они думают что Тиакс может оказаться полезным, даже с его... причудами.~ */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #57338 /* ~Давай зайдём внутрь. В тюрьме конечно более мрачно, но по крайней мере, там преступники за решёткой.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0030")
Global("BD_VISITED_BD0104","GLOBAL",1)
~ THEN BEGIN 89 // from:
  SAY #62185 /* ~Куда пойдём теперь?~ */
  IF ~~ THEN REPLY #62186 /* ~Вперёд, капитан Корвин. Только вперёд.~ */ GOTO 90
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62187 /* ~Расскажи мне о ворах в таверне «Эльфийская песня».~ */ GOTO 91
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62188 /* ~Где бард, с которым мне надо поговорить?~ */ GOTO 93
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62189 /* ~Что ты можешь сказать мне о путешественниках из Рашемена, которые в «Трёх старых бочонках»?~ */ GOTO 92
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62190 /* ~Припоминаю, что герцог Эльтан предлагал мне поговорить с кем-то в здании Железного Трона.~ */ GOTO 94
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #62191 /* ~Это без вариантов. Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 91 // from: 89.1 92.3 94.1
  SAY #62192 /* ~Коран и Сафана. Это не те люди, которых я хотела бы видеть рядом, но герцог Эльтан, похоже, другого мнения.~ */
  IF ~~ THEN REPLY #62193 /* ~Ладно. Пойдём.~ */ GOTO 95
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62194 /* ~Возможно. Что там насчёт путешественников из Рашемена?~ */ GOTO 92
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62195 /* ~Что ты думаешь о человеке в здании Железного Трона? Стоит ли с ним говорить?~ */ GOTO 94
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62196 /* ~Что ты думаешь о барде, с которым он предложил связаться?~ */ GOTO 93
END

IF ~~ THEN BEGIN 92 // from: 89.3 91.1 93.2 94.3
  SAY #62197 /* ~Ведьма по имени Динахейр и её телохранитель Минск. Она может быть полезной, но насчёт него у меня есть сомнения. Говорят, он получил слишком много ударов по голове, и это сделало его... скажем так, непредсказуемым.~ */
  IF ~~ THEN REPLY #62198 /* ~Ладно, давай займёмся делом.~ */ GOTO 95
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62199 /* ~Ты упоминала что-то о барде, так?~ */ GOTO 93
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #62200 /* ~В здании Железного Трона есть человек, с которым Эльтан предлагал мне поговорить, да?~ */ GOTO 94
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62201 /* ~Что ты можешь сказать мне о ворах в таверне «Эльфийская песня»?~ */ GOTO 91
END

IF ~~ THEN BEGIN 93 // from: 89.2 91.3 92.1 94.2
  SAY #62202 /* ~Гаррик. Он зачастил в таверну «Эльфийская песня», что странно. Это не то место, куда стремятся большинство певцов.~ */
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #62203 /* ~Это таверна, в которой может петь только призрак, да? Ну, это дело Гаррика, не моё. Давай продолжим путь.~ */ GOTO 95
  IF ~  CheckStatLT(Player1,12,WIS)
~ THEN REPLY #62204 /* ~Это странно. Но нам надо решать другие вопросы. За мной.~ */ GOTO 95
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62205 /* ~Расскажи мне о путешественниках из Рашемена, остановившихся в «Трёх старых бочонках».~ */ GOTO 92
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62206 /* ~Ты, кажется, упоминала воров, которых я могу попробовать пригласить?~ */ GOTO 107
END

IF ~~ THEN BEGIN 94 // from: 89.4 91.2 92.2
  SAY #62207 /* ~Расаад ин Башир. Монах ордена Солнечной Души из секты Селуны... силы, с которой, говорят, надо считаться.~ */
  IF ~~ THEN REPLY #62157 /* ~Пойдём.~ */ GOTO 95
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62158 /* ~Может быть. А что ты можешь сказать мне о ворах в таверне «Эльфийская песня»?~ */ GOTO 91
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62159 /* ~Это объясняет, почему герцог Эльтан посоветовал мне поговорить с ним. Ещё он советовал обратиться к барду, да?~ */ GOTO 93
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62183 /* ~Понятно. Расскажи мне о паре путешественников из Рашемена, которые в «Трёх старых бочонках».~ */ GOTO 92
END

IF ~~ THEN BEGIN 95 // from: 76.0 91.0 92.0 93.0 93.1 94.0
  SAY #62208 /* ~Не надо ничего лучше. Пошли.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #19 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0050")
NumTimesTalkedTo(0)
~ THEN BEGIN 96 // from:
  SAY #64840 /* ~Мы подходим к зданию Железного Трона. Эльтан хотел, чтобы ты поговорил<PRO_HIMHER> с монахом-селунитом, помогающим там. Его зовут Расаад ин Башир.~ [BD64840] */
  IF ~~ THEN EXIT
END

IF WEIGHT #20 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0050")
~ THEN BEGIN 97 // from:
  SAY #57345 /* ~Боги, да ты взгляни на всех этих людей. Это плохо, <CHARNAME>. Плохо для Кулака, плохо для Совета... плохо для города.~ */
  IF ~  Global("BD_VISITED_BD0111","GLOBAL",1)
~ THEN EXIT
  IF ~  Global("BD_VISITED_BD0111","GLOBAL",0)
~ THEN REPLY #57346 /* ~Каэлар Аргент должна ответить за всё это.~ */ GOTO 101
  IF ~  Global("BD_VISITED_BD0111","GLOBAL",0)
~ THEN REPLY #57347 /* ~Всё не настолько плохо, Корвин. Город переживал и более худшее. Так... ты привела меня к Железному Трону, для чего же я здесь на этот раз?~ */ GOTO 103
  IF ~  Global("BD_VISITED_BD0111","GLOBAL",0)
~ THEN REPLY #57348 /* ~Это... это что, штаб-квартира Железного Трона? Зачем ты привела меня сюда? Это место пропитано скверными воспоминаниями для меня.~ */ GOTO 98
  IF ~  Global("BD_VISITED_BD0111","GLOBAL",0)
~ THEN REPLY #57349 /* ~Это же здание Железного Трона, верно? Мне не приходилось в нём бывать после моего сражения с Саревоком... и надеюсь не придётся.~ */ GOTO 99
END

IF ~~ THEN BEGIN 98 // from: 97.3
  SAY #57350 /* ~Дело не только в этом.~ */
  IF ~~ THEN GOTO 103
END

IF ~~ THEN BEGIN 99 // from: 97.4 101.2 104.2 106.2
  SAY #57351 /* ~Сейчас ты тут за главного. И мы пойдём туда, куда ты пожелаешь. ~ */
  IF ~~ THEN REPLY #62209 /* ~За мной.~ */ GOTO 100
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62210 /* ~Расскажи мне о тех ворах из таверны «Эльфийская песня».~ */ GOTO 107
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62211 /* ~Ты упоминала что-то о барде в таверне «Эльфийская песня», так?~ */ GOTO 109
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62212 /* ~Что ты можешь сказать мне о священнике, содержащемся под стражей в Пламенном Кулаке?~ */ GOTO 110
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62213 /* ~Что ты можешь сказать мне о путешественниках из Рашемена, находящихся в «Трёх старых бочонках»?~ */ GOTO 108
END

IF ~~ THEN BEGIN 100 // from: 99.0 107.0 108.0 109.0 109.1 110.0
  SAY #62214 /* ~Веди.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 101 // from: 97.1
  SAY #57352 /* ~Так и будет, но не сейчас. Пока что у нас есть дела в Железном Троне.~ */
  IF ~~ THEN REPLY #57353 /* ~Какие у нас могут быть дела в бывшем средоточие власти Саревока?~ */ GOTO 103
  IF ~~ THEN REPLY #57354 /* ~Железный Трон? Железный Трон Саревока?~ */ GOTO 102
  IF ~~ THEN REPLY #57355 /* ~С тех пор как я сразился с Саревоком, я тут впервые... и после всего прошедшего мне не очень-то хочется туда заходить.~ */ GOTO 99
END

IF ~~ THEN BEGIN 102 // from: 101.1
  SAY #57356 /* ~Был, но уже нет. После того, как ты покончил с Саревоком, Совет Четверых завладел всем имуществом Железного Трона, в том числе и штаб-квартирой. Сейчас, этот монумент жадности и алчности служит приютом для особо нуждающихся. Иронично, не правда ли? Кажется, это была идея герцогини Джаннат.~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 103 // from: 97.2 98.0 101.0
  SAY #57357 /* ~После твоей победы над Саревоком, Железный Трон пал. И Совету Четверых досталось всё имущество, в том числе и это место. Отныне, этот монумент жадности и алчности служит приютом для нуждающихся. Иронично, не правда ли? Кажется, это была идея герцогини Джаннат.~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 102.0 103.0
  SAY #57358 /* ~Благочестивые мужчины и женщины различных вероисповеданий, ежедневно проводят здесь операции. Среди них есть монах, Расаад ин Башир, именно с ним тебе нужно поговорить.~ */
  IF ~~ THEN REPLY #57359 /* ~Много времени уже прошло с тех пор, как я виделся со своим другом Расаадом. Пойдём.~ */ GOTO 105
  IF ~~ THEN REPLY #57360 /* ~Расаад ин Башир? Никогда о нём не слышал.~ */ GOTO 106
  IF ~~ THEN REPLY #57361 /* ~Башир? Ранее мне уже приходилось выслушивать благочестивую монашескую нудятину. И у меня нет желания, повторять опыт.~ */ GOTO 99
END

IF ~~ THEN BEGIN 105 // from: 104.0 106.0 106.1 106.3
  SAY #57362 /* ~Он должен быть в здании. Веди.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from: 104.1
  SAY #57363 /* ~Он калишитский монах, поклоняющийся Селуне, его боевое искусство сравнимо лишь с его состраданием, по крайней мере так говорят. Хороших людей лучше склонять на свою сторону перед битвой, это хорошая стратегия.~ */
  IF ~~ THEN REPLY #57364 /* ~Если он такой, как ты говоришь, то буду рад такому дополнению к нашему каравану.~ */ GOTO 105
  IF ~~ THEN REPLY #57365 /* ~Отличная мысль. Идём.~ */ GOTO 105
  IF ~~ THEN REPLY #57366 /* ~Вау. Исходя из того, что я услышал, он довольно мерзкий. Давай уже уйдём туда, где нет его, ладно?~ */ GOTO 99
  IF ~~ THEN REPLY #57367 /* ~Это уже мне решать.~ */ GOTO 105
END

IF ~~ THEN BEGIN 107 // from: 93.3 99.1 108.3 109.3 110.1
  SAY #62215 /* ~Коран и Сафана. Это не те люди, которых я хотела бы видеть рядом, но герцог Эльтан, похоже, другого мнения.~ */
  IF ~~ THEN REPLY #62216 /* ~Ладно. Пойдём.~ */ GOTO 100
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62217 /* ~Возможно. Что там насчёт путешественников из Рашемена?~ */ GOTO 108
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62218 /* ~Он также упоминал о священнике, содержащемся под стражей в Пламенном Кулаке.~ */ GOTO 110
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62219 /* ~Что ты думаешь о барде, с которым он предложил связаться?~ */ GOTO 109
END

IF ~~ THEN BEGIN 108 // from: 99.4 107.1 109.2 110.3
  SAY #62220 /* ~Ведьма по имени Динахейр и её телохранитель Минск. Она может быть полезной, но насчёт него у меня есть сомнения. Говорят, он получил слишком много ударов по голове, и это сделало его... скажем так, непредсказуемым.~ */
  IF ~~ THEN REPLY #62221 /* ~Ладно. Давай займёмся делом.~ */ GOTO 100
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62222 /* ~Ты упоминала что-то о барде, да?~ */ GOTO 109
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62223 /* ~Насколько непредсказуем священник, содержащийся в Пламенном Кулаке?~ */ GOTO 110
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62224 /* ~Что ты можешь сказать о ворах из таверны «Эльфийская песня»?~ */ GOTO 107
END

IF ~~ THEN BEGIN 109 // from: 99.2 107.3 108.1 110.2
  SAY #62225 /* ~Гаррик. Он зачастил в таверну «Эльфийская песня», что странно. Это не то место, куда стремятся большинство певцов.~ */
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #62226 /* ~Это таверна, в которой может петь только призрак, да? Ну, это дело Гаррика, не моё. Давай продолжим путь.~ */ GOTO 100
  IF ~  CheckStatLT(Player1,12,WIS)
~ THEN REPLY #62227 /* ~Это странно. Но нам надо решать другие вопросы. За мной.~ */ GOTO 100
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62228 /* ~Расскажи мне о путешественниках из Рашемена, остановившихся в «Трёх старых бочонках».~ */ GOTO 108
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62229 /* ~Ты, кажется, упоминала воров, которых я могу попробовать пригласить?~ */ GOTO 107
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #62230 /* ~Я хочу узнать больше о том священнике, которого держит под стражей Пламенный Кулак.~ */ GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 99.3 107.2 108.2 109.4
  SAY #62231 /* ~Тиакс? Ты правда хочешь увидеть этого психа? ~ [BD62231] */
  IF ~~ THEN REPLY #62232 /* ~Нам нельзя сейчас исключать любую возможность. Пойдём.~ */ GOTO 100
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #62233 /* ~Может быть. Что ты можешь сказать о ворах из таверны «Эльфийская песня»?~ */ GOTO 107
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #62234 /* ~Герцог Эльтан считает, что это стоит сделать. Он также советовал связаться с бардом, правда?~ */ GOTO 109
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #62235 /* ~Я подумаю об этом. Расскажи мне о путешественниках из Рашемена в «Трёх старых бочонках».~ */ GOTO 108
END

IF WEIGHT #21 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0010")
Global("bd_minsc_followup","GLOBAL",1)
Global("BD_Spoken_Garrick","GLOBAL",1)
Global("BD_Spoken_Safana","GLOBAL",1)
Global("BD_Spoken_Tiax","GLOBAL",1)
Global("BD_Spoken_Rasaad","GLOBAL",1)
~ THEN BEGIN 111 // from:
  SAY #57375 /* ~Будь рядом, не хочу потерять тебя в толпе.~ [BD57375] */
  IF ~~ THEN EXIT
END

IF WEIGHT #22 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0010")
~ THEN BEGIN 112 // from:
  SAY #60943 /* ~Куда бы мы ни шли, давай доберёмся туда поскорее. Существует чёткая граница между толпой и шайкой, и я бы не хотела оставаться в стороне, когда мы пересечём эту границу. ~ */
  IF ~~ THEN REPLY #60944 /* ~КУДА мы идём? ~ */ GOTO 115
  IF ~~ THEN REPLY #60945 /* ~В тебе нет духа авантюризма. ~ */ GOTO 114
  IF ~~ THEN REPLY #60946 /* ~Покажи свою стойкость. Ты же капитан Пламенного Кулака.~ */ GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.2
  SAY #60947 /* ~Но я хочу прожить достаточно долго, чтобы стать полковником. Мы сможем это осуществить или нет? ~ */
  IF ~~ THEN REPLY #60948 /* ~Куда нам нужно идти? ~ */ GOTO 115
  IF ~~ THEN REPLY #60949 /* ~Мы этим и занимаемся. За мной. ~ */ GOTO 118
  IF ~~ THEN REPLY #60950 /* ~Если честно, я не уверен, что это того стоит.~ */ GOTO 119
END

IF ~~ THEN BEGIN 114 // from: 112.1
  SAY #60951 /* ~Когда-то у меня был дух авантюризма. А потом я столкнулась с парой неприятных приключений, и теперь я руководствуюсь не духом, а разумом. Куда мы идём? ~ */
  IF ~~ THEN REPLY #60952 /* ~Какие у нас варианты? ~ */ GOTO 115
  IF ~~ THEN REPLY #60953 /* ~За мной. ~ */ GOTO 118
  IF ~~ THEN REPLY #60954 /* ~Я ещё не решил.~ */ GOTO 119
END

IF ~~ THEN BEGIN 115 // from: 112.0 113.0 114.0
  SAY #60957 /* ~Это ты мне скажи. Нам нужно найти снаряжение и союзников для похода на север. Мы можем поболтать с парой рашеменских путешественников в «Трёх старых бочонках», с бардом или ворами в таверне «Эльфийская песня» или же с монахом в здании Железного Трона. А можем просто вернуться во дворец.~ */
  IF ~~ THEN REPLY #60956 /* ~Отлично, я знаю, чем я хочу заняться. За мной. ~ */ GOTO 118
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #66856 /* ~Монах?~ */ GOTO 120
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #60958 /* ~Расскажи мне об этих ворах. ~ */ GOTO 121
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #60959 /* ~Бард, говоришь? ~ */ GOTO 123
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #60960 /* ~Ты забыла о священнике, которого держат в штаб-квартире Пламенного Кулака. ~ */ GOTO 116
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #60961 /* ~Что ты знаешь об этим рашеменцах?~ */ GOTO 122
  IF ~~ THEN REPLY #60962 /* ~Здесь я чувствую себя спокойнее, чем там. ~ */ GOTO 117
END

IF ~~ THEN BEGIN 116 // from: 115.4 120.3 121.2 122.2 123.5
  SAY #60963 /* ~Вообще-то я не забыла, но надеялась, что ты забудешь. Ты действительно хочешь встретиться с этим умалишённым?~ */
  IF ~~ THEN REPLY #60964 /* ~Я не хочу исключать ни единого варианта, но мы ничего не решим, если будем стоять на месте. За мной. ~ */ GOTO 118
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #60965 /* ~Возможно. Расскажи мне о монахе в здании Железного Трона. ~ */ GOTO 120
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #60966 /* ~Может быть. Что ты знаешь о ворах в таверне «Эльфийская песня»?~ */ GOTO 121
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #60967 /* ~Похоже, герцог Эльтан считает, что мне следует это сделать. Он также предложил мне навестить какого-то барда, да?~ */ GOTO 123
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #60968 /* ~Я думаю над этим. Расскажи мне об этих рашеменских путешественниках. ~ */ GOTO 122
END

IF ~~ THEN BEGIN 117 // from: 115.6
  SAY #60969 /* ~Я не могу винить тебя в этом, учитывая случившееся, но куда бы мы ни шли, идём. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from: 113.1 114.1 115.0 116.0 120.0 121.0 122.0 123.0 123.1
  SAY #60970 /* ~Можешь рассчитывать на это. Идём. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from: 113.2 114.2
  SAY #60971 /* ~Что ж, сделай одолжение и прими уже решение поскорее. Освободители не тратят ни минуты. И мы тоже не можем позволить себе делать это. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 120 // from: 115.1 116.1 121.4 121.5 122.3 123.2
  SAY #62538 /* ~Расаад ин Башир. Селунит ордена Солнечной Души. Медленный на гнев, но быстрый, когда нужно действовать, как говорят.~ */
  IF ~~ THEN REPLY #60973 /* ~Итак, я решил. Держись рядом.~ */ GOTO 118
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #60974 /* ~А воры? ~ */ GOTO 121
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #60975 /* ~Что это за путешественники из Рашемена о которых ты говорила?~ */ GOTO 122
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #60976 /* ~Мне кажется, кто-то говорил о священнике в штаб-квартире Пламенного Кулака... Ты о нём забыла? ~ */ GOTO 116
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #60977 /* ~А бард, с которым Эльтан посоветовал мне связаться? Что о нём говорят?~ */ GOTO 123
END

IF ~~ THEN BEGIN 121 // from: 115.2 116.2 120.1 122.4 123.4
  SAY #60978 /* ~Коран и Сафана. Не уверен, что они подходят для этой затеи, но герцог Эльтан решил, что, возможно, ты захочешь взять их в свою команду. ~ */
  IF ~~ THEN REPLY #60979 /* ~Думаю, мы не узнаем ничего полезного, если просто будем стоять на месте. Держись рядом. ~ */ GOTO 118
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #60980 /* ~Возможно. Что там с путешественниками из Рашемена? ~ */ GOTO 122
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #60981 /* ~Я так понимаю, что то же самое он думал и о священнике в штаб-квартире Пламенного Кулака. Только не говори, что ты забыла о нём. ~ */ GOTO 116
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #60982 /* ~Что ты думаешь о барде, с которым он посоветовал мне связаться?~ */ GOTO 123
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #60983 /* ~Хороший вор может быть очень кстати. Что думаешь о монахе, которого можно найти в здании Железного Трона? ~ */ GOTO 120
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #60984 /* ~Воровство — презренное занятие. Давай больше не будем об этом говорить. Расскажи мне о монахе.~ */ GOTO 120
END

IF ~~ THEN BEGIN 122 // from: 115.5 116.4 120.2 121.1 123.3
  SAY #60985 /* ~Рашеменская ведьма по имени Динахейр и её телохранитель Минск. Возможно, она будет нам полезна, но у меня есть сомнения по поводу её компаньона. Говорят, его слишком часто били по голове, и теперь он стал... ну, скажем, непредсказуемым. ~ */
  IF ~~ THEN REPLY #60986 /* ~Отлично, займёмся делом. Прикроешь меня? ~ */ GOTO 118
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",0)
~ THEN REPLY #60987 /* ~Мне кажется, ты говорила о барде? ~ */ GOTO 123
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #60988 /* ~Ты забыла о священнике в штаб-квартире Пламенного Кулака? ~ */ GOTO 116
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #60989 /* ~Полагаю, что монах, которого можно найти в здании Железного Трона, - менее эксцентричная личность? ~ */ GOTO 120
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #60990 /* ~Что ты знаешь о ворах в таверне «Эльфийская песня»?~ */ GOTO 121
END

IF ~~ THEN BEGIN 123 // from: 115.3 116.3 120.4 121.3 122.1
  SAY #60991 /* ~Гаррик. Он стал завсегдатаем таверны «Эльфийская песня», что в общем-то не столько говорит о его таланте, сколько заставляет меня задуматься о его умственных способностях. Это не то место, где обычно рады певцам.~ */
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #60992 /* ~В этой таверне может петь только призрак, верно? Что ж, это заботы Гаррика, не мои. Давай займёмся делом. Держись рядом и прикрывай меня. ~ */ GOTO 118
  IF ~  CheckStatLT(Player1,12,WIS)
~ THEN REPLY #60993 /* ~Это странно, но у нас есть другие дела. За мной. ~ */ GOTO 118
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #60994 /* ~Железный Трон обычно не жалуют дружелюбных монахов, и всё же один из них сейчас находится там? ~ */ GOTO 120
  IF ~  Global("bd_minsc_followup","GLOBAL",0)
~ THEN REPLY #60995 /* ~Расскажи мне о рашеменских путешественниках, остановившихся в «Трёх старых бочонках». ~ */ GOTO 122
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #60996 /* ~Ты говорила о каких-то ворах...? ~ */ GOTO 121
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #60997 /* ~Ты пытаешься избежать разговоров о священнике в штаб-квартире Пламенного Кулака или ты просто забыл о нём? ~ */ GOTO 116
END

IF WEIGHT #23 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("bd0106")
Global("bd_drinks_corwin","global",1)
~ THEN BEGIN 124 // from:
  SAY #35070 /* ~Итак, <CHARNAME>, личность-загадка, спасите<PRO_SONDAUGHTER> Врат Балдура. Расскажи мне о себе.~ [BD35070] */
  IF ~  IsValidForPartyDialogue("Safana")
Gender(Player1,MALE)
~ THEN REPLY #35071 /* ~Я хочу узнать о тебе.~ */ DO ~SetGlobal("bd_drinks_corwin","global",2)
~ EXTERN ~BDSAFANJ~ 17
  IF ~  IsValidForPartyDialogue("Safana")
Gender(Player1,FEMALE)
~ THEN REPLY #35071 /* ~Я хочу узнать о тебе.~ */ DO ~SetGlobal("bd_drinks_corwin","global",2)
~ EXTERN ~BDSAFANJ~ 18
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #35071 /* ~Я хочу узнать о тебе.~ */ DO ~SetGlobal("bd_drinks_corwin","global",2)
~ GOTO 125
  IF ~~ THEN REPLY #35072 /* ~О боги, у нас нет времени для этого. Прости меня. Расскажи мне о Каэлар.~ */ DO ~SetGlobal("bd_drinks_corwin","global",2)
~ GOTO 133
  IF ~~ THEN REPLY #35073 /* ~Всё, что ты слышала обо мне, — абсолютная правда.~ */ DO ~SetGlobal("bd_drinks_corwin","global",2)
~ GOTO 137
  IF ~~ THEN REPLY #35074 /* ~Я не говорю о своем прошлом. И уж точно не с незнакомцами.~ */ DO ~SetGlobal("bd_drinks_corwin","global",2)
~ GOTO 142
END

IF ~~ THEN BEGIN 125 // from: 124.2
  SAY #35075 /* ~Что ты хочешь узнать?~ [BD35075] */
  IF ~~ THEN REPLY #35076 /* ~Как ты присоединился к Пламенному Кулаку?~ */ GOTO 128
  IF ~~ THEN REPLY #35077 /* ~Что ты думаешь об этой Каэлар Аргент?~ */ GOTO 133
  IF ~~ THEN REPLY #35078 /* ~Где ты планируешь переночевать?~ */ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.2
  SAY #35079 /* ~Я не планирую спать. Когда я закончу с тобой, остаток времени проведу в подготовке к путешествию на север.~ [BD35079] */
  IF ~~ THEN REPLY #35080 /* ~Нужно многое сделать, прежде чем мы отправимся. Скажи мне, что ты думаешь о Каэлар?~ */ GOTO 133
  IF ~~ THEN REPLY #35081 /* ~Ты и остальные из Пламенного Кулака. Скажи, как вы присоединились к армии Герцога Эльтана?~ */ GOTO 128
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #35082 /* ~Если ты хочешь отдохнуть от нудной работы, то можешь прийти в мои покои, но не для сна, если ты понимаешь о чём я...~ */ EXTERN ~BDMINSCJ~ 14
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #35082 /* ~Если ты хочешь отдохнуть от нудной работы, то можешь прийти в мои покои, но не для сна, если ты понимаешь о чём я...~ */ GOTO 127
  IF ~~ THEN REPLY #35083 /* ~Тогда давай не тратить здесь больше времени, чем необходимо.~ */ GOTO 132
END

IF ~~ THEN BEGIN 127 // from: 126.3
  SAY #35084 /* ~Лучшие отношения в Пламенном Кулаке — профессиональные.~ [BD35084] */
  IF ~~ THEN REPLY #35085 /* ~Разумеется. Итак, что вы планируете предпринять в ситуации с Каэлар?~ */ GOTO 133
  IF ~~ THEN REPLY #35086 /* ~Если ты настаиваешь. В любом случае, как ты присоединился к Кулаку?~ */ GOTO 128
  IF ~~ THEN REPLY #35087 /* ~Я не состою в Кулаке. Но мне ясно к чему ты клонишь — пора заканчивать этот разговор.~ */ GOTO 132
END

IF ~~ THEN BEGIN 128 // from: 125.0 126.1 127.1 136.1 137.2 141.1
  SAY #35090 /* ~Что же, у меня есть история, но она долгая. Мой отец, Одамар, состоял в Кулаке. Можно сказать, я пошла по его стопам.~ [BD35090] */
  IF ~~ THEN REPLY #35091 /* ~Многие дети подражают своим родителям. К счастью, я не из таких. Скажи, что ты думаешь по поводу Каэлар?~ */ DO ~SetGlobal("bd_sdd006_aaa112","locals",1)
~ GOTO 133
  IF ~~ THEN REPLY #35092 /* ~Любопытный способ изложения. Очевидно, ты шла по его стопам до тех пор, пока тебя не завербовали.~ */ DO ~SetGlobal("bd_sdd006_aaa112","locals",1)
~ GOTO 129
  IF ~~ THEN REPLY #35093 /* ~Хватит рассказов.~ */ DO ~SetGlobal("bd_sdd006_aaa112","locals",1)
~ GOTO 132
END

IF ~~ THEN BEGIN 129 // from: 128.1
  SAY #35094 /* ~В итоге так и было. Но мне потребовалось много времени, чтобы осознать ценность примера моего отца. Когда я была моложе, я была слегка диковата. Отцу потребовалось много сил и терпения, чтобы наставить меня на путь истинный. Всё могло сложиться по-другому, если бы отец был менее влиятельным человеком.~ [BD35094] */
  IF ~~ THEN REPLY #61796 /* ~Похоже, герцог Энтар мог бы поучиться у твоего отца.~ */ GOTO 130
  IF ~~ THEN REPLY #61797 /* ~Своенравный ребёнок, да? Не расскажешь о своих похождениях?~ */ GOTO 131
  IF ~~ THEN REPLY #61798 /* ~Хорошо, когда в твоей жизни есть те, кому можно доверять. А что ты думаешь о Каэлар?~ */ GOTO 133
  IF ~~ THEN REPLY #61799 /* ~Интересно. Ладно, нам пора отдыхать.~ */ GOTO 132
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #61800 /* ~Я не так уж сильно отличалась от Ски Сильвершилд, когда была в её возрасте. Думала, что весь мир для меня и не понимала, почему что-то идёт не так, как я хочу. С небольшой помощью Тиморы она усвоит уроки и станет хорошим и порядочным человеком.~ [BD61800] */
  IF ~~ THEN REPLY #61801 /* ~Время покажет. А что ты думаешь о Каэлар?~ */ GOTO 133
  IF ~~ THEN REPLY #61802 /* ~Я не так уверен в этом, как ты, но всё возможно. А что ты думаешь о Каэлар?~ */ GOTO 133
  IF ~~ THEN REPLY #61803 /* ~Будем надеяться. Ладно, нам пора.~ */ GOTO 132
END

IF ~~ THEN BEGIN 131 // from: 129.1
  SAY #35095 /* ~Давай будем поддерживать профессиональные отношения — по крайней мере пока. Пей. У нас есть много дел и очень мало времени на них.~ [BD35095] */
  IF ~~ THEN DO ~AddJournalEntry(61624,INFO)
Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 132 // from: 126.4 127.2 128.2 129.3 130.2 136.0 136.2 136.3 137.3 141.2
  SAY #35097 /* ~Пей. У нас есть много дел и очень мало времени, чтобы их делать.~ [BD35097] */
  IF ~~ THEN DO ~AddJournalEntry(61624,INFO)
Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 133 // from: 124.3 125.1 126.0 127.0 128.0 129.2 130.0 130.1 137.1 141.0
  SAY #35099 /* ~Харизматичный лидер. Некогда, послушница Ордена Астер. Она утверждает, что она и ее силы находятся под божественным покровительством — именно поэтому такие огромные толпы сбегаются под ее знамена. Она будет серьезным противником. ~ [BD35099] */
  IF ~~ THEN REPLY #35100 /* ~Битвы можно избежать.~ */ GOTO 134
  IF ~~ THEN REPLY #35101 /* ~В этом вся она. Но почему? Чего она хочет добиться?~ */ GOTO 135
  IF ~~ THEN REPLY #35102 /* ~Ты думаешь, что этой битвы не избежать?~ */ GOTO 134
END

IF ~~ THEN BEGIN 134 // from: 133.0 133.2
  SAY #35104 /* ~Она, по всей видимости, хочет сделать это неотвратимым.~ [BD35104] */
  IF ~~ THEN REPLY #35105 /* ~Чего она пытается добиться?~ */ GOTO 135
  IF ~~ THEN REPLY #35106 /* ~К сожалению, это правда.~ */ GOTO 136
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #35107 /* ~И это будет славная битва.~ */ EXTERN ~BDMINSCJ~ 15
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #35107 /* ~И это будет славная битва.~ */ GOTO 136
END

IF ~~ THEN BEGIN 135 // from: 133.1 134.0
  SAY #35109 /* ~Я полагаю, мы выясним это скоро, но то, чего она хочет не имеет значения. Значение имеет то, что она делает сейчас.~ [BD35109] */
  IF ~~ THEN GOTO 136
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 25
END

IF ~~ THEN BEGIN 136 // from: 134.1 134.3 135.0
  SAY #35112 /* ~Не имеет значения будет ли битва длинной или короткой, славной или ужасающей, она всё равно состоится. Каэлар нужно остановить. Она выгоняет людей из домов, отнимает их имущество, принуждает невинных к службе... Мы не можем позволить этому продолжаться.~ [BD35112] */
  IF ~~ THEN REPLY #35113 /* ~Мы не позволим. Даю тебе слово.~ */ GOTO 132
  IF ~  Global("bd_sdd006_aaa112","locals",0)
~ THEN REPLY #35114 /* ~Мы не позволим. С объединенными силами Вотердипа, Даггерфорда и Врат Балдура победа гарантирована. Так всё таки, как ты присоединился к Пламенному Кулаку?~ */ GOTO 128
  IF ~  Global("bd_sdd006_aaa112","locals",1)
~ THEN REPLY #69684 /* ~Мы не позволим. С объединенными войсками Вотердипа, Даггерфорда и Врат Балдура наша победа несомненна.~ */ GOTO 132
  IF ~~ THEN REPLY #61804 /* ~Мы скоро узнаем, что готовит нам будущее. Нам надо ещё успеть отдохнуть.~ */ GOTO 132
END

IF ~~ THEN BEGIN 137 // from: 124.4
  SAY #35134 /* ~ВСЁ это? Впечатляет...~ [BD35134] */
  IF ~~ THEN REPLY #35135 /* ~Ладно, может и не всё это.~ */ GOTO 138
  IF ~~ THEN REPLY #35136 /* ~Ты понятия не имеешь. Теперь расскажи мне, что ты знаешь о Каэлар.~ */ GOTO 133
  IF ~~ THEN REPLY #61805 /* ~Теперь твоя очередь впечатлить меня. Расскажи мне о себе. Как ты попала в Пламенный Кулак?~ */ GOTO 128
  IF ~~ THEN REPLY #35137 /* ~Я оставлю тебя с этими мыслями, капитан Корвин. Нам пора.~ */ GOTO 132
END

IF ~~ THEN BEGIN 138 // from: 137.0
  SAY #35153 /* ~А также скромн<MANWOMAN>.~ [BD35153] */
  IF ~~ THEN REPLY #35154 /* ~Тебя это удивляет?~ */ GOTO 140
  IF ~~ THEN REPLY #35155 /* ~Чужие низкие ожидания обычно работают мне во благо.~ */ GOTO 139
  IF ~~ THEN REPLY #35156 /* ~Не скромн<MANWOMAN>. Просто смотрю реалистично.~ */ GOTO 141
END

IF ~~ THEN BEGIN 139 // from: 138.1
  SAY #35157 /* ~В таком случае для тебя это должно быть трудное время.~ [BD35157] */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 140 // from: 138.0
  SAY #35159 /* ~Слегка.~ [BD35159] */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 141 // from: 138.2 139.0 140.0
  SAY #35161 /* ~После железного кризиса город обожает тебя. Когда я сказал своей дочери, что, возможно, встречусь со знаменитостью Врат Балдура, она чуть не лишилась чувств. И поверь, многие думают так. Но, видимо, не твое. Это хорошо. Нам понадобится опытное руководство, когда придется столкнуться с крестовым походом.~ [BD35161] */
  IF ~~ THEN REPLY #61806 /* ~Я сделаю всё возможное, чтобы оправдать твои ожидания. Кстати говоря об Освободительном походе, что ты думаешь об этой Каэлар?~ */ GOTO 133
  IF ~~ THEN REPLY #61807 /* ~Я постараюсь держаться как можно трезвее. А сейчас расскажи о себе, капитан. Как ты попала в Пламенный Кулак?~ */ GOTO 128
  IF ~~ THEN REPLY #61808 /* ~Моя протрезвеет после хорошего сна. Нам пора возвращаться.~ */ GOTO 132
END

IF ~~ THEN BEGIN 142 // from: 124.5
  SAY #35163 /* ~У нас впереди большое совместное путешествие. Я думаю, что оно сблизит нас. Но сблизит, не значит сделает друзьями. Ничего плохого в этом нет. Лучше просто придерживаться профессиональных отношений. Допивай и в путь.~ [BD35163] */
  IF ~~ THEN DO ~AddJournalEntry(61624,INFO)
Face(NE)
~ EXIT
END

IF WEIGHT #24 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("bd0106")
Global("bd_drinks_corwin","global",2)
~ THEN BEGIN 143 // from:
  SAY #39872 /* ~Еще вина? Я сама больше не буду, но ты по большей части неплохая компания.~ [BD39872] */
  IF ~~ THEN REPLY #39873 /* ~По большей части?~ */ DO ~SetGlobal("bd_drinks_corwin","global",3)
~ GOTO 144
  IF ~~ THEN REPLY #39874 /* ~Заманчиво, но не буду. Мне нужно еще многое сделать, прежде чем мы отправимся в путь.~ */ DO ~SetGlobal("bd_drinks_corwin","global",3)
~ GOTO 147
  IF ~~ THEN REPLY #39875 /* ~Я уже выпил<PRO_HIMHER> более чем достаточно для одной ночи.~ */ DO ~SetGlobal("bd_drinks_corwin","global",3)
~ GOTO 149
  IF ~  Global("bd_heard_seditious_talk","GLOBAL",1)
!Dead("bdmaxwel")
!Dead("bdtherto")
!Dead("bdaraya")
~ THEN REPLY #44522 /* ~Наверху замышляется заговор против Совета Четверых.~ */ DO ~SetGlobal("bd_heard_seditious_talk","GLOBAL",2)
~ GOTO 181
  IF ~  Global("bd_heard_seditious_talk","GLOBAL",0)
PartyHasItem("bdscrl01")
!Dead("bdmaxwel")
!Dead("bdtherto")
!Dead("bdaraya")
~ THEN REPLY #44525 /* ~Я нашёл это письмо наверху. В нём упоминается о трёх аристократов из этой таверны, которые готовят заговор против герцогов Врат Балдура.~ */ DO ~SetGlobal("bd_heard_seditious_talk","GLOBAL",3)
TakePartyItem("bdscrl01")
~ GOTO 184
  IF ~  PartyHasItem("bdscrl01")
Dead("bdmaxwel")
Dead("bdtherto")
Dead("bdaraya")
~ THEN REPLY #44526 /* ~Я убил трёх аристократов наверху. Они планировали заговор против города. Вот, один из них таскал с собой эту записку.~ */ DO ~SetGlobal("bd_heard_seditious_talk","GLOBAL",2)
TakePartyItem("bdscrl01")
~ GOTO 185
END

IF ~~ THEN BEGIN 144 // from: 143.0
  SAY #39876 /* ~Прими это как комплимент.~ [BD39876] */
  IF ~~ THEN REPLY #39877 /* ~Ты женщина утонченная и с хорошим вкусом.~ */ GOTO 145
  IF ~~ THEN REPLY #39878 /* ~Так и было задумано?~ */ GOTO 148
  IF ~~ THEN REPLY #39879 /* ~Это вряд ли. Что-то я не вижу здесь комплимента.~ */ GOTO 152
END

IF ~~ THEN BEGIN 145 // from: 144.0
  SAY #39880 /* ~Ты заметил<PRO_HIMHER>, у тебя зоркий глаз.~ [BD39880] */
  IF ~~ THEN REPLY #39881 /* ~Я много чего замечаю в тебе.~ */ GOTO 146
  IF ~~ THEN REPLY #39882 /* ~На самом деле оба моих глаза не только зоркие, но еще и завораживающие, как мне говорили.~ */ GOTO 150
  IF ~~ THEN REPLY #39883 /* ~Ты, кажется, тоже очень наблюдательная. Скажи мне, что ты обо мне думаешь.~ */ GOTO 153
END

IF ~~ THEN BEGIN 146 // from: 145.0
  SAY #39884 /* ~Только не усердствуй. Тебе может не понравиться то, что ты увидишь.~ [BD39884] */
  IF ~~ THEN GOTO 147
  IF ~  IsValidForPartyDialogue("Safana")
Gender(Player1,MALE)
~ THEN EXTERN ~BDSAFANJ~ 20
END

IF ~~ THEN BEGIN 147 // from: 143.1 146.0 152.0
  SAY #39885 /* ~Дай мне знать, когда ты захочешь уйти, <CHARNAME>.~ [BD39885] */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 148 // from: 144.1
  SAY #39886 /* ~Не задавай мне никаких вопросов, и я не стану врать тебе. Я пойду с тобой, когда ты соберешься уходить.~ [BD39886] */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 149 // from: 143.2
  SAY #39887 /* ~Как пожелаешь. Я пойду с тобой, когда ты соберешься уходить.~ [BD39887] */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 150 // from: 145.1
  SAY #39888 /* ~И сколько выпил тот, кто сказал тебе об этом?~ [BD39888] */
  IF ~~ THEN GOTO 151
END

IF ~~ THEN BEGIN 151 // from: 150.0
  SAY #39889 /* ~Шучу. Это очень красивые глаза, с этим не поспоришь. Закончи все свои дела тут и я пойду с тобой, когда ты соберешься уходить.~ [BD39889] */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 152 // from: 144.2
  SAY #39890 /* ~Тогда понимай его, как хочешь, но предупреждаю, если ты считаешь это оскорбительным, то вместе нам будет... тяжело.~ [BD39890] */
  IF ~~ THEN GOTO 147
END

IF ~~ THEN BEGIN 153 // from: 145.2
  SAY #39891 /* ~Думаю, пока что оставлю это при себе... Я буду рядом с выходом и пойду с тобой, когда ты будешь уходить.~ [BD39891] */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF WEIGHT #25 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0106")
OR(2)
InParty("Minsc")
InParty("Dynaheir")
Global("BD_CORWIN_COMMENTS","GLOBAL",0)
~ THEN BEGIN 154 // from:
  SAY #60998 /* ~Кто у нас тут?~ [BD60998] */
  IF ~  IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #60999 /* ~Капитан Шаэль Корвин, позвольте мне представить вам Динахейр и Минска из Рашемена.~ */ EXTERN ~BDMINSCJ~ 132
  IF ~  IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #61000 /* ~Это Минск из Рашемена.~ */ EXTERN ~BDMINSCJ~ 132
  IF ~  !IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #61001 /* ~Капитан Пламенного Кулака Шаэль Корвин, позвольте мне представить вам Динахейр, ведьму из Рашемена. У вас есть пара минут, чтобы познакомиться. ~ */ GOTO 157
  IF ~~ THEN REPLY #61002 /* ~Ты прекрасно знаешь, кто у нас здесь - ты же привела меня сюда за ними.~ */ GOTO 156
  IF ~~ THEN REPLY #61003 /* ~Ты можешь пообщаться с ними самостоятельно. У меня есть более важные дела.~ */ GOTO 156
END

IF ~~ THEN BEGIN 155 // from:
  SAY #61005 /* ~Пусть в Драконье Копьё будет долгий, <CHARNAME>. Ты уверен, что хочешь взять с собой хомяка?~ */
  IF ~~ THEN REPLY #61006 /* ~Я уверен, что Минск внесёт неоценимый вклад в нашу миссию, впрочем, как и Бу. ~ */ GOTO 156
  IF ~~ THEN REPLY #61007 /* ~Боюсь, следопыт и хомяк идут в комплекте. ~ */ GOTO 156
  IF ~~ THEN REPLY #61008 /* ~Вы сомневаетесь во мне, капитан Корвин? Не стоит.~ */ GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 154.3 154.4 155.0 155.1 155.2
  SAY #61009 /* ~Хорошо, если ты так хочешь. Когда решишь отправиться, я последую за тобой.~ */
  IF ~~ THEN DO ~SetGlobal("BD_CORWIN_COMMENTS","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 157 // from: 154.2
  SAY #61018 /* ~Рада знакомству. Когда решишь отправиться, я последую за тобой.~ */
  IF ~~ THEN DO ~SetGlobal("BD_CORWIN_COMMENTS","GLOBAL",1)
~ EXIT
END

IF WEIGHT #26 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("bd0106")
NumTimesTalkedTo(0)
~ THEN BEGIN 158 // from:
  SAY #34427 /* ~Я подожду тебя здесь, пока ты не захочешь уйти.~ [BD34427] */
  IF ~~ THEN REPLY #52668 /* ~Хорошо.~ */ GOTO 159
  IF ~~ THEN REPLY #52669 /* ~Где Динахейр и Минск?~ */ GOTO 160
  IF ~~ THEN REPLY #52670 /* ~Ты хочешь выпить? Я хочу. Присоединяйся ко мне.~ */ GOTO 161
  IF ~~ THEN REPLY #52671 /* ~Так и сделай.~ */ GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.0 158.3 160.0
  SAY #52672 /* ~Когда выйдешь, не уходи от меня слишком далеко вперёд. Если я тебя потеряю в толпе, герцог Эльтан оторвёт мне голову.~ */
  IF ~~ THEN DO ~AddJournalEntry(61578,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 160 // from: 158.1
  SAY #52673 /* ~Они в комнате на третьем этаже, по крайней мере мне так сказали.~ */
  IF ~~ THEN GOTO 159
END

IF ~~ THEN BEGIN 161 // from: 158.2
  SAY #52674 /* ~Мне нравится ход твоих мыслей. Давай.~ */
  IF ~~ THEN DO ~SetGlobal("bd_drinks_corwin","global",1)
AddJournalEntry(61579,INFO)
StartCutSceneMode()
FaceObject("BDCHARRA")
ActionOverride(Player1,MoveToPoint([482.588]))
ActionOverride("BDCHARRA",MoveToPoint([408.593]))
ActionOverride("BDCHARRA",FaceObject("bdschael"))
ActionOverride(Player1,FaceObject("BDCHARRA"))
SmallWait(20)
DisplayStringHead("BDCHARRA",34866)
SmallWait(20)
DisplayStringHead(Myself,34867)
SmallWait(20)
DisplayStringHead("BDCHARRA",34868)
SmallWait(4)
ActionOverride("BDCHARRA",MoveToPoint([369.577]))
Wait(2)
ActionOverride("BDCHARRA",MoveToPoint([408.593]))
ActionOverride("BDCHARRA",FaceObject("bdschael"))
Wait(1)
ActionOverride(Player1,FaceObject("bdschael"))
FaceObject(Player1)
SmallWait(5)
EndCutSceneMode()
StartDialogNoSet(Player1)
~ EXIT
END

IF WEIGHT #27 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("bd0106")
NumTimesTalkedToGT(0)
~ THEN BEGIN 162 // from:
  SAY #34701 /* ~Уже всё? Я готова отправиться, если ты готов<PRO_HIMHER>.~ [BD34701] */
  IF ~~ THEN REPLY #34702 /* ~Думаю, что да.~ */ GOTO 163
  IF ~  IsGabber(Player1)
GlobalGT("bd_minsc_followup","global",0)
!InParty("Minsc")
!InParty("Dynaheir")
Global("bd_drinks_corwin","global",0)
~ THEN REPLY #34703 /* ~С этими двумя всё, но я хочу выпить. Как насчет тебя?~ */ GOTO 164
  IF ~  IsGabber(Player1)
OR(2)
InParty("Minsc")
InParty("Dynaheir")
Global("bd_drinks_corwin","global",0)
~ THEN REPLY #52675 /* ~Я получил<PRO_HIMHER> то, зачем приходил<PRO_HIMHER>, но я бы выпил<PRO_HIMHER>. Как насчёт тебя?~ */ GOTO 164
  IF ~  IsGabber(Player1)
Global("bd_drinks_corwin","global",0)
~ THEN REPLY #52676 /* ~Я хочу выпить. А ты?~ */ GOTO 164
  IF ~~ THEN REPLY #34704 /* ~Кто-то хотел убить меня сегодня и я в баре. Дьявол тебя побери, нет, еще не всё.~ */ GOTO 166
  IF ~~ THEN REPLY #52677 /* ~Когда я закончу, то сообщу тебе. Не спрашивай меня больше.~ */ GOTO 165
  IF ~  Global("bd_heard_seditious_talk","GLOBAL",1)
!Dead("bdmaxwel")
!Dead("bdtherto")
!Dead("bdaraya")
~ THEN REPLY #44522 /* ~Наверху замышляется заговор против Совета Четверых.~ */ DO ~SetGlobal("bd_heard_seditious_talk","GLOBAL",2)
~ GOTO 181
  IF ~  Global("bd_heard_seditious_talk","GLOBAL",0)
PartyHasItem("bdscrl01")
!Dead("bdmaxwel")
!Dead("bdtherto")
!Dead("bdaraya")
~ THEN REPLY #44525 /* ~Я нашёл это письмо наверху. В нём упоминается о трёх аристократов из этой таверны, которые готовят заговор против герцогов Врат Балдура.~ */ DO ~SetGlobal("bd_heard_seditious_talk","GLOBAL",3)
TakePartyItem("bdscrl01")
~ GOTO 184
  IF ~  PartyHasItem("bdscrl01")
Dead("bdmaxwel")
Dead("bdtherto")
Dead("bdaraya")
~ THEN REPLY #44526 /* ~Я убил трёх аристократов наверху. Они планировали заговор против города. Вот, один из них таскал с собой эту записку.~ */ DO ~SetGlobal("bd_heard_seditious_talk","GLOBAL",2)
TakePartyItem("bdscrl01")
~ GOTO 185
END

IF ~~ THEN BEGIN 163 // from: 162.0
  SAY #34711 /* ~Я последую за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 164 // from: 162.1 162.2 162.3
  SAY #34712 /* ~Я... конечно. Почему бы и нет?~ */
  IF ~~ THEN DO ~SetGlobal("bd_drinks_corwin","global",1)
AddJournalEntry(61579,INFO)
StartCutSceneMode()
FaceObject("BDCHARRA")
ActionOverride(Player1,MoveToPoint([482.588]))
ActionOverride("BDCHARRA",MoveToPoint([408.593]))
ActionOverride("BDCHARRA",FaceObject("bdschael"))
ActionOverride(Player1,FaceObject("BDCHARRA"))
SmallWait(20)
DisplayStringHead("BDCHARRA",34866)
SmallWait(20)
DisplayStringHead(Myself,34867)
SmallWait(20)
DisplayStringHead("BDCHARRA",34868)
SmallWait(4)
ActionOverride("BDCHARRA",MoveToPoint([369.577]))
Wait(2)
ActionOverride("BDCHARRA",MoveToPoint([408.593]))
ActionOverride("BDCHARRA",FaceObject("bdschael"))
Wait(1)
ActionOverride(Player1,FaceObject("bdschael"))
FaceObject(Player1)
SmallWait(5)
EndCutSceneMode()
StartDialogNoSet(Player1)
~ EXIT
END

IF ~~ THEN BEGIN 165 // from: 162.5
  SAY #34713 /* ~Без проблем. Похоже, что чем меньше мы общаемся, тем лучше. Я последую за тобой, когда ты захочешь уйти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 166 // from: 162.4
  SAY #34714 /* ~Когда закончишь, ты знаешь, где меня найти.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #28 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0121")
NumTimesTalkedTo(0)
~ THEN BEGIN 167 // from:
  SAY #54917 /* ~Ладно. Купи то, что тебе нужно. Я присмотрю за дверью.~ [BD54917] */
  IF ~~ THEN REPLY #54918 /* ~Это действительно необходимо?~ */ GOTO 168
  IF ~~ THEN REPLY #54919 /* ~Хорошо. Я не доверяю этой двери. Она хитрая. Не упускай её из виду ни на секунду.~ */ GOTO 172
  IF ~~ THEN REPLY #54920 /* ~Очень хорошо.~ */ GOTO 170
END

IF ~~ THEN BEGIN 168 // from: 167.0
  SAY #54921 /* ~Может да, а может нет. Мы не знаем, сколько ассасинов Каэлар послал за тобой. Если есть ещё, я не хочу облегчать им работу.~ */
  IF ~~ THEN REPLY #54922 /* ~А что если кто-то из них уже среди посетителей? Пока ты смотришь за дверью, я не защищён.~ */ GOTO 174
  IF ~~ THEN REPLY #54923 /* ~Те, кто ищет проблемы, обычно их находят.~ */ GOTO 169
  IF ~~ THEN REPLY #54924 /* ~Любой, кто поднимет на меня руку, падёт от моего гнева.~ */ GOTO 173
END

IF ~~ THEN BEGIN 169 // from: 168.1
  SAY #54925 /* ~Я не ищу проблем, но если они будут, я буду к ним готова. Я последую за тобой, когда ты будешь готов уйти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 170 // from: 167.2
  SAY #54926 /* ~Будь осторожен. Готова поспорить, здесь был обчищен не один карман. Позаботься, чтоб он не оказался твоим. Я последую за тобой, когда ты выйдешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 171 // from:
  SAY #54927 /* ~Я жду тебя здесь. Я последую за тобой, когда ты будешь готов уйти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 172 // from: 167.1
  SAY #54928 /* ~Да, очень смешно. Теперь счастлив? Тогда иди, покупай то, что нужно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 173 // from: 168.2
  SAY #54929 /* ~Я бы предпочла, чтобы у них вообще не было возможности поднять на тебя руку. Я последую за тобой, когда ты будешь уходить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 174 // from: 168.0
  SAY #54930 /* ~Мало кто знал, что мы придём сюда, а тем более - когда. У них не было возможности подготовить засаду. Любой, кто захочет убить тебя, должен будет сначала пройти мимо меня. Тем не менее, не стоит тут задерживаться. Иди и покупай то, что нужно. Чем раньше мы уйдём отсюда, тем лучше.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #29 /* Triggers after states #: 183 even though they appear after this state */
~  AreaCheck("BD0121")
NumTimesTalkedToGT(0)
~ THEN BEGIN 175 // from:
  SAY #54931 /* ~Ты купил всё, что нужно?~ [BD54931] */
  IF ~  Global("BD_FIRST","BD0121",0)
~ THEN REPLY #54932 /* ~Да.~ */ DO ~SetGlobal("BD_FIRST","BD0121",1)
~ GOTO 176
  IF ~  Global("BD_FIRST","BD0121",1)
~ THEN REPLY #54932 /* ~Да.~ */ GOTO 177
  IF ~~ THEN REPLY #54933 /* ~Да, но я хочу здесь ещё осмотреться, если это возможно.~ */ GOTO 179
  IF ~  Global("BD_SECOND","BD0121",0)
~ THEN REPLY #54934 /* ~Нет. Но того, что мне нужно, здесь нет.~ */ DO ~SetGlobal("BD_SECOND","BD0121",1)
~ GOTO 180
  IF ~  Global("BD_SECOND","BD0121",1)
~ THEN REPLY #54934 /* ~Нет. Но того, что мне нужно, здесь нет.~ */ GOTO 178
END

IF ~~ THEN BEGIN 176 // from: 175.0
  SAY #54935 /* ~Не отходи далеко. После того, что случилось раньше, я не хочу потерять тебя в толпе. Я последую за тобой за дверью.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 177 // from: 175.1 180.0
  SAY #54936 /* ~Хорошо. Я последую за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 178 // from: 175.4
  SAY #54937 /* ~Как скажешь. Я последую за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 179 // from: 175.2 180.1
  SAY #54938 /* ~Я просто дудочник. Ты - композитор. Я последую за тобой, когда ты выйдешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 180 // from: 175.3
  SAY #54939 /* ~Мы не всегда получаем то, что хотим. И иногда оказывается, то что есть - это как раз то, что нужно. Ты готов идти?~ */
  IF ~~ THEN REPLY #54940 /* ~Да.~ */ GOTO 177
  IF ~~ THEN REPLY #54941 /* ~Я хочу здесь ещё осмотреться.~ */ GOTO 179
END

IF ~~ THEN BEGIN 181 // from: 143.3 162.6
  SAY #44527 /* ~Эти заговорщики сейчас наверху? Я позову подкрепление и займу позицию за их дверью. Ты иди обратно наверх и снова заведи разговор с ними об этом заговоре.~ */
  IF ~~ THEN REPLY #44532 /* ~Понятно. Увидимся наверху.~ */ GOTO 182
  IF ~~ THEN REPLY #44533 /* ~Очень хорошо - но убедись, что ты и остальные будут готовы выйти, как только аристократы раскроют свой план.~ */ GOTO 182
  IF ~~ THEN REPLY #44534 /* ~Если так надо.~ */ GOTO 182
END

IF ~~ THEN BEGIN 182 // from: 181.0 181.1 181.2
  SAY #44535 /* ~Я буду там, как только смогу.~ */
  IF ~~ THEN DO ~AddJournalEntry(61608,QUEST)
SetGlobal("bd_alerted_corwin","GLOBAL",1)
~ EXIT
END

IF WEIGHT #0 ~  Global("bd_alerted_corwin","GLOBAL",1)
AreaCheck("BD0106")
~ THEN BEGIN 183 // from:
  SAY #44536 /* ~Ты возвращайся наверх. Помни: Ты должен заставить этих аристократов заговорить о их предательской деятельности.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 184 // from: 143.4 162.7
  SAY #44537 /* ~Ах, чёрт возьми...! Ладно. Я попробую найти несколько солдат Пламенного Кулака и арестую предателей. Спасибо, что заботишься о интересах города. Я ценю это.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
~ EXIT
END

IF ~~ THEN BEGIN 185 // from: 143.5 162.8
  SAY #44539 /* ~Тебе нужно было прийти ко мне, прежде чем принимать меры самостоятельно.~ */
  IF ~~ THEN REPLY #44540 /* ~Я понял. В будущем я буду более осмотрителен.~ */ GOTO 186
  IF ~~ THEN REPLY #44541 /* ~Аристократы напали на меня! Я просто защищал себя.~ */ GOTO 187
  IF ~~ THEN REPLY #44542 /* ~Я осуществляю своё правосудие.~ */ GOTO 186
END

IF ~~ THEN BEGIN 186 // from: 185.0 185.2
  SAY #44543 /* ~Так или иначе, это уже произошло. Я оповещу Пламенный Кулак, чтобы они пришли и провели надлежащее расследование.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ReputationInc(-1)
~ EXIT
END

IF ~~ THEN BEGIN 187 // from: 185.1
  SAY #44544 /* ~Спасибо за то, что довёл это до моего сведения. Я прослежу, чтобы обо всём позаботились.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ReputationInc(1)
~ EXIT
END

IF WEIGHT #30 ~  AreaCheck("bd0108")
Global("bd_uncovered_seditious_plot","BD0108",2)
~ THEN BEGIN 188 // from:
  SAY #44570 /* ~Ты их спугнул. Утончённость - не твоя сильная сторона, не так ли?~ [BD44570] */
  IF ~~ THEN REPLY #44571 /* ~Извини, я плохо умею врать.~ */ GOTO 189
  IF ~~ THEN REPLY #44572 /* ~Это была твоя идея, не моя. Не вини меня, если она не сработала.~ */ GOTO 189
  IF ~~ THEN REPLY #44573 /* ~Прекрати издеваться. Ты бы даже неузнала о заговоре, если бы не я.~ */ GOTO 189
END

IF ~~ THEN BEGIN 189 // from: 188.0 188.1 188.2
  SAY #44574 /* ~Мы потеряли достаточно времени здесь. Ну же, пошли.~ [BD44574] */
  IF ~~ THEN DO ~AddJournalEntry(61610,QUEST_DONE)
ActionOverride("bdtyle",EscapeArea())
ActionOverride("bdfistcc",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #31 ~  AreaCheck("bd0108")
Global("bd_uncovered_seditious_plot","BD0108",1)
~ THEN BEGIN 190 // from:
  SAY #44575 /* ~По распоряжению Пламенного Кулака, вы трое арестованы!~ [BD44575] */
  IF ~~ THEN EXTERN ~BDMAXWEL~ 13
END

IF ~~ THEN BEGIN 191 // from:
  SAY #44585 /* ~<CHARNAME>, прекрати льстить. Ты вгоняешь меня в краску.~ [BD44585] */
  IF ~~ THEN DO ~AddJournalEntry(61609,QUEST_DONE)
AddexperienceParty(750)
ActionOverride("bdtyle",DialogueInterrupt(FALSE))
ActionOverride("bdfistcc",DialogueInterrupt(FALSE))
ActionOverride("bdmaxwel",EscapeAreaMove("BD0104",1412,551,NWW))
ActionOverride("bdtherto",EscapeAreaMove("BD0104",1496,462,W))
ActionOverride("bdaraya",EscapeAreaMove("BD0104",1593,377,NWW))
ActionOverride("Safana",SetSequence(SEQ_AWAKE))
ActionOverride("Safana",SmallWait(6))
ActionOverride("Safana",JumpToPoint([588.216]))
ActionOverride("Safana",SetSequence(SEQ_READY))
ActionOverride("bdtyle",Wait(4))
ActionOverride("bdfistcc",Face(S))
ActionOverride("bdfistcc",Wait(3))
ActionOverride("bdtyle",EscapeArea())
ActionOverride("bdfistcc",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 192 // from:
  SAY #44586 /* ~Сегодня ты хорошо поработал, <CHARNAME>. Спасибо тебе.~ [BD44586] */
  IF ~~ THEN DO ~AddJournalEntry(61609,QUEST_DONE)
AddexperienceParty(750)
ActionOverride("bdtyle",DialogueInterrupt(FALSE))
ActionOverride("bdfistcc",DialogueInterrupt(FALSE))
ActionOverride("bdmaxwel",EscapeAreaMove("BD0104",1412,551,NWW))
ActionOverride("bdtherto",EscapeAreaMove("BD0104",1496,462,W))
ActionOverride("bdaraya",EscapeAreaMove("BD0104",1593,377,NWW))
ActionOverride("Safana",SetSequence(SEQ_AWAKE))
ActionOverride("Safana",SmallWait(6))
ActionOverride("Safana",JumpToPoint([588.216]))
ActionOverride("Safana",SetSequence(SEQ_READY))
ActionOverride("bdtyle",Wait(4))
ActionOverride("bdfistcc",Face(S))
ActionOverride("bdfistcc",Wait(3))
ActionOverride("bdtyle",EscapeArea())
ActionOverride("bdfistcc",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #32 ~  AreaCheck("BD0109")
IsValidForPartyDialogue("Safana")
Global("BD_CORWIN_SAFANA_COMMENTS","GLOBAL",0)
~ THEN BEGIN 193 // from:
  SAY #61019 /* ~Рада знакомству, <CHARNAME>. И даже очень рада, миледи...? ~ */
  IF ~~ THEN REPLY #61020 /* ~Это Сафана. Сафана, это капитан Пламенного Кулака Шаэль Корвин. ~ */ GOTO 194
  IF ~~ THEN REPLY #61021 /* ~Капитан Пламенного Кулака Шаэль Корвин, это Сафана. Она служит сама себе. ~ */ GOTO 194
  IF ~~ THEN REPLY #61022 /* ~Сафана, это капитан Шаэль Корвин. Полагаю, здесь дело сделано, Корвин. ~ */ GOTO 196
END

IF ~~ THEN BEGIN 194 // from: 193.0 193.1
  SAY #61023 /* ~Рад встрече, Сафана. Жду, когда мы начнём работать вместе. ~ */
  IF ~~ THEN EXTERN ~BDSAFANJ~ 242
END

IF ~~ THEN BEGIN 195 // from:
  SAY #61025 /* ~Ты готов двигаться дальше, <CHARNAME>? ~ */
  IF ~~ THEN REPLY #61026 /* ~Да. ~ */ GOTO 196
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #61027 /* ~Пока нет. Я хочу провести ещё немного времени в «Эльфийской песни». ~ */ EXTERN ~BDDYNAHJ~ 139
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #61027 /* ~Пока нет. Я хочу провести ещё немного времени в «Эльфийской песни». ~ */ GOTO 197
  IF ~~ THEN REPLY #61028 /* ~Иначе меня бы здесь не было. ~ */ GOTO 196
END

IF ~~ THEN BEGIN 196 // from: 193.2 195.0 195.3
  SAY #61029 /* ~Тогда идём. Держись рядом, Сафана. На улицах сейчас небезопасно, особенно, для такой красивой женщины, как ты. ~ */
  IF ~~ THEN EXTERN ~BDSAFANJ~ 243
END

IF ~~ THEN BEGIN 197 // from: 195.2
  SAY #61032 /* ~Если ты настаиваешь. Я буду ждать тебя здесь. ~ */
  IF ~~ THEN DO ~SetGlobal("BD_CORWIN_SAFANA_COMMENTS","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 198 // from:
  SAY #61033 /* ~Очевидно, что <PRO_HESHE> не может. Когда будешь готов, <CHARNAME>, дай мне знать. Естественно, я никуда отсюда не уйду. ~ */
  IF ~~ THEN DO ~SetGlobal("BD_CORWIN_SAFANA_COMMENTS","GLOBAL",1)
~ EXIT
END

IF WEIGHT #33 ~  AreaCheck("BD0109")
NumTimesTalkedTo(0)
~ THEN BEGIN 199 // from:
  SAY #34428 /* ~Таверна «Эльфийская песня». На мой взгляд, немного манерная. Я подожду тебя здесь.~ [BD34428] */
  IF ~~ THEN REPLY #52726 /* ~Как пожелаешь.~ */ GOTO 200
  IF ~~ THEN REPLY #52727 /* ~Ещё раз, кого мне нужно было тут найти?~ */ DO ~SetGlobal("bd_garrick_info_journal","BD0109",1)
~ GOTO 202
  IF ~~ THEN REPLY #52728 /* ~Ты ведь не очень-то и похожа на телохранителя, да?~ */ GOTO 201
END

IF ~~ THEN BEGIN 200 // from: 199.0 203.0 206.0 207.0
  SAY #52729 /* ~Зови, если понадоблюсь.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_garrick_info_journal","BD0109",1)
~ THEN DO ~AddJournalEntry(61619,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 201 // from: 199.2
  SAY #52730 /* ~Мне сказали доставить тебя туда, куда ты захочешь, и я выполнила это. Что ты будешь делать теперь, твоё личное дело. Если понадоблюсь, ты знаешь, где меня найти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 202 // from: 199.1
  SAY #52731 /* ~Барда по имени Гаррик. Хотя зачем барду торчать здесь, мне непонятно. Правилами заведения тут запрещено петь... по крайней мере, подобным Гаррику.~ */
  IF ~~ THEN GOTO 203
END

IF ~~ THEN BEGIN 203 // from: 202.0
  SAY #52732 /* ~Тут также Сафана и Коран, пара сомнительных типов, которые находятся наверху. Белт считает, что они могут быть полезны. Почему он так считает, не знаю, но я не в том положении, чтобы спорить с Великим Герцогом.~ */
  IF ~~ THEN GOTO 200
END

IF WEIGHT #34 ~  AreaCheck("BD0109")
NumTimesTalkedToGT(0)
~ THEN BEGIN 204 // from:
  SAY #52733 /* ~Закончил<PRO_HIMHER>?~ */
  IF ~~ THEN REPLY #34430 /* ~Готово.~ */ GOTO 205
  IF ~  Global("BD_Spoken_Garrick","GLOBAL",1)
Global("BD_Spoken_Safana","GLOBAL",1)
~ THEN REPLY #34431 /* ~Думаю, да. Гаррик и Коран не смогут ко мне присоединиться. И наверху мне повстречалась Сафана.~ */ GOTO 208
  IF ~  !Global("BD_Spoken_Garrick","GLOBAL",1)
~ THEN REPLY #52739 /* ~Ещё раз, кого я тут ищу? Барда, верно?~ */ GOTO 206
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #52740 /* ~Кого именно мне следует тут найти? Пару воров, так?~ */ GOTO 207
  IF ~~ THEN REPLY #34432 /* ~Пока еще нет. Я могу еще поразвлечься в этом местечке.~ */ GOTO 208
END

IF ~~ THEN BEGIN 205 // from: 204.0
  SAY #52734 /* ~Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 206 // from: 204.2
  SAY #52735 /* ~Гаррик. Как я слышала, это хороший малый с пустой головой. Может он объяснит, что делает в месте, в котором ему запрещено выступать.~ */
  IF ~~ THEN GOTO 200
END

IF ~~ THEN BEGIN 207 // from: 204.3
  SAY #52736 /* ~Ага, пару воров-карманников по имени Сафана и Коран.~ */
  IF ~~ THEN GOTO 200
END

IF ~~ THEN BEGIN 208 // from: 204.1 204.4
  SAY #52737 /* ~Ну, когда всё сделаешь, просто выходи. Я последую за тобой.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #35 ~  AreaCheck("BD0104")
NumTimesTalkedTo(0)
Global("chapter","global",7)
~ THEN BEGIN 209 // from:
  SAY #34538 /* ~Иди дальше по коридору, пройди через центральную комнату в крыло противоположное этому. Или просто следуй на звук шума. По-любому, оба варианта приведут тебя к маньяку. Я буду ждать тебя здесь.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Safana")
Gender(Player1,MALE)
~ THEN EXTERN ~BDSAFANJ~ 12
  IF ~  IsValidForPartyDialogue("Safana")
Gender(Player1,FEMALE)
~ THEN EXTERN ~BDSAFANJ~ 11
END

IF WEIGHT #36 ~  AreaCheck("BD0104")
NumTimesTalkedToGT(0)
Global("chapter","global",7)
~ THEN BEGIN 210 // from:
  SAY #52767 /* ~Уже разговаривал<PRO_HIMHER> с сумасшедшим?~ */
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",1)
~ THEN REPLY #52768 /* ~Ну, можно и так сказать.~ */ GOTO 211
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",1)
~ THEN REPLY #52769 /* ~Мало «говорили», много «орали».~ */ GOTO 216
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",1)
~ THEN REPLY #52770 /* ~Да. Но мне бы хотелось еще немного тут поторчать, если можно.~ */ GOTO 212
  IF ~~ THEN REPLY #52771 /* ~Думаю, мы закончили тут.~ */ GOTO 214
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #52772 /* ~Нет, ещё нет.~ */ GOTO 215
END

IF ~~ THEN BEGIN 211 // from: 210.0
  SAY #52773 /* ~Не буду спрашивать. Не нужно... я услышала большую часть отсюда. Пойдём?~ */
  IF ~~ THEN REPLY #52774 /* ~Пошли. Чем скорее я покину это место, тем лучше.~ */ GOTO 213
  IF ~~ THEN REPLY #52775 /* ~Я хочу ещё немного тут осмотреться, если можно.~ */ GOTO 212
  IF ~~ THEN REPLY #52776 /* ~Не прямо сейчас.~ */ GOTO 215
END

IF ~~ THEN BEGIN 212 // from: 210.2 211.1 216.1
  SAY #52777 /* ~А ты со странностями, <CHARNAME>. Но как хочешь. Я последую за тобой, как только ты закончишь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 213 // from: 211.0
  SAY #52778 /* ~Это не Дворец Герцогов, не так ли? Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 214 // from: 210.3 216.0
  SAY #52779 /* ~Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 215 // from: 210.4 211.2 216.2
  SAY #52780 /* ~Ну, делай то, что собираешься. У нас есть более подходящие места, чем это.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 216 // from: 210.1
  SAY #52781 /* ~Ага, я слышала большую часть. Готов<PRO_HIMHER> идти?~ */
  IF ~~ THEN REPLY #52782 /* ~Я тут закончил<PRO_HIMHER>.~ */ GOTO 214
  IF ~~ THEN REPLY #52783 /* ~Сперва я тут ещё немного прогуляюсь.~ */ GOTO 212
  IF ~~ THEN REPLY #52784 /* ~Не прямо сейчас.~ */ GOTO 215
END

IF WEIGHT #37 ~  AreaCheck("BD0111")
NumTimesTalkedTo(0)
~ THEN BEGIN 217 // from:
  SAY #34573 /* ~Здание Железного Трона выглядит иначе, чем когда ты был<PRO_HIMHER> здесь в последний раз, не так ли? Совет размещает в нём беженцев, бегущих от Освободительного похода.~ [BD34573] */
  IF ~~ THEN REPLY #52790 /* ~Благородный жест.~ */ GOTO 218
  IF ~~ THEN REPLY #52791 /* ~Что я здесь ищу?~ */ GOTO 220
  IF ~~ THEN REPLY #52792 /* ~Пустая трата сил, которые лучше которые лучше потратить на подготовку к битве с Каэлар.~ */ GOTO 221
END

IF ~~ THEN BEGIN 218 // from: 217.0
  SAY #52793 /* ~Великие Герцоги так считают. Повседневная работа ведётся священниками и монахами разных вер.~ */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 219 // from: 218.0 220.0 221.0
  SAY #52794 /* ~Я буду здесь, если понадоблюсь. Постарайся не вляпаться в неприятности.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 220 // from: 217.1
  SAY #52795 /* ~Монах Селуне по имени Расаад ин Башир. Он помогает оказывать помощь беженцам.~ */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 221 // from: 217.2
  SAY #52796 /* ~Улицы переполнены. Если беженцы, оставшиеся здесь, облегчат жизнь Кулаку... ну, это здание использовалось и в худших целях.~ */
  IF ~~ THEN GOTO 219
END

IF WEIGHT #38 ~  AreaCheck("BD0111")
NumTimesTalkedToGT(0)
~ THEN BEGIN 222 // from:
  SAY #52797 /* ~Сделал<PRO_HIMHER> то, за чем приходил<PRO_HIMHER>?~ */
  IF ~  GlobalGT("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #52798 /* ~У монаха сейчас мысли другим заняты. Он не присоединится к нам.~ */ GOTO 223
  IF ~  GlobalGT("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #52800 /* ~Да, но подожди немного. Я хочу ещё осмотреть это место.~ */ GOTO 224
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #52801 /* ~Подожди немного. Я бы ещё осмотрел<PRO_HIMHER> это место.~ */ GOTO 224
  IF ~  Global("BD_Spoken_Rasaad","GLOBAL",0)
~ THEN REPLY #52802 /* ~Нет, ещё нет.~ */ GOTO 226
  IF ~~ THEN REPLY #52803 /* ~Я закончил<PRO_HIMHER> здесь.~ */ GOTO 225
END

IF ~~ THEN BEGIN 223 // from: 222.0
  SAY #52804 /* ~Иногда дела идут своим чередом, иногда нет. Такова жизнь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 224 // from: 222.1 222.2
  SAY #52805 /* ~Должно быть, здесь много воспоминаний для тебя. Не торопись. Если понадоблюсь, ты знаешь, где меня найти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 225 // from: 222.4
  SAY #52806 /* ~Пошли.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 226 // from: 222.3
  SAY #52807 /* ~Не торопись. Ведь нам не нужно организовать военную экспедицию или что-то в этом роде.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #39 ~  AreaCheck("BD0102")
Global("BD_CORWIN_GOODNIGHT","BD0102",0)
GlobalGT("BD_LEFT_THE_PALACE","GLOBAL",0)
~ THEN BEGIN 227 // from:
  SAY #66836 /* ~Ты завершил подготовку? Как только мы начнем движение на север, не будет возможности возвращения в город.~ */
  IF ~~ THEN REPLY #66837 /* ~Да. Я готов отправиться в Драконье Копьё.~ */ GOTO 228
  IF ~~ THEN REPLY #66838 /* ~Мне нужно ещё кое-что сделать. Я собираюсь отправиться в город.~ */ GOTO 229
  IF ~~ THEN REPLY #66839 /* ~Я не уверен. Мне нужно подумать об этом.~ */ GOTO 229
END

IF ~~ THEN BEGIN 228 // from: 227.0
  SAY #56199 /* ~Хорошо, <CHARNAME>. Увидимся завтра. Говорят, твоя подруга Имоен немного подлечилась от яда освободителей, если ты хочешь поговорить с ней. Только помни, как только ты пойдешь в свою комнату, я уйду, чтобы продолжить подготовку к походу. У тебя больше не будет возможности пойти в город.~ [BD56199] */
  IF ~~ THEN DO ~SetGlobal("BD_plot","global",54)
SetGlobal("BD_CORWIN_GOODNIGHT","BD0102",1)
AddJournalEntry(66840,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 229 // from: 227.1 227.2
  SAY #56204 /* ~Ладно. Я ещё не сплю... Если ты решил пойти в город, я присоединюсь к тебе. Когда ты сделаешь всё, что нужно, поднимись наверх в свою комнату и отдохни. Мы отправимся, когда ты проснёшься.~ */
  IF ~~ THEN DO ~SetGlobal("BD_plot","global",52)
~ EXIT
END

IF WEIGHT #40 ~  AreaCheck("BD0102")
Global("BD_CORWIN_GOODNIGHT","BD0102",1)
~ THEN BEGIN 230 // from:
  SAY #56206 /* ~Что тебе нужно?~ */
  IF ~  GlobalGT("BD_LEFT_THE_PALACE","GLOBAL",1)
~ THEN REPLY #56207 /* ~Я намерен вернуться в город.~ */ GOTO 232
  IF ~~ THEN REPLY #56208 /* ~Ничего. Я в порядке. Как дела?~ */ GOTO 235
  IF ~~ THEN REPLY #56209 /* ~Я уже хочу отдохнуть.~ */ GOTO 231
  IF ~  GlobalGT("BD_LEFT_THE_PALACE","GLOBAL",1)
~ THEN REPLY #56210 /* ~Мне ничего от тебя не нужно, но я думаю, что твои драгоценные Великие Герцоги, вероятно, будут недовольны, если я отправлюсь в город без твоего сопровождения.~ */ GOTO 232
  IF ~~ THEN REPLY #56211 /* ~Сейчас мне ничего не нужно.~ */ GOTO 236
END

IF ~~ THEN BEGIN 231 // from: 230.2
  SAY #56212 /* ~Отдохни немного и за меня тоже. Я не буду спать всю ночь, готовя вещи к походу на север, как я уже говорила. Мы будем готовы отправиться, как только ты проснёшься. Так что не ходи в свою комнату, до тех пор, пока не будешь готов покинуть город.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 232 // from: 230.0 230.3
  SAY #56213 /* ~Ты хочешь выйти снова? Зачем?~ */
  IF ~~ THEN REPLY #56214 /* ~Это мой последний день во Вратах Балдура на ближайшее будущее, а возможно и навсегда. Я хочу насладиться достопримечательностями города, его запахами и архитектурой, пока могу. Я хочу оставить его в памяти, когда мы пойдём на север.~ */ GOTO 233
  IF ~~ THEN REPLY #56215 /* ~Мне кажется, я что-то упустил в прошлый раз.~ */ GOTO 237
  IF ~~ THEN REPLY #56216 /* ~Не задавай вопросов, капитан Корвин. Просто следуй за мной.~ */ GOTO 234
END

IF ~~ THEN BEGIN 233 // from: 232.0
  SAY #56217 /* ~Думаю, я могу это понять. Я пойду с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 234 // from: 232.2
  SAY #56218 /* ~Ладно. Если ты хочешь, пусть так и будет. Я пойду с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 235 // from: 230.1
  SAY #56219 /* ~Достаточно хороши тем, что подготовка к походу будет завершена в срок. Не так хороши, чтобы у меня было время болтать попусту. Отдыхай, <CHARNAME>. Мы отправимся сразу когда ты проснёшься. Но если у тебя остались дела в городе, займись ими сейчас.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 236 // from: 230.4
  SAY #56220 /* ~Тогда сделай мне одолжение, не ходи со мной. У меня ещё много дел, а осталось мало времени.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 237 // from: 232.1
  SAY #56221 /* ~Это твоя последняя ночь в городе, так что лучше тебе убедиться, что ты сделал всё, что хотел. Я пойду с тобой.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #41 ~  False()
AreaCheck("bd0101")
GlobalLT("BD_plot","global",57)
~ THEN BEGIN 238 // from:
  SAY #35374 /* ~Итак, ты готов к этому?~ */
  IF ~~ THEN REPLY #35375 /* ~Да, насколько это возможно.~ */ DO ~SetGlobal("BD_plot","global",57)
~ GOTO 239
  IF ~~ THEN REPLY #35376 /* ~Нет. А ты?~ */ DO ~SetGlobal("BD_plot","global",57)
~ GOTO 240
  IF ~~ THEN REPLY #35377 /* ~Более чем.~ */ DO ~SetGlobal("BD_plot","global",57)
~ GOTO 241
END

IF ~~ THEN BEGIN 239 // from: 238.0
  SAY #35378 /* ~Это внушает уверенность.~ */
  IF ~~ THEN GOTO 242
END

IF ~~ THEN BEGIN 240 // from: 238.1
  SAY #35379 /* ~Когда придет время, я буду готов.~ */
  IF ~~ THEN GOTO 242
END

IF ~~ THEN BEGIN 241 // from: 238.2
  SAY #40876 /* ~Хех. Посмотрим, как долго это продлится.~ */
  IF ~~ THEN GOTO 242
END

IF ~~ THEN BEGIN 242 // from: 239.0 240.0 241.0
  SAY #35381 /* ~Если тебе что-то понадобится, обратись вон к тому полуэльфу у повозки — это квартирмейстер Белегарм. Он поможет тебе.~ */
  IF ~~ THEN GOTO 243
  IF ~  PartyGoldLT(500)
~ THEN GOTO 244
END

IF ~~ THEN BEGIN 243 // from: 242.0 244.0
  SAY #35382 /* ~Скажи мне, когда всё будет готово, чтобы нам отправиться.~ */
  IF ~~ THEN DO ~SetGlobal("bd_rohma_banter","bd0101",1)
AddJournalEntry(59632,QUEST)
MoveToPointNoInterrupt([865.625])
~ EXIT
END

IF ~~ THEN BEGIN 244 // from: 242.1
  SAY #40877 /* ~Вот несколько сотен золотых, чтобы ты приобрел<PRO_HIMHER> себе то, что нужно. И не говори, что герцог Эльтан ничего не сделал для тебя.~ */
  IF ~~ THEN DO ~SetGlobalRandomPlus("random_gold","locals",1,500,0)
IncrementGlobal("random_gold","locals",300)
GivePartyGoldGlobal("random_gold","locals")
SetGlobal("bd_belegarm_plot","bd0101",1)
~ GOTO 243
END

IF WEIGHT #42 ~  Global("BD_plot","global",57)
GlobalGT("bd_rohma_banter","bd0101",6)
~ THEN BEGIN 245 // from:
  SAY #35383 /* ~<CHARNAME>, вот ты где. Караван уже у ворот дворца. По твоему приказу, мы готовы двинуться на Драконье Копье.~ [BD35383] */
  IF ~~ THEN REPLY #35384 /* ~Всё готово.~ */ GOTO 247
  IF ~~ THEN REPLY #35385 /* ~К этому нельзя подготовиться. Но время пришло, вне зависимости от этого.~ */ GOTO 247
  IF ~~ THEN REPLY #35386 /* ~Не совсем.~ */ GOTO 246
END

IF ~~ THEN BEGIN 246 // from: 245.2 261.1 265.2
  SAY #35387 /* ~Как пожелаешь.~ [BD35387] */
  IF ~~ THEN DO ~AddJournalEntry(67329,QUEST)
AddJournalEntry(59628,INFO)
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(67329,QUEST)
AddJournalEntry(59629,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 247 // from: 245.0 245.1 261.0 265.0 266.0
  SAY #35552 /* ~Пошли!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",60)
SetGlobal("bd_no_retreat","locals",1)
AddJournalEntry(59633,QUEST_DONE)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdcut08",FALSE)
~ EXIT
END

IF WEIGHT #43 ~  GlobalLT("bd_rohma_banter","bd0101",7)
~ THEN BEGIN 248 // from:
  SAY #60729 /* ~Я так сильно буду скучать по тебе, Рохма.~ */
  IF ~~ THEN EXTERN ~BDROHMA~ 0
END

IF ~~ THEN BEGIN 249 // from:
  SAY #35418 /* ~Дашь мне минутку, <CHARNAME>?~ [BD35418] */
  IF ~~ THEN GOTO 264
END

IF ~~ THEN BEGIN 250 // from:
  SAY #35421 /* ~<CHARNAME>, это моя дочь, Рохма. Рохма, это <CHARNAME>.~ [BD35421] */
  IF ~~ THEN EXTERN ~BDROHMA~ 3
END

IF ~~ THEN BEGIN 251 // from:
  SAY #35426 /* ~Они сделают то, что должны.~ [BD35426] */
  IF ~~ THEN EXTERN ~BDROHMA~ 4
END

IF ~~ THEN BEGIN 252 // from:
  SAY #35428 /* ~Да, именно так.~ [BD35428] */
  IF ~~ THEN REPLY #35429 /* ~Не бойся, Рохма. Я прослежу, чтобы с твоей матерью ничего не случилось.~ */ EXTERN ~BDROHMA~ 5
  IF ~~ THEN REPLY #35430 /* ~Твоя мать сильная женщина. Тебе повезло с ней.~ */ EXTERN ~BDROHMA~ 13
  IF ~~ THEN REPLY #35431 /* ~Я пока пойду... куда-нибудь еще, пока ты не закончишь... с ней.~ */ GOTO 263
END

IF ~~ THEN BEGIN 253 // from:
  SAY #35433 /* ~Это верно. А сейчас обними меня, Рохма, и иди к дедушке. Маме пора идти.~ [BD35433] */
  IF ~~ THEN DO ~AddJournalEntry(67329,QUEST)
AddJournalEntry(59628,INFO)
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(67329,QUEST)
AddJournalEntry(59629,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 254 // from:
  SAY #35435 /* ~Он<PRO_HIMHER> говорит, что сделает то, что должно.~ [BD35435] */
  IF ~~ THEN EXTERN ~BDROHMA~ 4
END

IF ~~ THEN BEGIN 255 // from:
  SAY #35436 /* ~Только один. Но иногда кажется, что их больше.~ [BD35436] */
  IF ~~ THEN EXTERN ~BDROHMA~ 7
END

IF ~~ THEN BEGIN 256 // from:
  SAY #35441 /* ~Ну, чуешь, как пахнет <CHARNAME>? Вот это и есть тошнотворно.~ [BD35441] */
  IF ~~ THEN REPLY #35442 /* ~Ты лучше орудуешь луком, чем остротами, капитан. На будущее, оставь оскорбления тем, кто в них разбирается.~ */ GOTO 262
  IF ~~ THEN REPLY #35443 /* ~Ну, сейчас ты просто ПЫТАЕШЬСЯ ранить мои чувства...~ */ GOTO 257
  IF ~~ THEN REPLY #35444 /* ~Да. Очень смешно.~ */ EXTERN ~BDROHMA~ 9
END

IF ~~ THEN BEGIN 257 // from: 256.1
  SAY #35448 /* ~Совсем нет. Для этого бы понадобились какие-то усилия с моей стороны.~ [BD35448] */
  IF ~~ THEN EXTERN ~BDROHMA~ 11
END

IF ~~ THEN BEGIN 258 // from:
  SAY #35450 /* ~Нет, <CHARNAME> не будет ни кем подобным.~ [BD35450] */
  IF ~~ THEN EXTERN ~BDROHMA~ 12
END

IF ~~ THEN BEGIN 259 // from:
  SAY #35453 /* ~Мне нужно работать, Рохма. А тебе и дедушке нужно поесть.~ [BD35453] */
  IF ~~ THEN EXTERN ~BDROHMA~ 14
END

IF ~~ THEN BEGIN 260 // from:
  SAY #70128 /* ~Я знаю. Я тоже скучаю по тебе. А теперь обними меня и ступай. Тебя ждет твой дедушка.~ [BD70128] */
  IF ~~ THEN GOTO 261
END

IF ~~ THEN BEGIN 261 // from: 260.0
  SAY #35456 /* ~<CHARNAME>, ты хочешь покинуть город?~ [BD35456] */
  IF ~~ THEN REPLY #66761 /* ~Я готов.~ */ GOTO 247
  IF ~~ THEN REPLY #66762 /* ~Сначала мне нужно закончить кое-что.~ */ GOTO 246
END

IF ~~ THEN BEGIN 262 // from: 256.0
  SAY #35457 /* ~Прости, <CHARNAME>. Когда живешь с пятилетним ребенком, иногда сам начинаешь думать, как пятилетний ребенок.~ [BD35457] */
  IF ~~ THEN EXTERN ~BDROHMA~ 10
END

IF ~~ THEN BEGIN 263 // from: 252.2
  SAY #35458 /* ~Всё в порядке. Я задержусь всего на минутку.~ [BD35458] */
  IF ~~ THEN GOTO 264
END

IF ~~ THEN BEGIN 264 // from: 249.0 263.0
  SAY #35459 /* ~Когда я уйду, слушайся дедушку, хорошо?~ [BD35459] */
  IF ~~ THEN EXTERN ~BDROHMA~ 15
END

IF ~~ THEN BEGIN 265 // from:
  SAY #35462 /* ~Хорошо. Я люблю тебя, Рохма. <CHARNAME>, пойдем?~ [BD35462] */
  IF ~~ THEN REPLY #66763 /* ~Я готов.~ */ GOTO 247
  IF ~~ THEN REPLY #66764 /* ~А ты? Может у тебя есть ещё потомство, чтобы нас проводить?~ */ GOTO 266
  IF ~~ THEN REPLY #66765 /* ~Сначала мне нужно закончить кое-что.~ */ GOTO 246
END

IF ~~ THEN BEGIN 266 // from: 265.1
  SAY #66766 /* ~Моя только одна. Но я уверена, мы можем найти несколько уличных беспризорников, чтобы с тобой поиграть, если хочешь. Нет? Ну как хочешь.~ [BD66766] */
  IF ~~ THEN GOTO 247
END

IF ~~ THEN BEGIN 267 // from:
  SAY #35559 /* ~Ты обращаешься к спасителю Врат Балдура?~ */
  IF ~~ THEN REPLY #35560 /* ~Я разберусь с этим, капитан Корвин.~ */ DO ~SetGlobal("bd_plot","global",61)
~ GOTO 268
  IF ~~ THEN REPLY #52705 /* ~Не обращай на них внимания, Корвин.~ */ DO ~ClearAllActions()
SetGlobal("bd_plot","global",62)
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut09b",FALSE)
~ EXIT
  IF ~~ THEN REPLY #35561 /* ~Они хотят знать. И я отвечу им.~ */ DO ~SetGlobal("bd_plot","global",61)
~ GOTO 268
END

IF ~~ THEN BEGIN 268 // from: 267.0 267.2
  SAY #35562 /* ~Это плохая идея.~ */
  IF ~~ THEN REPLY #35563 /* ~СЛУШАЙТЕ МЕНЯ, жители Врат Балдура! Я знаю, что вы пострадали от действий Саревока. Я знаю, вы боитесь того, что ждёт нас в будущем, еретичку Каэлар, выгоняющую порядочных граждан из своих домов по всему Побережью Меча. Я слышу, как вы взываете к правосудию, и клянусь, что ради общего блага, покончу с этой угрозой для всех нас!~ */ DO ~SetGlobal("bd_hero","global",1)
~ GOTO 269
  IF ~~ THEN REPLY #35564 /* ~Возможно, ты права.~ */ DO ~ClearAllActions()
SetGlobal("bd_plot","global",62)
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut09b",FALSE)
~ EXIT
  IF ~~ THEN REPLY #35565 /* ~СЛУШАЙТЕ МЕНЯ, жители Врат Балдура! Да, я ДЕЙСТВИТЕЛЬНО порождение Баала, как и мой сводный брат Саревок. И я ваша единственная защита супротив того, что грядёт. Я ваше единственное оружие. Только тому, в чьих жилах течёт божественная кровь под силу помешать ребёнку бога и покончить с угрозой Каэлар Аргент! А теперь расступитесь, дабы не ощутить на себе мой гнев!~ */ DO ~SetGlobal("bd_not_hero","global",1)
SetGlobal("bd_plot","global",63)
~ GOTO 270
END

IF ~~ THEN BEGIN 269 // from: 268.0
  SAY #35568 /* ~Отлично. А теперь давай пойдем своей дорогой, пока какой-нибудь случайный порыв ветра не настроил толпу против нас.~ */
  IF ~~ THEN DO ~ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut09b",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 270 // from: 268.2
  SAY #35571 /* ~Дьявол, <CHARNAME>! К чему по твоему это должно было привести?~ */
  IF ~~ THEN REPLY #35572 /* ~А что, мне следовало кормить их ложью, так же, как и Каэлар?~ */ GOTO 271
  IF ~~ THEN REPLY #35573 /* ~В тот момент, мне показалось это хорошей идеей...~ */ GOTO 273
  IF ~~ THEN REPLY #35574 /* ~Они боятся. Пусть лучше боятся меня, чем еще чего-нибудь.~ */ GOTO 272
END

IF ~~ THEN BEGIN 271 // from: 270.0
  SAY #35575 /* ~Ну, полагаю, что доля правды в этом есть. Да и обещана им лучшая участь, чем Каэлар.~ */
  IF ~~ THEN DO ~ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut09b",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 272 // from: 270.2
  SAY #35576 /* ~Сейчас эта толпа может попятится, но аккуратными шажками. Страх делает народ непредсказуемым, а непредсказуемый народ опасен.~ */
  IF ~~ THEN DO ~ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut09b",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 273 // from: 270.1
  SAY #35577 /* ~Сделай одолжение нам обоим — больше никаких «хороших идей», ладно?~ */
  IF ~~ THEN DO ~ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut09b",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 274 // from:
  SAY #61058 /* ~Ты ведь не позволишь избить им этих детей, <CHARNAME>? ~ */
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #61059 /* ~Конечно, нет. Убирайтесь, безмозглые садисты! Повеселились, а теперь довольно. ~ */ EXTERN ~BDFFMAD1~ 4
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #61059 /* ~Конечно, нет. Убирайтесь, безмозглые садисты! Повеселились, а теперь довольно. ~ */ EXTERN ~BDFFMAD2~ 2
  IF ~~ THEN REPLY #61060 /* ~Это именно то, что я собираюсь сделать. ~ */ EXTERN ~BDFFMAD1~ 2
  IF ~~ THEN REPLY #61061 /* ~Если бы у меня было больше времени, я бы помог им побить этих избалованных отпрысков.~ */ EXTERN ~BDFFMAD1~ 2
END

IF ~~ THEN BEGIN 275 // from:
  SAY #61152 /* ~Если ты действительно умный, то это ты начнёшь проявлять уважение. С тобой говорит герой Врат Балдура. И я перейду от разговоров к делу, если ты не будешь следить за своим языком. ~ */
  IF ~~ THEN EXTERN ~BDRIGGS~ 14
END

IF ~~ THEN BEGIN 276 // from:
  SAY #61173 /* ~А Пламенный Кулак служит народу. Верни то, что ты украл, и я, возможно, не стану докладывать твоему командиру о том, что ты подорвал доверие общества. ~ */
  IF ~~ THEN DO ~SetGlobal("BD_CORWIN_RIGGS_ASSISTANCE","BD0050",1)
~ EXTERN ~BDRIGGS~ 19
END
