// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWILHM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWILHM~

IF ~  False()
GlobalLT("bd_plot","global",145)
~ THEN BEGIN 0 // from:
  SAY #60184 /* ~Стоять! Этот мост принадлежит Каэлар Аргент. Кто вы такие, что ищете здесь переправы?~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDIVANN~ 0
  IF ~  IsValidForPartyDialogue("MKhiin")
~ THEN DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDMKHIIJ~ 0
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDSAFANJ~ 37
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDEDWINJ~ 3
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDDYNAHJ~ 49
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDCORWIJ~ 27
END

IF ~~ THEN BEGIN 1 // from:
  SAY #60185 /* ~Подожди минутку. Ты...? Ты...!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #60187 /* ~Здесь <CHARNAME>! Он здесь... Лучшим воинам не удалось перейти на тот берег, они не смогли! Все назад, возвращайтесь на ту сторону реки, назад, назад!~ */
  IF ~~ THEN EXIT
END
