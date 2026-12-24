// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTEERA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTEERA~

IF ~  Global("BD_TO_THE_BANK","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #59887 /* ~Прости, <PRO_SIRMAAM>. У меня нет ничего на продажу.~ [BD59887] */
  IF ~~ THEN REPLY #59888 /* ~Ты всё распродала? Твои дела, должно быть, идут хорошо.~ */ GOTO 1
  IF ~~ THEN REPLY #59890 /* ~Какой смысл идти в город, если торговцы так плохо подготовлены?~ */ GOTO 1
  IF ~~ THEN REPLY #59889 /* ~Ладно, я всё равно ничего не хотел покупать. Прощай.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #59891 /* ~Просто, так много беженцев и всё такое. Похоже, всем нужно вдвое больше, чем обычно, и толпа... Минутку. Я тебя знаю - ты герой Врат Балдура!~ [BD59891] */
  IF ~~ THEN REPLY #59892 /* ~Так меня называют, хотя этот титул слишком для меня грандиозен.~ */ GOTO 2
  IF ~~ THEN REPLY #59893 /* ~Это я. Удивляюсь, что ты не сразу меня узнала.~ */ GOTO 2
  IF ~~ THEN REPLY #59894 /* ~Ты, наверное, меня с кем-то путаешь.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #59895 /* ~Ты — ответ на мою молитву! У меня тут мешок с деньгами — моя дневная выручка — для ростовщицы. Она прямо за «Колдовскими припасами». Меня дважды ограбили, пока я вчера пыталась до неё добраться. Можешь ли ты отнести его за меня? Я была бы так благодарна.~ [BD59895] */
  IF ~~ THEN REPLY #59896 /* ~Буду рад помочь.~ */ EXTERN ~BDQUILA~ 0
  IF ~~ THEN REPLY #59897 /* ~За небольшой процент с выручки я с радостью доставлю твои деньги.~ */ GOTO 3
  IF ~~ THEN REPLY #59898 /* ~Мне не интересно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #59899 /* ~Думаю, я могу заплатить тебе за твоё беспокойство, спасите<PRO_SONDAUGHTER>. Скажем, 5 золотых устроит?~ */
  IF ~~ THEN REPLY #59900 /* ~Если это всё, что ты можешь предложить, я отнесу деньги твоему банкиру.~ */ DO ~SetGlobal("BD_TEERA_REWARD","LOCALS",1)
~ EXTERN ~BDQUILA~ 0
  IF ~~ THEN REPLY #59901 /* ~Это слишком мало. Мне не интересно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #59903 /* ~Спасибо! Вот сумка с деньгами. Пожалуйста, иди прямо к «Колдовским припасам». Мой ростовщик работает напротив через улицу. Дай знать, когда сделаешь это. ~ [BD59903] */
  IF ~~ THEN DO ~AddJournalEntry(61670,QUEST)
SetGlobal("BD_TO_THE_BANK","GLOBAL",1)
GiveGoldForce(50)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #59904 /* ~Могу поклясться, что это... моя ошибка, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2 2.2 3.1
  SAY #59905 /* ~Желаю тебе хорошего дня.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_TO_THE_BANK","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #59930 /* ~Герой! Ты уже доставил мои деньги ростовщику?~ */
  IF ~  Global("BD_TEERA_DEPOSITED","GLOBAL",1)
~ THEN REPLY #59931 /* ~Да. Она просила передать тебе, что деньги зачислены на твой счёт.~ */ DO ~SetGlobal("BD_TO_THE_BANK","GLOBAL",2)
~ GOTO 8
  IF ~  GlobalGT("BD_ZELMA_PICKPOCKETED","GLOBAL",0)
Global("BD_TEERA_DEPOSITED","GLOBAL",1)
~ THEN REPLY #59932 /* ~Я пытался, но по дороге меня обокрали. Впрочем, не беспокойся - взамен я внёс на твой счет собственные деньги.~ */ DO ~SetGlobal("BD_TO_THE_BANK","GLOBAL",2)
~ GOTO 11
  IF ~  GlobalGT("BD_ZELMA_PICKPOCKETED","GLOBAL",0)
Global("BD_TEERA_DEPOSITED","GLOBAL",0)
~ THEN REPLY #59933 /* ~Я пытался, но по пути к ростовщику меня обокрали. Извини.~ */ DO ~SetGlobal("BD_TO_THE_BANK","GLOBAL",3)
~ GOTO 12
  IF ~~ THEN REPLY #59935 /* ~Я сделаю это в ближайшее время.~ */ GOTO 14
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #59936 /* ~Я знала, что могу рассчитывать на тебя. Мне всё равно, какие там ходят слухи - ты хороший <PRO_RACE>, и я скажу это всем, кто осмелится утверждать обратное.~ */
  IF ~~ THEN REPLY #59937 /* ~Я ценю это, Тира. Спасибо.~ */ GOTO 14
  IF ~~ THEN REPLY #59938 /* ~Что? Какие слухи?~ */ GOTO 9
  IF ~  Global("BD_TEERA_REWARD","LOCALS",1)
~ THEN REPLY #59939 /* ~Как только я получу оплату, о которой мы договаривались, ты можешь говорить всё, что угодно.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.1 11.1
  SAY #59940 /* ~Да просто разговоры. Ты же знаешь, какие люди. Некоторые говорят, что ты был в союзе с Саревоком до того, как убил его, другие говорят... ну, всякую ерунду, если честно. Прямо рекорд обсуждаемости.~ */
  IF ~~ THEN REPLY #59941 /* ~Спасибо тебе, Тира.~ */ GOTO 14
  IF ~  Global("BD_TEERA_REWARD","LOCALS",1)
~ THEN REPLY #59942 /* ~Как только я получу оплату, о которой мы договаривались, ты можешь говорить всё, что угодно.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.2 9.1 11.2
  SAY #59943 /* ~Конечно. 5 золотых, как мне кажется? На вот.~ */
  IF ~~ THEN DO ~GiveGoldForce(5)
~ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 7.1
  SAY #59944 /* ~Это ужасно! Я боялась, что может случиться что-то плохое. Что касается того, что ты покрыл убыток - только настоящий герой мог сделать такой поступок. Мне всё равно, какие там ходят слухи - ты хороший <PRO_RACE>, и я скажу это всем, кто осмелится утверждать обратное.~ */
  IF ~~ THEN REPLY #59945 /* ~Спасибо, Тира. Я ценю это.~ */ GOTO 14
  IF ~~ THEN REPLY #59946 /* ~Что за слухи?~ */ GOTO 9
  IF ~  Global("BD_TEERA_REWARD","LOCALS",1)
~ THEN REPLY #59947 /* ~Когда мне заплатишь, ты можешь говорить всё, что угодно.~ */ GOTO 10
END

IF ~~ THEN BEGIN 12 // from: 7.2
  SAY #59948 /* ~Ах, боги, нет... Моя тяжелая работа была напрасной. Я доверяла тебе!~ */
  IF ~~ THEN REPLY #59949 /* ~Вина моя, и только моя. Мне очень жаль, Тира.~ */ GOTO 13
  IF ~~ THEN REPLY #59950 /* ~Я сделал всё, что мог. Но я же не виноват, что меня обокрали!~ */ GOTO 13
  IF ~~ THEN REPLY #59951 /* ~Если бы ты понесла деньги сама, результат был бы тем же. Нет смысла меня обвинять.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #59952 /* ~Что мне теперь делать? Сейчас только боги помогут мне - больше никто не поможет. Ты подвёл меня, «герой». И я расскажу всем об этом.~ */
  IF ~~ THEN DO ~AddJournalEntry(61675,QUEST_DONE)
AddexperienceParty(100)
DisplayStringHead("bdquila",59957)
DisplayStringHead("teera_ot_1",59955)
DisplayStringHead("teera_ot_2",59956)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 7.3 8.0 9.0 10.0 11.0
  SAY #59953 /* ~Спасибо, герой.~ */
  IF ~~ THEN EXIT
  IF ~  Global("BD_TO_THE_BANK","GLOBAL",2)
~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #59954 /* ~Лучше мне теперь вернуться домой. Желаю тебе приятно отдохнуть во Вратах Балдура!~ */
  IF ~~ THEN DO ~AddJournalEntry(61674,QUEST_DONE)
AddexperienceParty(250)
EscapeArea()
~ EXIT
END
