// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPWYLLIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPWYLLIA~

IF ~~ THEN BEGIN 0 // from:
  SAY #29903 /* ~Как <HESHE> сможет это сделать? Ведь <HESHE> тоже тут в ловушке.~ [BP_29903] */
  IF ~~ THEN EXTERN ~BPCARLOS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29904 /* ~Точно! Не похоже, чтобы тебе были нужны какие-то намеки.~ [BP_29904] */
  IF ~~ THEN EXTERN ~BPKRANCO~ 2
END
