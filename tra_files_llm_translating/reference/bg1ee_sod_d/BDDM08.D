// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDM08.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDM08~

IF ~~ THEN BEGIN 0 // from:
  SAY #50248 /* ~Не глупость её погубит - а высокомерие. Она закрывает глаза на правду.~ */
  IF ~  Dead("bdhalata")
~ THEN EXTERN ~BDDM09~ 0
  IF ~  !Dead("bdhalata")
~ THEN EXTERN ~BDDM07~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50256 /* ~Когти Бэла! Это - <CHARNAME>! Отпрыск Баала нашёл нас!~ */
  IF ~  OR(2)
Dead("bdhalata")
!Exists("bdhalata")
~ THEN EXTERN ~BDDM09~ 1
  IF ~  !Dead("bdhalata")
Exists("bdhalata")
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #50244 /* ~Дракон! Защищай нас!~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 22
END
