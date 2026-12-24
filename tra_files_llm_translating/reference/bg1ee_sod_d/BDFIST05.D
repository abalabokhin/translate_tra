// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST05.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST05~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #55915 /* ~Кто бы ни атаковал дворец, они поплатятся за это, помяните моё слово.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #55916 /* ~Убийцы во дворце. Как такое могло случиться?~ */
  IF ~~ THEN EXIT
END
