// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : EDWINZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~EDWINZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30596 /* ~Ты посмел натравить своего пса на меня? НА МЕНЯ? (Пора отказаться от своих упорных планов по низвержению этого непокорного и бежать!)~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
LeaveParty()
EscapeArea()
~ EXIT
END
