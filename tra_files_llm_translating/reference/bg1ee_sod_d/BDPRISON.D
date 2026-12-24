// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPRISON.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPRISON~

IF ~  OR(2)
!Dead("bdtherli")
CombatCounter(1)
~ THEN BEGIN 0 // from:
  SAY #71333 /* ~Мы пленники. Помогите нам!~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdtherli")
CombatCounter(0)
~ THEN BEGIN 1 // from:
  SAY #71334 /* ~Спасибо!~ */
  IF ~~ THEN EXIT
END
