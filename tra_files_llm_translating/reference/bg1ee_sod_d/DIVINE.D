// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DIVINE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DIVINE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #1352 /* ~Ты хочешь услышать тайное знание Хаспура? Ответы на любые вопросы будут стоить тебе 50 золотых. Плати или уходи.~ */
  IF ~~ THEN REPLY #1362 /* ~50 золотых! Это же смешно! Поищи себе дураков, у которых можно будет вымогать деньги.~ */ EXIT
  IF ~  PartyGoldGT(49)
~ THEN REPLY #1363 /* ~Вот деньги, провидец, и лучше бы тебе говорить правду.~ */ DO ~TakePartyGold(50)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #1353 /* ~Я и не шучу. Что же ты хочешь знать? Предупреждаю, я в силах ответить лишь на один вопрос за день, так что тщательнее выбирай то, о чём хочешь спросить.~ */
  IF ~  !Dead("Rieltar")
~ THEN REPLY #1364 /* ~Кто руководит Железным Троном?~ */ GOTO 2
  IF ~~ THEN REPLY #1365 /* ~Какова главная цель Железного Трона?~ */ GOTO 9
  IF ~  Global("HelpLothander","GLOBAL",1)
~ THEN REPLY #1367 /* ~Кто способен избавить Лотандера от заклятия обета?~ */ GOTO 4
  IF ~~ THEN REPLY #1366 /* ~Кто самый богатый во Вратах Балдура, и где он хранит все свои деньги?~ */ GOTO 5
  IF ~  Global("Chapter","GLOBAL",7)
~ THEN REPLY #1368 /* ~Почему Эльтан так болен?~ */ GOTO 6
  IF ~  Global("Chapter","GLOBAL",7)
~ THEN REPLY #1369 /* ~Кто обвинил меня в убийстве руководителей Железного Трона?~ */ GOTO 7
  IF ~  Dead("Rieltar")
~ THEN REPLY #1370 /* ~Кто руководит Железным Троном?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #1354 /* ~Их возглавляет Риелтар Анчев.~ */
  IF ~~ THEN DO ~SetGlobal("LothanderMove","GLOBAL",9)
~ JOURNAL #26980 /* ~Откровение провидца
Провидец во Вратах Балдура сказал мне, что местное отделение Железного Трона возглавляет Риелтар Анчев.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 1.6
  SAY #1355 /* ~Их возглавляет Саревок Анчев.~ */
  IF ~~ THEN DO ~SetGlobal("LothanderMove","GLOBAL",9)
~ JOURNAL #26981 /* ~Откровение провидца
Провидец во Вратах Балдура сказал мне, что местное отделение Железного Трона возглавляет Саревок Анчев.~ */ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #1356 /* ~Только верховная жрица Джаланта Мистмир, служительница Амберли, в силах снять заклятие обета с Лотандера. С ней можно встретиться в Доме Королевы Вод. Трудно сказать, станет ли она помогать тебе или нет.~ */
  IF ~~ THEN DO ~SetGlobal("LothanderMove","GLOBAL",4)
SetGlobal("DivinerAsked","GLOBAL",1)
~ UNSOLVED_JOURNAL #26982 /* ~Марек и Лотандер
По словам провидца, к которому мне пришлось обратиться за советом, только Джаланта Мистмир в состоянии снять заклятие обета с Лотандера. Ее можно найти в Доме Королевы Вод, так они сами называют храм Амберли.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #1357 /* ~Энтар Сильвершилд — самый богатый в городе. Он хранит свое богатство в спальне собственного поместья.~ */
  IF ~~ THEN DO ~SetGlobal("LothanderMove","GLOBAL",9)
~ JOURNAL #26983 /* ~Откровение провидца
Провидец сказал, что Энтар Сильвершилд — самый богатый во Вратах Балдура и прячет он свое богатство в спальне собственного поместья.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 1.4
  SAY #1358 /* ~Тот, кто называет себя его целителем, на самом деле является источником проблемы.~ */
  IF ~~ THEN DO ~SetGlobal("LothanderMove","GLOBAL",9)
~ UNSOLVED_JOURNAL #26984 /* ~Болезнь герцога Эльтана
По словам провидца, целитель герцога Эльтана, на самом деле и является причиной его болезни.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 1.5
  SAY #1359 /* ~Некто по имени Саревок Анчев в ответе за это ложное обвинение.~ */
  IF ~~ THEN DO ~SetGlobal("LothanderMove","GLOBAL",9)
~ JOURNAL #26985 /* ~Откровение провидца
Если верить словам провидца из Врат Балдура, именно Саревок Анчев подставил меня в Кендлкипе, подстроив те самые убийства.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 2.0 3.0 4.0 5.0 6.0 7.0 9.0
  SAY #1360 /* ~Я не могу больше отвечать на твои вопросы. Тебе пора уходить.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Diviner","GLOBAL",ONE_DAY)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.1
  SAY #1361 /* ~Они стремятся заработать как можно больше денег.~ */
  IF ~~ THEN GOTO 8
END

IF WEIGHT #0 ~  !NumberOfTimesTalkedTo(0)
GlobalTimerNotExpired("Diviner","GLOBAL")
~ THEN BEGIN 10 // from:
  SAY #6414 /* ~Извини, но у меня совсем не осталось сил, следующее предсказание я смогу сделать не раньше, чем завтра.~ */
  IF ~~ THEN EXIT
END
