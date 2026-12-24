// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFRITZ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFRITZ~

IF ~  AreaCheck("BD0104")
Global("BD_FRITZ_NO_TALK","BD0104",1)
RealGlobalTimerExpired("BD_FRITZ_GET_OUT","BD0104")
~ THEN BEGIN 0 // from:
  SAY #60877 /* ~Разве я не говорил тебе убираться? Не отвечай, я знаю, что говорил. А теперь проваливай!~ */
  IF ~~ THEN DO ~RealSetGlobalTimer("BD_FRITZ_GET_OUT","BD0104",TEN_ROUNDS)
~ EXIT
END

IF ~  AreaCheck("BD0104")
~ THEN BEGIN 1 // from:
  SAY #57676 /* ~Если у тебя нет дела к Кулаку, я попрошу тебя выйти.~ */
  IF ~  Global("BD_REFUGEES","GLOBAL",1)
Global("BD_FRAMED_GARACHEN","GLOBAL",0)
RandomNum(2,1)
~ THEN REPLY #58313 /* ~Прошу минутку вашего времени, офицер. Я хочу поговорить с вами о владельце дома возле Дворца Герцогов. Его имя Гарачен.~ */ GOTO 6
  IF ~  Global("BD_REFUGEES","GLOBAL",1)
Global("BD_FRAMED_GARACHEN","GLOBAL",0)
RandomNum(2,2)
~ THEN REPLY #57677 /* ~Я хочу поговорить с вами о человеке по имени Гарачен. Он владелец дома возле Дворца Герцогов.~ */ GOTO 6
  IF ~  Global("BD_AILEENS_HUSBAND","GLOBAL",1)
!Dead("BDAILEEN")
~ THEN REPLY #57678 /* ~Убийство - подходящее дело для Пламенного Кулака?~ */ GOTO 2
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN REPLY #60874 /* ~Я <CHARNAME>. Я пришёл поговорить с заключенным по имени Тиакс.~ */ GOTO 5
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",1)
~ THEN REPLY #60875 /* ~Моя работа здесь окончена.~ */ GOTO 12
  IF ~  RandomNum(2,1)
~ THEN REPLY #57679 /* ~Тогда я ухожу. Всего хорошего, офицер.~ */ GOTO 12
  IF ~  RandomNum(2,2)
~ THEN REPLY #58314 /* ~Тогда я пойду.~ */ GOTO 12
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #57680 /* ~Убийство? Расскажи подробнее.~ */
  IF ~~ THEN REPLY #57681 /* ~Женщина в переулке за «Тремя старыми бочонками» убила своего мужа. Его тело в тележке.~ */ GOTO 4
  IF ~~ THEN REPLY #57682 /* ~Эти толпы меня убивают. Я говорю вам, вонь от их тел, спрессованных вместе, убийственна, правда?~ */ GOTO 3
  IF ~~ THEN REPLY #57683 /* ~А что тут говорить? Везде во Вратах Балдура - стоит оглянуться вокруг, ты увидишь доказательства преступлений. Пропустить невозможно.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.2
  SAY #57684 /* ~Может ты думаешь, что убийство - повод для шуток, но мне не смешно. Иди своей дорогой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #57685 /* ~Что? Невероятно. Хотя, если подумать, не так уж невероятно, как это ни печально. Я отправлю туда офицеров, чтобы немедленно арестовать её. Спасибо, гражданин. Вот, возьми эту маленькую награду за поддержку порядка в городе в это тяжёлое время.~ */
  IF ~~ THEN DO ~AddJournalEntry(61692,QUEST_DONE)
SetGlobal("BD_AILEENS_HUSBAND","GLOBAL",2)
AddexperienceParty(300)
GiveGoldForce(50)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #60876 /* ~Пустая трата времени, но, собственно, это ваше личное время. Он за дверью.~ */
  IF ~~ THEN DO ~SetGlobal("BD_FRITZ_NO_TALK","BD0104",1)
RealSetGlobalTimer("BD_FRITZ_TALK","BD0104",TEN_ROUNDS)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0 1.1
  SAY #58315 /* ~И что с ним?~ */
  IF ~~ THEN REPLY #58316 /* ~Он даёт кров беженцам, но взамен забирает всё, что у них есть.~ */ GOTO 7
  IF ~~ THEN REPLY #58317 /* ~Не имеет значения, я разберусь с этим сам.~ */ GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #58318 /* ~Это бессовестно, согласен. Но не противозаконно.~ */
  IF ~~ THEN REPLY #58319 /* ~Некоторые беженцы покинули его дом, потому что комнаты были очень тесными, а еда - скудной. Разве нет законов, регулирующих такие вещи?~ */ GOTO 8
  IF ~~ THEN REPLY #58320 /* ~Я понимаю. Спасибо, что уделили мне время.~ */ GOTO 12
  IF ~~ THEN REPLY #58321 /* ~Нет законов для тех, кто нуждается? Почему-то я не удивлён. Я оставлю вас заниматься своими делами.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #58322 /* ~Насколько я знаю, люди свободны заключать любые сделки, какие им нравятся. В уходе этих беженцев не было ничего подозрительного, не так ли?~ */
  IF ~~ THEN REPLY #58323 /* ~А что если бы было?~ */ GOTO 9
  IF ~~ THEN REPLY #58324 /* ~Боюсь, это кажется совершенно нормальным. Честно, я не могу сказать, что в их уходе есть что-то подозрительное.~ */ GOTO 11
  IF ~~ THEN REPLY #58325 /* ~Это не приведёт ни к чему. Я разберусь сам.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #58326 /* ~Ну, в этом случае, нам, конечно, пришлось бы начать расследование.~ */
  IF ~~ THEN REPLY #58327 /* ~Я слышал... слухи... беженцы исчезают. При загадочных обстоятельствах. Возможно, продаются в рабство. Да, это кажется вероятным.~ */ GOTO 10
  IF ~~ THEN REPLY #58328 /* ~Не буду лгать вам, офицер. Как пришли, так и ушли. В общем, расследовать нечего.~ */ GOTO 11
  IF ~~ THEN REPLY #58329 /* ~Забудьте. Я разберусь в этом сам.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #58330 /* ~Это серьёзное обвинение. Ладно, мы побеседуем с этим Гараченом. Посмотрим, что из этого выйдет. А теперь иди и дай мне делать мою работу.~ */
  IF ~~ THEN DO ~AddJournalEntry(61666,QUEST)
SetGlobal("BD_FRAMED_GARACHEN","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1 9.1
  SAY #58331 /* ~Ладно, тогда иди. Оставь меня, у меня полно дел.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 1.4 1.5 1.6 6.1 7.1 7.2 8.2 9.2
  SAY #58332 /* ~Тогда иди. У меня полно дел.~ */
  IF ~~ THEN EXIT
  IF ~  Global("BD_Spoken_Tiax","GLOBAL",1)
~ THEN DO ~SetGlobal("BD_FRITZ_NO_TALK","BD0104",1)
RealSetGlobalTimer("BD_FRITZ_GET_OUT","BD0104",TEN_ROUNDS)
~ EXIT
END

IF ~  AreaCheck("BD0010")
~ THEN BEGIN 13 // from:
  SAY #58341 /* ~Домовладелец Гарачен, ты обвиняешься в том, что ты продал своих постояльцев в рабство. Ты будешь заключён под стражу в Пламенный Кулак до завершения расследования.~ */
  IF ~~ THEN EXTERN ~BDGARACH~ 14
END
