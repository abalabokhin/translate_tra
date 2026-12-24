// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTROLL2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTROLL2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #42644 /* ~Открой эти клетки! ОТКРОЙ!~ */
  IF ~~ THEN EXIT
  IF ~  GlobalLT("bd_plot","global",250)
!Dead("dorn")
See("dorn")
Global("bd_release_dorn","bd2000",0)
~ THEN EXTERN ~BDDORN~ 26
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42652 /* ~И нас. Выпусти нас тоже!~ */
  IF ~~ THEN EXTERN ~BDDORN~ 29
END
