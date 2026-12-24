// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCHILD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCHILD~

IF ~  Global("bd_child_plot","bd0120",0)
Global("bd_child_trap_disarmed","bd0120",0)
Global("bd_child_trap_boom","bd0120",0)
~ THEN BEGIN 0 // from:
  SAY #46024 /* ~Не причиняйте мне боль! Пожалуйста, не обижайте меня больше!~ */
  IF ~~ THEN REPLY #46025 /* ~Я не обижу тебя, дитя. Как тебя зовут?~ */ DO ~SetGlobal("bd_child_plot","bd0120",1)
~ GOTO 1
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46026 /* ~Кто обижает тебя?~ */ DO ~SetGlobal("bd_child_plot","bd0120",1)
~ EXTERN ~BDDYNAHJ~ 5
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46026 /* ~Кто обижает тебя?~ */ DO ~SetGlobal("bd_child_plot","bd0120",1)
~ GOTO 7
  IF ~~ THEN REPLY #46027 /* ~Беги, дитя. Я не буду тратить время на таких, как ты.~ */ DO ~SetGlobal("bd_child_plot","bd0120",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #46028 /* ~Меня зовут Эффи.~ */
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #46029 /* ~Я <CHARNAME>. Я здесь, чтобы вытащить тебя отсюда.~ */ EXTERN ~BDEDWINJ~ 0
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #46029 /* ~Я <CHARNAME>. Я здесь, чтобы вытащить тебя отсюда.~ */ GOTO 2
  IF ~~ THEN REPLY #46031 /* ~Как ты здесь оказалась, дитя?~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #46032 /* ~Я ищу женщину по имени Корлаз. Ты знаешь её?~ */ EXTERN ~BDKHALIJ~ 7
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #46032 /* ~Я ищу женщину по имени Корлаз. Ты знаешь её?~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #46033 /* ~О спасибо, спасибо тебе!~ */
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #46034 /* ~Как ты сюда попала?~ */ EXTERN ~BDRASAAJ~ 1
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #46034 /* ~Как ты сюда попала?~ */ GOTO 3
  IF ~~ THEN REPLY #46035 /* ~Ты видела комнату, из которой я пришёл? Иди в неё, и дальше, пока не встретишь солдат Пламенного Кулака. С ними ты будешь в безопасности.~ */ GOTO 4
  IF ~~ THEN REPLY #46036 /* ~Тихо ты, болтливая дурочка! Уберись с глаз моих, пока я не передумал и не прибил тебя.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.1
  SAY #46037 /* ~Пришли хобгоблины-работорговцы в наш дом - они зарезали моих маму и папу на моих глазах. Я попыталась сбежать, но они сбили меня с ног, как стая волков раненого кролика. Я не смогла сбежать. Они... Они продали меня. Я с тех пор здесь.~ */
  IF ~~ THEN REPLY #46038 /* ~Я хочу чтобы ты сейчас же покинула это место. Иди через эту дверь и продолжай идти до тех пор, пока не найдешь группу наемников Пламенного Кулака. Они позаботятся о тебе.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #55679 /* ~Это... очень образно. Я думаю, что СЛИШКОМ образно от ребёнка твоих лет.~ */ GOTO 6
  IF ~~ THEN REPLY #46039 /* ~Сколько тебе лет, дитя?~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46040 /* ~Ты знаешь имена тех, кто держал тебя в плену? Одна из них Корлаз?~ */ EXTERN ~BDJAHEIJ~ 7
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46040 /* ~Ты знаешь имена тех, кто держал тебя в плену? Одна из них Корлаз?~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.2 2.3 3.0 5.0 5.2 7.0
  SAY #46041 /* ~Благодарю тебя, <PRO_SIRMAAM>! Спасибо тебе!~ */
  IF ~~ THEN DO ~SetGlobal("bd_child_plot","bd0120",5)
SetGlobal("bd_sent_effy_to_ff","bd0120",1)
AddJournalEntry(56383,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #46042 /* ~Мне пять лет, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #46043 /* ~Иди через ту комнату, откуда я пришёл, и двигайся дальше, пока не увидишь солдат из Пламенного Кулака. Они не дадут тебя в обиду.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,9,INT)
~ THEN REPLY #46044 /* ~Ты складно говоришь для ребёнка своих лет. Даже слишком складно.~ */ GOTO 6
  IF ~~ THEN REPLY #46045 /* ~Если ты хочешь дожить до шести, покинь это место сейчас же.~ */ GOTO 4
  IF ~~ THEN REPLY #46046 /* ~Я ищу женщину по имени Корлаз. Ты её знаешь?~ */ GOTO 7
END

IF ~  Global("bd_child_trap_disarmed","bd0120",1)
GlobalLT("bd_child_plot","bd0120",3)
~ THEN BEGIN 6 // from: 3.1 5.1 7.2 9.1 9.2 10.0 10.1 10.2
  SAY #46047 /* ~Ты умный «герой». Но умные умирают так же легко, как и глупые!~ */
  IF ~~ THEN DO ~SetGlobal("bd_child_plot","bd0120",3)
ChangeAnimation("bddoppgr")
AddJournalEntry(56384,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2 1.4 3.4 5.3
  SAY #46048 /* ~Корлаз! Эта сволочь держала меня здесь больше недели, мучая меня ради собственного извращённого удовольствия. Она здесь. Она в саркофаге.~ */
  IF ~~ THEN REPLY #46053 /* ~Не надолго. Беги отсюда, дитя. Тебе не нужно видеть, что случится дальше.~ */ GOTO 4
  IF ~~ THEN REPLY #55680 /* ~Она в саркофаге? Странное место, чтобы спрятаться, хотя я полагаю, что у неё был крайне ограничен выбор. Ладно. Открой саркофаг.~ */ GOTO 10
  IF ~  CheckStatGT(Player1,11,INT)
~ THEN REPLY #46054 /* ~У тебя детский голос, но твои слова - слова кого-то старше. Кто ты на самом деле?~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46055 /* ~Отойди. Я расправлюсь с ней.~ */ EXTERN ~BDSAFANJ~ 1
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46055 /* ~Отойди. Я расправлюсь с ней.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.4
  SAY #46057 /* ~Будь осторожен, <PRO_SIRMAAM>! Он опаснее, чем ты думаешь.~ */
  IF ~~ THEN DO ~AddJournalEntry(56383,QUEST)
~ EXIT
END

IF ~  Global("bd_child_plot","bd0120",1)
Global("bd_child_trap_disarmed","bd0120",0)
Global("bd_child_trap_boom","bd0120",0)
~ THEN BEGIN 9 // from:
  SAY #46069 /* ~Чего ты ждешь? Она прячется здесь! Открой и убей её!~ */
  IF ~  Global("bd_child_trap_detected","bd0120",0)
~ THEN REPLY #46070 /* ~Наберись терпения, дитя.~ */ GOTO 11
  IF ~  Global("bd_child_trap_detected","bd0120",1)
~ THEN REPLY #46071 /* ~Саркофаг не такой, какой кажется. Это ловушка.~ */ GOTO 6
  IF ~~ THEN REPLY #46072 /* ~Ты, кажется, очень хочешь, чтобы я открыл этот саркофаг.~ */ GOTO 6
  IF ~~ THEN REPLY #46073 /* ~Может, ты сама его откроешь?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 7.1 9.3
  SAY #46074 /* ~Что? Я не могу... Я же просто ребенок! ~ */
  IF ~  Global("bd_child_trap_detected","bd0120",1)
~ THEN REPLY #46075 /* ~Да, ребенок, который пытается заставить меня открыть саркофаг.~ */ GOTO 6
  IF ~~ THEN REPLY #46076 /* ~Ты не можешь? Или не хочешь?~ */ GOTO 6
  IF ~~ THEN REPLY #46077 /* ~Ты серьезно? Интересно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #46079 /* ~Извини. Я в порядке.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_child_trap_boom","bd0120",1)
GlobalLT("bd_child_plot","bd0120",3)
~ THEN BEGIN 12 // from:
  SAY #46080 /* ~Вот тут и умрёт герой Врат Балдура!~ */
  IF ~~ THEN DO ~SetGlobal("bd_child_plot","bd0120",3)
ChangeAnimation("bddoppgr")
AddJournalEntry(56384,QUEST_DONE)
~ EXIT
END
