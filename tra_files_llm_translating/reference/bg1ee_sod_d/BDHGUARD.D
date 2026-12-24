// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHGUARD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHGUARD~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66611 /* ~Никакого пения. Внутренние правила.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66612 /* ~Элендара была бы мудрой, если бы не допускала этих нищих беженцев до входа.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66613 /* ~У меня здесь были проблемы прошлой ночью, мой сын этим утром нашел зуб, застрявший в моём ботинке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66614 /* ~Ты выходишь из ряда, ты говоришь о прогулке. Понятно?~ */
  IF ~~ THEN EXIT
END
