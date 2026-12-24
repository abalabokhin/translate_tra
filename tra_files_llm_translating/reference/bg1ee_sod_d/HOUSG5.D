// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSG5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSG5~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7586 /* ~Эй, смотри не обижай наших девочек. Если у тебя есть претензии к кому-то, кто здесь не работает, держи их при себе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7587 /* ~Простое дружеское предупреждение, остерегайся этих двух сумасшедших, Слита и Кристин. Они не те, за кого себя выдают, если понимаешь, о чем я.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9258 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
