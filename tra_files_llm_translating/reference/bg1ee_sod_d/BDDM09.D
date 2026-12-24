// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDM09.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDM09~

IF ~~ THEN BEGIN 0 // from:
  SAY #50249 /* ~Где Халатафлаер? Дракон всегда охраняет эту дверь.~ */
  IF ~~ THEN EXTERN ~BDDM07~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50257 /* ~Защищайтесь, братья!~ */
  IF ~~ THEN DO ~ActionOverride("bddm07",Enemy())
ActionOverride("bddm08",Enemy())
Enemy()
AddJournalEntry(58041,QUEST)
~ EXIT
END
