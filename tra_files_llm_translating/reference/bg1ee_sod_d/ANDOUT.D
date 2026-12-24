// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ANDOUT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ANDOUT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17944 /* ~Я должен домчаться до Берегоста, должен! Необходимо сообщить губернатору Келддату о дополнительных войсках, которые к нему направлены! В Берегосте должен быть размещен гарнизон на случай нападения Амна, хотя Амн отрицает подобные намерения. Конечно, они это отрицают, негодяи! Дорогу посыльному!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
