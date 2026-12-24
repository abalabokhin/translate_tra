// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART10~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7711 /* ~Я тебя не узнаю. Ты в Лиге Торговцев недавно? Впрочем, не важно, выпить у меня нечего. Мои хозяева не заказали новой выпивки, чтобы пополнить запасы. Довольно безответственно с их стороны, хотя они вообще странно себя ведут в последнее время.~ */
  IF ~~ THEN EXIT
END
