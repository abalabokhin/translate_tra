// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMONTAJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMONTAJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57708 /* ~Давай уйдем. Женщина и эти дураки из Пламенного Кулака могут остаться здесь, где мило и безопасно, и пусть их подопечные разбираются с большой, злой Корлаз.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Eldoth")
~ THEN EXTERN ~BDELDOTJ~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57759 /* ~Она беззащитна без своего посоха. Мы убьём её сейчас, верно?~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 10
  IF ~  IsValidForPartyDialogue("Ajantis")
~ THEN EXTERN ~BDAJANTJ~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57761 /* ~Сейчас нам от неё угрозы больше, чем будь она была мёртвой...~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 10
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46147 /* ~Корлаз больше не является ни для кого угрозой. Ты сделал правильный шаг, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BDAJANTJ~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #57792 /* ~Ты вообще её едва ранил. Позволь мне насадить её на меч и покончить с этим.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 20
END
