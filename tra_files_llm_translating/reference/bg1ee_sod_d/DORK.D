// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DORK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DORK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11789 /* ~Вау! Только что бармен говорил с магом Рамазитом, и вдруг тот как будто с ума сошел. Взял и призвал всех этих слизеподобных созданий. Отвратительные твари.~ */
  IF ~~ THEN EXIT
END
