// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPHOSSE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPHOSSE~

IF ~  !See("bddelanc")
AreaCheck("bd3000")
~ THEN BEGIN 0 // from:
  SAY #60908 /* ~Минуту, пожалуйста. Нам нужно дождаться ещё одного участника нашего маленького собрания. ~ */
  IF ~~ THEN EXIT
END

IF ~  See("bddelanc")
GlobalGT("bd_explosives_plot","global",0)
GlobalLT("bd_explosives_plot","global",5)
AreaCheck("bd3000")
~ THEN BEGIN 1 // from:
  SAY #60912 /* ~Похоже, герой прибыл.~ */
  IF ~~ THEN EXTERN ~BDDELANC~ 17
END

IF ~~ THEN BEGIN 2 // from:
  SAY #60914 /* ~Рада знакомству.~ */
  IF ~~ THEN REPLY #60915 /* ~Взаимно, мэм.~ */ EXTERN ~BDDELANC~ 19
  IF ~~ THEN REPLY #60916 /* ~Ты говоришь так, словно мы не знакомы. Слушай, де Ленси, назови хоть одну причину, почему мне стоит отложить своё путешествие в пещеры под замком Драконьего Копья?~ */ EXTERN ~BDDELANC~ 19
  IF ~~ THEN REPLY #60917 /* ~Ты сказал мне найти Дагдип, и я сделал это. Чего теперь ты хочешь?~ */ EXTERN ~BDDELANC~ 18
END

IF ~~ THEN BEGIN 3 // from:
  SAY #52687 /* ~Это не просто бочонок с зельем взрыва, поначалу он БЫЛ таким... но на самом деле это дюжина бочонков — тех, которым ты не дал<PRO_HIMHER> взорваться на Мосту Боарескира, <CHARNAME>. ТЕПЕРЬ это бочонок ба-баха! «БА-БАХ!» Это забавно и легко произносить. Как такое не полюбить?~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #52683 /* ~«Ба-бах»!.. это дистиллированный взрывоопасный концентрат. Установленный в нужном месте под Драконьем Копьём, может дать нам большое преимущество, когда мы выдвинемся на замок.~ */
  IF ~~ THEN REPLY #60920 /* ~Как я узнаю, куда именно это нужно поставить?~ */ EXTERN ~BDDELANC~ 20
  IF ~~ THEN REPLY #52684 /* ~Ты хочешь, чтобы я разместил<PRO_HIMHER> бочонок с зельем взрыва под Драконьим Копьём?~ */ GOTO 5
  IF ~~ THEN REPLY #60921 /* ~Разумеется, может. Дай мне бочонок.~ */ EXTERN ~BDDELANC~ 20
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #60922 /* ~Бочонок «ба-бах!», а не просто взрывчатка! Но тебе не стоит беспокоиться. За всю свою жизнь я облажалась всего лишь один раз в этом году. Итак, возьми бочонок, держи его в надёжном месте, поставь его там, где он нанесёт наибольший урон освободителям, а когда ты вернёшься... Ба-бах! Ясно? Хорошо.~ */
  IF ~~ THEN EXTERN ~BDDELANC~ 20
END

IF ~~ THEN BEGIN 6 // from:
  SAY #60923 /* ~Что? Я... То есть, конечно. То есть, я хотела сказать, это моя палатка и всё такое, но да. Хорошо. Тогда я, пожалуй... пойду.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdc515dc",FALSE)
~ EXIT
END

IF ~  Global("bd_phossey_plot","global",2)
AreaCheck("bd4000")
~ THEN BEGIN 7 // from:
  SAY #38127 /* ~Присмотритесь, парни! Спасите<PRO_SONDAUGHTER> Врат Балдура здесь.~ */
  IF ~  CheckStatLT(Player1,9,INT)
~ THEN REPLY #38128 /* ~Меня послал де Ленси. Ты Дигдип?~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 8
  IF ~  CheckStatGT(Player1,8,INT)
~ THEN REPLY #61318 /* ~Меня послал Де Ленси. Ты Дагдип? Что здесь происходит?~ */ GOTO 9
  IF ~  !GlobalLT("bd_explosives_plot","global",5)
~ THEN REPLY #38129 /* ~И снова здравствуй, Фосси. Как ситуация?~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 9
  IF ~~ THEN REPLY #38130 /* ~Нет времени на приветствия. Что происходит?~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0 11.0
  SAY #38135 /* ~Дагдип. Фосси Дагдип.~ */
  IF ~~ THEN REPLY #38136 /* ~Извини. Как обстановка?~ */ GOTO 9
  IF ~~ THEN REPLY #38137 /* ~Почти угадал<PRO_HIMHER>. Расскажи мне, что происходит?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.1 7.2 7.3 8.0 8.1 11.1 11.2 12.0
  SAY #38138 /* ~Рада видеть тебя. Возможно, ты поможешь нам разобраться с этими проклятыми лучниками. У меня тут целый бочонок взрывчатки! Я готова разнести вон ту деревянную часть стены, но проклятые освободители здорово нас прижали.~ */
  IF ~~ THEN REPLY #38139 /* ~Это ненадолго. Оставайся здесь. Я позабочусь о лучниках.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 10
  IF ~~ THEN REPLY #38140 /* ~Неприятно. Ну что ж, удачи тебе.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 13
  IF ~~ THEN REPLY #38141 /* ~Освободители могут удерживать ворота хоть до конца времен. У нас нет другого выхода, кроме как проломить эту стену.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #38142 /* ~Береги себя пока занимаешься этим. ~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_phossey_plot","global",4)
AddJournalEntry(59802,QUEST)
CreateCreature("cutspy",[3226.3626],N)
MoveViewPoint([3226.3626],INSTANT)
SmallWait(25)
MoveViewObject(Myself,INSTANT)
ActionOverride("cutspy",DestroySelf())
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #38145 /* ~Только должна предупредить тебя, что в таком настроении как сейчас, я сначала убиваю, а уже потом задаю вопросы. Так что, сделай мне одолжение, скажи свое имя, пока я не превратила тебя в багровое месиво, ладно?~ */
  IF ~  CheckStatLT(Player1,9,INT)
~ THEN REPLY #38146 /* ~<CHARNAME>. Меня прислал де Ленси. Ты Дигдип?~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ GOTO 8
  IF ~  CheckStatGT(Player1,8,INT)
~ THEN REPLY #61319 /* ~<CHARNAME>. Меня послал Де Ленси. Ты Дагдип? Что здесь происходит?~ */ GOTO 9
  IF ~~ THEN REPLY #38147 /* ~Давай обойдемся без угроз. Я <CHARNAME>. Я на твоей стороне.~ */ GOTO 9
  IF ~~ THEN REPLY #38148 /* ~Я <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.3
  SAY #38149 /* ~Да? Ладно, только не высовывайся, иначе станешь «трупом спасите<PRO_SONDAUGHTER> Врат Балдура».~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 13 // from: 9.1
  SAY #38152 /* ~Ага. Спасибо тебе за это.~ */
  IF ~~ THEN DO ~AddJournalEntry(59802,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.2
  SAY #38153 /* ~Тогда тебе нужно избавиться от этих лучников. Пусть Тимора благословит тебя за старания... тебе потребуется вся возможная помощь.~ */
  IF ~~ THEN DO ~AddJournalEntry(59802,QUEST)
~ EXIT
END

IF ~  Global("bd_phossey_plot","global",3)
AreaCheck("bd4000")
~ THEN BEGIN 15 // from:
  SAY #38157 /* ~Осторожнее. Пренебрежительность к их лучникам уже стоила жизни двум моим воинам.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_phossey_plot","global",4)
AreaCheck("bd4000")
~ THEN BEGIN 16 // from:
  SAY #38160 /* ~Что ты делаешь? Убери оттуда этих лучников!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_phossey_plot","global",9)
Global("bd_wall_explosion","bd4000",3)
AreaCheck("bd4000")
~ THEN BEGIN 17 // from:
  SAY #38167 /* ~Лаг, Алмур, оставайтесь здесь и следите, чтобы эта стена не рухнула на наших воинов. Я доложу командованию, что мы проникли внутрь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_phossey_plot","global",9)
CreateCreature("bdwtr32",[2305.3810],NE)
CreateCreature("bdwtr30",[2360.3810],NE)
CreateCreature("bdwtr31",[2415.3810],NE)
ActionOverride("bdwtr32",SaveLocation("LOCALS","bd_default_loc",[3180.3445]))
ActionOverride("bdwtr30",SaveLocation("LOCALS","bd_default_loc",[3125.3545]))
ActionOverride("bdwtr31",SaveLocation("LOCALS","bd_default_loc",[3225.3545]))
ActionOverride("bdwtr32",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr30",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr31",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr32",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdwtr30",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdwtr31",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdalmur",SaveLocation("LOCALS","bd_default_loc",[3225.3485]))
ActionOverride("bdalmur",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdlugg",SaveLocation("LOCALS","bd_default_loc",[3125.3490]))
ActionOverride("bdlugg",SetGlobal("bd_retreat","locals",1))
AddJournalEntry(59803,QUEST)
MoveToObject("bdstoneh")
~ EXIT
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 102
END

IF ~  AreaCheck("bd4300")
NumTimesTalkedTo(0)
~ THEN BEGIN 18 // from:
  SAY #65667 /* ~Посмотри на это, <CHARNAME>. Посмотри - оно лежит там и просто... просто СВЕТИТСЯ... что за фигня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4300")
NumTimesTalkedToGT(0)
~ THEN BEGIN 19 // from:
  SAY #65668 /* ~В данный момент я созерцаю светящееся фиолетовое вещество. Найди что-нибудь выпить или типа того. Мы можем поговорить, когда я закончу.~ */
  IF ~~ THEN EXIT
END
