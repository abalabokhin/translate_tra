// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDREON.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDREON~

IF ~  GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #51178 /* ~Я не разговариваю с рекрутами.~ */
  IF ~~ THEN REPLY #51179 /* ~Но я...~ */ GOTO 2
  IF ~  !HasItemEquiped("bdchan03",LastTalkedToBy)
HasItem("bdring04",Myself)
Global("bd_ring_fence","global",1)
~ THEN REPLY #58805 /* ~У меня несколько докладов, требующих вашей личной печати, сэр.~ */ GOTO 1
  IF ~  HasItemEquiped("bdchan03",LastTalkedToBy)
HasItem("bdring04",Myself)
Global("bd_ring_fence","global",1)
~ THEN REPLY #58805 /* ~У меня несколько докладов, требующих вашей личной печати, сэр.~ */ GOTO 3
  IF ~  Global("bd_sallo_plot","bd4000",2)
PartyHasItem("BDMISC28")
~ THEN REPLY #51461 /* ~Я здесь, чтобы доставить утренний доклад, сэр.~ */ GOTO 5
  IF ~  Global("bd_sallo_plot","bd4000",2)
PartyHasItem("BDMISC28")
PartyHasItem("BDMISC30")
~ THEN REPLY #51462 /* ~Я и не прошу вас, сэр. Я здесь просто чтобы доставить вам утренний доклад и ваше вино.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #60260 /* ~Я не разговариваю с новобранцами, которые не носят формы. В таком виде ты позоришь освободителей. Свободен.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_sallo_plot_wrong_name","GLOBAL",1)
Global("bd_spoke_with_dreon","GLOBAL",0)
~ THEN DO ~SetGlobal("bd_spoke_with_dreon","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 3.2 4.0 4.1 4.3 4.5
  SAY #51181 /* ~Свободен.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_sallo_plot_wrong_name","GLOBAL",1)
Global("bd_spoke_with_dreon","GLOBAL",0)
~ THEN DO ~SetGlobal("bd_spoke_with_dreon","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #51185 /* ~У меня нет времени на это. Ты говоришь, несколько докладов?~ */
  IF ~~ THEN REPLY #51186 /* ~Стопка, сэр. Если хотите, я могу одолжить ваше кольцо и поставить сам печати за вас.~ */ GOTO 4
  IF ~~ THEN REPLY #51187 /* ~Я знаю, что вы занятой человек. Почему бы вам не одолжить мне ваше кольцо, и я сам поставлю печать за вас?~ */ GOTO 4
  IF ~~ THEN REPLY #51188 /* ~Это не так важно. Я вернусь позже.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #51189 /* ~Да, хорошо. Вот, держи. Верни его мне обратно к концу дня.~ */
  IF ~~ THEN REPLY #51190 /* ~Я понимаю. Спасибо.~ */ DO ~AddJournalEntry(60262,QUEST)
SetGlobal("bd_ring_fence","global",2)
GiveItem("bdring04",LastTalkedToBy(Myself))
~ GOTO 2
  IF ~  !IsValidForPartyDialogue("rasaad")
Alignment(Player1,MASK_LAWFUL)
~ THEN REPLY #51191 /* ~Даю слово.~ */ DO ~AddJournalEntry(60262,QUEST)
SetGlobal("bd_ring_fence","global",2)
GiveItem("bdring04",LastTalkedToBy(Myself))
ReputationInc(-1)
~ GOTO 2
  IF ~  IsValidForPartyDialogue("rasaad")
Alignment(Player1,MASK_LAWFUL)
~ THEN REPLY #51191 /* ~Даю слово.~ */ DO ~AddJournalEntry(60262,QUEST)
SetGlobal("bd_ring_fence","global",2)
GiveItem("bdring04",LastTalkedToBy(Myself))
ReputationInc(-1)
~ EXTERN ~BDRASAAJ~ 33
  IF ~  !IsValidForPartyDialogue("rasaad")
!Alignment(Player1,MASK_LAWFUL)
~ THEN REPLY #51191 /* ~Даю слово.~ */ DO ~AddJournalEntry(60262,QUEST)
SetGlobal("bd_ring_fence","global",2)
GiveItem("bdring04",LastTalkedToBy(Myself))
~ GOTO 2
  IF ~  IsValidForPartyDialogue("rasaad")
!Alignment(Player1,MASK_LAWFUL)
~ THEN REPLY #51191 /* ~Даю слово.~ */ DO ~AddJournalEntry(60262,QUEST)
SetGlobal("bd_ring_fence","global",2)
GiveItem("bdring04",LastTalkedToBy(Myself))
~ EXTERN ~BDRASAAJ~ 33
  IF ~~ THEN REPLY #51192 /* ~Я буду осторожен с ним.~ */ DO ~AddJournalEntry(60262,QUEST)
SetGlobal("bd_ring_fence","global",2)
GiveItem("bdring04",LastTalkedToBy(Myself))
~ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #61234 /* ~Правда? А где Сэлло?~ */
  IF ~~ THEN REPLY #61235 /* ~Я бы предпочёл не делать этого, сэр.~ */ GOTO 10
  IF ~~ THEN REPLY #61236 /* ~Боюсь, он болен.~ */ GOTO 10
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #61237 /* ~Прошлой ночью наёмники Пламенного Кулака задержали его за стенами замка. Как я понял, он устроил настоящую заварушку и убил половину отряда, прежде чем они одолели его, благодаря численному преимуществу. Нам будет его не хватать.~ */ GOTO 7
  IF ~~ THEN REPLY #61238 /* ~Судя по всему, ты отлично выспался ночью.~ */ GOTO 11
END

IF ~~ THEN BEGIN 6 // from: 10.2 11.0
  SAY #61239 /* ~Ты сказал, что принёс утренний отчёт, а что насчёт вина?~ */
  IF ~  PartyHasItem("BDMISC30")
~ THEN REPLY #61240 /* ~Вот оно, сэр.~ */ GOTO 14
  IF ~~ THEN REPLY #61241 /* ~Я сейчас же его принесу.~ */ GOTO 13
  IF ~~ THEN REPLY #62102 /* ~Что насчет этого?~ */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #61242 /* ~Это Сэлло натворил? Ух. Похоже, я недооценивал этого пьянчужку. Ты принёс вино?~ */
  IF ~  PartyHasItem("BDMISC30")
~ THEN REPLY #51465 /* ~Оно здесь, сэр.~ */ GOTO 14
  IF ~~ THEN REPLY #51466 /* ~Сейчас же принесу.~ */ GOTO 13
  IF ~~ THEN REPLY #62102 /* ~Что насчет этого?~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from: 0.4
  SAY #61243 /* ~Правда? А где Сэлло?~ */
  IF ~~ THEN REPLY #61244 /* ~Я бы предпочёл не говорить об этом, сэр.~ */ GOTO 10
  IF ~~ THEN REPLY #61245 /* ~Боюсь, он болен.~ */ GOTO 10
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #61246 /* ~Прошлой ночью наёмники Пламенного Кулака задержали его за стенами замка. Как я понял, он устроил настоящую заварушку и убил половину отряда, прежде чем они одолели его благодаря численному преимуществу. Нам будет его не хватать.~ */ GOTO 9
  IF ~~ THEN REPLY #61247 /* ~Судя по всему, ты отлично выспался ночью.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #61248 /* ~Не может быть... Ух. Похоже, я недооценивал этого пьянчужку. Давай-ка сюда вино, выпьем за нашего погибшего друга.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 10 // from: 5.0 5.1 8.0 8.1
  SAY #61249 /* ~Этот пьяница снова набрался, да?~ */
  IF ~~ THEN REPLY #61250 /* ~Боюсь, вы правы, сэр.~ */ GOTO 11
  IF ~~ THEN REPLY #61251 /* ~Я не уверен. Он был совершенно в бессознательном состоянии, чтобы что-то мне объяснять.~ */ GOTO 11
  IF ~  !PartyHasItem("BDMISC30")
~ THEN REPLY #61252 /* ~Я не задаю вопросов, сэр. Я просто выполняю приказы.~ */ GOTO 6
  IF ~  PartyHasItem("BDMISC30")
~ THEN REPLY #61252 /* ~Я не задаю вопросов, сэр. Я просто выполняю приказы.~ */ GOTO 14
  IF ~  !PartyHasItem("BDMISC30")
~ THEN REPLY #61253 /* ~Так вам нужен отчёт или нет?~ */ GOTO 16
  IF ~  PartyHasItem("BDMISC30")
~ THEN REPLY #61253 /* ~Так вам нужен отчёт или нет?~ */ GOTO 17
END

IF ~~ THEN BEGIN 11 // from: 5.3 10.0 10.1
  SAY #61254 /* ~Проклятый алкаш. Помяни мои слова, новобранец, среди освободителей подобной слабости нет места. Как только я закончу с выпивкой, то есть, с отчётом, я поговорю об этом с Сэлло, можешь быть уверен.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 12 // from: 8.3
  SAY #61255 /* ~Проклятый алкаш. Помяни мои слова, новобранец, среди освободителей подобной слабости нет места. Как только я закончу с выпивкой, то есть, с отчётом, я поговорю об этом с Сэлло, можешь быть уверен.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 6.1 6.2 7.1 7.2 17.1 17.2
  SAY #61256 /* ~Хватит стоять без дела. Я умираю от жажды. Принеси мне вино, да побыстрее!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.0 7.0 10.3 12.0 17.0
  SAY #61257 /* ~Так, давай-ка сюда отчёт и вино тоже. Хорошо, новобранец. Свободен.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sallo_plot","bd4000",3)
TakePartyItem("BDMISC28")
TakePartyItem("BDMISC30")
AddJournalEntry(61299,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.0
  SAY #61258 /* ~Сэлло был хорошим человеком. Что ж, ты сделал свою работу. Свободен.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sallo_plot","bd4000",3)
TakePartyItem("BDMISC28")
TakePartyItem("BDMISC30")
AddJournalEntry(61299,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.4
  SAY #61260 /* ~К чёрту отчёт, мне нужно вино! Иди и принеси его сейчас же!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 10.5
  SAY #62103 /* ~Что я хочу, так это моё трижды проклятое вино.~ */
  IF ~~ THEN REPLY #62104 /* ~Ну ладно. Вот.~ */ GOTO 14
  IF ~~ THEN REPLY #62105 /* ~Ох. Значит, мне пойти, найти тебе вина?~ */ GOTO 13
  IF ~~ THEN REPLY #62106 /* ~Я принесу вам немедленно, сэр.~ */ GOTO 13
END
