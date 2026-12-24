// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OGRMBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OGRMBA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1527 /* ~Итак, кое-кто еще из ничтожных обитателей поверхности пожаловал навстречу своей смерти. Это будет ценным дополнением моей коллекции. Мои питомцы принесли наземным королевствам немало страданий, не так ли? Они очень мне пригодились в охоте на слабаков, обитающих наверху. Мои питомцы едят плоть, а мне достаются их сокровища!~ */
  IF ~~ THEN DO ~SetGlobal("Sewage","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1528 /* ~Мои питомцы, убейте это пришлое ничтожество!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
