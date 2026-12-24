// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDURE7B.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDURE7B~

IF ~~ THEN BEGIN 0 // from:
  SAY #69906 /* ~Грёбаная Каэлар со своими грёбаными освободителями спалила нахрен мой дом - в пепел! Вся грёбаная деревня сгорела - как с землёй сравняли!~ */
  IF ~~ THEN EXTERN ~BDURE7A~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #69911 /* ~Благодарю, <PRO_SIRMAAM>. К сожалению, нам нечего предложить вам взамен.~ */
  IF ~~ THEN DO ~SetGlobal("BD_URE7","GLOBAL",4)
~ EXIT
END
