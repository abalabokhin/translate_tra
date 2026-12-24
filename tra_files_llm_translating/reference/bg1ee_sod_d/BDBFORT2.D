// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBFORT2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBFORT2~

IF ~~ THEN BEGIN 0 // from: 1.0
  SAY #36909 /* ~Опустите мост! Бой окончен!~ */
  IF ~~ THEN DO ~AddJournalEntry(59766,QUEST)
ActionOverride("bdjegg",DestroySelf())
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #36923 /* ~Каков будет ваш приказ, <PRO_SIRMAAM>?~ */
  IF ~  Dead("bdjegg")
~ THEN REPLY #36924 /* ~Скажи всем, чтобы готовились уходить.~ */ DO ~ActionOverride("cutspy",DestroySelf())
~ GOTO 0
  IF ~  !Dead("bdjegg")
~ THEN REPLY #36924 /* ~Скажи всем, чтобы готовились уходить.~ */ DO ~ActionOverride("cutspy",DestroySelf())
~ EXTERN ~BDJEGG~ 0
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #36925 /* ~Баргест всерьез рассчитывает, что мы готовы сдаться и уйти. Иначе он будет это выяснять. Ну что ж, отлично, мы покидаем форт. Но не для того, чтобы сдаться на милость освободителей. Мы выйдем, чтобы дать им бой!~ */ DO ~ActionOverride("cutspy",DestroySelf())
AddJournalEntry(59767,QUEST)
~ EXTERN ~BDKHALIJ~ 30
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #36925 /* ~Баргест всерьез рассчитывает, что мы готовы сдаться и уйти. Иначе он будет это выяснять. Ну что ж, отлично, мы покидаем форт. Но не для того, чтобы сдаться на милость освободителей. Мы выйдем, чтобы дать им бой!~ */ DO ~ActionOverride("cutspy",DestroySelf())
AddJournalEntry(59767,QUEST)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #36926 /* ~Люди Бриджфорта! Приготовьтесь. Когда мост опустится, МЫ АТАКУЕМ!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",30)
ActionOverride("bdjegg",DestroySelf())
~ EXIT
END
