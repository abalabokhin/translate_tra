// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DEFAULT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DEFAULT~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #13082 /* ~Заткнись! Не желаю сейчас с тобой разговаривать. У меня плохое настроение, потому что мой диалог не правильно работает.~ */
  IF ~~ THEN EXIT
END
