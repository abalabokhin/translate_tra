// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGUARDS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGUARDS~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66868 /* ~Отойдите! Освободите место для армии.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66869 /* ~Большая часть этой толпы никогда не видела настоящего героя.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66870 /* ~У меня даже не было утренней трапезы, и теперь мне приходится с этим справляться.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66871 /* ~Хотел бы я пойти с тобой, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
