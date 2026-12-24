// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDRIDER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDRIDER~

IF ~  RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #65426 /* ~Продолжай глазеть на меня, и я вырву твои глаза!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #65427 /* ~Пауки шепчут в темноте. Они говорят со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #65428 /* ~Твоё сердце бьётся так громко, что я бы съела его, будь это возможно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,4)
~ THEN BEGIN 3 // from:
  SAY #65429 /* ~Да здравствует Паучья Королева!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,5)
~ THEN BEGIN 4 // from:
  SAY #65430 /* ~Ш-ш-ш-ш-ш!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,6)
~ THEN BEGIN 5 // from:
  SAY #65431 /* ~Подойди ближе ко мне, мясистый... Ближе...~ */
  IF ~~ THEN EXIT
END
