// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWN2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3320 /* ~Здравствуй. Можешь вести себя потише? Моя мама спит, и я не хочу ее будить. Что тебе нужно?~ */
  IF ~~ THEN REPLY #3329 /* ~Мне ничего не нужно, извини за беспокойство.~ */ EXIT
  IF ~~ THEN REPLY #3330 /* ~Мне нужны все твои деньги. Отдай их, или умрешь.~ */ GOTO 1
  IF ~~ THEN REPLY #3331 /* ~Ты, эм, что-нибудь знаешь о шахтах?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3321 /* ~Что?! Ладно, бери всё. *всхлипывает* Я, в любом случае, тебе не соперница.~ */
  IF ~~ THEN DO ~ReputationInc(-1)
EraseJournalEntry(27101)
SetGlobal("HelpNashkellWoman","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3325 /* ~Мне известно о шахтах лишь то, что в их дьявольских глубинах продолжают исчезать рабочие. Мой муж, один из шахтеров, не появлялся дома уже несколько недель.~ */
  IF ~~ THEN REPLY #3327 /* ~Возможно, я смогу помочь. Я собираюсь исследовать шахты. Опиши своего мужа. Может быть, я встречу его.~ */ GOTO 3
  IF ~  GlobalLT("chapter","GLOBAL",3)
~ THEN REPLY #3326 /* ~Спасибо.~ */ JOURNAL #27100 /* ~Неприятности в регионе
Одна местная женщина сказала мне, что ее муж бесследно исчез в шахтах Нашкеля.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN REPLY #3326 /* ~Спасибо.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 11.0
  SAY #3328 /* ~У него темные волосы, голубые глаза... Ох, проклятье, по этому описанию ты никогда его не узнаешь. Его зовут Джозеф, он носит на левой руке обручальное кольцо. Это кольцо из зеленчака.~ */
  IF ~~ THEN DO ~SetGlobal("HelpNashkellWoman","GLOBAL",1)
~ UNSOLVED_JOURNAL #27101 /* ~Супруга Джозефа
Я пообещал одной девушке из Нашкеля, что попытаюсь найти ее мужа, который исчез в прилегающих к городу шахтах. Его зовут Джозеф, и он носит кольцо из зеленчака.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 9 even though they appear after this state */
~  Global("HelpNashkellWoman","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #3322 /* ~Ты уже здесь! Что случилось? Тебе удалось найти Джозефа?~ */
  IF ~~ THEN REPLY #3323 /* ~Сожалею, мне ничего не удалось обнаружить.~ */ GOTO 5
  IF ~  PartyHasItem("RINGJOS")
~ THEN REPLY #3324 /* ~Вот его кольцо из зеленчака, но, увы, я думаю, что он мертв.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #3332 /* ~Очень, очень... жаль. Извини, что побеспокоила тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #3333 /* ~Он... он мертв. Мой Джозеф мертв.~ */
  IF ~~ THEN REPLY #3334 /* ~Ага, и я забираю его кольцо, как оплату за доставку плохих новостей. А теперь, прощай.~ */ GOTO 7
  IF ~~ THEN REPLY #3335 /* ~Соболезную твоему горю. Вот, возьми его кольцо, оно будет напоминать тебе о нём.~ */ DO ~TakePartyItem("RINGJOS")
~ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #3336 /* ~Сволочь, убирайся из моего дома. ПРОЧЬ!~ */
  IF ~~ THEN DO ~SetGlobal("HelpNashkellWoman","GLOBAL",2)
EraseJournalEntry(27101)
~ SOLVED_JOURNAL #27102 /* ~Супруга Джозефа
Хотя мне и не удалось спасти Джозефа, я сообщил его жене, что обнаружил его труп.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #3337 /* ~Благодарю тебя. Благодарю тебя за эти новости.~ */
  IF ~~ THEN DO ~AddexperienceParty(800)
SetGlobal("HelpNashkellWoman","GLOBAL",3)
EraseJournalEntry(27101)
~ SOLVED_JOURNAL #27102 /* ~Супруга Джозефа
Хотя мне и не удалось спасти Джозефа, я сообщил его жене, что обнаружил его труп.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #6612 /* ~Я всего лишь наивная девушка. Я почти ничего не знаю.~ */
  IF ~  GlobalLT("Chapter","GLOBAL",3)
~ THEN REPLY #3331 /* ~Ты, эм, что-нибудь знаешь о шахтах?~ */ GOTO 12
  IF ~~ THEN REPLY #3329 /* ~Мне ничего не нужно, извини за беспокойство.~ */ EXIT
END

IF WEIGHT #3 ~  Global("HelpNashkellWoman","GLOBAL",2)
~ THEN BEGIN 10 // from:
  SAY #9179 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  True()
~ THEN BEGIN 11 // from:
  SAY #1039 /* ~Пожалуйста, не беспокой меня. Я скорблю о потере своего мужа.~ */
  IF ~  Global("HelpNashKellWoman","GLOBAL",0)
~ THEN REPLY #3327 /* ~Возможно, я смогу помочь. Я собираюсь исследовать шахты. Опиши своего мужа. Может быть, я встречу его.~ */ GOTO 3
  IF ~~ THEN REPLY #3329 /* ~Мне ничего не нужно, извини за беспокойство.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #3325 /* ~Мне известно о шахтах лишь то, что в их дьявольских глубинах продолжают исчезать рабочие. Мой муж, один из шахтеров, не появлялся дома уже несколько недель.~ */
  IF ~~ THEN EXIT
END
