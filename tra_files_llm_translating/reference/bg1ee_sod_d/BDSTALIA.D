// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSTALIA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSTALIA~

IF ~  NumTimesTalkedTo(0)
NextTriggerObject("bdhorst")
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #70110 /* ~Хой! Вы похожи на того, кто хочет торговать. Что Вы говорите?~ */
  IF ~~ THEN REPLY #70111 /* ~Я говорю, покажите мне что у вас есть.~ */ DO ~SetGlobal("BD_SHOP_OT","BD7300",1)
StartStore("bdhorst",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #70112 /* ~Вы похоже самый угрюмый торговец, которого я когда-либо видел.~ */ GOTO 1
  IF ~~ THEN REPLY #70113 /* ~Спасибо, но нет. Прощайте.~ */ EXTERN ~BDHORST~ 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #70062 /* ~У нас нет выбора. Вот что сотворил с нами Освободительный поход - бездомные, голодные и доведенные до отчаяния. Пожалуйста, <PRO_SIRMAAM>, купите хоть что-нибудь.~ */
  IF ~~ THEN REPLY #70063 /* ~Конечно. Покажи мне, что у тебя есть.~ */ DO ~SetGlobal("BD_SHOP_OT","BD7300",1)
StartStore("bdhorst",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #70064 /* ~Я сделал, что мог. Простите меня, я должен идти.~ */ EXTERN ~BDHORST~ 1
  IF ~~ THEN REPLY #70065 /* ~У вас нет ничего интересного для меня.~ */ EXTERN ~BDHORST~ 1
END

IF ~  OR(2)
NumTimesTalkedToGT(0)
NextTriggerObject("bdhorst")
NumTimesTalkedToGT(0)
~ THEN BEGIN 2 // from:
  SAY #70068 /* ~А, это снова вы. Хотите что-нибудь купить?~ */
  IF ~~ THEN REPLY #70069 /* ~Возможно. Покажите мне свой товар.~ */ DO ~SetGlobal("BD_SHOP_OT","BD7300",1)
StartStore("bdhorst",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #70070 /* ~Ничего от вас.~ */ EXTERN ~BDHORST~ 1
END
