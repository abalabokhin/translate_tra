// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAILDAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAILDAN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19624 /* ~Эй, <GIRLBOY>! Тащи сюда стул, давай попьянствуем вместе! Мы все здесь моряки с «Зевающей Мери», проверяем крепость печенки, пока на берегу.~ */
  IF ~~ THEN REPLY #19625 /* ~«Зевающая Мери»?~ */ GOTO 1
  IF ~~ THEN REPLY #19626 /* ~Откуда ты родом, моряк?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19627 /* ~Да, отличный корабль, самый быстроходный, лучше просто не найти, даю слово. Мы бы самого Балдурана обогнали, будь он здесь, чтобы принять вызов!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19628 /* ~Что? Да, я насквозь просоленный житель Высоких Морей, десять раз переживший морскую цингу. Невервинтер, Вотердип, Врата Балдура, Аткатла, я везде бросал свой якорь, но нигде на суше я не чувствую себя как дома.~ */
  IF ~~ THEN EXIT
END
