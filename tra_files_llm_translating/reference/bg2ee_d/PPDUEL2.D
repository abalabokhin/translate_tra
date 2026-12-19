// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDUEL2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDUEL2~

IF ~~ THEN BEGIN 0 // from:
  SAY #46067 /* ~I stand by me claims. A pox on yer father's father if you think otherwise.~ */
  IF ~~ THEN EXTERN ~PPDUEL1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46070 /* ~Stow it in yer aft deck, milksop.~ */
  IF ~~ THEN EXTERN ~PPDUELC~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46074 /* ~And his constant blathering demands me boot to his backside.~ */
  IF ~~ THEN EXTERN ~PPDUEL1~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46077 /* ~Huh?~ */
  IF ~~ THEN EXTERN ~PPDUEL1~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46080 /* ~That's the last I hear from yer pompous tongue, I swear!~ */
  IF ~~ THEN DO ~SetGlobal("theDuel","AR1600",1)~ EXIT
END

IF ~Dead("ppduel1")~ THEN BEGIN 5 // from:
  SAY #46105 /* ~Ye've seen your last tea biscuit, dandy boy.~ */
  IF ~~ THEN EXTERN ~PPDUELC~ 2
END
