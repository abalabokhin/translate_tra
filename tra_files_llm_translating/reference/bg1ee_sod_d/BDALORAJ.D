// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDALORAJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDALORAJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #59604 /* ~И поэтому не проси о награде. Найди их, забери их - это спасёт всех от многих бед.~ */
  IF ~~ THEN DO ~ActionOverride("bdmummy",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57794 /* ~Тебе следует больше улыбаться, Корлаз. И ты почувствуешь себя лучше. Даже если это не так, это ведь не повредит, правда?~ */
  IF ~~ THEN EXIT
END
