// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGNARG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGNARG~

IF ~  Global("bd_gnarg_plot","bd4000",0)
~ THEN BEGIN 0 // from:
  SAY #38176 /* ~Что там опять? Ты! Тебя не должно быть здесь! Какой пароль?~ */
  IF ~~ THEN REPLY #38177 /* ~Боюсь, я не знаю.~ */ DO ~SetGlobal("bd_gnarg_plot","bd4000",5)
~ GOTO 8
  IF ~~ THEN REPLY #38178 /* ~Пароль.~ */ DO ~SetGlobal("bd_gnarg_plot","bd4000",5)
~ GOTO 9
  IF ~~ THEN REPLY #38179 /* ~Проклятье, мужик, не время задавать идиотские вопросы! Нас атакуют!~ */ DO ~SetGlobal("bd_gnarg_plot","bd4000",5)
~ GOTO 3
  IF ~  OR(2)
CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,16,STR)
~ THEN REPLY #38180 /* ~«Посторонись или умри страшной смертью».~ */ DO ~SetGlobal("bd_gnarg_plot","bd4000",5)
~ GOTO 1
  IF ~  CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,17,STR)
~ THEN REPLY #38180 /* ~«Посторонись или умри страшной смертью».~ */ DO ~SetGlobal("bd_gnarg_plot","bd4000",5)
~ GOTO 13
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #38181 /* ~Я, э-э... пожалуй посторонюсь. Куда-нибудь подальше.~ */
  IF ~~ THEN DO ~SetGlobal("bd_gnarg_plot","bd4000",1)
~ EXIT
  IF ~  Global("bd_wall_explosion","bd4000",3)
~ THEN DO ~SetGlobal("bd_gnarg_plot","bd4000",2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 3.5
  SAY #38182 /* ~Ну ладно, так и поступлю... Умри, чванливый недомерок!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #38183 /* ~А что мне по-твоему делать?~ */
  IF ~  CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,14,CHR)
Global("bd_wall_explosion","bd4000",3)
~ THEN REPLY #38184 /* ~Враги только что разнесли кусок стены вон там. Помоги его восстановить!~ */ GOTO 6
  IF ~  CheckStatGT(Player1,13,INT)
CheckStatLT(Player1,15,CHR)
Global("bd_wall_explosion","bd4000",3)
~ THEN REPLY #38184 /* ~Враги только что разнесли кусок стены вон там. Помоги его восстановить!~ */ GOTO 5
  IF ~  CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,12,CHR)
Global("bd_outer_gate_explosion","bd4000",1)
~ THEN REPLY #38185 /* ~Враги захватили главные ворота. Там нужна твоя помощь.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,13,INT)
CheckStatLT(Player1,13,CHR)
Global("bd_outer_gate_explosion","bd4000",1)
~ THEN REPLY #38185 /* ~Враги захватили главные ворота. Там нужна твоя помощь.~ */ GOTO 5
  IF ~~ THEN REPLY #38186 /* ~Э-э-э, оу... без понятия. Я не рассчитывал<PRO_HIMHER>, что это сработает.~ */ GOTO 4
  IF ~~ THEN REPLY #38187 /* ~Делай то, что тебе приказано, олух!~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.4
  SAY #38188 /* ~То-то же. Это и не сработало. Я тебя обдурил. А теперь, ничтожество, я замариную твою плоть в твоей крови и подам ее с жареным картофелем!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.3
  SAY #38189 /* ~Ага, так и поступлю... сразу после того, как закатаю тебя в щебень и станцую на твоей каменной могилке! Умри, скотина!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #38194 /* ~Ага, ага, сейчас же займусь этим.~ */
  IF ~~ THEN DO ~SetGlobal("bd_gnarg_plot","bd4000",2)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2
  SAY #38195 /* ~Главные ворота, говоришь? Я туда!~ */
  IF ~~ THEN DO ~SetGlobal("bd_gnarg_plot","bd4000",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.0
  SAY #38196 /* ~Ага, так я и думал. Я сделаю из твоих зубов ожерелье и подарю его племяннице, чтобы она надевала его во время прогулок по набережной!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #38198 /* ~Кто сообщил тебе пароль?~ */
  IF ~~ THEN REPLY #38199 /* ~Меня прислала Каэлар.~ */ GOTO 10
  IF ~~ THEN REPLY #38200 /* ~На самом деле это он и есть?~ */ GOTO 11
  IF ~~ THEN REPLY #38201 /* ~Это был дар богов.~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #38203 /* ~Лживая тварь! Я насажу тебя на вертел и обжарю твою плоть на костре!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #38204 /* ~Неа. Это просто проверка. Нет никакого пароля!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #38205 /* ~Ничтожество, я замариную твою плоть в твоей крови и подам ее с жареным картофелем!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 0.4
  SAY #38207 /* ~Ого, так вот как мы заговорили? Я вырву тебе зубы и сделаю из них ожерелье для племянницы! Оно будет хорошо на ней смотреться во время прогулок по набережной.~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.2
  SAY #38208 /* ~Ах так? Ну ладно, тогда держи подарочек от Гнарга!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.0 14.0
  SAY #38210 /* ~Я отрежу от тебя куски кожи прямо от талии до стопы и буду носить их как бриджи, пока моя вторая жена не заставит меня их снять из-за вони!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END
