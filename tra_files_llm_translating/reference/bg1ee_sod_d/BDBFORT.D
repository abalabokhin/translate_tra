// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBFORT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBFORT~

IF ~~ THEN BEGIN 0 // from:
  SAY #46545 /* ~Джегг? Это ты?~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 23
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46547 /* ~Что ты делаешь?~ */
  IF ~~ THEN REPLY #46548 /* ~Чтобы она ни делала, все кончено.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
  IF ~~ THEN REPLY #46549 /* ~Тратить зелье невидимости, вот что она делала.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
  IF ~~ THEN REPLY #46550 /* ~Ничего. Ничего она не делает.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
END

IF ~  GlobalLT("bd_bridgefort_plot","global",5)
Detect("KHALID")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN BEGIN 2 // from:
  SAY #36837 /* ~Кхалид! У нас гости.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",5)
~ EXTERN ~BDKHALID~ 27
END

IF ~  GlobalLT("bd_bridgefort_plot","global",5)
Detect("KHALID")
IsValidForPartyDialogue("JAHEIRA")
~ THEN BEGIN 3 // from:
  SAY #36847 /* ~Кхалид! У нас гости.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",5)
SetGlobal("bd_mdd206","global",2)
~ EXTERN ~BDKHALID~ 28
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 4 // from:
  SAY #42534 /* ~Хуззах!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 5 // from:
  SAY #42535 /* ~Да здравствует спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 6 // from:
  SAY #42536 /* ~Спасите<PRO_SONDAUGHTER>! Спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 7 // from:
  SAY #42537 /* ~Спасибо тебе за всё, что ты сделал<PRO_HIMHER> для нас.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 8 // from:
  SAY #42538 /* ~Отныне ты — спасите<PRO_SONDAUGHTER> Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 9 // from:
  SAY #42539 /* ~Бриджфорт всё еще стоит! Крестовый поход будет разбит!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 10 // from:
  SAY #42540 /* ~Смерть Каэлар и ее прихвостням!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 11 // from:
  SAY #42541 /* ~Это был трудный бой, хорошо сражались.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 12 // from:
  SAY #42542 /* ~Отличная работа с крестовым походом. Они не даром зовут тебя «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END
