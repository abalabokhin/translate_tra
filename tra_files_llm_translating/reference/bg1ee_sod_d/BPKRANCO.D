// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPKRANCO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPKRANCO~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #29711 /* ~Привет, кажется, у нас с тобой одно призвание — поиски приключений. Ты знаешь эльфа по имени Алуэнд Иллюзионист?~ [BPPT101] */
  IF ~~ THEN REPLY #20673 /* ~Да.~ */ GOTO 1
  IF ~~ THEN REPLY #20674 /* ~Нет.~ */ GOTO 1
  IF ~~ THEN REPLY #29712 /* ~Я лучше пойду.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #29713 /* ~Если увидишь его, не передашь ему эту записку?~ [BPPT102] */
  IF ~~ THEN REPLY #20673 /* ~Да.~ */ DO ~GiveItemCreate("BPNOTE1",Player1,0,0,0)
~ EXTERN ~BPWYLLIA~ 0
  IF ~~ THEN REPLY #20674 /* ~Нет.~ */ EXTERN ~BPWYLLIA~ 0
  IF ~~ THEN REPLY #29712 /* ~Я лучше пойду.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #29714 /* ~А что если они подготовили целое место для резни? Просто засунули гоблинов в комнату и пусть искатели приключений вроде нас убивают их ради забавы.~ [BPPT109] */
  IF ~~ THEN EXTERN ~BPSAMJOH~ 2
END
