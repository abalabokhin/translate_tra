// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BINKOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BINKOS~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17921 /* ~Извини, <GIRLBOY>, но я не могу остановиться поболтать. К северо-востоку от Берегоста еще один караван подвергся нападению, и я должен сообщить об этом обстоятельстве Великим Герцогам. У посыльного всегда куча работы.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
