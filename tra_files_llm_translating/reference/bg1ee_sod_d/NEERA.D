// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEERA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEERA~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27721 /* ~Ты! ЭЙ, ТЫ! Да, ты. Здесь больше не к кому обратиться. Пожалуйста, ты поможешь мне?~ [NEA1] */
  IF ~~ THEN REPLY #27722 /* ~Конечно, что тебе нужно?~ */ DO ~SetGlobal("NEERA_MEETING","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #27723 /* ~Не подходи, женщина! Кто ты и что у тебя тут за проблема?~ */ DO ~SetGlobal("NEERA_MEETING","LOCALS",1)
~ GOTO 2
  IF ~~ THEN REPLY #27724 /* ~У меня нет желания в это ввязываться. Стой, где стоишь.~ */ GOTO 15
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27725 /* ~Это бандиты! Злобные бандиты-волшебники! Должно быть, они обучались в какой-то особой школе для бандитов или что-то вроде этого. Они хотят схватить меня!~ [NEA2] */
  IF ~~ THEN REPLY #27726 /* ~Хорошо, я постараюсь защитить тебя от этих бандитов.~ */ GOTO 3
  IF ~~ THEN REPLY #27727 /* ~Банда разбойников-заклинателей? Больше похоже на выдумку.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #27728 /* ~Послушай, я бы с удовольствием всё подробно объяснила, но... ох, смотри! УЖЕ СЛИШКОМ ПОЗДНО.~ [NEA3] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("CUTNE0A",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #27729 /* ~Это так смело! Ну а где прячутся остальные твои ребята? Скажу честно, я выбрала тебя, думая, что с тобой целый легион солдат, ведь без него не обойдешься, и... О, БОГИ, ОНИ УЖЕ ЗДЕСЬ.~ [NEA4] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("CUTNE0A",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #27730 /* ~Это же вы пытаетесь меня схватить! А я до сих пор не знаю, что вам нужно, и не позволю этому произойти. Я теперь не одна, так что убирайтесь отсюда, пока вам не настучали по зубам!~ [NEA6] */
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 13
  IF ~  !InParty("EDWIN")
~ THEN EXTERN ~NEEKANDO~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #27731 /* ~Вообще никакой пользы! Ни готовить, ни убирать, ни танцевать. Лучше просто отпустить меня.~ [NEA6D] */
  IF ~~ THEN EXTERN ~NEEKANDO~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #27732 /* ~Правда? ПРАВДА? Вот здорово. Благодаря таким, как ты, я всё больше начинаю верить незнакомым.~ [NEA13] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("CUTNE1A",FALSE)
~ EXIT
END

IF ~  Global("RedWizards","AR3300",4)
~ THEN BEGIN 7 // from:
  SAY #27733 /* ~Мне жаль о том, что произошло, правда, правда, правда, правда, правда. Я не хотела впутывать тебя, но если бы не ты, они уже проникли бы в мой мозг и сейчас ковырялись бы там.~ [NEB1] */
  IF ~~ THEN REPLY #27734 /* ~И что ты собираешься теперь делать? Наверняка Экандор еще вернется.~ */ DO ~ApplySpellRES("OHNMODE2",Myself)
SetGlobal("RedWizards","AR3300",5)
SetGlobal("NEERA_START","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #27735 /* ~Не надо извиняться. Моя порядочность не позволила бы мне поступить иначе.~ */ DO ~ApplySpellRES("OHNMODE2",Myself)
SetGlobal("RedWizards","AR3300",5)
SetGlobal("NEERA_START","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #27736 /* ~Всё это очень хорошо, но обычай требует, чтобы ты сыпнула золота мне в руки.~ */ DO ~ApplySpellRES("OHNMODE2",Myself)
SetGlobal("RedWizards","AR3300",5)
SetGlobal("NEERA_START","GLOBAL",1)
~ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #27737 /* ~Мне вот интересно, раз уж благодаря тебе я спасена от этих волшебников-головорезов, могу я остаться с тобой ненадолго? Ради твоей же безопасности, ну и моей тоже. Я весьма умелая заклинательница, честно-честно. Ни за что не поверишь, как я могу огненный шар швырнуть!~ [NEB2] */
  IF ~~ THEN REPLY #27738 /* ~Хорошо, твоя компания будет очень кстати.~ */ GOTO 12
  IF ~~ THEN REPLY #27739 /* ~Сожалею, но нет.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #27740 /* ~Да, именно об этом... У меня было совсем немного золота, что я одолжила у своего приятеля несколько недель назад, да и большую часть уже пришлось потратить. Но я могу предложить тебе нечто более полезное!~ [NEB3] */
  IF ~~ THEN REPLY #27741 /* ~И что же это?~ */ GOTO 10
  IF ~~ THEN REPLY #27742 /* ~Забудь, не хочу даже это слышать. От тебя не может быть никакой пользы.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #27743 /* ~Свои таланты! Я опытная волшебница. Мне удалось отослать Экандора... э-э, кое-куда. Это же на твоих глазах было!~ [NEB4] */
  IF ~~ THEN REPLY #27744 /* ~Мне кажется, ты и не собиралась делать то, что произошло на самом деле.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #27745 /* ~Ох, с каких это пор намерения стали иметь какое-то значение где-то еще, кроме как в суде? Что сделано, то сделано! Ну, что скажешь? Мне сейчас правда не помешали бы новые друзья.~ [NEB5] */
  IF ~~ THEN REPLY #27746 /* ~Неплохо сказано. С удовольствием приму тебя в свою компанию.~ */ GOTO 12
  IF ~~ THEN REPLY #27747 /* ~Я предпочитаю путешествовать с более предсказуемыми компаньонами.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 8.0 11.0
  SAY #27748 /* ~Потрясающе! Дай-ка я только захвачу свои... а, и так обойдусь. Я готова идти прямо сейчас!~ [NEB6] */
  IF ~  False()
~ THEN DO ~SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
CreateCreatureObjectOffset("NEERA",Myself,[0.0])
DestroySelf()
ActionOverride("NEERA",JoinPartyOverride())
~ EXIT
  IF ~  False()
XPLT(Player1,39999)
~ THEN DO ~SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
CreateCreatureObjectOffset("NEERA",Myself,[0.0])
DestroySelf()
ActionOverride("NEERA",JoinPartyOverride())
~ EXIT
  IF ~  False()
XPLT(Player1,10000)
~ THEN DO ~SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
CreateCreatureObjectOffset("NEERA",Myself,[0.0])
DestroySelf()
ActionOverride("NEERA",JoinPartyOverride())
~ EXIT
  IF ~~ THEN DO ~SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
AddJournalEntry(31609,INFO)
SetGlobal("NEERAPARTY","GLOBAL",1)
JoinParty()
~ EXIT
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 17
END

IF ~~ THEN BEGIN 13 // from: 8.1 9.1 11.1 14.1
  SAY #27749 /* ~Что ж, очень жаль. Я приложила столько усилий, чтобы отправиться на поиски приключений, а теперь ты оставляешь меня ТОМИТЬСЯ В ЭТОЙ ГЛУШИ. Пожалуй, я лучше вернусь в гостиницу «Дружеская рука». Надеюсь, мы еще поработаем вместе, когда у тебя поубавится малодушия.~ [NEB7] */
  IF ~~ THEN DO ~SetDialogue("NEERAP")
AddJournalEntry(31608,INFO)
SetGlobal("NEERAPARTY","GLOBAL",0)
EscapeAreaMove("AR2301",750,400,SW)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #27750 /* ~Что ж, мне не хотелось бы вставать между вами, но и оставаться здесь одна я тоже не хочу. Неужели ты оставишь меня на растерзание гибберлингам?~ [NEB9] */
  IF ~~ THEN REPLY #27751 /* ~Прости, Эдвин, но Нира была бы для меня полезной спутницей.~ */ EXTERN ~EDWINJ~ 18
  IF ~~ THEN REPLY #27752 /* ~Я выбираю Эдвина. Возможно, мы когда-нибудь еще встретимся с тобой, Нира.~ */ GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 0.2
  SAY #27732 /* ~Правда? ПРАВДА? Вот здорово. Благодаря таким, как ты, я всё больше начинаю верить незнакомым.~ [NEA13] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
