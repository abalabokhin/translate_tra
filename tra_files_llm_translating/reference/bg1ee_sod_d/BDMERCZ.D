// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMERCZ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMERCZ~

IF ~  GlobalLT("bd_plot","global",620)
~ THEN BEGIN 0 // from:
  SAY #39528 /* ~Эй... эй, проснись. Проснись и двигай свою задницу, пока она у тебя еще цела.~ [BD39528] */
  IF ~~ THEN REPLY #39529 /* ~Что происходит?~ */ DO ~SetGlobal("bd_plot","global",620)
DestroyItem("minhp1")
~ GOTO 3
  IF ~~ THEN REPLY #39530 /* ~Кто ты?~ */ DO ~SetGlobal("bd_plot","global",620)
DestroyItem("minhp1")
~ GOTO 2
  IF ~~ THEN REPLY #39531 /* ~Я не сплю, просто давал<PRO_HIMHER> глазам отдохнуть.~ */ DO ~SetGlobal("bd_plot","global",620)
DestroyItem("minhp1")
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #39532 /* ~Пусть отдыхают в другое время.~ [BD39532] */
  IF ~~ THEN REPLY #39533 /* ~Кто ты?~ */ GOTO 2
  IF ~~ THEN REPLY #39535 /* ~Когда? Как ты себе это представляешь?~ */ GOTO 7
  IF ~~ THEN REPLY #62570 /* ~Объяснись или уходи. На самом деле, просто уходи. Я не понимаю, что здесь происходит, и мне уже всё равно.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #39536 /* ~Не важно. Важно то, что твоя подруга Имоен дала мне мешок золота, чтобы я вытащил тебя отсюда и даст остальные четыре мешка золота тогда, когда я это сделаю.~ [BD39536] */
  IF ~~ THEN REPLY #39537 /* ~Имоен послала тебя? Где она?~ */ GOTO 6
  IF ~~ THEN REPLY #39538 /* ~ПЯТЬ мешков золота? Надеюсь, она не думает, что я отдам их вместо нее.~ */ GOTO 8
  IF ~~ THEN REPLY #39542 /* ~Откуда мне знать, что ты говоришь правду?~ */ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.2
  SAY #39544 /* ~Побег из тюрьмы, вот что происходит. Твоя подруга Имоен заплатила мне, чтобы я вытащил тебя отсюда. И довольно щедро, я бы сказал. Ну же, нам нужно выдвигаться. Твои вещи, которые не растащил Кулак, находятся на столе в средней камере.~ [BD39544] */
  IF ~~ THEN DO ~GiveItemCreate("potn10",Player1,1,0,0)
AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(59861,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 9.2
  SAY #39546 /* ~Хочешь кончить в стиле Энтара Сильвершилда? Потому что это единственный план Б, который у тебя есть. Ну же, нам нужно выдвигаться.~ [BD39546] */
  IF ~~ THEN DO ~GiveItemCreate("potn10",Player1,1,0,0)
AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(59861,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 9.1
  SAY #39547 /* ~Знаешь, кто так говорит? Все, кого обвиняли в преступлениях. Это не спасет твою шкуру. Твои вещи, которые не растащил Кулак, находятся на столе в средней камере.~ [BD39547] */
  IF ~~ THEN DO ~GiveItemCreate("potn10",Player1,1,0,0)
AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(59861,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0 9.0
  SAY #39549 /* ~Девушка ждет тебя, а меня — мое золото. Так что пошли!~ [BD39549] */
  IF ~~ THEN DO ~GiveItemCreate("potn10",Player1,1,0,0)
AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(59861,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.1
  SAY #39550 /* ~Моего времени, твое времени, чьего бы то ни было времени — у нас его не так много. Твоя подруга Имоен заплатила мне, чтобы вытащить тебя отсюда, и довольно щедро, я бы сказал. Хочешь жить, пойдешь со мной. Шевелись!~ [BD39550] */
  IF ~~ THEN DO ~GiveItemCreate("potn10",Player1,1,0,0)
AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(59861,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #39551 /* ~Обсудишь это с ней ПОСЛЕ того, как я получу свое. Пошли! Твои вещи в средней камере. Можешь забрать их перед уходом.~ [BD39551] */
  IF ~~ THEN DO ~GiveItemCreate("potn10",Player1,1,0,0)
AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(59861,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.2
  SAY #39552 /* ~Как ты?.. Ты хочешь выбраться из этого места или нет?~ [BD39552] */
  IF ~~ THEN REPLY #39553 /* ~Хочу.~ */ GOTO 6
  IF ~~ THEN REPLY #39554 /* ~Мне не нужно выбираться. Это ложное обвинение.~ */ GOTO 5
  IF ~~ THEN REPLY #39555 /* ~Ты хочешь, чтобы я бежал<PRO_HIMHER>? Побег — не мой стиль.~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from:
  SAY #39560 /* ~Тебе не уйти этим путем. Ну, конечно, можешь, но только в цепях, а потом недолго протянешь. Следуй за мной.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",621)
~ THEN BEGIN 11 // from:
  SAY #39562 /* ~Сюда. Ты можешь выйти через подвал.~ [BD39562] */
  IF ~~ THEN REPLY #39563 /* ~Что со стражей?~ */ DO ~SetGlobal("bd_plot","global",622)
~ GOTO 12
  IF ~~ THEN REPLY #39564 /* ~Постой, помедленнее. ТЫ кто?~ */ DO ~SetGlobal("bd_plot","global",622)
~ GOTO 13
  IF ~~ THEN REPLY #39565 /* ~И что потом?~ */ DO ~SetGlobal("bd_plot","global",622)
~ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #39566 /* ~Упали с перерезанным горлом. Ну же, давай выбираться отсюда.~ [BD39566] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #39567 /* ~Я парень, который пытается спасти твой зад, и ты не облегчаешь мне задачу. Шевелись!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #39568 /* ~Потом мы сбежим и ты снова увидишь свою девушку.~ */
  IF ~~ THEN REPLY #39569 /* ~Мы не пара. Имоен мне как сестра. Это было бы очень странно.~ */ GOTO 15
  IF ~~ THEN REPLY #39570 /* ~Ты думаешь, что Имоен и я — любовники? Откуда ты всё это выдумал?~ */ GOTO 16
  IF ~~ THEN REPLY #39571 /* ~Мы с Имоен просто друзья, ничего больше. И даже это уже слишком много.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.2
  SAY #39572 /* ~Очень увлекательно, я бы еще послушал. Но может мы наконец пойдем?~ [BD39572] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #39573 /* ~Кем бы она ни была, если хочешь ее увидеть, спускайся в подвал.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",622)
~ THEN BEGIN 17 // from:
  SAY #39574 /* ~Кто-нибудь узнает о твоем побеге, и тогда наш план рухнет. Шевелись!~ */
  IF ~~ THEN REPLY #39575 /* ~Ты уверен, что это Имоен тебя наняла?~ */ DO ~SetGlobal("bd_plot","global",623)
~ GOTO 20
  IF ~~ THEN REPLY #39576 /* ~Тут что-то не сходится. Кое-что бессмысленно...~ */ DO ~SetGlobal("bd_plot","global",623)
~ GOTO 18
  IF ~~ THEN REPLY #39577 /* ~Я выдвинусь, когда захочу. А пока помолчи.~ */ DO ~SetGlobal("bd_plot","global",623)
~ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #39578 /* ~Единственное, что тут бессмысленно, так это, что я предлагаю тебе шанс выбраться из этой дыры, а ты бродишь вокруг и любуешься декором. Когда будешь готов<PRO_HIMHER> идти, найди меня.~ */
  IF ~~ THEN DO ~SetGlobal("bd_tunnel","locals",1)
AddJournalEntry(59862,QUEST)
Face(S)
EscapeAreaMove("bd0105",520,465,S)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.2
  SAY #39579 /* ~Хорошо, Ваше Высочество. Я подожду вашего решения в подвале, можно? Проклятье Кругов Ада. Ты пытаешься кому-то помочь, и вот что получаешь вместо благодарности...~ */
  IF ~~ THEN DO ~SetGlobal("bd_tunnel","locals",1)
AddJournalEntry(59862,QUEST)
Face(S)
EscapeAreaMove("bd0105",520,465,S)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.0
  SAY #39581 /* ~Единственное, в чём я уверен в данный момент — чем дольше мы тут возимся, тем меньше вероятности, что я получу деньги. А теперь пошли!~ */
  IF ~~ THEN DO ~SetGlobal("bd_tunnel","locals",1)
AddJournalEntry(59862,QUEST)
Face(S)
EscapeAreaMove("bd0105",520,465,S)
~ EXIT
END

IF ~  Global("bd_plot","global",631)
~ THEN BEGIN 21 // from:
  SAY #39582 /* ~Сюда.~ [BD39582] */
  IF ~~ THEN REPLY #39583 /* ~Куда это ведет?~ */ DO ~SetGlobal("bd_plot","global",632)
~ GOTO 22
  IF ~~ THEN REPLY #39584 /* ~Секретный выход в подвале штаба Пламенного Кулака? Боги, я люблю этот город...~ */ DO ~SetGlobal("bd_plot","global",632)
~ GOTO 23
  IF ~~ THEN REPLY #39585 /* ~Довольно! Я не дикий зверь, чтобы меня гонять.~ */ DO ~SetGlobal("bd_plot","global",632)
~ GOTO 24
END

IF ~  Global("bd_plot","global",632)
~ THEN BEGIN 22 // from: 21.0
  SAY #39586 /* ~В канализацию. Внизу на востоке будет водопад. Под ним есть озеро в пещере. Имоен будет ждать у входа в пещеру. Понятно? Хорошо.~ [BD39586] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #39587 /* ~Ну, город больше тебя не любит. А теперь слушай: внизу на востоке будет водопад, который впадает в озеро в пещере. Ты найдешь Имоен около входа в пещеру.~ [BD39587] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 21.2
  SAY #39588 /* ~Тогда поторчи здесь еще немного и тебя зарежут как его. Выбирай.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_tunnel","locals",0)
~ THEN DO ~SetGlobal("bd_tunnel","locals",1)
AddJournalEntry(59862,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 22.0 23.0
  SAY #39589 /* ~А теперь иди, быстро!~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_tunnel","locals",0)
~ THEN DO ~SetGlobal("bd_tunnel","locals",1)
AddJournalEntry(59862,QUEST)
~ EXIT
END
