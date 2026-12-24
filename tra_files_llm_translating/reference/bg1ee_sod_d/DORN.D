// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DORN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DORN~

IF ~  NumTimesTalkedTo(0)
AreaCheck("AR2301")
~ THEN BEGIN 0 // from:
  SAY #28353 /* ~Хм. Ты как раз вовремя, прислужн<MANWOMAN>. Принеси мне еще кувшин эля.~ [DN1] */
  IF ~~ THEN REPLY #28354 /* ~Думаю, ты меня с кем-то перепутал.~ */ GOTO 1
  IF ~~ THEN REPLY #28355 /* ~Я тебе не прислуга. Сам иди за своим элем!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #28356 /* ~Тогда зачем ты беспокоишь меня? Убирайся.~ [DN2] */
  IF ~~ THEN REPLY #28357 /* ~С превеликим удовольствием.~ */ DO ~SetGlobal("DORNPLOT","GLOBAL",1)
SetGlobalTimer("oh_dorn_abmush","GLOBAL",ONE_DAY)
AddJournalEntry(30814,INFO)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
AreaCheck("AR2301")
Global("DORNPLOT","GLOBAL",1)
!InParty("DORN")
Global("DORNINPARTY","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #28359 /* ~Слушай внимательно, представите<SONDAUGHTER> гуманоидной расы. Если не перестанешь надоедать мне, я сверну тебе шею голыми руками. Уходи. Сейчас же.~ [DN3] */
  IF ~~ THEN EXIT
END

IF ~  OR(12)
AreaCheck("OH1000")
AreaCheck("ar5600")
AreaCheck("ar5601")
AreaCheck("ar5700")
AreaCheck("ar5701")
AreaCheck("ar5800")
AreaCheck("ar5801")
AreaCheck("ar5900")
AreaCheck("ar5901")
AreaCheck("ar6000")
AreaCheck("ar6001")
AreaCheck("ar6100")
!Dead("SENJACK")
!Dead("DOROTEA")
~ THEN BEGIN 3 // from:
  SAY #28360 /* ~СЕНДЖАК! ДОРОТЕЯ! Я поклялся, что когда-нибудь я уничтожу вас. И этот момент настал!~ [DN11] */
  IF ~~ THEN EXTERN ~SENJACK~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28361 /* ~«Просто выполняли приказы» — это оправдание для трусов, Доротея. И я не забыл, что ты сказала, когда я отверг твои ухаживания.~ [DN14] */
  IF ~~ THEN EXTERN ~SENJACK~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #28362 /* ~Вы оба трусливые мямли, с легкостью предающие друг друга, как когда-то предали и меня. Половина ваших уже мертвы. И скоро вы присоединитесь к ним.~ [DN17A] */
  IF ~~ THEN EXTERN ~DOROTEA~ 4
END

IF ~  Dead("SENJACK")
Dead("DOROTEA")
Global("DORN_AMBUSH","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #28363 /* ~Хм. А ты можешь за себя постоять.~ [DN18] */
  IF ~~ THEN REPLY #28364 /* ~Ты тоже меня удивил.~ */ GOTO 7
  IF ~~ THEN REPLY #28365 /* ~Кто ты? Что за разборка была между тобой и этими бандитами?~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #28366 /* ~Обычно я не доверяю тем, с кем сражаюсь плечом к плечу. Возможно, ты станешь исключением.~ [DN19] */
  IF ~~ THEN REPLY #28367 /* ~Возможно. Что это была за разборка с двумя бандитами? И вообще, кто ты такой?~ */ GOTO 8
  IF ~~ THEN REPLY #28368 /* ~Приятно было услужить. Мне пора идти.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.0
  SAY #28369 /* ~Меня зовут Дорн Иль-Кхан, и я сводил старые счеты. Я выслеживал эту парочку почти год. Эти двое готовы и еще двое остались.~ [DN20] */
  IF ~~ THEN REPLY #28370 /* ~Что это было, когда ты сразил их? Мне привиделось нечто призрачное.~ */ GOTO 9
  IF ~~ THEN REPLY #28371 /* ~Удачной охоты. Мне пора.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #28358 /* ~Мои способности тебя не касаются, если только ты не нуждаешься в паре сильных рук.~ [DN21] */
  IF ~  CheckStatGT(Player1,15,INT)
~ THEN REPLY #28372 /* ~Ты ведь черный страж, верно?~ */ DO ~SetGlobal("KNOW_BLACKGUARD","GLOBAL",1)
~ GOTO 10
  IF ~  InParty("AJANTIS")
~ THEN REPLY #28373 /* ~Твои способности впечатляют. Мне пригодился бы такой союзник, как ты.~ */ EXTERN ~AJANTJ~ 2
  IF ~  !InParty("AJANTIS")
InParty("YESLICK")
~ THEN REPLY #28373 /* ~Твои способности впечатляют. Мне пригодился бы такой союзник, как ты.~ */ EXTERN ~YESLIJ~ 4
  IF ~  !InParty("AJANTIS")
!InParty("YESLICK")
~ THEN REPLY #28373 /* ~Твои способности впечатляют. Мне пригодился бы такой союзник, как ты.~ */ GOTO 11
  IF ~~ THEN REPLY #28374 /* ~Ясно. Что ж, всего хорошего, Дорн.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #28375 /* ~Очень проницательно. Думаю, у тебя полно вопросов об источнике моей силы. Не утруждайся.~ [DN24] */
  IF ~  InParty("AJANTIS")
~ THEN REPLY #28376 /* ~Я всегда подыскиваю компаньонов с полезными навыками. Ты бы присоединился ко мне?~ */ EXTERN ~AJANTJ~ 2
  IF ~  !InParty("AJANTIS")
InParty("YESLICK")
~ THEN REPLY #28376 /* ~Я всегда подыскиваю компаньонов с полезными навыками. Ты бы присоединился ко мне?~ */ EXTERN ~YESLIJ~ 4
  IF ~  !InParty("AJANTIS")
!InParty("YESLICK")
~ THEN REPLY #28376 /* ~Я всегда подыскиваю компаньонов с полезными навыками. Ты бы присоединился ко мне?~ */ GOTO 11
  IF ~~ THEN REPLY #28377 /* ~Черные стражи всегда одной ногой в Бездне, так ведь? Думаю, тебя лучше оставить.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 7.1 8.1 9.3 9.4 10.2 10.3
  SAY #28378 /* ~Погоди, ты <CHARNAME>?~ [DN25] */
  IF ~~ THEN REPLY #28379 /* ~Да, это я.~ */ GOTO 12
  IF ~~ THEN REPLY #28380 /* ~Допустим, и что с того?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1
  SAY #28381 /* ~Хм. Я слышал о твоем... мастерстве. Путешествуя с тобой, я смог бы завершить свою кровную месть, ну а тебе, безусловно, пригодились бы мои навыки.~ [DN26] */
  IF ~~ THEN REPLY #28382 /* ~Может и так. Но прежде чем принять твою помощь и взамен предложить свою, скажи, кого именно ты разыскиваешь?~ */ GOTO 13
  IF ~  Global("KNOW_BLACKGUARD","GLOBAL",1)
OR(3)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
Alignment(Player1,CHAOTIC_GOOD)
~ THEN REPLY #28383 /* ~Боюсь, такому, как ты, не место рядом со мной.~ */ GOTO 15
  IF ~~ THEN REPLY #28384 /* ~Возможно, в другой раз, Дорн.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #28385 /* ~Мои прежние компаньоны предали меня и оставили гнить в тюрьме Лускана. Я потратил целый год, чтобы выследить их. После смерти Сенджака и Доротеи остались еще двое.~ [DN27] */
  IF ~  !InParty("IMOEN")
!InParty("MINSC")
!InParty("XAN")
!InParty("JAHEIRA")
~ THEN REPLY #28386 /* ~Понятно. Предательство не должно оставаться безнаказанным, можешь присоединяться и путешествовать со мной, Дорн.~ */ GOTO 16
  IF ~  InParty("IMOEN")
~ THEN REPLY #28386 /* ~Понятно. Предательство не должно оставаться безнаказанным, можешь присоединяться и путешествовать со мной, Дорн.~ */ EXTERN ~IMOEN2~ 5
  IF ~  !InParty("IMOEN")
InParty("MINSC")
~ THEN REPLY #28386 /* ~Понятно. Предательство не должно оставаться безнаказанным, можешь присоединяться и путешествовать со мной, Дорн.~ */ EXTERN ~MINSCJ~ 9
  IF ~  !InParty("IMOEN")
!InParty("MINSC")
InParty("XAN")
~ THEN REPLY #28386 /* ~Понятно. Предательство не должно оставаться безнаказанным, можешь присоединяться и путешествовать со мной, Дорн.~ */ EXTERN ~XANJ~ 4
  IF ~  !InParty("IMOEN")
!InParty("MINSC")
!InParty("XAN")
InParty("JAHEIRA")
~ THEN REPLY #28386 /* ~Понятно. Предательство не должно оставаться безнаказанным, можешь присоединяться и путешествовать со мной, Дорн.~ */ EXTERN ~JAHEIJ~ 9
  IF ~~ THEN REPLY #28387 /* ~Да, но зачем тебе моя помощь? Похоже, ты и сам неплохо справляешься.~ */ GOTO 14
  IF ~~ THEN REPLY #28388 /* ~Интересная история. Может быть, в другой раз, Дорн Иль-Кхан.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.5
  SAY #28389 /* ~Моя внешность часто отпугивает тех, у кого есть нужная информация. Расследование — не моя сильная сторона. А судя по тому, что я слышал, у тебя талант к подобным вещам.~ [DN28] */
  IF ~  !InParty("IMOEN")
!InParty("MINSC")
!InParty("XAN")
!InParty("JAHEIRA")
~ THEN REPLY #28390 /* ~Да, твоя точка зрения понятна. Добро пожаловать на борт, Дорн.~ */ GOTO 16
  IF ~  InParty("IMOEN")
~ THEN REPLY #28390 /* ~Да, твоя точка зрения понятна. Добро пожаловать на борт, Дорн.~ */ EXTERN ~IMOEN2~ 5
  IF ~  !InParty("IMOEN")
InParty("MINSC")
~ THEN REPLY #28390 /* ~Да, твоя точка зрения понятна. Добро пожаловать на борт, Дорн.~ */ EXTERN ~MINSCJ~ 9
  IF ~  !InParty("IMOEN")
!InParty("MINSC")
InParty("XAN")
~ THEN REPLY #28390 /* ~Да, твоя точка зрения понятна. Добро пожаловать на борт, Дорн.~ */ EXTERN ~XANJ~ 4
  IF ~  !InParty("IMOEN")
!InParty("MINSC")
!InParty("XAN")
InParty("JAHEIRA")
~ THEN REPLY #28390 /* ~Да, твоя точка зрения понятна. Добро пожаловать на борт, Дорн.~ */ EXTERN ~JAHEIJ~ 9
  IF ~~ THEN REPLY #28391 /* ~Какими бы здравыми ни были твои рассуждения, Дорн, придется тебе отказать.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.1 12.2 13.6 14.5
  SAY #28392 /* ~Хм. Не спеши обзаводиться привычкой совершать подобные ошибки. Потом их будет еще больше. Если передумаешь, найдешь меня в гостинице «Дружеская рука».~ [DN29] */
  IF ~~ THEN DO ~AddJournalEntry(30816,INFO)
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
SetGlobal("BACKFROMAMBUSH","GLOBAL",1)
SetDialogue("DORNP")
ChangeEnemyAlly("DORN",NEUTRAL)
SetGlobal("DORNPARTY","GLOBAL",0)
EscapeAreaMove("AR2301",1132,727,S)
~ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN DO ~AddJournalEntry(32890,INFO)
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
SetGlobal("BACKFROMAMBUSH","GLOBAL",1)
SetDialogue("DORNP")
ChangeEnemyAlly("DORN",NEUTRAL)
SetGlobal("DORNPARTY","GLOBAL",0)
EscapeAreaMove("AR2301",1132,727,S)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.0
  SAY #28393 /* ~Весьма разумно, <CHARNAME>. Вместе мы оставим свой кровавый след на Побережье Меча!~ [DN30] */
  IF ~  False()
~ THEN DO ~AddJournalEntry(30815,QUEST)
ReputationInc(-2)
SetGlobal("BACKFROMAMBUSH","GLOBAL",1)
SetGlobal("DORNPARTY","GLOBAL",1)
CreateCreatureObjectOffset("DORN",Myself,[0.0])
DestroySelf()
ActionOverride("DORN",JoinPartyOverride())
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
  IF ~  False()
XPLT(Player1,35999)
~ THEN DO ~AddJournalEntry(30815,QUEST)
ReputationInc(-2)
SetGlobal("BACKFROMAMBUSH","GLOBAL",1)
SetGlobal("DORNPARTY","GLOBAL",1)
CreateCreatureObjectOffset("DORN",Myself,[0.0])
DestroySelf()
ActionOverride("DORN",JoinPartyOverride())
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
  IF ~  False()
XPLT(Player1,9000)
~ THEN DO ~AddJournalEntry(30815,QUEST)
ReputationInc(-2)
SetGlobal("BACKFROMAMBUSH","GLOBAL",1)
SetGlobal("DORNPARTY","GLOBAL",1)
CreateCreatureObjectOffset("DORN",Myself,[0.0])
DestroySelf()
ActionOverride("DORN",JoinPartyOverride())
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
  IF ~~ THEN DO ~AddJournalEntry(30815,QUEST)
ReputationInc(-2)
SetGlobal("BACKFROMAMBUSH","GLOBAL",1)
SetGlobal("DORNPARTY","GLOBAL",1)
JoinParty()
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #28394 /* ~Да, Аянтис, успокойся. Я уверен, мои мошеннические наклонности не отразятся на твоем... благочестивом образе жизни.~ [DN30B] */
  IF ~~ THEN EXTERN ~AJANTJ~ 4
END
