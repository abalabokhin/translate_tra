// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHENSLE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHENSLE~

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67274 /* ~Сжечь Освободительный поход! Утопить их в нашей тайной мощи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #38095 /* ~Регис Пирреа!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",420)
AddJournalEntry(59801,QUEST)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #64958 /* ~Силовая стена не дрогнет, независимо от того, что мы на неё нашлём. Красный Волшебник, поддерживающий заклинание - мастер своего дела, вот что я могу сказать.~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 41
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN EXTERN ~BDEDWINJ~ 78
END

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 3 // from:
  SAY #66685 /* ~Обстоятельства обернулись против Освободительного похода. Наша победа гарантирована.~ */
  IF ~~ THEN EXIT
END
