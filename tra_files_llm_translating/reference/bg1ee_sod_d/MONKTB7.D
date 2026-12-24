// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB7~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31130 /* ~Если в группе есть маг, священник или друид, он будет запоминать заклинания, находящиеся на страницах книги волшебника или свитка жреца, при помощи кнопки «Отдых». Чтобы попасть на эти страницы, нужно нажать на портрет персонажа, а затем выбрать значок с изображением книги или свитка в левой части игрового экрана.~ */
  IF ~~ THEN EXIT
END
