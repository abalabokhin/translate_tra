// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDUGRAF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDUGRAF~

IF ~  Global("bd_mdd409za","bd2000",1)
Global("bd_jegg_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #68943 /* ~Освободители забрали припасы Бриджфорта и отступили, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #68944 /* ~Наш путь к замку Драконьего Копья теперь свободен, да?~ */ DO ~SetGlobal("bd_mdd409za","bd2000",2)
~ GOTO 2
  IF ~~ THEN REPLY #68945 /* ~Отступающая армия - мой любимый вид армии.~ */ DO ~SetGlobal("bd_mdd409za","bd2000",2)
~ GOTO 2
  IF ~~ THEN REPLY #68946 /* ~Бриджфорт не имеет значения. Скажи мне, что происходит с Мостом Боарескира.~ */ DO ~SetGlobal("bd_mdd409za","bd2000",2)
~ GOTO 2
END

IF ~  Global("bd_mdd409za","bd2000",1)
Global("bd_jegg_plot","global",1)
~ THEN BEGIN 1 // from:
  SAY #70582 /* ~Освободители ушли из Бриджфорта, <PRO_SIRMAAM>. Не были счастливы, судя по их внешнему виду. Я собираю припасы форта, а это не совсем тот приз, на который они надеялись.~ */
  IF ~~ THEN REPLY #68944 /* ~Наш путь к замку Драконьего Копья теперь свободен, да?~ */ DO ~SetGlobal("bd_mdd409za","bd2000",2)
~ GOTO 2
  IF ~~ THEN REPLY #68945 /* ~Отступающая армия - мой любимый вид армии.~ */ DO ~SetGlobal("bd_mdd409za","bd2000",2)
~ GOTO 2
  IF ~~ THEN REPLY #68946 /* ~Бриджфорт не имеет значения. Скажи мне, что происходит с Мостом Боарескира.~ */ DO ~SetGlobal("bd_mdd409za","bd2000",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2 1.0 1.1 1.2
  SAY #68947 /* ~Освободительный поход всё ещё удерживает мост, и мы не можем пересечь Извилистую Реку из-за этого. Если их цель не дать нам пройти в Драконье Копьё, с их стороны будет глупо рассчитывать на то, что мы пройдём без боя. Взгляните сами и скажите мне, что я не прав.~ */
  IF ~~ THEN DO ~AddJournalEntry(68949,QUEST)
~ EXIT
END

IF ~  Global("bd_mdd409za","bd2000",2)
~ THEN BEGIN 3 // from:
  SAY #68948 /* ~На этой стороне моста ещё осталось множество освободителей. Не знаю, чем они занимаются, но я сомневаюсь, что они пропустят нас без боя. Тебе лучше взглянуть.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #42524 /* ~Это точно хорошая идея?..~ */
  IF ~~ THEN EXTERN ~BDDORN~ 22
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 3
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 5 // from:
  SAY #42543 /* ~Следующая остановка — Драконье Копье.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 6 // from:
  SAY #42544 /* ~Мы заставили Каэлар пуститься в бега.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 7 // from:
  SAY #42545 /* ~Сияющая Леди теперь светит менее ярко.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 8 // from:
  SAY #42546 /* ~Освобождение Бриджфорта — отменная работа. Готов<PRO_HIMHER> ли ты к Драконьему Копью?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 9 // from:
  SAY #42547 /* ~Без сна до Драконьего Копья! Да!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 10 // from:
  SAY #42548 /* ~Выпьешь чего-нибудь, спасите<PRO_SONDAUGHTER>? Ты это заслужил<PRO_HIMHER>.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 11 // from:
  SAY #42549 /* ~Победа за Пламенным Кулаком! Смерть крестовому походу!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 12 // from:
  SAY #42550 /* ~Каэлар попробовала кулак Пламенного Кулака. Не в последний раз.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 13 // from:
  SAY #42551 /* ~Каэлар будет проклинать тот день, когда пересекла Врата Балдура.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
OR(2)
!GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",0)
RandomNum(5,1)
~ THEN BEGIN 14 // from:
  SAY #62907 /* ~Я порвал свою счастливую тетиву. Для меня все кончено. Мне конец.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
OR(2)
!GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",0)
RandomNum(5,2)
~ THEN BEGIN 15 // from:
  SAY #62910 /* ~Говорят, именно на мосту Боярескира Кирик поразил Повелителя Убийств. С тех пор вода ниже по течению отравлена.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
OR(2)
!GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",0)
RandomNum(5,3)
~ THEN BEGIN 16 // from:
  SAY #62913 /* ~После железного кризиса я всегда ношу запасной меч, на случай если первый сломается. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
OR(2)
!GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",0)
RandomNum(5,4)
~ THEN BEGIN 17 // from:
  SAY #62915 /* ~Приятного вам дня, и будь проклят Освободительный поход!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
OR(2)
!GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",0)
RandomNum(5,5)
~ THEN BEGIN 18 // from:
  SAY #62916 /* ~У меня есть чем заняться и без болтовни с тобой.~ */
  IF ~~ THEN EXIT
END
