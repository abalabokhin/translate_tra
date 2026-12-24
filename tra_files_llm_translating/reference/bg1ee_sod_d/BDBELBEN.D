// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBELBEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBELBEN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #37784 /* ~Что это значит? Я не запрашивал еще запасов, а ты не один из черных капюшонов Хефернаана. Объяснись.~ [BD37784] */
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #37785 /* ~Мне дозволено быть тут. Смотри, у меня есть печать Каэлар.~ */ GOTO 1
  IF ~  Global("bd_pc_heard_of_belben","global",1)
~ THEN REPLY #37786 /* ~Я ищу Белбена?..~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37787 /* ~Мне кажется, я не смогу дать тебе удовлетворительных объяснений.~ */ EXTERN ~BDSAFANJ~ 94
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37787 /* ~Мне кажется, я не смогу дать тебе удовлетворительных объяснений.~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #37788 /* ~Я не собираюсь отвечать тебе, глупец.~ */ EXTERN ~BDDORNJ~ 48
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #37788 /* ~Я не собираюсь отвечать тебе, глупец.~ */ GOTO 13
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #37789 /* ~У нас у всех есть печать, дубина! Что ты ДЕЛАЕШЬ тут наверху?~ [BD37789] */
  IF ~~ THEN REPLY #61098 /* ~Я <CHARNAME>, герой Врат Балдура. Я пришёл, чтобы наказать Каэлар за её преступления.~ */ GOTO 16
  IF ~  NumInPartyAlive(1)
~ THEN REPLY #37790 /* ~Я хочу обсудить вопрос чрезвычайной важности с Сияющей Леди.~ */ GOTO 17
  IF ~  NumInPartyAliveGT(1)
~ THEN REPLY #37790 /* ~Я хочу обсудить вопрос чрезвычайной важности с Сияющей Леди.~ */ GOTO 18
  IF ~  Global("bd_pc_heard_of_belben","global",1)
~ THEN REPLY #37791 /* ~Я ищу женщину по имени Белбен.~ */ GOTO 9
  IF ~~ THEN REPLY #37792 /* ~В данный момент пытаюсь убить тебя.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.4 10.3 14.1
  SAY #37793 /* ~Убить МЕНЯ? Я тебе покажу... Постой. Ты не один из нас...~ [BD37793] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 8.0 9.3 11.0
  SAY #37794 /* ~АХ-Х-Х-Х! Хватайте <PRO_HISHER>, хватайте!~ [BD37794] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #37795 /* ~Это я.~ [BD37795] */
  IF ~  Global("bd_pc_heard_of_belben","global",1)
Global("bd_belben_abuses_ogres","global",1)
~ THEN REPLY #37796 /* ~Тебе не стоило злоупотреблять этими ограми, Белбен.~ */ GOTO 5
  IF ~~ THEN REPLY #37797 /* ~Мне казалось, это ты попросил огров внизу разрешить мне подняться сюда наверх.~ */ GOTO 7
  IF ~~ THEN REPLY #37798 /* ~Через несколько секунд здесь от тебя останутся кусочки.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 4.0 10.1
  SAY #37799 /* ~Злоупотреблять? Я тебе покажу, что такое злоупотребление! Хватайте <PRO_HISHER>!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 13.0 15.0
  SAY #37800 /* ~Хватайте <PRO_HISHER>!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1 10.2
  SAY #37801 /* ~Тебе НЕЛЬЗЯ здесь находится, тупица. Почему, я должен... Постой. Ты не один из нас.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 8 // from: 4.2
  SAY #37802 /* ~Кусочки? Что это значит? П-подожди, ты кто?..~ [BD37802] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 9 // from: 1.3
  SAY #37803 /* ~По-твоему я похож на женщину?~ [BD37803] */
  IF ~~ THEN REPLY #37804 /* ~Простите меня, сэр.~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37805 /* ~Тебе не понравится мой ответ...~ */ EXTERN ~BDSAFANJ~ 95
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37805 /* ~Тебе не понравится мой ответ...~ */ GOTO 12
  IF ~~ THEN REPLY #37806 /* ~Нет. Ты выглядишь, как мужчина. Мертвый мужчина.~ */ GOTO 3
END

IF ~~ THEN BEGIN 10 // from: 9.0 12.0
  SAY #37808 /* ~Кто ты? Что ты делаешь тут наверху?~ */
  IF ~  Global("bd_pc_heard_of_belben","global",1)
Global("bd_belben_abuses_ogres","global",1)
IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #37809 /* ~Тебе не стоило злоупотреблять этими ограми, Белбен.~ */ EXTERN ~BDMKHIIJ~ 102
  IF ~  Global("bd_pc_heard_of_belben","global",1)
Global("bd_belben_abuses_ogres","global",1)
!IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #37809 /* ~Тебе не стоило злоупотреблять этими ограми, Белбен.~ */ GOTO 5
  IF ~~ THEN REPLY #37810 /* ~Мне казалось, это ты попросил огров внизу разрешить мне подняться сюда наверх.~ */ GOTO 7
  IF ~~ THEN REPLY #37811 /* ~Прости, но я здесь, чтобы убить тебя. Я это не упомянул<PRO_HIMHER>?~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #37812 /* ~Ты не проживешь достаточно долго, чтобы узнать это, тупица.~ */ EXTERN ~BDDORNJ~ 48
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #37812 /* ~Ты не проживешь достаточно долго, чтобы узнать это, тупица.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.5 14.2
  SAY #37813 /* ~Не проживу достаточно долго... Кто ТЫ? Что это знач... Ох. ОХ.~ [BD37813] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #37814 /* ~Ты обнаглевшая балда! Я сдеру кожу с твоих костей, вот увидишь!~ [BD37814] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 0.5
  SAY #37816 /* ~Глупец? Ты назвал меня глупцом? Как ты смеешь... Постой. Кто ты?..~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 14 // from: 0.3
  SAY #37818 /* ~Отвечай на мой вопрос! Кто тебя сюда пропустил? Что ты тут делаешь?~ */
  IF ~~ THEN REPLY #37819 /* ~Огры пропустили меня. Пожалуйста, не злись на них.~ */ GOTO 15
  IF ~~ THEN REPLY #37820 /* ~Прости, но я здесь, чтобы убить тебя. Я это не упомянул<PRO_HIMHER>?~ */ GOTO 2
  IF ~~ THEN REPLY #37821 /* ~Ты не проживешь достаточно долго, чтобы узнать это, тупица.~ */ GOTO 11
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #37822 /* ~Вот же идиоты! Я сдеру с них их вшивые шкуры! Но это не прояснит мне, что ты делаешь тут наверху... Постой. Ты ведь не из наших...~ [BD37822] */
  IF ~~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 102
END

IF ~~ THEN BEGIN 16 // from: 1.0 7.0
  SAY #37824 /* ~Замок атаковали! Хватайте их!~ [BD37824] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
Enemy()
Shout(ASSIST)
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 48
END

IF ~~ THEN BEGIN 17 // from: 1.1
  SAY #37825 /* ~Чрезвычайной важности, говоришь? Мы это выясним. Хватайте <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
Enemy()
Shout(ASSIST)
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 48
END

IF ~~ THEN BEGIN 18 // from: 1.2
  SAY #37826 /* ~Чрезвычайной важности, говоришь? Мы это выясним. Хватайте их!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
Enemy()
Shout(ASSIST)
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 48
END
