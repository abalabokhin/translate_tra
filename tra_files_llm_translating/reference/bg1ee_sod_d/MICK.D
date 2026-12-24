// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MICK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MICK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17933 /* ~Срочное донесение, срочное донесение, дорогу! Нужно сообщить Великим Герцогам, что шахты в Нашкеле освобождены. Они должны знать, что поставки железа снова начнутся, как только торговые пути станут безопасны. Срочное донесение, дорогу!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
