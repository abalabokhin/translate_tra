// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWILHEL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWILHEL~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #35958 /* ~Ты! Эй, ты там! Ты выглядишь при деньгах! Обязательно попробуй чудесный сок из репы от Вильгельмины!~ [BD35958] */
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #35960 /* ~Э-э-э... Чудесный... сок из репы? Звучит неплохо.~ */ EXTERN ~BDNEERAJ~ 1
  IF ~  !IsValidForPartyDialogue("neera")
~ THEN REPLY #35960 /* ~Э-э-э... Чудесный... сок из репы? Звучит неплохо.~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #35961 /* ~Внешность бывает обманчива. Что бы ты не продавала, мне это не нужно.~ */ EXTERN ~BDNEERAJ~ 2
  IF ~  !IsValidForPartyDialogue("neera")
~ THEN REPLY #35961 /* ~Внешность бывает обманчива. Что бы ты не продавала, мне это не нужно.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #35962 /* ~Стража, уведите эту сумасшедшую.~ */ EXTERN ~BDNEERAJ~ 2
  IF ~  !IsValidForPartyDialogue("neera")
~ THEN REPLY #35962 /* ~Стража, уведите эту сумасшедшую.~ */ EXTERN ~BDWILCH~ 0
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #35970 /* ~Да! Один глоток моего сока и ты отрастишь недостающие конечности, получишь благословение как минимум трех богов и установишь контакт с мертвыми!~ */
  IF ~~ THEN GOTO 2
  IF ~  IsValidForPartyDialogue("neera")
~ THEN EXTERN ~BDNEERAJ~ 4
END

IF ~~ THEN BEGIN 2 // from: 0.3 1.0
  SAY #35979 /* ~Я дам тебе попробовать! Тогда ты убедишься в чудодейственной силе репового сока!~ */
  IF ~~ THEN REPLY #35980 /* ~Здорово. Давай я попробую.~ */ GOTO 9
  IF ~~ THEN REPLY #35981 /* ~Я возьму образец, но не стану его пить.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #35982 /* ~Нет, спасибо. Если от твоего сока я стану наподобие тебя, то, пожалуй, воздержусь.~ */ EXTERN ~BDNEERAJ~ 4
  IF ~  !IsValidForPartyDialogue("neera")
~ THEN REPLY #35982 /* ~Нет, спасибо. Если от твоего сока я стану наподобие тебя, то, пожалуй, воздержусь.~ */ EXTERN ~BDWILCH~ 0
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #35983 /* ~Так тебе и не обязательно его пить! Нанеси сок на ноющие и кровоточащие части тела, как мазь! Полируй им сталь, серебро и любые металлы! Ну, или брызни в глаза ненавистному врагу!~ */
  IF ~~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("neera")
~ THEN EXTERN ~BDNEERAJ~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #35985 /* ~Да я клянусь тебе, это... Что?~ */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #35987 /* ~Ох. ОХ. Конечно! Сию минуту! Глиттерголд благослови вас, леди!~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #35992 /* ~Но подожди! Это еще не всё!~ */
  IF ~~ THEN REPLY #35993 /* ~Не всё? Неужели осталось еще что-то?~ */ GOTO 7
  IF ~~ THEN REPLY #35994 /* ~О боги. Остановите ее.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #35995 /* ~Легенды гласят, что употреблявшие реповый сок развили регенеративные свойства и, даже, научились говорить с мертвыми!~ */
  IF ~~ THEN REPLY #35996 /* ~Что я за искате<PRO_SONDAUGHTER> приключений, если не буду следовать древним, легендарным заветам. Один реповый сок, пожалуйста.~ */ GOTO 9
  IF ~~ THEN REPLY #35997 /* ~Если я куплю его, ты замолчишь?~ */ GOTO 9
  IF ~~ THEN REPLY #35998 /* ~Ради любви к богу, которому ты поклоняешься, прекрати!~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.2
  SAY #35999 /* ~Боги, говоришь? Реповый сок поможет и здесь! Употребление этого напитка удваивает... нет, утраивает шансы божественного вмешательства в твою жизнь.~ */
  IF ~  OR(2)
CheckStatGT(Player1,12,INT)
CheckStatGT(Player1,12,WIS)
~ THEN REPLY #36000 /* ~Ты же на самом деле не веришь в этот бред? Хватит тратить наше время — втирай свою чушь кому-нибудь другому.~ */ EXTERN ~BDWILCH~ 0
  IF ~~ THEN REPLY #35988 /* ~Вообще-то звучит многообещающе.~ */ GOTO 9
  IF ~~ THEN REPLY #35989 /* ~Довольно! Я больше не собираюсь слушать эту ересь.~ */ EXTERN ~BDWILCH~ 0
END

IF ~~ THEN BEGIN 9 // from: 2.0 5.0 7.0 7.1 8.1
  SAY #36001 /* ~Ха! Видите? Я же говорила вам. Покупате<PRO_SONDAUGHTER>! Теперь я на плаву!~ */
  IF ~  !IsValidForPartyDialogue("neera")
OR(2)
!Global("bd_neera_has_juice","global",0)
GlobalLT("bd_neera_plot","global",5)
~ THEN REPLY #36002 /* ~Немного репового сока еще никому не повредило. Пустите ее в лагерь, пусть торгует.~ */ DO ~GiveItem("bdjuice",LastTalkedToBy)
~ EXTERN ~BDWILCH~ 1
  IF ~  !IsValidForPartyDialogue("neera")
Global("bd_neera_has_juice","global",0)
!GlobalLT("bd_neera_plot","global",5)
~ THEN REPLY #36002 /* ~Немного репового сока еще никому не повредило. Пустите ее в лагерь, пусть торгует.~ */ DO ~GiveItem("bdjuice",LastTalkedToBy)
AddJournalEntry(59561,QUEST)
~ EXTERN ~BDWILCH~ 1
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #36002 /* ~Немного репового сока еще никому не повредило. Пустите ее в лагерь, пусть торгует.~ */ DO ~GiveItem("bdjuice","neera")
AddJournalEntry(59560,QUEST)
~ EXTERN ~BDWILCH~ 1
  IF ~  !IsValidForPartyDialogue("neera")
OR(2)
!Global("bd_neera_has_juice","global",0)
GlobalLT("bd_neera_plot","global",5)
~ THEN REPLY #36003 /* ~Нет. У нас здесь серьезные дела. Проходи мимо.~ */ DO ~GiveItem("bdjuice",LastTalkedToBy)
~ EXTERN ~BDWILCH~ 0
  IF ~  !IsValidForPartyDialogue("neera")
Global("bd_neera_has_juice","global",0)
!GlobalLT("bd_neera_plot","global",5)
~ THEN REPLY #36003 /* ~Нет. У нас здесь серьезные дела. Проходи мимо.~ */ DO ~GiveItem("bdjuice",LastTalkedToBy)
AddJournalEntry(59561,QUEST)
~ EXTERN ~BDWILCH~ 0
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #36003 /* ~Нет. У нас здесь серьезные дела. Проходи мимо.~ */ DO ~GiveItem("bdjuice","neera")
AddJournalEntry(59560,QUEST)
~ EXTERN ~BDWILCH~ 0
END

IF ~~ THEN BEGIN 10 // from:
  SAY #36005 /* ~Ну ничего, вы еще обо мне услышите! Я еще вернусь! НИКТО НЕ ПОСМЕЕТ УНИЖАТЬ РЕПУ!~ */
  IF ~~ THEN DO ~EscapeAreaObject("npc_exit")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #36007 /* ~Вот, пожалуйста. Один реповый сок! Не забудь рассказать друзьям!~ [BD36007] */
  IF ~~ THEN DO ~EscapeAreaObject("crusaderbase")
~ EXIT
END
