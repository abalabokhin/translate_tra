// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GARDEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GARDEN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11282 /* ~Что это ты делаешь?! Это поместье принадлежит Энтару Сильвершилду, и он точно не обрадуется, если узнает, что всякое хулиганье шляется по его лужайке!~ */
  IF ~~ THEN EXIT
END
