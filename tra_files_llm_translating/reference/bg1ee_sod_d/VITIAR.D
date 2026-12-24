// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : VITIAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~VITIAR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18493 /* ~Привет! Можешь считать себя жертвой Витиара, мастера-вора и непревзойденного карманника! Нет времени на болтовню!~ */
  IF ~~ THEN DO ~TakePartyGold(100)
EscapeArea()
~ EXIT
END
