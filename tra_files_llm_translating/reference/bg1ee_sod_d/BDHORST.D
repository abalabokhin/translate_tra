// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHORST.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHORST~

IF ~  NumTimesTalkedTo(0)
NextTriggerObject("bdstalia")
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #70058 /* ~Эй вы! Вы выглядите достаточно проницательным, мм ... Как это слово... А! Искатель приключений! Это то, что я искал. Я Хорст, <PRO_SIRMAAM>, а это моя жена, Сталия. Могу ли я вас заинтересовать какими-нибудь безделушками? Возможно, вам будет по душе кукла? Или кольцо?~ */
  IF ~~ THEN REPLY #70059 /* ~Возможно. Покажите мне, что у вас есть.~ */ DO ~SetGlobal("BD_SHOP_OT","BD7300",1)
StartStore("bdhorst",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #70060 /* ~Значит, вы торговцы?~ */ EXTERN ~BDSTALIA~ 1
  IF ~~ THEN REPLY #70061 /* ~Нет, спасибо. Доброго дня.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.1
  SAY #70066 /* ~Мы доведенные до отчаяния люди, <PRO_SIRMAAM>. Простите, что побеспокоили вас.~ */
  IF ~~ THEN DO ~ActionOverride("bdstalia",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  OR(2)
NumTimesTalkedToGT(0)
NextTriggerObject("bdstalia")
NumTimesTalkedToGT(0)
~ THEN BEGIN 2 // from:
  SAY #70068 /* ~А, это снова вы. Хотите что-нибудь купить?~ */
  IF ~~ THEN REPLY #70069 /* ~Возможно. Покажите мне свой товар.~ */ DO ~SetGlobal("BD_SHOP_OT","BD7300",1)
StartStore("bdhorst",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #70070 /* ~Ничего от вас.~ */ GOTO 1
END
