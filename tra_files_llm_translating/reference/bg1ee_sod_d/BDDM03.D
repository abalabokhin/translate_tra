// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDM03.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDM03~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50225 /* ~Твои планы слишком велики, Керриун. Их не возможно выполнить.~ [BD50225] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd350a_banter","bd5300",2)
SetGlobal("bd_sdd350_discovered_cabal","global",1)
~ EXTERN ~BDKHERR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50227 /* ~Я не соглашусь с этим. Хефернаан будет в ярости.~ [BD50227] */
  IF ~~ THEN EXTERN ~BDKHERR~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #50229 /* ~Да моя госпожа.~ [BD50229] */
  IF ~~ THEN DO ~AddJournalEntry(50224,QUEST)
~ EXIT
END
