// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CUTGOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CUTGOR~

IF ~~ THEN BEGIN 0 // from:
  SAY #13821 /* ~Ты глупец, если думаешь, что я поверю в твою доброжелательность. Отойди, и тогда ты и твои лакеи останетесь целы.~ [GORIN12] */
  IF ~~ THEN EXTERN ~CUTSAR~ 1
END
